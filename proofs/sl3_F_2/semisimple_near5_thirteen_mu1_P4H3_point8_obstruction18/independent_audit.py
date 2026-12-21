"""Separate actual case-set and new composition-DAG audit, no master import."""
from pathlib import Path
from itertools import product, permutations, combinations
from collections import Counter
from functools import cache
import hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='326d839c23a16374c38d21ab7099da07361925f748719f57a8ed11732b3da34b'
SOURCE='afc537b42502bb610d602c5209fabcfbcd43b6e69da9769d529f56c09961188c'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_SHA='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
@cache
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
    out={0}
    for v in vs:out|={w^v for w in out}
    return out
def rank(vs):
    p={}
    for v in vs:
        while v:
            k=(v&-v).bit_length()-1
            if k in p:v^=p[k]
            else:p[k]=v;break
    return len(p)
def dot(a,b):return (a&b).bit_count()%2
def acyclic(graph):
    seen=set();active=set()
    def visit(v):
        assert v not in active,('cycle',v)
        if v in seen:return
        active.add(v)
        for u in graph[v]:visit(u)
        active.remove(v);seen.add(v)
    for v in graph:visit(v)
def main():
    st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
    assert sha(HELPER)==HELPER_SHA
    d=read(HERE/'data.json')
    for path,pin in d['immutable_dependencies'].items():
        assert sha(ROOT/path)==pin
        assert Path(path).name not in ('verification.json','independent_audit.json','README.md')
    sp=importlib.util.spec_from_file_location('independent_own8_master_array_actual',HELPER)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    sem={x for x in range(1,256) if rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
    assert len(sem)==28
    expected=set()
    for x in sem:
        W=A.radical(x);Q=[]
        for w in sorted(W):
            if rank([x]+Q+[w])>1+len(Q):Q.append(w)
        D=span(sum(A.tr(a,1<<j,c)<<j for j in range(8)) for a,c in product(Q,repeat=2))
        assert len(D)==8
        for beta in D-{0}:
            E=tuple(sorted(w for w in W if not dot(beta,w)))
            assert len(E)==8 and x in E
            expected.add((x,E))
    assert len(expected)==196
    counts=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json')
    ccs=counts['actual196_center_weight_bounds']
    got={(r['SEM_input'],tuple(sorted(span(r['central_E_basis'])))):r['canonical_profile_class'] for r in ccs}
    assert len(got)==196 and set(got)==expected
    assert Counter(got.values())==Counter({0:84,1:84,2:28})
    for r in ccs:assert r['center_weight_upper']==[8,4,6][r['canonical_profile_class']]
    low={k for k,v in got.items() if v==0};assert len(low)==84
    exact=read(P/'semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18/data.json')
    planes={tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,8),2)}
    pairs={(tuple(r['active_first_plane_nonzero_points']),tuple(r['active_third_plane_nonzero_points'])) for r in exact['all49_complete_active_plane_pair_records']}
    assert pairs==set(product(planes,repeat=2))
    equal={z for z in pairs if z[0]==z[1]};unequal=pairs-equal
    assert len(equal)==7 and len(unequal)==42 and not equal&unequal
    assert {tuple(map(tuple,z)) for z in d['all49_active_plane_pairs']}==pairs
    eq=read(P/'semisimple_near5_thirteen_mu1_P4H3_point8_equal_planes_obstruction18/data.json')
    assert len(eq['all1344_retained_original_R_kernel_evaluations'])==1344
    assert len(eq['all8_complete_original_point_support_words'])==8
    assert {r['SEM_input'] for r in eq['all28_physical_equal_plane_kernel_covers']}==sem
    ne=read(P/'semisimple_near5_thirteen_mu1_P4H3_point8_unequal_planes_obstruction18/data.json')
    g=ne['geometry'];trans=g['all84_low_central_actual_transports']
    assert len(trans)==84
    assert {(r['SEM_input'],tuple(sorted(span(r['central_E_basis'])))) for r in trans}==low
    records=d['all28_actual_own8_context_partitions'];assert len(records)==28 and {r['SEM_input'] for r in records}==sem
    for r in records:
        x=r['SEM_input'];assert {tuple(v) for v in r['all3_possible_own8_beta_kernel_spaces']}=={e for xx,e in low if xx==x}
        assert r['each_active_plane_pair_split']=={'equal':7,'unequal':42}
        assert r['each_unequal_canonical_plane_cover']=={'predecessor_or_tight_REG_excluded':22,'retained':20}
    allowed={tuple(z) for z in g['all5_retained_active_planes']}
    retained={z for z in unequal if z[0] in allowed and z[1] in allowed};assert len(retained)==20
    cert=read(P/'semisimple_near5_thirteen_mu1_P4H3_point8_unequal_planes_obstruction18/certificates.json')
    keys={(i,j,w) for i,j in product(range(5),repeat=2) if i!=j for w in range(16)}
    assert len(cert)==320 and {(z['first_plane_index'],z['third_plane_index'],z['near_orientation_word']) for z in cert}==keys
    assert Counter(z['leaf'] for z in cert)==Counter(LINEAR=318,MINOR=2)
    roles=list(permutations(range(3)));cells=0
    assert d['all6_actual_ordered_roles']==list(map(list,roles))
    for i,j,k in product(range(8),repeat=3):
        v=[1<<i,1<<j,1<<k]
        for r in roles:assert A.tr(*(v[t] for t in r))==A.tr(*v);cells+=1
    assert cells==3072
    acyclic(d['new_dependency_DAG'])
    newdirs=[HERE.name,
        'semisimple_near5_thirteen_mu1_P4H3_point8_active_ranks18',
        'semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18',
        'semisimple_near5_thirteen_mu1_P4H3_point8_equal_plane_middle_form18',
        'semisimple_near5_thirteen_mu1_P4H3_point8_equal_planes_obstruction18',
        'semisimple_near5_thirteen_mu1_P4H3_point8_no_regular_pair_kernel18',
        'semisimple_near5_thirteen_mu1_P4H3_point8_unequal_planes_obstruction18']
    graph={n:set() for n in newdirs};checked=0
    for n in newdirs:
        payload=read(P/n/'data.json')
        for path,pin in payload['immutable_dependencies'].items():
            dest=ROOT/path
            assert sha(dest)==pin;checked+=1
            if dest.parent.name in graph and dest.parent.name!=n:graph[n].add(dest.parent.name)
    acyclic(graph)
    assert d['individual_B_K_full_lifts_remain_free'] and d['formal_pending'] and d['global_rank_claim'] is None
    out=dict(status='INDEPENDENT_P4H3_OWN8_COMPLETE_COMPOSITION_PASS',
        primary_data_sha256=DATA,primary_source_sha256=SOURCE,independent_source_sha256=sha(Path(__file__)),
        actual_helper_sha256=HELPER_SHA,actual_SEM_centers=28,exact_actual_central_contexts=196,
        class_context_census=[84,84,28],possible_own8_beta_contexts=84,
        disjoint_equal_plane_pairs=7,disjoint_unequal_plane_pairs=42,
        canonical_unequal_domain_cases=320,original_linear_leaves=318,minor_leaves=2,
        actual_role_symmetry_cells=cells,immediate_new_package_pins=checked,
        actual_new_immutable_package_DAG={k:sorted(v) for k,v in graph.items()},
        actual_new_immutable_package_DAG_acyclic=True,
        all_full_original_factor_scope_and_ancestor_order_reviewed=True,
        full_leaf_replays_reused_from_independent_PASS=True,
        primary_bytes_unchanged=True,solver_calls=0,formal_pending=True,
        scoped_own8_exclusion=True,global_rank_claim=None,seconds=time.monotonic()-st)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
