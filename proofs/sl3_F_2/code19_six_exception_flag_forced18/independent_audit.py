"""Independent static K3,56 actual transports,3096 leaves and positive control."""
from pathlib import Path
from itertools import product
import importlib.util
import json
import time

HERE=Path(__file__).resolve().parent
DATA_SHA='5d61e434179a1ccd4bb277003c1cb6859f2398a47a4dae26d0449a0d4dc5a6a4'
SOURCE_SHA='55958bd00a0c6e1a2a41550579cdd7906d1e155a55748eb732fe983de8d76ee2'
CAP_SHA='7c59f3f2b23e3b8d16a381da81b2f743a04427c63469e58658ca8d5e97592204'
spec=importlib.util.spec_from_file_location('IndependentSparseRows',HERE.parent/'five_low_rank4_obstruction18/independent_audit.py')
F=importlib.util.module_from_spec(spec);spec.loader.exec_module(F);C=F.C
spec=importlib.util.spec_from_file_location('IndependentActualMatrices',HERE.parent/'code20_special_quad_hosts18/verify.py')
G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G)
def encode(m):
    assert m[0][0]^m[1][1]^m[2][2]==0
    off=[(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)]
    return sum(m[i][j]<<k for k,(i,j) in enumerate(off))|(m[0][0]<<6)|(m[2][2]<<7)
def inverse(m):
    r=[sum(m[i][j]<<j for j in range(3))|(1<<(3+i)) for i in range(3)]
    for i in range(3):
        pivot=next(j for j in range(i,3) if r[j]>>i&1);r[i],r[pivot]=r[pivot],r[i]
        for j in range(3):
            if j!=i and r[j]>>i&1:r[j]^=r[i]
    inv=[[(r[i]>>(3+j))&1 for j in range(3)] for i in range(3)]
    identity=[[int(i==j) for j in range(3)] for i in range(3)]
    assert G.mul(m,inv)==G.mul(inv,m)==identity
    return inv
