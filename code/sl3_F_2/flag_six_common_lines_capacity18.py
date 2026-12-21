"""Prepare guarded weight-six common radical lines; never admit here.

The actual theorem is specified in proofs/sl3_F_2/flag_slack_lines18.
Every line and per-slot scalar is existential. All counters are used positively.
"""
import argparse
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as circuits
from ram_cdcl import REPO

START = 1051528
DATA = REPO/'proofs/sl3_F_2/flag_slack_lines18/data.json'
DATA_SHA = '7a84c28af4a3175eedd43e7726a033eb34b8b25355233931f0f612aebb9a6a29'


class Encoder(circuits.CNF):
    def __init__(self, start, raw):
        super().__init__()
        self.n = start
        self.model = None if raw is None else {24*t+i+1:bool(b) for t,row in enumerate(raw) for i,b in enumerate(row)}

    def value(self, lit):
        return self.model[abs(lit)] == (lit > 0)

    def AND(self, x, y):
        z = super().AND(x,y)
        if self.model is not None:
            self.model[z] = self.value(x) and self.value(y)
        return z

    def XOR(self, x, y):
        z = super().XOR(x,y)
        if self.model is not None:
            self.model[z] = self.value(x) != self.value(y)
        return z

    def thresholds(self, literals, cap):
        before = self.n
        outputs = circuits.thresholds(self,literals,cap)
        if self.model is not None:
            cursor,count = before,0
            for i,lit in enumerate(literals,1):
                count += self.value(lit)
                for j in range(1,min(i,cap)+1):
                    cursor += 1
                    self.model[cursor] = count >= j
            assert cursor == self.n
        return outputs


def build(start=START, raw=None):
    assert start >= 432
    assert hashlib.sha256(DATA.read_bytes()).hexdigest() == DATA_SHA
    flags = json.loads(DATA.read_text())['flag_directions']
    assert len(flags)==21 and [r['x'] for r in flags]==sorted(r['x'] for r in flags)
    if raw is not None:
        assert len(raw)==18 and all(len(row)==24 and set(row)<={0,1} for row in raw)
    enc = Encoder(start,raw)
    # Mode-major point evaluations/counters, then mode-major radical projections.
    tables=[]
    for mode in range(3):
        rows=[]
        for flag in flags:
            active=[circuits.evaluation(enc,list(range(24*t+8*mode+1,24*t+8*mode+9)),flag['x']) for t in range(18)]
            high=enc.thresholds(active,7)
            low=enc.thresholds([-a for a in active],13)
            rows.append(dict(active=active,high7=high[7],low5=low[13]))
        tables.append(rows)
    projections=[]
    for mode in range(3):
        rows=[]
        for flag in flags:
            rows.append([[circuits.evaluation(enc,list(range(24*t+8*mode+1,24*t+8*mode+9)),w)
                          for w in flag['radical_basis']] for t in range(18)])
        projections.append(rows)
    preliminary_clauses=len(enc.clauses)
    guards=[]
    records=[]
    for i in range(21):
        for selected in range(3):
            table=tables[selected][i]
            bypass=[table['low5'],table['high7']]
            opposite=[m for m in range(3) if m!=selected]
            lines=[[enc.var() for _ in range(4)] for _ in range(2)]
            markers=[[enc.var() for _ in range(18)] for _ in range(2)]
            if enc.model is not None:
                active=[enc.value(a) for a in table['active']]
                for k,mode in enumerate(opposite):
                    values=[sum(enc.value(v)<<j for j,v in enumerate(row)) for row in projections[mode][i]]
                    nonzero=[v for v,a in zip(values,active) if a and v]
                    line=nonzero[0] if sum(active)==6 else 0
                    if sum(active)==6:
                        assert len(nonzero)>=2 and len(set(nonzero))==1
                    for j,z in enumerate(lines[k]):
                        enc.model[z]=bool(line>>j&1)
                    for t,z in enumerate(markers[k]):
                        enc.model[z]=bool(sum(active)==6 and active[t] and values[t])
            supports=[]
            for k,mode in enumerate(opposite):
                guards.append(bypass+lines[k])
                for t in range(18):
                    local=bypass+[-table['active'][t]]
                    marker=markers[k][t]
                    for j,value in enumerate(projections[mode][i][t]):
                        line=lines[k][j]
                        # Under the trigger: projected value = marker AND line.
                        guards.extend([local+[-marker,-line,value],local+[marker,-value],local+[line,-value]])
                live=[enc.AND(a,b) for a,b in zip(table['active'],markers[k])]
                supports.append(live)
                threshold=enc.thresholds(live,2)[2]
                guards.append(bypass+[threshold])
            intersection=[enc.AND(a,b) for a,b in zip(*supports)]
            parity=enc.xor_all(intersection)
            guards.append(bypass+[-parity])
            records.append(dict(flag=flags[i]['x'],selected=selected,opposites=opposite,
                                lines=lines,markers=markers,parity=parity))
    circuit_clauses=len(enc.clauses)
    enc.clauses.extend(guards)
    assert len(guards)==27531
    counts=dict(flag_inputs=21,selected_mode_triggers=63,free_line_bits=504,
                free_marker_bits=2268,preliminary_circuit_clauses=preliminary_clauses,
                circuit_clauses=circuit_clauses,guard_clauses=len(guards),
                new_variables=enc.n-start,appended_clauses=len(enc.clauses),
                line_nonzero_guards=126,guarded_projection_clauses=27216,
                support_at_least_two_guards=126,even_intersection_guards=63)
    if raw is not None:
        assert all(any(enc.value(lit) for lit in clause) for clause in enc.clauses)
    return enc,counts,records


def controls():
    out=[]
    for weights in [(6,6,6),(6,7,8),(5,7,8)]:
        raw=[[int(i==0 and t<weights[m]) for m in range(3) for i in range(8)] for t in range(18)]
        enc,counts,records=build(432,raw)
        assert all(v in enc.model for v in range(1,enc.n+1))
        out.append(dict(point1_weights=list(weights),variables=enc.n,clauses=len(enc.clauses),
                        status='SYNTHETIC_INTENDED_EXTENSION_ALL_CLAUSES_PASS',
                        selected_weight_six_events=sum(sum(row[8*m] for row in raw)==6 for m in range(3)),
                        all_raw_and_auxiliary_variables_assigned=True,actual_bracket_witness_claim=False))
    return out


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--out',required=True)
    parser.add_argument('--audit-out',required=True)
    parser.add_argument('--controls',action='store_true')
    args=parser.parse_args()
    enc,counts,_=build()
    sources=[Path(__file__),Path(circuits.__file__),REPO/'code/sat/check_centralizer.py',DATA]
    packet=dict(rank=18,start_var=START,variables=enc.n,clauses=enc.clauses,counts=counts,
                status='PREPARED_NOT_ADMITTED',actual_Lean_bridge_pending=True,
                source_sha256={str(p.relative_to(REPO)):hashlib.sha256(p.read_bytes()).hexdigest() for p in sources})
    output=Path(args.out)
    output.write_text(json.dumps(packet,separators=(',',':'))+'\n')
    report={k:v for k,v in packet.items() if k!='clauses'}
    report['packet_sha256']=hashlib.sha256(output.read_bytes()).hexdigest()
    if args.controls:
        report['synthetic_controls']=controls()
    report['production_admitted']=False
    report['global_rank_claim']=None
    Path(args.audit_out).write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':
    main()
