"""Independent clause-only cached-stage17 FLAG pair packet review."""
from pathlib import Path
from itertools import combinations, product
import importlib.util
import hashlib
import json
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
P=HERE.parent
SOURCE=ROOT/'code/sl3_F_2/flag_commuting_no5_capacity18.py'
PACKET=ROOT/'.work/sl3_F_2/flag_commuting_no5_packet18.json'
SPIN='6f0ea4c3bbe7a5363f9e4c4c418e818cc7f1e8b9dcb9c4b86511f23b4566dcde'
PPIN='2e2058756a27fd482a120ce7c0b5fc69e22c17639594af3d211ef2e9b86dbe3d'
PREFIX=P/'flag_near5_live16_capacity18/independent_audit.py'
PREFIX_PIN='f21cc42bf300a23673046ea60ae2b8bc2f279dba8901af776969453e69258ffb'
PREFIX_PACKET=ROOT/'.work/sl3_F_2/flag_near5_live16_packet18.json'
PREFIX_PACKET_PIN='bd730420adf7b1ed232aebfebd669ba2b5e9828cb13aa6a381955d9b55a3cb6a'
THEOREM=P/'flag_commuting_any_near5_pair18/data.json'
THEOREM_PIN='c2dc05f8471262def6e3e195e4729bf5ccaf33d6c0f017191aef1bb675b5630d'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,p):
    s=importlib.util.spec_from_file_location(name,p)
    m=importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m

def main():
    start=time.monotonic()
    assert sha(SOURCE)==SPIN and sha(PACKET)==PPIN
    assert sha(THEOREM)==THEOREM_PIN
    assert sha(PREFIX)==PREFIX_PIN and sha(PREFIX_PACKET)==PREFIX_PACKET_PIN
    Q=module('reviewed_independent_stage17',PREFIX)
    assert sha(Q.HP)==Q.HPIN and sha(Q.GP)==Q.GPIN and sha(Q.DATA)==Q.DPIN
    H=module('independent_stage17_circuits',Q.HP)
    G=module('independent_actual_trace',Q.GP)
    flags=json.loads(Q.DATA.read_text())['flag_directions']
    actual=[x for x in range(1,256)if not any(G.mul(G.mat(x),G.mat(x)))]
    assert [r['x']for r in flags]==actual and len(actual)==21
    for r in flags:
        assert G.span(r['radical_basis'])==G.radical(r['x']) and G.rank(r['radical_basis'])==4
    pairs=[(x,y)for x,y in combinations(actual,2)
           if G.mul(G.mat(x),G.mat(y))==G.mul(G.mat(y),G.mat(x))]
    assert len(pairs)==42
    assert all(y in G.radical(x) and x in G.radical(y) for x,y in pairs)
    e,guards,records,preliminary=Q.rebuild(H,1106752,flags)
    old=json.loads(PREFIX_PACKET.read_text())
    assert e.n==1143112 and e.clauses==old['clauses'] and len(e.clauses)==85527
    assert preliminary==85464 and len(records)==63 and not e.free
    table={(r['mode'],r['flag']):r['guard'][:2]for r in records}
    tail=[table[m,x]+table[n,y]for x,y in pairs for m,n in product(range(3),repeat=2)]
    assert len(tail)==378 and len({tuple(c)for c in tail})==378
    assert all(len(c)==4 and len(set(c))==4 and all(1106752<l<=1143112 for l in c)for c in tail)
    counter_outputs={v for inputs,cap,outs,steps in e.counters for v in outs.values()}
    assert all(l in counter_outputs for c in tail for l in c)
    packet=json.loads(PACKET.read_text())
    assert packet['rank']==18 and packet['start_var']==packet['variables']==1143112
    assert packet['clauses']==tail and packet['commuting_pairs']==[list(p)for p in pairs]
    assert packet['counts']==dict(new_variables=0,appended_clauses=378,
                                 commuting_unordered_FLAG_pairs=42,mode_pairs_per_location_pair=9,
                                 all_positive_counter_literals=True)
    assert packet['status']=='PREPARED_NOT_ADMITTED' and packet['full_CNF_Lean_bridge_pending']
    for name,pin in packet['source_sha256'].items():assert sha(ROOT/name)==pin
    # Guard polarity is checked for the entire possible pair-weight domain.
    for a,b in product(range(19),repeat=2):
        guard=(18-a>=14)or(a>=6)or(18-b>=14)or(b>=6)
        assert guard==((a!=5)or(b!=5))
    sys.path.insert(0,str(ROOT/'code/sl3_F_2'))
    E=module('reviewed_clause_only_emitter',SOURCE)
    got,gpairs,enc=E.build()
    assert got==tail and gpairs==pairs and enc.n==e.n and enc.clauses==e.clauses
    examples=[('single trigger',[105,243,9,239,95,150,70,184,212,252,210,64,98,36,238,242,0,0],True),
              ('commuting double trigger',[189,85,185,49,101,254,82,158,118,30,52,184,136,208,124,124,148,116],False)]
    controls=[]
    for mode in range(3):
        for label,cols,expect in examples:
            raw=[[int(m==mode and(cols[t]>>bit)&1)for m in range(3)for bit in range(8)]for t in range(18)]
            assignment=e.intended(raw,{})
            badold=[i for i,c in enumerate(e.clauses)if not any(assignment[abs(v)]==(v>0)for v in c)]
            badtail=[i for i,c in enumerate(tail)if not any(assignment[v]for v in c)]
            assert not badold and len(badtail)==(0 if expect else 1)
            weights={x:sum(G.dot(v,x)for v in cols)for x in actual}
            trigger_pairs=[(x,y)for x,y in pairs if weights[x]==weights[y]==5]
            assert bool(trigger_pairs)==(not expect)
            if not expect:
                assert trigger_pairs==[(1,2)] and badtail==[4*mode]
            emitted,epairs,control=E.build(raw)
            assert emitted==tail and epairs==pairs and control.model==assignment
            controls.append({'selected_mode':mode,'example':label,'positive_expected':expect,
                             'stage17_clauses_checked':85527,'new_pair_guards_checked':378,
                             'failed_pair_guards':badtail,'actual_tensor_witness_claim':False})
    out={'status':'INDEPENDENT_COMMUTING_FLAG_NO5_POSITIVE_CACHED_COUNTER_PACKET_PASS',
         'source_sha256':SPIN,'packet_sha256':PPIN,'audit_source_sha256':sha(HERE/'independent_audit.py'),
         'stage17_independent_audit_sha256':PREFIX_PIN,'stage17_packet_sha256':PREFIX_PACKET_PIN,
         'mathematical_dependency_data_sha256':sha(THEOREM),'actual_FLAG_inputs':21,
         'complete_commuting_actual_pairs':42,'mode_pair_instances':378,'new_variables':0,
         'new_clauses':378,'positive_cached_counter_literals':True,'exact_stage17_allocation_bound':1143112,
         'weight_guard_truth_cases':361,'controls':controls,'intended_control_clause_checks':6*(85527+378),
         'all_full_factor_bits_remain_free':True,'actual_tensor_witness_claim':False,
         'negative_intended_controls_not_CNF_UNSAT_claim':True,'solver_calls':0,
         'production_admitted':False,'full_CNF_Lean_bridge_pending':True,
         'global_rank_claim':None,'seconds':time.monotonic()-start}
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))

if __name__=='__main__':main()
