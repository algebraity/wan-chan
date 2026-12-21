"""Independent ordered lower-ten packet reconstruction and positive-use audit."""
from pathlib import Path
from itertools import product
import hashlib
import importlib.util
import json
import random
import sys
import time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
SOURCE=ROOT/'code/sl3_F_2/flag_near5_lower10_capacity18.py'
PACKET=ROOT/'.work/sl3_F_2/flag_near5_lower10_packet18.json'
SPIN='86711ca96bc62a1e0e8e7a64ee6c1854dc867f2950f18627a9c209b08de53c4c'
PPIN='2fb8f64ae681c23e801d2d428edc087306ba0cab115551c917cb6580cea0520a'
HELPER=HERE.parent/'flag_six_common_lines_capacity18/independent_audit.py'
HPIN='b2a4c44b074dc782313f4b6c62e983cdb1d7b8ae9735fc58faabbcebb8324b7d'
GEOMETRY=HERE.parent/'rank4_segre_geometry_F2/verify.py'
GPIN='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,p):
    s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return (a&b).bit_count()%2

def rebuild(helper,start,flags):
    # The pinned independent class emits exact XORs and one-way prefix counters;
    # it does not import or call the emitter under review.
    e=helper.Independent(start);tables=[]
    for mode in range(3):
        rows=[]
        for x in flags:
            active=[e.evaluation(t,mode,x) for t in range(18)]
            high=e.threshold(active,10);low=e.threshold([-a for a in active],14)
            rows.append({'low4':low[14],'high6':high[6],'high10':high[10]})
        tables.append(rows)
    preliminary=len(e.clauses);guards=[]
    for i in range(21):
        for chosen in range(3):
            other=[m for m in range(3) if m!=chosen]
            guards.append([tables[m][i][k] for m in other for k in ('low4','high6')]+[tables[chosen][i]['high10']])
    e.clauses.extend(guards)
    return e,guards,preliminary,tables

