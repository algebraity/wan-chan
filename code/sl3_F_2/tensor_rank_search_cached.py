"""Persistent CDCL with pinned same-decomposition cached-counter updates.

The generic encoding has Lean soundness in lean/sl3_F_2/tensor_cnf_tau.
An append-only manifest of explicitly reviewed clause packets can be injected
without restarting CaDiCaL or losing its learned clauses. Original clauses are
authenticated against a controller-owned RAM file by independent live_rup_check.
UNSAT remains a CNF result until its full rank implication is audited.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import signal
import sys
import time

REPO=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(REPO/'code/search'))
sys.path.insert(0,str(REPO/'code/sat'))
sys.path.insert(0,str(REPO/'code/verification'))
from live_cube_runner import Leaf,clause_bytes,read_fd
import check_centralizer as cc
from sl3 import TAU,GRAM,TENSOR,resum
from ram_cdcl import utc,solve_cnf
from verified_packet_dependencies import validate_packet_variables


def build(rank):
    old=cc.TERMS
    try:
        cc.TERMS=rank
        return cc.encode(TAU)
    finally:cc.TERMS=old


def factor_terms(model,rank):
    factors=[]
    for t in range(rank):
        a,b,c=([int(model.get(24*t+8*m+i+1,False)) for i in range(8)] for m in range(3))
        gc=[sum(GRAM[k][l]*c[l] for l in range(8))%2 for k in range(8)]
        factors.append((a,b,gc))
    assert resum(factors)==TENSOR, 'decoded factors fail bracket coefficients'
    return factors


def main():
    p=argparse.ArgumentParser();p.add_argument('--rank',type=int,default=18);p.add_argument('--cpu',type=int,default=24)
    p.add_argument('--seed',type=int,default=0);p.add_argument('--checker-cpu',type=int);p.add_argument('--seconds',type=float,default=7200);p.add_argument('--out',required=True)
    p.add_argument('--updates',help='append-only manifest of parent-reviewed packets')
    p.add_argument('--witness-control',help='fix factor bits to known bracket witness of matching length')
    a=p.parse_args();assert a.rank>=1
    out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
    enc=build(a.rank)
    if a.witness_control:
        d=json.loads(Path(a.witness_control).read_text());assert len(d['terms'])==a.rank
        rows=[]
        for t in d['terms']:
            c=t['c'];gc=[sum(GRAM[k][l]*c[l] for l in range(8))%2 for k in range(8)]
            rows.append(t['a']+t['b']+gc)
        bits=sum(sorted(rows),[])
        enc.clauses.extend([v if bit else -v] for v,bit in enumerate(bits,1))
        r=solve_cnf(enc.n,enc.clauses,a.seconds,a.cpu)
        if r.get('status')=='SAT_CNF_VERIFIED':
            factor_terms(r.pop('model'),a.rank);r['bracket_verified']=True
        (out/'witness_control.json').write_text(json.dumps(r,indent=2)+'\n')
        print(json.dumps(r),flush=True);return
    formula=clause_bytes(enc.clauses)
    state={'rank':a.rank,'started_utc':utc(),'variables':enc.n,'clauses':len(enc.clauses),
           'cnf_sha256':hashlib.sha256(f'p cnf {enc.n} {len(enc.clauses)}\n'.encode()+formula).hexdigest(),
           'formalization':'lean/sl3_F_2/tensor_cnf_tau/Main.lean','status':'RUNNING','epoch':0,
           'proof_storage':'anonymous RAM pipe; no proof file','new_rank_claim':None,'seed':a.seed}
    state['base_cnf_sha256']=state['cnf_sha256']
    raw=list(range(1,24*a.rank+1))
    leaf=Leaf('tau-root',[],[],a.cpu,enc.n,formula,len(enc.clauses),[],raw,0,seed=a.seed)
    if a.checker_cpu is not None:os.sched_setaffinity(leaf.checker.pid,{a.checker_cpu})
    state.update(controller_pid=os.getpid(),solver_pid=leaf.solver.pid,checker_pid=leaf.checker.pid)
    events=out/'events.jsonl';applied=[];stop=False;start=time.monotonic()
    def record(event):
        with events.open('a') as f:f.write(json.dumps({'utc':utc(),**event})+'\n')
    def stopping(signum,frame):
        nonlocal stop;stop=True
    signal.signal(signal.SIGTERM,stopping);signal.signal(signal.SIGINT,stopping)
    record({'start':state});print(json.dumps(state),flush=True)
    try:
        while leaf.solver.poll() is None and not stop and time.monotonic()-start<a.seconds:
            if leaf.checker.poll() is not None:
                state['status']='VERIFICATION_FAILED';break
            if a.updates:
                manifest=json.loads(Path(a.updates).read_text())
                assert manifest[:len(applied)]==applied, 'admitted manifest prefix changed'
                for spec in manifest[len(applied):]:
                    assert spec['admitted_by']=='Agent1' and spec['lean_verified'] is True
                    assert (REPO/spec['formalization']).is_file() and (REPO/spec['semantic_review']).is_file()
                    blob=Path(spec['clauses_file']).read_bytes()
                    assert hashlib.sha256(blob).hexdigest()==spec['clauses_sha256']
                    packet=json.loads(blob);n=packet['variables'];cs=packet['clauses'];assert n>=enc.n
                    try:
                        dependency_policy=validate_packet_variables(REPO,spec,packet,enc.n,raw)
                    except (AssertionError,ValueError,KeyError,OSError) as error:
                        rejection=dict(name=spec.get('name'),clauses_sha256=spec.get('clauses_sha256'),
                                       error=repr(error),attempted_epoch=len(applied)+1,
                                       solver_unchanged=True)
                        if state.get('last_rejected_update')!=rejection:
                            record({'update_rejected':rejection})
                        state['last_rejected_update']=rejection
                        break
                    state.pop('last_rejected_update',None)
                    epoch=len(applied)+1;leaf.add_packet(epoch,cs,n)
                    enc.n=n;enc.clauses.extend(cs);applied.append(spec)
                    full=f'p cnf {enc.n} {len(enc.clauses)}\n'.encode()+clause_bytes(enc.clauses)
                    full_hash=hashlib.sha256(full).hexdigest()
                    if 'full_cnf_sha256' in spec:assert full_hash==spec['full_cnf_sha256']
                    state.update(epoch=epoch,variables=n,clauses=len(enc.clauses),cnf_sha256=full_hash)
                    record({'admitted':spec,'epoch':epoch,'full_cnf_sha256':full_hash,'dependency_policy':dependency_policy})
            with leaf.lock:leaf.command(b'stats\nrun\n')
            state.update(observed_utc=utc(),elapsed_s=round(time.monotonic()-start,1),solver_tail=read_fd(leaf.slog)[-700:])
            (out/'status.json').write_text(json.dumps(state,indent=2)+'\n')
            for _ in range(150):
                if leaf.solver.poll() is not None or leaf.checker.poll() is not None or stop:break
                time.sleep(.1)
        if leaf.solver.poll() is None:
            state['status']='UNKNOWN_STOPPED' if stop else state.get('status') if state.get('status')=='VERIFICATION_FAILED' else 'UNKNOWN_TIMEOUT'
            leaf.stop()
        else:
            try:leaf.checker.wait(timeout=60)
            except Exception:leaf.stop()
            solved,checked=read_fd(leaf.slog),read_fd(leaf.clog)
            state.update(solver_exit=leaf.solver.returncode,checker_exit=leaf.checker.returncode,checker_output=checked[-1600:])
            if leaf.solver.returncode==20 and leaf.checker.returncode==0 and 'c VERIFIED ' in checked:
                state['status']='UNSAT_CNF_VERIFIED_PENDING_RANK_AUDIT'
            elif leaf.solver.returncode==10:
                model={abs(int(v)):int(v)>0 for line in solved.splitlines() if line.startswith('v ') for v in line.split()[1:] if v!='0'}
                terms=factor_terms(model,a.rank)
                (out/'decomposition.json').write_text(json.dumps({'rank':a.rank,'terms':[dict(zip('abc',t)) for t in terms]},indent=2)+'\n')
                state['status']='SAT_BRACKET_VERIFIED'
            else:state['status']='VERIFICATION_FAILED'
        state.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-start,3))
        (out/'status.json').write_text(json.dumps(state,indent=2)+'\n');record({'terminal':state});print(json.dumps(state),flush=True)
    except BaseException as error:
        state.update(status='DRIVER_EXCEPTION',error=repr(error),stopped_utc=utc(),
                     elapsed_s=round(time.monotonic()-start,3),new_rank_claim=None)
        (out/'status.json').write_text(json.dumps(state,indent=2)+'\n')
        record({'terminal':state})
        raise
    finally:
        if leaf.solver.poll() is None or leaf.checker.poll() is None:leaf.stop()
        leaf.close()

if __name__=='__main__':main()
