"""Read-only product certificates, complete alternating cover and minor replay."""
from pathlib import Path
from itertools import product,permutations,combinations
from collections import Counter
import importlib.util
import json
import time

HERE=Path(__file__).resolve().parent
DATA_SHA='d24f04c05bb1c51934d31c4b5488430b429c0dc58129c11f7b7fcb8081a2e0c6'
SOURCE_SHA='bfc29d55b6cdf3543edc7d00e63d756d8cce53e24a9ecc3ce61ccbdba73a5bfe'
s=importlib.util.spec_from_file_location('IndependentActualMatrices',HERE.parent/'code20_special_quad_hosts18/verify.py')
G=importlib.util.module_from_spec(s);s.loader.exec_module(G)


def rows(m):return [m>>(6*i)&63 for i in range(6)]
def pack(rr):return sum(v<<(6*i) for i,v in enumerate(rr))
def outer(u,v):return pack([v if u>>i&1 else 0 for i in range(6)])


def determinant(matrix,row_indices,column_indices):
    n=len(row_indices);value=0
    assert len(set(row_indices))==len(set(column_indices))==n
    for pp in permutations(range(n)):
        term=1
        for i,j in enumerate(pp):term&=matrix[row_indices[i]]>>column_indices[j]&1
        value^=term
    return value


