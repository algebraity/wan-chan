"""Separate count-independent original G<=7 / small full AH review."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='2e5342baaf372d32dd5ff66ba546a693120d38c4f0a0590528cb9a5213b7d847'
DATA='5381c38d63ef93501ae3599722ebdaea1f5cfa9ee289d717bec07657244760dd'
SPEC='b432fe24aa305a445f4338aedb084f2a87f62a89b232fddbee5a11f27193f20b'
REF='semisimple_near5_thirteen_nonzero_relation_refinements18'
FIRST='semisimple_near5_thirteen_mu1_active_first_rank2_18'
R840='semisimple_AnnS2_radical_restriction_rank10_F2'
R1785='semisimple_AnnS2_disjoint_N_non_D_restriction_rank10_F2'
D7='semisimple_near5_thirteen_mu1_point8_P5H3_common_H_S_D2_obstruction18'
LOW6='semisimple_near5_common_C_quotient_defect_cancellation18'
LOW5='semisimple_AnnS3_radical_J5_rank8_common_kernel_middle_obstruction18'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
    s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
    start=time.monotonic();pins={}
    def pin(p,h):
        if p in pins:assert pins[p]==h,p
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    for n,h in [('verify.py',SOURCE),('data.json',DATA),('README.md',SPEC)]:pin(str((H/n).relative_to(ROOT)),h)
    helper='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    pin(helper,'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e');G=load('small_AH_separate_explicit_trace',ROOT/helper);T=G.actual()
    graph='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    pin(graph,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
    d=json.loads((H/'data.json').read_text());assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
    inherited,adj=load('small_AH_separate_graph',ROOT/graph).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
    for p,h in inherited.items():pin(p,h)
    assert set(d['mathematical_predecessor_packages'])=={REF,FIRST,R840,R1785,D7,LOW6,LOW5}
    assert d['no_H3_H4_H5_original_count_negative_applied']and d['unconditional_components_only_from_S2_J6_J5_inputs']
    previous={n:json.loads((H.parent/n/'data.json').read_text())for n in d['mathematical_predecessor_packages']}
    assert previous[REF]['full_defect_rank_interval']==[2,4]and previous[FIRST]['entire_precise_mu1_active_first_line_excluded']
    W=G.span(G.W);N=G.span(G.N);D=G.span([1,4,128]);wb=[1,4,64,128]
    def key(bs):return tuple(sorted(G.span(bs)))
    def columns(ab):return [sum(G.parity(T[a][w],1<<c)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(wb))for c in range(8)]
    s2lower={};cells2=0
    for n,field,rho in [(R840,'all840_complete_actual_restrictions_and_quotient_covers',10),(R1785,'all1785_complete_actual_restrictions_and_quotient_covers',10),(D7,'all7_actual_contexts_and_complete_pair_space_covers',9)]:
        for r in previous[n][field]:
            k=key(r['full_S_basis']);ab=r['physical_AnnS_mod_x_basis'];assert k not in s2lower
            assert len(ab)==G.rank(ab)==5 and G.span([64]+ab)==G.ann(k)
            assert columns(ab)==r['all8_actual_third_slice_matrices20'];cells2+=160
            if n==D7:
                for dimension in(6,7,8):assert r['complete_containing_space_catalogue']['dimension'+str(dimension)]['generated_spaces']==0
            s2lower[k]=(n,rho)
    s2={tuple(r['full_original_S_points']):r for r in d['all2667_count_independent_original_S2_cases']}
    domain2={key([a,b])for a,b in combinations([v for v in range(1,256)if not v&64],2)}
    assert len(s2)==len(domain2)==2667 and set(s2)==domain2
    s2census=Counter()
    for k,r in s2.items():
        ni=G.rank(set(k)&N);assert r['S_N_intersection_dimension']==ni
        if ni==2:
            assert k not in s2lower and r['exact_original_factor_leaf']=='ORIGINAL_FIRST_LINE'
            assert r['details']['exact_original_factor_input']==FIRST
        else:
            n,rho=s2lower[k];assert r['details']=={'actual_ordinary_rank_lower':rho,'exact_unconditional_rank_component':n}and rho>7
            assert r['exact_original_factor_leaf']=='UNCONDITIONAL_ACTUAL_RANK_GREATER_THAN_SEVEN'
        s2census[r['exact_original_factor_leaf']]+=1
    assert dict(s2census)==d['complete_original_S2_leaf_census']and len(s2lower)==2632 and cells2==421120
    low6={key(r['full_original_S_basis']):r for r in previous[LOW6]['all309_actual_lower_J_contexts']}
    low5={key(r['full_original_S_basis']):r for r in previous[LOW5]['all56_actual_rank8_and_common_kernel_obstructions']}
    controls5={key(r['full_original_S_basis']):r for r in previous[LOW5]['all6_actual_rank7_positive_controls']}
    s3={tuple(r['full_original_S_points']):r for r in d['all11811_actual_S3_and_count_independent_original_cases']}
    r1={sum(b<<(4*i)for i in range(4)if a>>i&1)for a in range(1,16)for b in range(1,16)}
    assert len(r1)==225 and set(d['all225_actual_first_middle_rankone_matrices'])==r1
    seen=set();census=Counter();spectrum=Counter();memberships=pairings=positives=cells3=0
    for S in G.planes3():
        k=key(S);assert k not in seen;seen.add(k);r=s3[k];ni=G.rank(set(k)&N)
        assert G.span(r['full_original_S_basis'])==set(k)and r['S_N_intersection_dimension']==ni
        ab=r['physical_AnnS_mod_x_basis'];assert len(ab)==G.rank(ab)==4 and G.span([64]+ab)==G.ann(S)
        cols=columns(ab);jr=G.rank(cols);cells3+=128
        assert cols==r['all8_actual_full_third_slice_matrices']and jr==r['actual_third_image_rank']
        if jr==7:
            actual=G.span(cols);inside=r1&actual;assert inside==set(r['all_rankone_points_inside_actual_J'])
            assert G.rank(inside)<7
            w=r['new_positive_no_rankone_generation_certificate'];f=w['full_positive_functional16'];v=w['positive_actual_J_vector16']
            assert 0<f<65536 and v in actual and G.parity(f,v)==1
            assert all(not G.parity(f,p)for p in inside)
            pairings+=len(inside)+1;memberships+=225;positives+=1
            assert r['actual_ordinary_rank_lower']==8
        elif jr==6:
            old=low6[k];assert columns(old['physical_AnnS_mod_x_basis'])==old['all8_actual_third_slice_matrices16']
            assert old['rho_actual_ordinary_rank_lower']==8
            assert old['complete_unconditional_rank_lower_cover']['actual_ordinary_restriction_rank_lower']==8
        elif jr==5:
            old=low5[k]if k in low5 else controls5[k]
            assert columns(old['physical_AnnS_mod_x_basis'])==old['all8_actual_full_third_slice_matrices']
            if ni==3:assert r['no_actual_rank8_claim']and old['actual_rank8_claim']is False
            else:assert ni==2 and old['actual_ordinary_restriction_rank_lower']==8
        else:
            assert jr==4 and set(k)==D
            old=low6[k];assert old['rho_actual_ordinary_rank_lower']==6 and old['k_dimension']==4
            assert {q['original_G_slots']for q in r['all_original_G_counts_0_through7']}==set(range(8))
            for q in r['all_original_G_counts_0_through7']:
                g=q['original_G_slots'];assert q['actual_rho']==6 and q['actual_k']==4
                assert q['exact_original_factor_conclusion']==('ACTUAL_RHO6_EXCEEDS_G'if g<6 else'GENERIC_COMMON_C_QUOTIENT_DEFECT')
                assert g<6 or 6+4>=g+2
        expected='ORIGINAL_FIRST_LINE'if ni==3 else'COMMON_C_RHO6_K4_ALL_G_LE7'if jr==4 else'UNCONDITIONAL_ACTUAL_RANK8_EXCEEDS_G_LE7'
        assert r['exact_original_factor_leaf']==expected;census[expected]+=1;spectrum['J'+str(jr)]+=1
    assert len(seen)==len(s3)==11811 and set(s3)==seen
    assert census=={'ORIGINAL_FIRST_LINE':15,'COMMON_C_RHO6_K4_ALL_G_LE7':1,'UNCONDITIONAL_ACTUAL_RANK8_EXCEEDS_G_LE7':11795}
    assert dict(census)==d['complete_original_S3_leaf_census']and dict(spectrum)==d['complete_actual_S3_J_census']
    assert positives==11502 and memberships==2587950==d['all_J7_actual_rankone_membership_checks']
    assert pairings==d['all_positive_J7_generator_target_pairings']and cells2+cells3==1932928
    circuits=d['all31_original_P_circuit_cases'];assert len(circuits)==31
    assert {tuple(r['original_P_slots'])for r in circuits}=={c for k in range(1,6)for c in combinations(range(5),k)}
    for r in circuits:
        p=len(r['original_P_slots']);assert r['original_B_P_rank']==p-1
        assert r['all_allowed_original_P_coefficient_words']==[0,(1<<p)-1]
        assert r['original_A_P_W_forced_one_odd_line_if_AH_W_zero']
    supports=d['all5812_original_H6_through13_G0_through7_support_maps'];seen_support=set();countcensus=Counter()
    for r in supports:
        hh=set(r['original_H_slots']);gg=set(r['original_G_slots']);g=len(gg);h=len(hh)
        assert 0<=g<=7 and h==13-g and r['original_G_count']==g and r['original_H_count']==h
        assert hh|gg==set(range(5,18))and not hh&gg
        perm=r['canonical_to_original_simultaneous_slot_map'];assert sorted(perm)==list(range(18))
        assert perm[:5]==list(range(5))and set(perm[5:5+h])==hh and set(perm[5+h:])==gg
        k=tuple(sorted(gg));assert k not in seen_support;seen_support.add(k);countcensus[str(g)]+=1
    assert seen_support=={k for g in range(8)for k in combinations(range(5,18),g)}and len(seen_support)==5812
    assert dict(countcensus)==d['exact_original_G_count_census']and len(supports)*len(circuits)==180172
    tchecks=qchecks=0;maps=d['all28_actual_input_and_full_covector_transports'];assert len(maps)==28
    for r in maps:
        x=r['original_actual_SEM_center'];a=r['physical_input_images'];back=r['inverse_input_images'];dual=r['full_covector_images']
        assert G.linear(a,x)==64 and all(G.linear(back,G.linear(a,v))==v for v in range(256))
        assert {G.linear(a,v)for v in range(256)if not T[x][v]}==W
        for i,j,k in product(range(8),repeat=3):assert G.parity(T[a[i]][a[j]],a[k])==G.parity(T[1<<i][1<<j],1<<k);tchecks+=1
        for v in range(256):
            for i in range(8):assert G.parity(G.linear(dual,v),a[i])==G.parity(v,1<<i);qchecks+=1
    assert d['precise_mu1_G_at_most7_full_AH_rank_lower']==4 and d['equivalent_precise_mu1_H_at_least6_full_AH_rank_lower']==4
    assert not d['whole_H6_higher_H_or_mu1_excluded']and d['no_selected_own_point_or_new_other_point_bound']
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    out=dict(status='SEPARATE_COUNT_INDEPENDENT_PRECISE_MU1_G_LE7_SMALL_FULL_AH_REVIEW_PASS',audit_source_sha256=sha(__file__),
        subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,
        authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),
        distinct_explicit_matrix_trace_and_high_pivot_domain=True,all2667_S2_domains_matched=True,all11811_S3_domains_rebuilt=True,
        complete_S2_leaf_census=dict(s2census),complete_S3_leaf_census=dict(census),actual_J_census=dict(spectrum),
        all225_rankone_matrices_checked=True,direct_positive_J7_functionals=positives,complete_rankone_J_membership_checks=memberships,
        direct_positive_J7_pairings=pairings,matched_literal_actual_coefficients=cells2+cells3,
        six_J5_positive_controls_not_assigned_rank8=True,all5812_original_H6_through13_support_maps_checked=True,
        original_P_support_cases=31,exact_original_P_H_support_combinations=180172,
        all_G_counts0_through7_in_D3_dependence_safe_cancellation_checked=True,
        all_inputs_used_only_at_unconditional_rank_lower_scope=True,no_H3_H4_H5_count_negative_applied=True,
        actual_center_transports=28,trace_transport_cells=tchecks,full_dual_covector_pairings=qchecks,
        full_original_AH_rank_lower_when_G_le7=4,all_original_full_lifts_projected_zeros_and_repeats_retained=True,
        no_selected_own_or_new_other_point_lower_bound=True,no_primary_verifier_exporter_compiler_or_solver_run=True,
        all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,
        whole_H6_higher_H_or_mu1_excluded=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
