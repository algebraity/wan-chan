"""Finite affine-cap classification leaf; no tensor or production packet."""
import argparse
import hashlib
import json
from pathlib import Path
import pencil_capacity18 as circuits
from ram_cdcl import REPO

POINTS = list(range(1,32))
TRIPLES = [(x,y,x^y) for x in POINTS for y in range(x+1,32) if y < (x^y)]
assert len(TRIPLES)==155
KERNELS = [[x for x in POINTS if (a & x).bit_count()%2==0] for a in POINTS]
assert all(len(k)==15 for k in KERNELS)
CONTROL = [x for x in POINTS if x & 1][:12]


def build(nonaffine=True,control=False):
    enc = circuits.CNF()
    raw = [enc.var() for _ in POINTS]
    threshold = circuits.thresholds(enc,raw,12)[12]
    circuit_clauses = len(enc.clauses)
    enc.clauses.append([threshold])
    enc.clauses.extend([[-x,-y,-z] for x,y,z in TRIPLES])
    if nonaffine:
        enc.clauses.extend(KERNELS)
    if control:
        assert not nonaffine
        enc.clauses.extend([[x if x in CONTROL else -x] for x in POINTS])
    return enc,dict(raw=raw,threshold=threshold,circuit_clauses=circuit_clauses,
                    nonaffine=nonaffine,control=control)


def intended_control():
    enc,meta = build(False,True)
    values = {x:x in CONTROL for x in POINTS}
    nextvar = 31
    count = 0
    for i,x in enumerate(POINTS,1):
        count += int(values[x])
        for j in range(1,min(i,12)+1):
            nextvar += 1
            values[nextvar] = j <= count
    assert nextvar==enc.n
    assert all(any(values[abs(l)]==(l>0) for l in clause) for clause in enc.clauses)
    assert len(CONTROL)==12 and all(x&1 for x in CONTROL)
    assert not any(x in CONTROL and y in CONTROL and z in CONTROL for x,y,z in TRIPLES)
    return dict(variables=enc.n,clauses=len(enc.clauses),selected=CONTROL,
                all_intended_clause_checks=True,decoded_sum_free=True,affine_functional=1)


def cnf_bytes(enc):
    return (f'p cnf {enc.n} {len(enc.clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in enc.clauses)).encode()


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out',type=Path,default=REPO/'proofs/sl3_F_2/affine_cap12_query/input.json')
    a = p.parse_args()
    full,meta = build()
    control,cmeta = build(False,True)
    sources = [Path(__file__),Path(circuits.__file__),REPO/'code/sat/check_centralizer.py']
    report = dict(status='FROZEN_CLASSIFICATION_QUERY_NOT_SOLVED',points=POINTS,triples=TRIPLES,
                  kernels=KERNELS,variables=full.n,clauses=len(full.clauses),metadata=meta,
                  cnf_sha256=hashlib.sha256(cnf_bytes(full)).hexdigest(),
                  control_variables=control.n,control_clauses=len(control.clauses),
                  control_cnf_sha256=hashlib.sha256(cnf_bytes(control)).hexdigest(),
                  control=intended_control(),source_sha256={str(p.relative_to(REPO)):hashlib.sha256(p.read_bytes()).hexdigest() for p in sources})
    a.out.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({k:report[k] for k in ('status','variables','clauses','cnf_sha256','control_variables','control_clauses')}))


if __name__=='__main__':
    main()
