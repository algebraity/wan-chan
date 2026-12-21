"""Prepare unconditional positive pair-of-radical-live guards through19 terms."""
import argparse
import collections
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as circuits
from ram_cdcl import REPO, solve_cnf

DATA = REPO/'proofs/sl3_F_2/radical_live_pairs19/data.json'
START = 831046


def build(rank=18,start=START):
    assert rank in (18,19)
    data = json.loads(DATA.read_text())
    groups = data['radical_groups']
    assert len(groups)==190 and data['pair_modes']==[[0,1],[0,2],[1,2]]
    assert collections.Counter((len(g['radical_basis']),g['restriction_rank_lower'])
                               for g in groups)=={(2,8):133,(2,9):8,(4,13):21,(4,12):28}
    enc = circuits.CNF()
    enc.n = start
    tables = []
    for mode in range(3):
        row = []
        for group in groups:
            live = []
            for t in range(rank):
                raw = list(range(24*t+8*mode+1,24*t+8*mode+9))
                values = [circuits.evaluation(enc,raw,x) for x in group['radical_basis']]
                value = values[0]
                for other in values[1:]:
                    value = -enc.AND(-value,-other)
                live.append(value)
            k = group['strict_live_threshold']
            assert k==group['restriction_rank_lower']+1
            row.append(circuits.thresholds(enc,live,k)[k])
        tables.append(row)
    circuit_clauses = len(enc.clauses)
    for i in range(190):
        for left,right in data['pair_modes']:
            enc.clauses.append([tables[left][i],tables[right][i]])
    assert len(enc.clauses)-circuit_clauses==570
    return enc,dict(circuit_clauses=circuit_clauses,positive_pair_guards=570,
                    new_variables=enc.n-start,appended_clauses=len(enc.clauses))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out',required=True)
    parser.add_argument('--audit-out',required=True)
    parser.add_argument('--control',action='store_true')
    args = parser.parse_args()
    enc,counts = build()
    sources = [Path(__file__),Path(circuits.__file__),DATA,
               REPO/'proofs/sl3_F_2/radical_live_pairs19/README.md']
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
                sum(GRAM[i][j]*term['c'][j] for j in range(8))%2 for i in range(8)]
            control.clauses.extend([[24*t+i+1 if bit else -(24*t+i+1)]
                                    for i,bit in enumerate(bits)])
        result = solve_cnf(control.n,control.clauses,timeout=30,cpu=18)
        result.pop('model',None)
        result.pop('solver_output',None)
        assert result['status']=='SAT_CNF_VERIFIED',result
        result['interpretation']='Actual19 witness with all570 universal pair guards'
        audit['D19_control'] = result
    Path(args.audit_out).write_text(json.dumps(audit,indent=2)+'\n')
    print(json.dumps(audit))


if __name__=='__main__':
    main()
