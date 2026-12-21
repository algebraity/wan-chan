"""Stream LRAT through an independent checker and retain a transient RAM copy.

The returned proof_fd belongs to the calling process, which must keep it alive
until Lean's transient checker reads /proc/<holder_pid>/fd/<proof_fd>, then close
it. No proof is written to disk. Use ram_cdcl.solve_cnf when capture is unneeded.
"""
import hashlib
import os
import subprocess
import threading
import time
from ram_cdcl import SOLVER,CHECKER,utc,snapshot,write_all


def solve_cnf_capture(nvars,clauses,timeout=600,cpu=None,on_started=None,validate_sat=False):
    assert all(all(isinstance(v,int) and v and abs(v)<=nvars for v in c) for c in clauses)
    dimacs=(f'p cnf {nvars} {len(clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in clauses)).encode()
    fds=[];processes=[];thread=None;proof_fd=None;keep=False;errors=[];digest=hashlib.sha256();start=time.monotonic()
    r={'started_utc':utc(),'variables':nvars,'clauses':len(clauses),'cnf_sha256':hashlib.sha256(dimacs).hexdigest(),
       'proof_storage':'anonymous RAM pipe and transient memfd; no disk proof file','holder_pid':os.getpid(),
       'solver_sha256':hashlib.sha256(SOLVER.read_bytes()).hexdigest(),'checker_sha256':hashlib.sha256(CHECKER.read_bytes()).hexdigest()}
    try:
        cnf_fd=os.memfd_create('sl3-capture-original');fds.append(cnf_fd);write_all(cnf_fd,dimacs);os.lseek(cnf_fd,0,0)
        proof_fd=os.memfd_create('sl3-lrat-lean-transient');fds.append(proof_fd)
        solved_fd=os.memfd_create('sl3-capture-solver');fds.append(solved_fd)
        checked_fd=os.memfd_create('sl3-capture-checker');fds.append(checked_fd)
        sr,sw=os.pipe();cr,cw=os.pipe();fds.extend((sr,sw,cr,cw))
        prefix=['taskset','-c',str(cpu)] if cpu is not None else []
        checker=subprocess.Popen(prefix+[str(CHECKER),f'/proc/self/fd/{cnf_fd}',f'/proc/self/fd/{cr}'],pass_fds=(cnf_fd,cr),stdout=checked_fd,stderr=checked_fd);processes.append(checker)
        solver=subprocess.Popen(prefix+[str(SOLVER),'-q','--seed=0','--lrat=true','--binary=false',f'/proc/self/fd/{cnf_fd}',f'/proc/self/fd/{sw}'],pass_fds=(cnf_fd,sw),stdout=solved_fd,stderr=solved_fd);processes.append(solver)
        for fd in (cr,sw):os.close(fd);fds.remove(fd)
        fds.remove(sr);fds.remove(cw)
        def tee():
            forward=True
            try:
                while True:
                    data=os.read(sr,262144)
                    if not data:break
                    write_all(proof_fd,data);digest.update(data)
                    if forward:
                        try:write_all(cw,data)
                        except BrokenPipeError:forward=False
            except Exception as e:errors.append(repr(e))
            finally:os.close(sr);os.close(cw)
        thread=threading.Thread(target=tee,daemon=True);thread.start();timed_out=False
        r.update(solver_pid=solver.pid,checker_pid=checker.pid)
        if on_started:on_started(dict(r))
        while solver.poll() is None:
            if checker.poll() is not None and checker.returncode!=0:
                if validate_sat:
                    # A SAT stream ends without an empty clause. Allow the
                    # solver to publish exit10 before treating EOF as failure.
                    try:solver.wait(timeout=.25)
                    except subprocess.TimeoutExpired:solver.terminate()
                else:solver.terminate()
                break
            if time.monotonic()-start>timeout:timed_out=True;solver.terminate();break
            time.sleep(.05)
        try:solver.wait(timeout=5)
        except subprocess.TimeoutExpired:solver.kill();solver.wait()
        try:checker.wait(timeout=60)
        except subprocess.TimeoutExpired:checker.kill();checker.wait()
        thread.join(timeout=5)
        solved,checked=snapshot(solved_fd),snapshot(checked_fd)
        r.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-start,3),solver_exit=solver.returncode,checker_exit=checker.returncode,
                 solver_output=solved[-500:],checker_output=checked[-1600:])
        if timed_out:r['status']='UNKNOWN_TIMEOUT'
        elif errors or thread.is_alive():r['status']='CAPTURE_FAILED';r['capture_errors']=errors
        elif solver.returncode==20 and checker.returncode==0 and 's UNSATISFIABLE' in solved and 'c VERIFIED' in checked and 'NOT VERIFIED' not in checked:
            r.update(status='UNSAT_VERIFIED',proof_fd=proof_fd,proof_path=f'/proc/{os.getpid()}/fd/{proof_fd}',
                     proof_bytes=os.fstat(proof_fd).st_size,proof_sha256=digest.hexdigest());keep=True
        elif validate_sat and solver.returncode==10 and 's SATISFIABLE' in solved:
            model={abs(int(v)):int(v)>0 for line in solved.splitlines() if line.startswith('v ')
                   for v in line.split()[1:] if v!='0'}
            valid=all(any(model.get(abs(v))==(v>0) for v in c) for c in clauses)
            r['status']='SAT_CNF_VERIFIED' if valid else 'MODEL_INVALID'
            if valid:r['model']=model
        else:r['status']='VERIFICATION_FAILED'
        return r
    finally:
        for p in processes:
            if p.poll() is None:p.kill();p.wait()
        if thread is not None:thread.join(timeout=5)
        for fd in fds:
            if fd!=proof_fd or not keep:os.close(fd)
