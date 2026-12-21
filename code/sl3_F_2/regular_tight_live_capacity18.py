"""Prepare positive regular/semisimple tight radical-live guards.

Both mathematical implications hold through19 terms; production encoding
uses18. Complete Lean semantics and an exact parent audit precede admission.
"""
import argparse
import collections
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as circuits
from ram_cdcl import REPO, solve_cnf

DATA = REPO/'proofs/sl3_F_2/regular_tight_live18/data.json'
START = 587302


def records():
    data = json.loads(DATA.read_text())['directions']
    assert len(data) == 210
    assert [r['x'] for r in data] == sorted(r['x'] for r in data)
    assert collections.Counter((r['slice_rank'], r['restriction_rank_lower'],
                                len(r['radical_basis'])) for r in data) == {
                                    (6,8,2):182, (4,12,4):28}
    return data


def build(rank=18, start=START):
    assert rank in (18,19)
    data = records()
    enc = circuits.CNF()
    enc.n = start
    tables = []
    for mode in range(3):
        rows = []
        for rec in data:
            active, live = [], []
            for t in range(rank):
                raw = list(range(24*t+8*mode+1,24*t+8*mode+9))
                active.append(circuits.evaluation(enc,raw,rec['x']))
                values = [circuits.evaluation(enc,raw,z) for z in rec['radical_basis']]
                value = values[0]
                for other in values[1:]:
                    value = -enc.AND(-value,-other)
                live.append(value)
            more = circuits.thresholds(enc,active,rec['slice_rank']+1)[rec['slice_rank']+1]
            strict = circuits.thresholds(enc,live,rec['restriction_rank_lower']+1)[rec['restriction_rank_lower']+1]
            rows.append(dict(more=more,strict=strict))
        tables.append(rows)
    circuit_clauses = len(enc.clauses)
    for mode in range(3):
        for i in range(210):
            for opposite in range(3):
                if opposite != mode:
                    enc.clauses.append([tables[mode][i]['more'],tables[opposite][i]['strict']])
    assert len(enc.clauses)-circuit_clauses == 1260
    return enc,dict(circuit_clauses=circuit_clauses,positive_guards=1260,
                    new_variables=enc.n-start,appended_clauses=len(enc.clauses))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out',required=True)
    parser.add_argument('--audit-out',required=True)
    parser.add_argument('--control',action='store_true')
    args = parser.parse_args()
    enc,counts = build()
    sources = [Path(__file__),Path(circuits.__file__),DATA,
               REPO/'proofs/sl3_F_2/regular_tight_live18/README.md']
    packet = dict(rank=18,start_var=START,variables=enc.n,clauses=enc.clauses,
                  status='PREPARED_NOT_ADMITTED',counts=counts,
                  source_sha256={str(p.relative_to(REPO)):hashlib.sha256(p.read_bytes()).hexdigest()
                                 for p in sources})
    output = Path(args.out)
    output.write_text(json.dumps(packet,separators=(',',':'))+'\n')
    audit = {k:v for k,v in packet.items() if k!='clauses'}
    audit['packet_sha256'] = hashlib.sha256(output.read_bytes()).hexdigest()
    if args.control:
        from sl3 import GRAM
        terms = json.loads((REPO/'data/D19_F2.json').read_text())['terms']
        control,_ = build(19,456)
        for t,term in enumerate(terms):
            bits = term['a']+term['b']+[
                sum(GRAM[i][j]*term['c'][j] for j in range(8)) % 2 for i in range(8)]
            control.clauses.extend([[24*t+i+1 if bit else -(24*t+i+1)]
                                    for i,bit in enumerate(bits)])
        result = solve_cnf(control.n,control.clauses,timeout=30,cpu=18)
        result.pop('model',None)
        result.pop('solver_output',None)
        assert result['status']=='SAT_CNF_VERIFIED',result
        result['interpretation']='Actual19 control includes all1260guards; both universal implications have term limit19'
        audit['D19_control'] = result
    Path(args.audit_out).write_text(json.dumps(audit,indent=2)+'\n')
    print(json.dumps(audit))


if __name__=='__main__':
    main()
