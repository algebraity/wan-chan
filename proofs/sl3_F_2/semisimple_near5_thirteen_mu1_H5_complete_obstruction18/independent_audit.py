"""Separate complete precise-mu1 H5 original-factor composition audit."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import gc, hashlib, importlib.util, json, time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='63e377af5cd4a712dafdaa27e8981af1574524113110b67b77dbee428743505f'
DATA='b20e2f2013298379e4798fbf0b5650c88b82f34c73dd893dae296814e0ee6e73'
SPEC='db595da0140ea30f6ea147c78c6b64d2d2cc86389ff73a8f6d9eecc4db3130d8'
FIRST='semisimple_near5_thirteen_mu1_active_first_rank2_18'
AH2='semisimple_near5_thirteen_mu1_H5_Hrank2_full_obstruction18'
J7='semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18'
J6='semisimple_near5_thirteen_mu1_H5_Hrank3_J6_obstruction18'
J5='semisimple_AnnS3_radical_J5_rank8_common_kernel_middle_obstruction18'
CANCEL='semisimple_near5_common_C_quotient_defect_cancellation18'
COMMON='semisimple_near5_thirteen_mu1_common_H_line_obstruction18'
REF='semisimple_near5_thirteen_nonzero_relation_refinements18'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
    s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
    start=time.monotonic();pins={}
    def pin(p,h):
        if p in pins:assert pins[p]==h,p
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    for n,h in [('verify.py',SOURCE),('data.json',DATA),('README.md',SPEC)]:pin(str((H/n).relative_to(ROOT)),h)
    primitive='proofs/sl3_F_2/'+J7+'/independent_geometry.py'
    pin(primitive,'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
    G=load('H5_master_separate_explicit_trace',ROOT/primitive);T=G.actual()
    gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
    d=json.loads((H/'data.json').read_text())
    assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
    inherited,adj=load('H5_master_separate_graph',ROOT/gp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
    for p,h in inherited.items():pin(p,h)
    assert set(d['mathematical_predecessor_packages'])=={REF,COMMON,FIRST,AH2,J7,J6,J5,CANCEL}
    previous={}
    # Each exact completed mathematical and peer interface is authenticated;
    # this composition does not rerun or relabel any leaf's finite proof.
    for n in d['mathematical_predecessor_packages']:
        peer=json.loads((H.parent/n/'independent_audit.json').read_text())
        assert peer['status'].endswith('PASS')
        assert sha(H.parent/n/'verify.py')==peer.get('subject_source_sha256',peer.get('primary_source_sha256'))
        assert sha(H.parent/n/'data.json')==peer.get('subject_data_sha256',peer.get('data_sha256'))
        previous[n]=json.loads((H.parent/n/'data.json').read_text())
    assert previous[REF]['full_defect_rank_interval']==[2,4]
    assert previous[COMMON]['precise_mu1_other_C_point_lower_bound']==9
    assert previous[COMMON]['original_selected_active_radical_rank_lower']==2
    assert previous[FIRST]['entire_precise_mu1_active_first_line_excluded']
    assert previous[AH2]['all_precise_mu1_H5_full_AH_rank2_excluded']
    assert previous[AH2]['seven_D2_input_used_only_for_unconditional_rank9_catalogue']
    assert previous[J7]['complete_precise_mu1_P4_P5_H5_full_AH3_J7_exclusion']
    assert previous[J7]['both_original_P4_P5_outside_expansions_retained']
    assert not previous[J7]['narrow_point8_P4H4_negative_used']
    assert previous[J6]['all246_actual_J6_contexts_excluded']
    assert previous[J5]['six_N_contained_J5_not_negative']
    arithmetic=d['all150_complete_H5_full_rank_arithmetic_cases'];seen=set();allowed=[]
    for r in arithmetic:
        s,b,delta=[r[k]for k in ['full_original_AH_rank','original_BH_W_rank','original_full_defect_rank']]
        assert (s,b,delta)not in seen;seen.add((s,b,delta))
        viable=delta>=2 and delta<=s and b>=2 and s+b<=5
        if viable:
            assert s in (2,3);allowed.append([s,b,delta])
            assert r['exact_same_role_conclusion']=='FULL_AH_RANK_TWO_OR_THREE'
        else:assert r['exact_same_role_conclusion']!='FULL_AH_RANK_TWO_OR_THREE'
    assert seen==set(product(range(6),range(5),range(5)))
    assert sorted(allowed)==sorted(d['all4_remaining_original_H_rank_triples'])==[[2,2,2],[2,3,2],[3,2,2],[3,2,3]]
    weights=d['all6_original_P_weight_and_other_C_point_cases']
    assert {r['original_P_weight']for r in weights}==set(range(6))
    for r in weights:
        p=r['original_P_weight'];assert r['original_other_C_point_weight']==p+5 and r['original_H_weight']==5
        assert (r['exact_same_role_conclusion']=='ORIGINAL_P4_OR_P5')==(p in (4,5))
    maps=d['all7722_exact_original_P4_or_P5_H5_G8_slot_maps'];supportkeys=set()
    for r in maps:
        pp=set(r['original_P_slots']);hh=set(r['original_H5_slots']);gg=set(r['original_G8_slots']);missing=set(range(5))-pp
        assert len(pp)in(4,5)and len(hh)==5 and len(gg)==8
        assert hh|gg==set(range(5,18))and not hh&gg
        assert missing==set(r['original_missing_I_slots'])
        perm=r['canonical_to_original_simultaneous_slot_permutation'];assert sorted(perm)==list(range(18))
        cp=r['canonical_P_slots'];assert set(cp)==(set(range(1,5))if missing else set(range(5)))
        assert {perm[i]for i in cp}==pp and {perm[i]for i in range(5,10)}==hh and {perm[i]for i in range(10,18)}==gg
        if missing:assert perm[0]in missing
        assert r['original_other_C_point_weight']==len(pp)+5
        key=(tuple(sorted(pp)),tuple(sorted(hh)));assert key not in supportkeys;supportkeys.add(key)
    assert supportkeys=={(pp,hh)for k in (4,5)for pp in combinations(range(5),k)for hh in combinations(range(5,18),5)}
    assert len(supportkeys)==7722
    W=G.span(G.W);N=G.span(G.N);D=G.span([1,4,128]);wb=[1,4,64,128]
    assert W=={v for v in range(256)if not T[64][v]}
    def key(bs):return tuple(sorted(G.span(bs)))
    ah2={tuple(r['same_full_original_S_points']):r for r in previous[AH2]['all2667_full_original_AH_planes_and_exact_leaves']}
    published2={(0,)+tuple(r['full_original_S_nonzero_points']):r for r in d['all2667_full_AH_rank2_physical_leaf_maps']}
    full2={key([a,b])for a,b in combinations([v for v in range(1,256)if not v&64],2)}
    assert len(full2)==2667 and set(ah2)==set(published2)==full2
    for k in full2:
        assert published2[k]['S_intersection_N_dimension']==G.rank(set(k)&N)==ah2[k]['S_intersection_N_dimension']
        assert published2[k]['exact_completed_original_factor_leaf']==AH2
    j7={key(r['full_original_AH_S_basis']):r for r in previous[J7]['all11811_actual_S3_restrictions_and_complete_rank7_quotient_covers']}
    j6={key(r['full_original_S_basis']):r for r in previous[J6]['all210_same_role_original_common_C_cancellation_cases']+previous[J6]['all36_same_original_H_middle_image_obstructions']}
    j5n={key(r['full_original_S_basis']):r for r in previous[J5]['all56_actual_rank8_and_common_kernel_obstructions']}
    j5p={key(r['full_original_S_basis']):r for r in previous[J5]['all6_actual_rank7_positive_controls']}
    cancel={key(r['full_original_S_basis']):r for r in previous[CANCEL]['all309_actual_lower_J_contexts']}
    published3={tuple(r['same_full_original_S_points']):r for r in d['all11811_full_AH_rank3_actual_physical_leaf_maps']}
    assert len(j7)==len(published3)==11811 and len(j6)==246 and len(j5n)==56 and len(j5p)==6
    # Free the large primary certificates after retaining only actual physical
    # contexts. Their full immutable files and completed peer checks are pins.
    previous[J7]=None;gc.collect()
    def columns(ab):return [sum(G.parity(T[a][w],1<<c)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(wb))for c in range(8)]
    census=Counter();spectrum=Counter();seen3=set();matched6=set();matched5=set();owncells=oldcells=0
    domain_hash=hashlib.sha256()
    for S in G.planes3():
        k=key(S);assert k not in seen3;seen3.add(k);r=published3[k]
        ni=G.rank(set(k)&N);ann=G.ann(S)
        assert G.span(r['full_original_S_basis'])==set(k)and r['S_intersection_N_dimension']==ni
        ab=r['own_physical_AnnS_mod_x_basis'];assert len(ab)==G.rank(ab)==4 and G.span([64]+ab)==ann
        cols=columns(ab);jr=G.rank(cols);owncells+=128
        assert cols==r['all8_own_actual_full_third_slice_matrices'] and jr==r['actual_full_third_image_rank']
        old=j7[k];oldab=old['physical_AnnS_mod_x_basis']
        assert len(oldab)==G.rank(oldab)==4 and G.span([64]+oldab)==ann
        assert columns(oldab)==old['all8_actual_full_third_slice_matrices'];oldcells+=128
        assert old['actual_third_image_rank']==jr and old['N_intersection_dimension']==ni
        assert r['inherited_J7_domain_index']==old['actual_S3_index']
        if jr==6:
            inherited6=j6[k];matched6.add(k)
            assert columns(inherited6['physical_AnnS_mod_x_basis'])==inherited6['all8_actual_third_slice_matrices16']
            assert inherited6['unconditional_actual_ordinary_rank_lower']==8
        if jr==5:
            inherited5=j5n[k]if k in j5n else j5p[k];matched5.add(k)
            assert columns(inherited5['physical_AnnS_mod_x_basis'])==inherited5['all8_actual_full_third_slice_matrices']
            if k in j5p:assert inherited5['actual_rank8_claim']is False and ni==3
        if ni==3:
            leaf=FIRST;assert jr in(5,6)
        elif jr==7:leaf=J7
        elif jr==6:leaf=J6
        elif jr==5:leaf=J5;assert k in j5n and ni==2
        else:
            leaf=CANCEL;assert jr==4 and set(k)==D
            z=cancel[k];assert z['rho_actual_ordinary_rank_lower']==6 and z['k_dimension']==4 and 6+4>=8+2
            assert columns(z['physical_AnnS_mod_x_basis'])==z['all8_actual_third_slice_matrices16']
        assert r['exact_completed_same_original_factor_leaf']==leaf
        census[leaf]+=1;spectrum['J'+str(jr)]+=1;domain_hash.update(bytes(k))
    assert set(j7)==set(published3)==seen3 and matched6==set(j6)and matched5==set(j5n)|set(j5p)
    assert census=={FIRST:15,J7:11502,J6:237,J5:56,CANCEL:1}and dict(census)==d['complete_disjoint_original_AH_rank3_leaf_census']
    assert spectrum=={'J7':11502,'J6':246,'J5':62,'J4':1}and dict(spectrum)==d['complete_actual_S3_third_image_census']
    assert owncells==oldcells==1511808
    transports=d['all28_same_full_original_input_and_covector_transports'];assert len(transports)==28
    tchecks=qchecks=0;centers=set()
    for r in transports:
        x=r['actual_SEM_center'];a=r['full_input_images'];back=r['inverse_input_images'];dual=r['full_covector_images'];centers.add(x)
        assert G.linear(a,x)==64 and G.rank(a)==G.rank(back)==8
        assert all(G.linear(back,G.linear(a,v))==v for v in range(256))
        assert {G.linear(a,v)for v in range(256)if not T[x][v]}==W
        for i,j,k in product(range(8),repeat=3):assert G.parity(T[a[i]][a[j]],a[k])==G.parity(T[1<<i][1<<j],1<<k);tchecks+=1
        for v in range(256):
            for i in range(8):assert G.parity(G.linear(dual,v),a[i])==G.parity(v,1<<i);qchecks+=1
    assert len(centers)==28
    assert d['complete_precise_mu1_H5_original_factor_exclusion']and d['selected_own_B_point_unrestricted']
    assert not d['entire_mu1_or_zero_mu_or_general_SEM13_excluded']and not d['production_admitted']
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    out=dict(status='SEPARATE_COMPLETE_PRECISE_MU1_H5_ORIGINAL_FACTOR_COMPOSITION_REVIEW_PASS',
        audit_source_sha256=sha(__file__),subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,
        authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),
        all150_full_rank_arithmetic_cases_checked=True,remaining_full_rank_triples=sorted(allowed),
        all6_original_P_and_other_point_weight_cases_checked=True,all7722_simultaneous_original_P_H_G_slot_maps_checked=True,
        all2667_original_full_AH_rank2_domains_matched=True,all11811_original_full_AH_rank3_domains_rebuilt=True,
        separate_explicit_matrix_trace_and_high_pivot_domain=True,complete_actual_third_image_census=dict(spectrum),
        complete_disjoint_original_leaf_census=dict(census),same_actual_own_basis_coefficients=owncells,
        same_actual_inherited_J7_basis_coefficients=oldcells,all246_J6_and_all62_J5_physical_contexts_matched=True,
        six_positive_J5_and_nine_N_contained_J6_controls_assigned_to_firstline=True,
        seven_D2_in_AH2_only_unconditional_rank9_sublemma=True,unique_D3_uses_dependence_safe_rho6_k4_g8_cancellation=True,
        full_original_physical_S3_domain_sha256=domain_hash.hexdigest(),
        actual_center_transports=28,literal_trace_transport_cells=tchecks,full_dual_covector_pairings=qchecks,
        exact_original_source_A_selected_B_other_C_roles_retained=True,all_full_lifts_zeros_and_repeats_retained=True,
        reviewer_H_middle_idea_contribution_disclosed_in_separate_leaf_reviews=True,
        no_selected_own_point_lower_bound=True,no_primary_verifier_exporter_compiler_or_solver_run=True,
        all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,
        complete_precise_mu1_H5_excluded=True,whole_mu1_zero_mu_or_general_SEM13_excluded=False,
        global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