def main():
    start=time.monotonic();assert G.sha(HERE/'data.json')==DATA_SHA and G.sha(HERE/'verify.py')==SOURCE_SHA
    d=json.loads((HERE/'data.json').read_text())
    paths={'sixspace_shape_sha256':'code20_special_quad_sixspace18/data.json',
           'physical_host_cover_sha256':'code20_special_quad_hosts18/data.json',
           'actual_host_symmetry_sha256':'code20_special_quad_host_symmetry18/data.json'}
    dep={}
    for key,rel in paths.items():
        p=HERE.parent/rel;assert G.sha(p)==d[key];dep[key]=json.loads(p.read_text())
    shape=dep['sixspace_shape_sha256'];sym=dep['actual_host_symmetry_sha256']
    B=d['canonical_hook_basis'];Q=shape['code_columns'];E=shape['exceptional_inputs']
    assert B==shape['hook_input_basis']==[4,2,40,30,100,254]
    reg=d['regular_slot_order'];assert reg==[t for t in range(18) if t not in (2,5)]
    restricted={};columns=[];L=G.span([120,1])
    for t in reg:
        D=set(shape['slot_domains'][t]['domain_elements'])
        r=d['regular_opposite_quotient_generators'][str(t)];assert r in D-L
        v=sum(G.dot(r,b)<<i for i,b in enumerate(B));assert v==d['regular_opposite_restricted_generators'][str(t)]!=0
        assert {sum(G.dot(r0,b)<<i for i,b in enumerate(B)) for r0 in D}=={0,v}
        restricted[t]=v;a=sum(G.dot(Q[t],b)<<i for i,b in enumerate(B))
        column=[(a>>i&1)*(v>>j&1)*(v>>k&1) for i,j,k in product(range(6),repeat=3)]
        columns.append(sum(bit<<i for i,bit in enumerate(column)))
    assert all(not G.dot(Q[t],b) for t in (2,5) for b in B)
    assert columns==d['restricted_product_tensor_columns']
    H=[0]*216
    for tri in [(0,1,2),(0,3,4)]:
        for i,j,k in permutations(tri):H[36*i+6*j+k]=1
    source_rows=[sum((c>>i&1)<<j for j,c in enumerate(columns)) for i in range(216)]
    assert source_rows==d['restricted_product_source_rows'] and H==d['restricted_product_source_rhs']
    certs=d['product_coefficient_certificates'];assert len(certs)==16
    for j,cert in enumerate(certs):
        ids=cert['source_row_indices'];assert len(ids)==len(set(ids)) and all(0<=i<216 for i in ids)
        assert cert['regular_slot']==reg[j] and G.xor(source_rows[i] for i in ids)==cert['coefficient_mask']==1<<j
        assert G.xor(H[i] for i in ids)==cert['rhs']==1
    assert G.xor(columns)==sum(bit<<i for i,bit in enumerate(H))
    source_blocks=[]
    for e,rec in zip(E,d['canonical_regular_blocks']):
        slots=[t for t in reg if G.dot(Q[t],e)];assert len(slots)==4 and slots==rec['regular_slots']
        matrix=G.xor(outer(restricted[t],restricted[t]) for t in slots);rr=rows(matrix)
        assert rec['input']==e and matrix==rec['matrix'] and rr==rec['rows']
        rb=rec['row_basis'];assert len(rb)==G.rank(rb)==G.rank(rr)==2 and set(rr)<=G.span(rb)
        assert all(not(rr[i]>>i&1) and all((rr[i]>>j&1)==(rr[j]>>i&1) for j in range(6)) for i in range(6))
        source_blocks.append(rr)
    assert len(d['canonical_regular_blocks'])==4
    combined=d['source_combined_row_basis'];assert len(combined)==G.rank(combined)==3
    assert set(r for rr in source_blocks for r in rr)<=G.span(combined)
    TB=d['canonical_actual_host_basis'];TE=d['canonical_actual_exceptional_points']
    assert TB==sym['canonical_U_basis']==[1,2,32,64,24,128] and TE==sym['canonical_E']==[72,74,200,203]
    actual=[]
    for e in TE:
        rr=[sum(G.tau(G.matrix(e),G.matrix(b),G.matrix(c))<<j for j,c in enumerate(TB)) for b in TB]
        actual.append(pack(rr));assert G.rank(rr)==4
    assert actual==d['canonical_actual_restricted_matrices']
    records=d['rank_at_most_two_N'];N=[r['matrix'] for r in records]
    assert len(N)==len(set(N))==652 and N==sorted(N)
    pairmap=d['all4096_outer_pair_matrix_indices'];assert len(pairmap)==64 and all(len(r)==64 for r in pairmap)
    for u,v in product(range(64),repeat=2):
        k=pairmap[u][v];assert 0<=k<652 and N[k]==outer(u,v)^outer(v,u)
    assert {N[k] for r in pairmap for k in r}==set(N)
    # Independent alternative completeness check over all alternating matrices,
    # rather than repeating the analytic pair-generation/rank loop.
    upper=list(combinations(range(6),2));complete=set()
    for mask in range(1<<15):
        rr=[0]*6
        for bit,(i,j) in enumerate(upper):
            if mask>>bit&1:rr[i]|=1<<j;rr[j]|=1<<i
        if G.rank(rr)<=2:complete.add(pack(rr))
    assert complete==set(N)
    stats=Counter();minor_checks=0
    for rec,n in zip(records,N):
        rr=rows(n);assert rr==rec['rows']
        u,v=rec['outer_pair'];assert n==outer(u,v)^outer(v,u)
        completed=[rows(m^n) for m in actual]
        witness=rec['minor'];ri=witness['row_indices'];ci=witness['column_indices']
        assert all(0<=j<6 for j in ci)
        if rec['status']=='BLOCK_RANK_EXCEEDS_TWO':
            block=rec['completed_block'];assert 0<=block<4 and len(ri)==len(ci)==3 and all(0<=i<6 for i in ri)
            M=completed[block]
        else:
            assert rec['status']=='COMBINED_ROW_DIMENSION_FOUR' and len(ri)==len(ci)==4 and all(0<=i<24 for i in ri)
            M=[r for rr0 in completed for r in rr0]
        assert determinant(M,ri,ci)==witness['determinant']==1
        stats[rec['status']]+=1;minor_checks+=1
    assert stats==Counter({'BLOCK_RANK_EXCEEDS_TWO':648,'COMBINED_ROW_DIMENSION_FOUR':4})
    assert d['source_block_positive_control']=={'N':0,'all_ranks':2,'combined_dimension':3}
    report={'status':'PASS','source_data_sha256':DATA_SHA,'frozen_generator_sha256':SOURCE_SHA,
            'independent_verifier_sha256':G.sha(Path(__file__)),'mu_unit_certificates':16,
            'zero_opposite_restrictions_allowed_before_mu_inference':True,'source_regular_blocks':4,
            'source_block_rank':2,'source_combined_row_dimension':3,'actual_matrix_coefficients':144,
            'all_alternating6_matrices_checked':32768,'complete_rank_at_most_two_N':652,
            'explicit_pairmap_checks':4096,'contradiction_minors_checked':minor_checks,
            'minor_failure_histogram':dict(stats),'unordered_host_cover_dependency_checked':True,
            'simultaneous_congruence_and_point_permutation_invariant':True,
            'scope':'code20 exact4sem distinguished branch excluded; noflag/min6 selected family needs>=5sem low inputs',
            'global_rank18_excluded':False,'classification_extended_to_F2bar':False,
            'formal_pending':True,'solver_calls':0,'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
