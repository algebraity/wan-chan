"""Separate actual-matrix review of shared original-middle capacity.

The reviewer contributed the universal two-plane block argument. This is a
separate finite/interface check, not an independent discovery of that argument.
"""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
SOURCE='93bd002bb1c62050fb1cc8acae60815bf241497f463a1d67aced8b7080306cd5'
DATA='a79008576c83852b349e29cab06ebff229fce519724eb44e48c5b1d86a896ae7'
SPEC='fbbfb2a313dcd6e1b2e5d57dbadca037d09797117d9d00ed8d46758a4c6ea1ac'

def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,p):
    s=importlib.util.spec_from_file_location(name,p)
    m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def matrix(v):
    return (((v>>6)&1,v&1,(v>>1)&1),
            ((v>>2)&1,((v>>6)^(v>>7))&1,(v>>3)&1),
            ((v>>4)&1,(v>>5)&1,(v>>7)&1))
def main():
    start=time.monotonic();pins={}
    def pin(p,h):
        if p in pins: assert pins[p]==h,p
        else: assert sha(ROOT/p)==h,p; pins[p]=h
    for n,h in [('verify.py',SOURCE),('data.json',DATA),('README.md',SPEC)]:
        pin(str((HERE/n).relative_to(ROOT)),h)
    primitive='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    pin(primitive,'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
    G=load('capacity_separate_explicit_matrix',ROOT/primitive);T=G.actual()
    graph='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    pin(graph,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
    d=json.loads((HERE/'data.json').read_text())
    assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
    assert d['mathematical_negative_predecessor_packages']==[]
    inherited,adj=load('capacity_separate_provenance',ROOT/graph).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
    for p,h in inherited.items():pin(p,h)
    units=[1<<i for i in range(8)];mats=[matrix(v)for v in range(256)]
    gram=[sum((sum(G.multiply(mats[a],mats[b])[i][i]for i in range(3))&1)<<j
              for j,b in enumerate(units))for a in units]
    assert gram==d['full_actual_trace_Gram_rows'] and G.rank(gram)==8
    W=G.span(G.W)
    assert W=={v for v in range(256)if not T[64][v]}
    # Enumerate physical subspaces as spans of all point subsets. This neither
    # uses nor reproduces the primary's pivot/free-coordinate enumerator.
    domains={}
    for dim in range(1,5):
        spaces={tuple(sorted(G.span(bs)))for bs in combinations(sorted(W-{0},reverse=True),dim)if G.rank(bs)==dim}
        assert len(spaces)=={1:15,2:35,3:15,4:1}[dim]
        for key in spaces:domains[key]=dim
    rows=d['all66_actual_common_centralizer_minor_certificates']
    assert len(rows)==len(domains)==66
    seen=set();census=Counter();minor_cells=commutator_checks=0
    floors={1:4,2:6,3:7,4:7};upper={1:4,2:2,3:1,4:1}
    for r in rows:
        key=tuple(r['full_U_subspace']);dim=domains[key]
        assert key not in seen;seen.add(key)
        ub=r['full_original_U_basis']
        assert G.rank(ub)==dim==r['U_dimension'] and G.span(ub)==set(key)
        labels=[[u,a]for u in ub for a in units]
        actual=[T[u][a]for u,a in labels]
        assert labels==r['all_actual_first_second_labels']
        assert actual==r['all_actual_full_third_covectors']
        image=G.basis(actual);rank=len(image)
        # Check common kernels a second way, by literal matrix commutation.
        kernel=[]
        for q in range(256):
            commute=all(G.multiply(mats[u],mats[q])==G.multiply(mats[q],mats[u])for u in ub)
            covzero=all(not G.parity(v,q)for v in image)
            assert commute==covzero;commutator_checks+=1
            if commute:kernel.append(q)
        assert kernel==r['actual_full_common_centralizer']
        assert len(kernel)==1<<(8-rank) and 8-rank<=upper[dim]
        assert rank==r['observed_joint_adjoint_image_rank']
        assert r['common_centralizer_dimension_upper']==upper[dim]
        w=r['positive_actual_rank_minor'];ri=w['row_indices'];ci=w['column_indices']
        assert len(ri)==len(set(ri))==len(ci)==len(set(ci))==floors[dim]
        small=[sum((actual[i]>>c&1)<<j for j,c in enumerate(ci))for i in ri]
        assert small==w['literal_rows'] and G.rank(small)==len(small) and w['determinant_F2']==1
        minor_cells+=len(ri)*len(ci);census[(dim,8-rank)]+=1
    assert seen==set(domains)
    assert census=={(1,4):10,(1,2):5,(2,2):13,(2,1):22,(3,1):15,(4,1):1}
    assert {str(k):v for k,v in census.items()}==d['observed_complete_centralizer_dimension_census']
    # Derive the lower bounds by the contrapositive common-centralizer bounds.
    # If a middle image has dimension m<4, U has dimension 4-m and therefore
    # dim(R) cannot exceed upper[4-m].
    implications=[]
    for rdim in range(9):
        possible=[m for m in range(5)if m==4 or rdim<=upper[4-m]]
        lower=min(possible)
        stated=next(q for q in d['all_joint_middle_capacity_dimension_implications']if q['physical_R_dimension_lower']==rdim)
        # The primary deliberately records the weaker zero bound at rdim=1.
        if rdim==1:assert lower==0
        assert stated['joint_middle_image_dimension_lower']==lower
        implications.append(lower)
    counts={}
    for q in d['all_original_H_G_A_rank_count_cases']:
        h=q['original_H_slots'];g=q['original_G_slots'];s=q['full_original_AH_rank']
        assert h+g==13 and 0<=s<=min(h,7)
        rdim=max(0,8-g);b=implications[rdim]
        assert q['Ann_full_original_CG_dimension_lower']==rdim
        assert q['joint_middle_BH_rank_lower']==b
        assert q['same_original_H_zero_relation_middle_rank_upper']==h-s
        assert q['excluded_by_capacity']==(b>h-s)
        assert (h,s)not in counts;counts[h,s]=not q['excluded_by_capacity']
    assert set(counts)=={(h,s)for h in range(14)for s in range(min(h,7)+1)}
    maxima={str(h):max(s for hh,s in counts if hh==h and counts[hh,s])for h in (7,8,9,10)}
    assert maxima==d['precise_mu1_H7_H8_H9_H10_full_AH_rank_upper']=={'7':5,'8':5,'9':6,'10':6}
    centers={v for v in range(1,256)if G.multiply(mats[v],mats[v])==mats[v]and G.rank(T[v])==4}
    maps=d['all28_actual_input_and_covector_transports']
    assert len(maps)==28 and {r['actual_SEM_center']for r in maps}==centers
    trace_cells=dual_cells=0
    for r in maps:
        a=r['physical_input_images'];back=r['inverse_input_images'];dual=r['full_covector_dual_images'];x=r['actual_SEM_center']
        assert G.linear(a,x)==64
        assert all(G.linear(back,G.linear(a,v))==v for v in range(256))
        assert {G.linear(a,v)for v in range(256)if not T[x][v]}==W
        for v in range(256):
            for j in range(8):
                assert G.parity(G.linear(dual,v),a[j])==G.parity(v,1<<j);dual_cells+=1
        for i,j,k in product(range(8),repeat=3):
            assert G.parity(T[a[i]][a[j]],a[k])==G.parity(T[1<<i][1<<j],1<<k);trace_cells+=1
    assert d['finite_binary_gate_not_an_extension_field_proof']
    assert d['full_original_CG_annihilator_kept_without_pair_independence']
    assert d['same_H_supplies_entire_common_kernel_tensor']
    assert d['no_restricted_tensor_rank_common_C_or_point_weight_premise']
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    out=dict(status='SEPARATE_ACTUAL_SHARED_MIDDLE_CAPACITY_FINITE_AND_INTERFACE_REVIEW_PASS',
        audit_source_sha256=sha(__file__),subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,
        authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),
        actual_primitive_new_explicit_matrix_trace=True,all66_physical_U_subspaces_rebuilt=True,
        exact_common_centralizer_dimension_census={str(k):v for k,v in census.items()},
        direct_literal_matrix_common_centralizer_tests=commutator_checks,
        positive_original_minor_certificates_checked=66,positive_minor_literal_cells=minor_cells,
        complete_original_H_G_A_count_cases=len(counts),precise_mu1_H7_H8_H9_H10_rank_upper=maxima,
        actual_center_transports=28,literal_trace_transport_coefficients=trace_cells,full_dual_covector_checks=dual_cells,
        original_G_full_lifts_and_repeats_retained=True,no_pair_independence_restriction_rank_or_common_C_premise=True,
        conceptual_contribution_disclosure='Reviewer contributed the arbitrary-characteristic-two two-plane block argument. This separate finite/interface audit is not an independent discovery; parent and Agent2 supply separate mathematical review.',
        arbitrary_characteristic_two_block_proof_mathematically_read=True,finite_gate_not_extension_field_proof=True,
        no_primary_helper_verifier_exporter_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,
        formal_pending=True,production_admitted=False,whole_higher_H_or_global_exclusion=False,
        global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-start)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))
if __name__=='__main__':main()