def main():
    start=time.monotonic();assert sha(SOURCE)==SPIN and sha(PACKET)==PPIN
    assert sha(HELPER)==HPIN and sha(GEOMETRY)==GPIN
    helper=module('independent_circuit_base',HELPER);G=module('independent_actual_geometry',GEOMETRY)
    flags=[]
    for x in range(1,256):
        X=G.matrix(x)
        if all(a==0 for row in G.mul(X,X) for a in row):flags.append(x)
    assert len(flags)==21
    packet=json.loads(PACKET.read_text())
    assert packet['rank']==18 and packet['start_var']==1085998 and packet['status']=='PREPARED_NOT_ADMITTED'
    assert packet['actual_Lean_lower10_bridge_pending'] and packet['full_CNF_Lean_bridge_pending']
    for name,pin in packet['source_sha256'].items():assert sha(ROOT/name)==pin
    e,guards,preliminary,tables=rebuild(helper,packet['start_var'],flags)
    assert e.clauses==packet['clauses'] and e.n==packet['variables']==1106752
    assert e.n-e.start==20754 and len(e.clauses)==43515 and preliminary==43452 and len(guards)==63
    assert len(e.counters)==126 and not e.free
    assert all(1<=abs(l)<=432 or e.start<abs(l)<=e.n for c in e.clauses for l in c)
    counters={z for vs,cap,outs,steps in e.counters for i,j,z in steps}
    assert all(l>0 for c in guards for l in c)
    assert all(l in counters for c in guards for l in c)
    # No hidden auxiliary input and no reference to any intervening packet.
    fresh=[op[-1] for op in e.ops if op[0]!='COUNTER']+[z for vs,cap,outs,steps in e.counters for i,j,z in steps]
    assert len(fresh)==len(set(fresh))==20754 and set(fresh)==set(range(e.start+1,e.n+1))
    expected_neg={z:1 if j==1 else 2 for vs,cap,outs,steps in e.counters for i,j,z in steps}
    observed={z:0 for z in counters}
    for c in e.clauses:
        for l in c:
            if l<0 and -l in counters:observed[-l]+=1
    assert observed==expected_neg
    # Threshold outputs imply the corresponding true count. Their only negative
    # uses are their defining implications; exact intended outputs supply an
    # existential extension in the other direction.
    truth=0
    for previous_same,previous_lower,lit,z in product((False,True),repeat=4):
        cs=(not z or previous_same or lit,not z or previous_same or previous_lower)
        rhs=previous_same or(previous_lower and lit)
        assert all(cs)==(not z or rhs)
        if z==rhs:assert all(cs)
        truth+=1
    for a,b,z in product((False,True),repeat=3):
        cs=(a or b or not z,a or not b or z,not a or b or z,not a or not b or not z)
        assert all(cs)==(z==(a!=b));truth+=1
    scalar=0
    for weights in product(range(19),repeat=3):
        for chosen in range(3):
            other=[m for m in range(3) if m!=chosen]
            guard=any(weights[m]<=4 or weights[m]>=6 for m in other) or weights[chosen]>=10
            assert guard==(not(all(weights[m]==5 for m in other)) or weights[chosen]>=10)
            scalar+=1
    assert scalar==20577
    sys.path.insert(0,str(ROOT/'code/sl3_F_2'));E=module('reviewed_lower10_emitter',SOURCE)
    built,counts=E.build();assert built.n==e.n and built.clauses==e.clauses and counts==packet['counts']
    controls=[]
    for weights,positive in [((10,5,5),True),((5,10,5),True),((5,5,10),True),((6,7,8),True),((4,5,6),True),((9,5,5),False)]:
        raw=[[int(i==0 and t<weights[m]) for m in range(3) for i in range(8)] for t in range(18)]
        model=e.intended(raw,{})
        bad=[i for i,c in enumerate(e.clauses) if not any(model[abs(l)]==(l>0) for l in c)]
        assert (not bad)==positive and all(i>=preliminary for i in bad)
        assert len(bad)==(0 if positive else 8)
        # Compare the emitter's intended assignment as well as every clause.
        own,gs,pc,ts=rebuild(helper,432,flags);small=own.intended(raw,{})
        checked,cs=E.build(432,raw)
        assert checked.n==own.n and checked.clauses==own.clauses and checked.model==small
        controls.append({'point1_weights':list(weights),'all_raw_and_fresh_bits_assigned':True,
                         'clauses_checked':len(e.clauses),'failed_guards':len(bad),'expected_positive':positive})
    # A full-bit synthetic control exercises nontrivial evaluations at all FLAGs.
    rng=random.Random(16018);raw=[[rng.randrange(2) for _ in range(24)] for _ in range(18)]
    model=e.intended(raw,{})
    actual=[]
    for x in flags:
        ws=[sum(dot(sum(row[8*m+i]<<i for i in range(8)),x) for row in raw) for m in range(3)]
        actual.append(ws)
        assert all(not all(ws[m]==5 for m in range(3) if m!=chosen) or ws[chosen]>=10 for chosen in range(3))
    assert helper.all_clauses(e,model)
    report={'status':'INDEPENDENT_FLAG_LOWER10_POSITIVE_COUNTER_PACKET_PASS',
            'source_sha256':SPIN,'packet_sha256':PPIN,'audit_sha256':sha(Path(__file__)),
            'independent_counter_helper_sha256':HPIN,'actual_flag_inputs':flags,
            'new_variables':20754,'clauses_reconstructed':43515,'circuit_clauses':43452,'guards':63,
            'raw_variables':432,'free_witness_inputs':0,'counter_guard_uses_all_positive':True,
            'raw_plus_fresh_only':True,'local_truth_cases':truth,'complete_weight_triple_mode_cases':scalar,
            'synthetic_intended_controls':controls,'full_bit_control_all21point_weights':actual,
            'all_control_clause_checks':7*43515,'full_bit_control_pass':True,
            'negative_intended_control_only_not_UNSAT':True,'actual_tensor_witness_claim':False,
            'formal_actual_lower10_bridge_pending':True,'full_CNF_bridge_pending':True,
            'production_admitted':False,'solver_calls':0,'global_rank_claim':None,'seconds':time.monotonic()-start}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
if __name__=='__main__':main()
