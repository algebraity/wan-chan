"""Read-only omission domains, projected kernels and linear-map graph parity."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import importlib.util
import json
import time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
DATA_SHA='9172df6ac4fd38b0f7eacb74a1bdfebe63416a7bef264f96357c36991fdf0956'
SOURCE_SHA='846ea546e8cec6f69645e1bf67924ed62fdeda945e57bfa0413956a67b4907b9'
s=importlib.util.spec_from_file_location('IndependentFiniteArithmetic',HERE.parent/'code20_special_quad_hosts18/verify.py')
G=importlib.util.module_from_spec(s);s.loader.exec_module(G)


def main():
    start=time.monotonic();assert G.sha(HERE/'data.json')==DATA_SHA and G.sha(HERE/'verify.py')==SOURCE_SHA
    d=json.loads((HERE/'data.json').read_text());deps={}
    for rel,h in d['dependency_sha256'].items():
        p=ROOT/rel;assert G.sha(p)==h;deps[p.parent.name]=json.loads(p.read_text())
    shape=deps['code20_special_quad_sixspace18'];P=deps['code20_special_quad_completion18'];graph=deps['code20_special_quad_graph18']
    Q=shape['code_columns'];B=shape['hook_input_basis'];E=set(shape['exceptional_inputs'])
    Y=sorted(y for y in range(1,256) if sum(G.dot(q,y) for q in Q)==6 and y not in E)
    assert Y==d['regular_low_inputs'] and len(Y)==16 and G.rank(Y)==6
    assert G.span(Y)==G.span(B) and B==d['hook_input_basis']
    omission=d['all_one_regular_omission_domain_equalities'];assert len(omission)==16
    assert {r['omitted_input'] for r in omission}==set(Y)
    for rec in omission:
        u=rec['omitted_input'];w=rec['retained_rank6_input_for_nonzero_lambda'];assert w in set(Y)-{u}
        assert len(rec['slot_span_records'])==18
        for t,sr in enumerate(rec['slot_span_records']):
            active=[y for y in Y if y!=u and G.dot(Q[t],y)]
            assert sr['slot']==t and active==sr['retained_active_inputs']
            assert G.span(sr['support_span_basis'])==G.span(active)
            domain={b for b in range(256) if all(not G.dot(b,y) for y in active)}
            assert domain==set(shape['slot_domains'][t]['domain_elements'])
    R={int(t):r for t,r in P['regular_opposite_restricted_generators'].items()}
    kernels=d['projected_active_rank5_kernels'];assert len(kernels)==16 and {r['input'] for r in kernels}==set(Y)
    for rec in kernels:
        y=rec['input'];I=[t for t,q in enumerate(Q) if G.dot(q,y)]
        assert len(I)==6 and set(I)<=set(R) and I==rec['active_slots']
        cols=[R[t] for t in I];assert cols==rec['projected_columns']
        assert G.rank(cols)==rec['projected_rank']==5 and G.xor(cols)==0 and rec['unique_relation_mask']==63
        for J in combinations(cols,5):assert G.rank(J)==5
        # Complete64 coefficient combinations independently check the sole
        # nonzero dependence, avoiding a computed-nullspace premise.
        assert [m for m in range(64) if not G.xor(cols[i] for i in range(6) if m>>i&1)]==[0,63]
    lookup={G.xor(B[i] for i in range(6) if m>>i&1):m for m in range(64)}
    coords={lookup[y] for y in Y}
    assert coords=={r['hook_coordinates'] for r in graph['canonical_retained_graph']}
    q0=lambda v:(v&1)*(v>>1&1)^((v>>2&1)*(v>>3&1))
    expected={1|(v<<1)|(q0(v)<<5) for v in range(16)};assert coords==expected
    table=d['all_linear_U_to_L_zero_patterns'];assert len(table)==4096
    assert {(r['first_component_row'],r['second_component_row']) for r in table}==set(product(range(64),repeat=2))
    hist=Counter()
    for rec in table:
        a,b=rec['first_component_row'],rec['second_component_row']
        zero=[y for y in Y if not G.dot(a,lookup[y]) and not G.dot(b,lookup[y])]
        assert zero==rec['zero_inputs'] and len(zero)%2==0
        # Cancel a common quadratic coefficient by an invertible output
        # row operation; remaining polynomial degrees are at most2 and1.
        aa,bb=a,b
        if aa>>5&1 and bb>>5&1:bb^=aa
        assert not (aa>>5&1 and bb>>5&1)
        assert all((not G.dot(a,m) and not G.dot(b,m))==(not G.dot(aa,m) and not G.dot(bb,m)) for m in expected)
        hist[len(zero)]+=1
    assert dict(hist)=={int(k):v for k,v in d['zero_count_histogram'].items()}
    assert dict(sorted(hist.items()))=={0:189,2:720,4:2280,6:768,8:90,10:48,16:1}
    report={'status':'PASS','source_data_sha256':DATA_SHA,'frozen_generator_sha256':SOURCE_SHA,
            'independent_verifier_sha256':G.sha(Path(__file__)),'omission_domain_equalities':288,
            'replacement_retained_rank6_inputs':16,'projected_rank5_kernels':16,
            'five_column_independence_checks':96,'all_six_column_relation_masks_checked':1024,
            'canonical_quadratic_graph_points':16,'linear_maps_and_quadratic_cancellation_checks':4096,
            'zero_count_histogram':dict(sorted(hist.items())),'generic_rank_type_equivalence_reviewed':True,
            'old21_physical_host_filter_assumed':False,'extra_rank4_type_may_be_flag_or_semisimple':True,
            'all_five_exception_sets_excluded':False,'classification_extended_to_F2bar':False,
            'formal_pending':True,'global_rank18_excluded':False,'solver_calls':0,
            'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
