"""Deterministic CNF replay with CaDiCaL proofs streamed through RAM only.

The checker authenticates the entire original DIMACS input. No proof is saved.
A timeout, stopped checker, or nonzero checker exit never establishes UNSAT.
"""
from datetime import datetime, timezone
import hashlib
import os
from pathlib import Path
import subprocess
import time

REPO = Path(__file__).resolve().parents[2]
SOLVER = REPO / 'code/sat/cadical/build/cadical'
CHECKER = REPO / 'code/sat/drat-trim/lrat-check'


def utc():
    return datetime.now(timezone.utc).isoformat()


def snapshot(fd):
    return os.pread(fd, os.fstat(fd).st_size, 0).decode(errors='replace')


def write_all(fd, data):
    view = memoryview(data)
    while view:
        n = os.write(fd, view)
        if n <= 0:
            raise OSError('short memfd write')
        view = view[n:]


def solve_cnf(nvars, clauses, timeout=600, cpu=None, seed=0, on_started=None):
    """Return checked status, exact input hash, timing, process IDs, and model.

    Callers remain responsible for proving their CNF encoding and checking any
    decoded mathematical witness. This function checks SAT assignments against
    every clause but reports UNSAT only with a completed independent LRAT check.
    """
    clauses = [tuple(c) for c in clauses]
    assert nvars >= 0
    assert all(all(isinstance(v, int) and v and abs(v) <= nvars for v in c) for c in clauses)
    dimacs = (f'p cnf {nvars} {len(clauses)}\n' +
              ''.join(' '.join(map(str,c))+' 0\n' for c in clauses)).encode()
    result = {'started_utc': utc(), 'variables': nvars, 'clauses': len(clauses),
              'cnf_sha256': hashlib.sha256(dimacs).hexdigest(), 'seed': seed,
              'proof_storage': 'anonymous RAM pipe; no proof file',
              'solver_sha256': hashlib.sha256(SOLVER.read_bytes()).hexdigest(),
              'checker_sha256': hashlib.sha256(CHECKER.read_bytes()).hexdigest()}
    fds = []
    solver = checker = None
    start = time.monotonic()
    try:
        cnf_fd = os.memfd_create('sl3-original-dimacs'); fds.append(cnf_fd)
        write_all(cnf_fd, dimacs)
        os.lseek(cnf_fd,0,os.SEEK_SET)
        read_fd, write_fd = os.pipe(); fds.extend((read_fd,write_fd))
        solver_log = os.memfd_create('sl3-solver-output'); fds.append(solver_log)
        check_log = os.memfd_create('sl3-checker-output'); fds.append(check_log)
        prefix = ['taskset','-c',str(cpu)] if cpu is not None else []
        checker = subprocess.Popen(prefix + [str(CHECKER),f'/proc/self/fd/{cnf_fd}',f'/proc/self/fd/{read_fd}'],
                    pass_fds=(cnf_fd,read_fd), stdout=check_log,stderr=check_log)
        solver = subprocess.Popen(prefix + [str(SOLVER),'-q',f'--seed={seed}',
                    '--lrat=true','--binary=false',f'/proc/self/fd/{cnf_fd}',f'/proc/self/fd/{write_fd}'],
                    pass_fds=(cnf_fd,write_fd),stdout=solver_log,stderr=solver_log)
        for fd in (read_fd,write_fd): os.close(fd); fds.remove(fd)
        result.update(solver_pid=solver.pid,checker_pid=checker.pid)
        if on_started: on_started(dict(result))
        timed_out = False
        failed_early = False
        while solver.poll() is None:
            if checker.poll() is not None and checker.returncode != 0:
                # On SAT the proof pipe closes without an empty clause. The
                # checker can finish just before the solver publishes exit10.
                try:
                    solver.wait(timeout=.25)
                except subprocess.TimeoutExpired:
                    failed_early = True
                    solver.terminate()
                else:
                    failed_early = solver.returncode != 10
                break
            if time.monotonic()-start >= timeout:
                timed_out = True; solver.terminate(); break
            time.sleep(.05)
        try: solver.wait(timeout=5)
        except subprocess.TimeoutExpired: solver.kill(); solver.wait()
        try: checker.wait(timeout=max(5,min(60,timeout)))
        except subprocess.TimeoutExpired:
            checker.kill();checker.wait();failed_early=True
        solved,checked = snapshot(solver_log),snapshot(check_log)
        result.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-start,3),
                      solver_exit=solver.returncode,checker_exit=checker.returncode,
                      solver_output=solved[-1600:], checker_output=checked[-1600:])
        if timed_out:
            result['status']='UNKNOWN_TIMEOUT'
        elif failed_early:
            result['status']='VERIFICATION_FAILED'
        elif solver.returncode==20 and 's UNSATISFIABLE' in solved and checker.returncode==0 and 'c VERIFIED' in checked and 'NOT VERIFIED' not in checked:
            result['status']='UNSAT_VERIFIED'
        elif solver.returncode==10 and 's SATISFIABLE' in solved:
            model={abs(int(x)):int(x)>0 for line in solved.splitlines() if line.startswith('v ') for x in line.split()[1:] if x!='0'}
            valid=all(any(model.get(abs(v))==(v>0) for v in c) for c in clauses)
            result['status']='SAT_CNF_VERIFIED' if valid else 'MODEL_INVALID'
            if valid: result['model']=model
        else:
            result['status']='UNKNOWN_EXIT'
        return result
    finally:
        for p in (solver,checker):
            if p is not None and p.poll() is None:p.kill();p.wait()
        for fd in fds:os.close(fd)