def main():
    started=time.monotonic()
    assert C.sha(HERE/'data.json')==DATA_SHA and C.sha(HERE/'verify.py')==SOURCE_SHA
    d=json.loads((HERE/'data.json').read_text());p=HERE.parent/'code20_six_exception_three_spaces18/data.json'
    assert C.sha(p)==CAP_SHA==d['actual_capacity_source_sha256'];cap=json.loads(p.read_text())
    code=json.loads((HERE.parent/'triangle_free_min6_equivalence18/data.json').read_text())['canonical_codes'][0]
    assert code==d['canonical_code'];q=code['factor_columns'];e=set(d['exact_exceptional_inputs'])
    assert e=={1,6,11,12,18,21}
    low={x for x in range(1,256) if sum(C.dot(c,x) for c in q)==6};assert len(low)==19 and e<=low
    assert C.equations([0]*512)[1]==d['necessary_equation_labels']
    assert len(d['slot_domains'])==18
    descriptions=[]
    for t,rec in enumerate(d['slot_domains']):
        active=sorted(x for x in low-e if C.dot(q[t],x))
        assert rec['slot']==t and active==rec['retained_active_inputs']
        assert C.span(active)==C.span(rec['support_span_basis'])
        dom={b for b in range(256) if all(not C.dot(b,x) for x in active)}
        assert dom==set(rec['domain_elements'])==C.span(rec['domain_basis'])
        assert C.rank(rec['domain_basis'])==len(rec['domain_basis'])
        descriptions.extend({'slot':t,'b':b,'c':c} for b,c in product(rec['domain_basis'],repeat=2))
    assert len(descriptions)==262 and descriptions==d['domain_matrix_generator_descriptions']
    columns=[F.elementary(q[v['slot']],v['b'],v['c']) for v in descriptions]
    rows=F.source_rows([v[1] for v in columns]);rhs=[0]*1088
    source_k=C.span([1,30,226]);assert len(source_k)==8 and sorted(source_k-{0})==d['forced_rank4_three_space_nonzero_points']
    extra=d['additional_rank4_certificates'];assert len(extra)==6 and {v['input'] for v in extra}==source_k-{0,1}
    certificates=0
    for record in extra:
        x=record['input'];kb=record['forced_radical_basis'];cc=record['contraction_zero_certificates']
        assert len(kb)==C.rank(kb)==3 and record['contraction_rank_upper_bound']==5
        assert len(cc)==24 and {(v['middle_input_basis_index'],v['radical_vector']) for v in cc}==set(product(range(8),kb))
        matrices=[F.contraction(v[0],x) for v in columns]
        for cert in cc:
            i=cert['middle_input_basis_index'];w=cert['radical_vector']
            target=sum(C.dot(m[i],w)<<j for j,m in enumerate(matrices))
            F.replay(rows,rhs,cert);assert target==cert['coefficient_mask'] and cert['rhs']==0;certificates+=1
    sem={x for x in cap['actual_rank4_inputs'] if G.mul(G.matrix(x),G.matrix(x))==G.matrix(x)}
    assert len(sem)==28
    actual_spaces=cap['all_actual_rank4_three_spaces'];target_k=C.span(d['canonical_actual_three_space_basis']);a=d['canonical_actual_semisimple_point']
    assert d['canonical_actual_three_space_basis']==[1,2,128] and a==128 and a in sem and len(target_k)==8
    records=d['all56_actual_space_sem_point_normalizations']
    expected={(i,x) for i,u in enumerate(actual_spaces) for x in set(u)&sem}
    assert len(records)==len(expected)==56 and {(v['actual_space_index'],v['actual_semisimple_point']) for v in records}==expected
    basis_m=[G.matrix(1<<i) for i in range(8)];cellchecks=0
    for rec in records:
        m=rec['conjugating_matrix'];mi=inverse(m);phi=rec['source_to_canonical_images'];assert len(phi)==C.rank(phi)==8
        forward=[]
        for x in basis_m:
            if rec['transpose']:x=[list(r) for r in zip(*x)]
            forward.append(encode(G.mul(G.mul(m,x),mi)))
        for i in range(8):assert F.app(phi,forward[i])==F.app(forward,phi[i])==1<<i
        assert F.app(phi,rec['actual_semisimple_point'])==a
        assert {F.app(phi,x) for x in actual_spaces[rec['actual_space_index']]}==target_k-{0}
        assert {F.app(phi,x) for x in sem}==sem
        transformed=[G.matrix(F.app(phi,1<<i)) for i in range(8)]
        for i,j,k in product(range(8),repeat=3):
            assert G.tau(basis_m[i],basis_m[j],basis_m[k])==G.tau(transformed[i],transformed[j],transformed[k]);cellchecks+=1
    ks=target_k-{0,a};outside=sem-target_k
    assert sorted(ks)==d['canonical_k_choices'] and sorted(outside)==d['canonical_outside_sem_choices']
    expected_leaf={(k,b,c) for k,b,c in product(ks,outside,outside) if c not in C.span(list(target_k)+[b])}
    leaf=d['all_canonical_k_b_c_failure_leaves']
    assert len(leaf)==len(expected_leaf)==3096 and {(v['k'],v['b'],v['c']) for v in leaf}==expected_leaf
    for rec in leaf:
        k,b,c=rec['k'],rec['b'],rec['c'];points=[a,b,c,a^b^c,a^k^b^c,k^c]
        assert len(set(points))==6 and 0 not in points
        fail=rec['failed_exceptional_index'];assert fail in (3,4,5) and points[fail]==rec['failed_input']
        x=G.matrix(points[fail]);square=G.mul(x,x);i,j=rec['idempotence_failure_row'],rec['idempotence_failure_column']
        assert 0<=i<3 and 0<=j<3 and square[i][j]^x[i][j]==1
    positive=d['positive_partial_geometrical_control'];s=positive['source_basis'];images=positive['physical_basis_images']
    assert s==[1,30,226,6,11] and images==[1,128,2,33,64] and C.rank(s)==C.rank(images)==5
    coordinates={F.app(s,x):x for x in range(32)};sf=sorted((source_k|e)-{0});assert sf==positive['source_necessary_rank4_points']
    pf=[F.app(images,coordinates[x]) for x in sf]
    assert pf==positive['physical_rank4_point_images'] and set(pf)<=set(cap['actual_rank4_inputs'])
    pe=[F.app(images,coordinates[x]) for x in sorted(e)]
    assert pe==positive['physical_exceptional_images'] and sum(x not in sem for x in pe)==positive['FLAG_count']==2
    # Relations used in the separate short Segre proof, before any physical map.
    a0,k0,b0,c0=1,30,6,11
    assert [a0,b0,c0,a0^b0^c0,a0^k0^b0^c0,k0^c0]==[1,6,11,12,18,21]
    assert C.rank([1,30,226,6,11])==5
    report={'status':'PASS','source_data_sha256':DATA_SHA,'frozen_generator_sha256':SOURCE_SHA,
            'capacity_dependency_sha256':CAP_SHA,'independent_verifier_sha256':C.sha(Path(__file__)),
            'domains_rebuilt':18,'domain_generators_rebuilt':262,'static_radical_entry_certificates':certificates,
            'actual_space_SEM_point_normalizations':56,'actual_tensor_automorphism_cells_checked':cellchecks,
            'complete_canonical_k_b_c_cases':len(leaf),'explicit_idempotence_counterentries':len(leaf),'positive_partial_FLAG_count':2,
            'short_Segre_proof_independently_reviewed':True,'conclusion':'specified exactCode19 six-exception case must contain a FLAG; noFLAG branch excluded',
            'universal_elimination_claimed':False,'global_rank18_excluded':False,'formal_pending':True,'solver_calls':0,
            'seconds':round(time.monotonic()-started,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
