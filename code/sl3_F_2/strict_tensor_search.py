"""Constructive full-tensor search with exact sequential-counter definitions.

This strengthening has not yet received its own Lean encoding theorem.
SAT witnesses must satisfy every clause and all 512 bracket coefficients.
UNSAT is recorded only as an encoding result pending semantic verification.
The existing verified production searches are separate and remain unchanged.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import signal
import time

import tensor_rank_search as base
from plane65_capacity18 import build as capacity
from ram_cdcl import solve_cnf, utc


class StrictCNF(base.cc.CNF):
    def __init__(self):
        super().__init__()
        self.reverse_clause_count = 0

    def at_least(self, lits, k):
        assert k >= 1
        prev = {}
        for i, lit in enumerate(lits, 1):
            cur = {}
            for j in range(1, min(i,k)+1):
                v = self.var()
                cur[j] = v
                keep = [prev[j]] if j in prev else []
                self.clauses.append([-v]+keep+[lit])
                if j > 1:
                    self.clauses.append([-v]+keep+[prev[j-1]])
                if j in prev:
                    self.clauses.append([-prev[j],v])
                    self.reverse_clause_count += 1
                self.clauses.append([-lit,v] if j == 1 else [-lit,-prev[j-1],v])
                self.reverse_clause_count += 1
            prev = cur
        if k not in prev:
            v = self.var()
            self.clauses.append([-v])
            return v
        return prev[k]


def build(rank):
    constructor = base.cc.CNF
    try:
        base.cc.CNF = StrictCNF
        enc = base.build(rank)
    finally:
        base.cc.CNF = constructor
    if rank == 18:
        extra, _ = capacity(rank,enc.n)
        enc.n = extra.n
        enc.clauses.extend(extra.clauses)
    return enc


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--rank',type=int,default=18)
    parser.add_argument('--cpu',type=int,default=18)
    parser.add_argument('--checker-cpu',type=int,default=19)
    parser.add_argument('--seed',type=int,default=2)
    parser.add_argument('--seconds',type=float,default=7200)
    parser.add_argument('--out',required=True)
    parser.add_argument('--witness-control')
    args = parser.parse_args()
    out = Path(args.out)
    out.mkdir(parents=True,exist_ok=True)
    enc = build(args.rank)
    if args.witness_control:
        terms = json.loads(Path(args.witness_control).read_text())['terms']
        assert len(terms) == args.rank
        rows = []
        for term in terms:
            c = term['c']
            gc = [sum(base.GRAM[k][j]*c[j] for j in range(8)) % 2 for k in range(8)]
            rows.append(term['a']+term['b']+gc)
        for v,bit in enumerate(sum(sorted(rows),[]),1):
            enc.clauses.append([v if bit else -v])
        result = solve_cnf(enc.n,enc.clauses,args.seconds,args.cpu,args.seed)
        model = result.pop('model',None)
        assert result['status'] == 'SAT_CNF_VERIFIED',result
        base.factor_terms(model,args.rank)
        result.update(bracket_coefficients_checked=512,reverse_clauses=enc.reverse_clause_count)
        (out/'control.json').write_text(json.dumps(result,indent=2)+'\n')
        print(json.dumps(result),flush=True)
        return
    formula = base.clause_bytes(enc.clauses)
    state = dict(status='RUNNING',rank_slots=args.rank,started_utc=utc(),
                 variables=enc.n,clauses=len(enc.clauses),reverse_clauses=enc.reverse_clause_count,
                 cnf_sha256=hashlib.sha256(f'p cnf {enc.n} {len(enc.clauses)}\n'.encode()+formula).hexdigest(),
                 source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),seed=args.seed,
                 scope='constructive search; strengthened counter semantics await Lean; no negative rank claim',
                 proof_storage='anonymous RAM pipe; no proof history persisted')
    leaf = base.Leaf('strict-upper',[],[],args.cpu,enc.n,formula,len(enc.clauses),[],
                     list(range(1,24*args.rank+1)),0,seed=args.seed)
    os.sched_setaffinity(leaf.checker.pid,{args.checker_cpu})
    state.update(controller_pid=os.getpid(),solver_pid=leaf.solver.pid,checker_pid=leaf.checker.pid)
    start = time.monotonic()
    stop = False

    def stopping(signum,frame):
        nonlocal stop
        stop = True
    signal.signal(signal.SIGTERM,stopping)
    signal.signal(signal.SIGINT,stopping)
    print(json.dumps(state),flush=True)
    try:
        while leaf.solver.poll() is None and not stop and time.monotonic()-start < args.seconds:
            if leaf.checker.poll() is not None:
                state['status'] = 'VERIFICATION_FAILED'
                break
            with leaf.lock:
                leaf.command(b'stats\nrun\n')
            state.update(observed_utc=utc(),elapsed_s=round(time.monotonic()-start,1),
                         solver_tail=base.read_fd(leaf.slog)[-700:])
            (out/'status.json').write_text(json.dumps(state,indent=2)+'\n')
            for _ in range(150):
                if stop or leaf.solver.poll() is not None or leaf.checker.poll() is not None:
                    break
                time.sleep(.1)
        if leaf.solver.poll() is None:
            state['status'] = state['status'] if state['status']=='VERIFICATION_FAILED' else 'UNKNOWN_STOPPED' if stop else 'UNKNOWN_TIMEOUT'
            leaf.stop()
        else:
            try:
                leaf.checker.wait(timeout=60)
            except Exception:
                leaf.stop()
            solved,checked = base.read_fd(leaf.slog),base.read_fd(leaf.clog)
            state.update(solver_exit=leaf.solver.returncode,checker_exit=leaf.checker.returncode,checker_output=checked[-1600:])
            if leaf.solver.returncode == 10:
                model={abs(int(v)):int(v)>0 for line in solved.splitlines() if line.startswith('v ') for v in line.split()[1:] if v!='0'}
                assert all(any(model.get(abs(v))==(v>0) for v in c) for c in enc.clauses)
                terms=base.factor_terms(model,args.rank)
                (out/'decomposition.json').write_text(json.dumps({'rank':args.rank,'terms':[dict(zip('abc',t)) for t in terms]},indent=2)+'\n')
                state['status']='SAT_BRACKET_AND_ALL_CLAUSES_VERIFIED'
            elif leaf.solver.returncode==20 and leaf.checker.returncode==0 and 'c VERIFIED ' in checked:
                state['status']='UNSAT_ENCODING_VERIFIED_PENDING_SEMANTICS'
            else:
                state['status']='VERIFICATION_FAILED'
        state.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-start,3))
        (out/'status.json').write_text(json.dumps(state,indent=2)+'\n')
        print(json.dumps(state),flush=True)
    finally:
        if leaf.solver.poll() is None or leaf.checker.poll() is None:
            leaf.stop()
        leaf.close()


if __name__=='__main__':
    main()
