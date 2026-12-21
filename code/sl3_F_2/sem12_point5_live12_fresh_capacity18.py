"""Prepare exact SEM point5/live12 guards in RAM from raw432 and fresh gates.

This module never writes CNF clauses, changes admission metadata, or starts
solvers. Its current prefix is the immutable nineteen-packet model prefix.
"""
import argparse,hashlib,importlib.util,json
from pathlib import Path
import pencil_capacity18 as circuits
from flag_six_common_lines_capacity18 import Encoder
from ram_cdcl import REPO

START=1179031
DATA=REPO/'proofs/sl3_F_2/semisimple_minimal12_outside_active_span18/data.json'
DATA_SHA='6e606b91f3f5d5dd9130a8baa332ce019d69f040a3b8f9516a71ef2d9e825f0a'


def sha(path):return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def sem_rows():
    assert sha(DATA)==DATA_SHA
    records=json.loads(DATA.read_text())['all28_actual_SEM_records']
    rows=[dict(x=r['SEM_input'],radical_basis=r['W_basis']) for r in records]
    assert len(rows)==28 and [r['x'] for r in rows]==sorted({r['x'] for r in rows})
    assert all(0<r['x']<256 and len(r['radical_basis'])==4 and
               all(0<w<256 for w in r['radical_basis']) for r in rows)
    return rows


def build(raw=None):
    if raw is not None:assert len(raw)==18 and all(len(row)==24 and set(row)<={0,1} for row in raw)
    enc=Encoder(START,raw);guards=[];origins=[]
    for mode in range(3):
        for rec in sem_rows():
            bits=[list(range(24*t+8*mode+1,24*t+8*mode+9)) for t in range(18)]
            active=[circuits.evaluation(enc,row,rec['x']) for row in bits]
            high=enc.thresholds(active,6)[6]
            low=enc.thresholds([-z for z in active],14)[14]
            live=[]
            for row in bits:
                projections=[circuits.evaluation(enc,row,w) for w in rec['radical_basis']]
                zero=-projections[0]
                for value in projections[1:]:zero=enc.AND(zero,-value)
                live.append(-zero)
            live_high=enc.thresholds(live,13)[13]
            live_low=enc.thresholds([-z for z in live],7)[7]
            guard=[low,high,live_low,live_high]
            guards.append(guard)
            origins.append(dict(mode=mode,SEM=rec['x'],radical_basis=rec['radical_basis'],
                                point_low4=low,point_high6=high,live_low11=live_low,
                                live_high13=live_high,guard=guard))
    circuit=len(enc.clauses);enc.clauses.extend(guards)
    assert len(guards)==84
    assert all(1<=abs(z)<=432 or START<abs(z)<=enc.n for clause in enc.clauses for z in clause)
    return enc,dict(start_var=START,variables=enc.n,new_variables=enc.n-START,
                    circuit_clauses=circuit,guard_clauses=84,appended_clauses=len(enc.clauses),
                    new_mathematical_witness_variables=0,raw_inputs_and_fresh_variables_only=True),origins


def semantic(columns,rec):
    dot=lambda a,b:(a&b).bit_count()%2
    weight=sum(dot(c,rec['x']) for c in columns)
    live=sum(any(dot(c,w) for w in rec['radical_basis']) for c in columns)
    values=(weight<=4,6<=weight,live<=11,13<=live)
    return weight,live,values


def check_extension(raw):
    enc,counts,origins=build(raw)
    assert all(any(enc.value(z) for z in c) for c in enc.clauses[:counts['circuit_clauses']])
    false=[]
    for origin in origins:
        columns=[sum(raw[t][8*origin['mode']+b]<<b for b in range(8)) for t in range(18)]
        w,l,values=semantic(columns,dict(x=origin['SEM'],radical_basis=origin['radical_basis']))
        observed=tuple(enc.value(z) for z in origin['guard'])
        assert observed==values,(origin,w,l,observed,values)
        assert any(observed)==(w!=5 or l!=12)
        if not any(observed):false.append(dict(mode=origin['mode'],SEM=origin['SEM'],point=w,live=l))
    return dict(all_gate_clauses_satisfied=True,direct_guard_truths_checked=84,
                direct_threshold_values_checked=336,false_guards=false,
                all_suffix_clauses_satisfied=not false)


def synthetic_controls():
    rows=sem_rows();rec=next(r for r in rows if r['x']==64)
    dot=lambda a,b:(a&b).bit_count()%2
    u=next(c for c in range(1,256) if dot(c,rec['x']))
    v=next(c for c in range(1,256) if not dot(c,rec['x']) and any(dot(c,w) for w in rec['radical_basis']))
    out=[]
    for mode in range(3):
        for weight in [4,5,6]:
            for live in [11,12,13]:
                columns=[u]*weight+[v]*(live-weight)+[0]*(18-live)
                raw=[[(columns[t]>>b)&1 if m==mode else 0 for m in range(3) for b in range(8)] for t in range(18)]
                j=check_extension(raw);w,l,_=semantic(columns,rec);assert(w,l)==(weight,live)
                target=dict(mode=mode,SEM=64,point=5,live=12)
                assert(target in j['false_guards'])==(weight==5 and live==12)
                out.append(dict(selected_mode=mode,target_SEM=64,point=weight,live=live,
                                result=j,full_tensor_witness_claim=False))
    raw=[[0]*24 for _ in range(18)];j=check_extension(raw);assert j['all_suffix_clauses_satisfied']
    out.append(dict(example='all84guards positive zero-input intended extension',result=j,
                    full_tensor_witness_claim=False))
    return out


def actual_D19_control():
    terms=json.loads((REPO/'data/D19_F2.json').read_text())['terms'];assert len(terms)==19
    raw=[t['a']+t['b']+[sum(circuits.GRAM[k][j]*t['c'][j] for j in range(8))%2 for k in range(8)] for t in terms]
    source=REPO/'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
    assert sha(source)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
    spec=importlib.util.spec_from_file_location('sem_point5_D19_actual',source)
    actual=importlib.util.module_from_spec(spec);spec.loader.exec_module(actual)
    for i in range(8):
        for j in range(8):
            for k in range(8):assert sum(t[i]*t[8+j]*t[16+k] for t in raw)%2==actual.tr(1<<i,1<<j,1<<k)
    enc=Encoder(24*19,raw);records=[]
    for mode in range(3):
        columns=[sum(t[8*mode+b]<<b for b in range(8)) for t in raw]
        for rec in sem_rows():
            bits=[list(range(24*t+8*mode+1,24*t+8*mode+9)) for t in range(19)]
            active=[circuits.evaluation(enc,row,rec['x']) for row in bits]
            high=enc.thresholds(active,6)[6];low=enc.thresholds([-z for z in active],19-4)[19-4]
            live=[]
            for row in bits:
                p=[circuits.evaluation(enc,row,w) for w in rec['radical_basis']];zero=-p[0]
                for z in p[1:]:zero=enc.AND(zero,-z)
                live.append(-zero)
            high_live=enc.thresholds(live,13)[13];low_live=enc.thresholds([-z for z in live],19-11)[19-11]
            observed=tuple(enc.value(z) for z in [low,high,low_live,high_live])
            w,l,values=semantic(columns,rec);assert observed==values
            records.append(dict(mode=mode,SEM=rec['x'],point=w,live=l,guard=any(values)))
    assert all(any(enc.value(z) for z in c) for c in enc.clauses)
    return dict(slots=19,actual_trace_tensor_coefficients_checked=512,separate_19_slot_gate_allocation=True,
                production_18_slot_counter_literals_reused=False,all_gate_clauses_satisfied=True,
                direct_threshold_values_checked=336,false_guards=sum(not r['guard'] for r in records),
                rank18_theorem_applied_to_rank19=False,truth_table=records)


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--out',type=Path);parser.add_argument('--controls',action='store_true')
    args=parser.parse_args();enc,counts,origins=build()
    digest=hashlib.sha256((''.join(' '.join(map(str,c))+' 0\n' for c in enc.clauses)).encode()).hexdigest()
    result=dict(status='RAW_ONLY_SEM_POINT5_LIVE12_GUARD_PREPARATION',counts=counts,suffix_dimacs_body_sha256=digest,
                origins=origins,source_sha256=sha(__file__),production_changed=False,solver_calls=0,
                exact_global_rank_claim=None,intrinsic_SEM_rank13_claim=False,
                actual_whole_SEM12_completion_exclusion_claim=False)
    if args.controls:result.update(synthetic_controls=synthetic_controls(),D19_control=actual_D19_control())
    if args.out:args.out.parent.mkdir(parents=True,exist_ok=True);args.out.write_text(json.dumps(result,indent=2)+'\n')
    summary={k:v for k,v in result.items() if k not in ['origins','synthetic_controls','D19_control']}
    if 'D19_control' in result:summary['D19_control']={k:v for k,v in result['D19_control'].items() if k!='truth_table'}
    print(json.dumps(summary,indent=2))


if __name__=='__main__':main()
