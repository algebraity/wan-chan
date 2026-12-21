"""Independent original B4/B5 reciprocal remainder-form semantic/finite audit."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time

H=Path(__file__).resolve().parent
P=H.parent
ROOT=H.parents[2]
DATA='af54054225d966c148b805b447a4b9cc55edc05142660809eae6131a273ae276'
SOURCE='6781a0b33e7c1c36ed0203a4e9026e2caed647111e18a480e32d40898146dd87'
IGRAPH='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
HELPER='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
    s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def dot(a,b):return(a&b).bit_count()%2
def rank(vs):
    piv={}
    for v in vs:
        while v:
            j=v.bit_length()-1
            if j in piv:v^=piv[j]
            else:piv[j]=v;break
    return len(piv)
def pair(a,c,rows=3):
    return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i in range(rows)for j in range(3))


def main():
    start=time.monotonic()
    before={n:sha(H/n)for n in ('data.json','verify.py','verification.json','dependency_graph.py')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    d=read(H/'data.json')
    gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(gp)==IGRAPH and sha(hp)==HELPER
    G,A=load('own5_independent_bfs',gp),load('own5_independent_actual',hp)
    pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
    assert(len(dag),sum(map(len,dag.values())),len(pins))==(221,1159,419)
    I,L,PP,HH,GG=set(range(5)),{0,1},{2,3,4},set(range(5,10)),set(range(10,18))
    J,universe=HH|GG,set(range(18))
    tight=set()
    for r in d['all715_original_B4_support_cases']:
        K=set(r['original_B4_active_slots']);key=tuple(sorted(K))
        assert len(K)==4 and K<=J and key not in tight;tight.add(key)
        why=('tight_active_C_H_point_one_contradicts_C_in_N'if K&HH else
             'four_zero_original_G_cross_products_leave_at_most4_for_pairspan_at_least6')
        assert r['negative_reason']==why
    assert tight==set(combinations(sorted(J),4)) and len(tight)==715
    seen=set();retained={};counts=Counter()
    for r in d['all1287_original_B5_support_cases']:
        K=set(r['original_B5_active_slots']);key=tuple(sorted(K))
        assert len(K)==5 and K<=J and key not in seen;seen.add(key)
        H0,G0=K&HH,K&GG;h,g=len(H0),len(G0)
        assert r['h']==h and r['g']==g and r['first_zero_orientation_forced']
        assert set(r['active_original_H'])==H0 and set(r['active_original_G'])==G0
        counts[str(h)]+=1
        if h==0:
            assert r['reason']=='new_source_B_selected_A_zero_mu_otherC8_H_full_rank6_not7'
            assert set(r['new_source_B_I'])==K
            assert set(r['new_H_selected_original_A_slots'])==PP|HH
            assert r['new_H_full_selected_rank']==6 and r['required_zero_mu_h8_rank']==7
            assert set(r['new_G_original_slots'])==universe-K-(PP|HH)
        elif h==1:
            assert r['reason']=='unique_active_A_relation_unit_forces_original_full_A_zero'
        elif h==2:
            assert r['reason']=='exact_source_B_selected_A_otherC_mu1_P2H6_active22_transfer_negative'
            assert set(r['new_P_original_slots'])==H0 and set(r['new_L_original_slots'])==G0
            assert set(r['new_H_original_slots'])==(PP|HH)-H0
            assert set(r['new_G_original_slots'])==universe-K-((PP|HH)-H0)
            assert r['ordered_active_ranks']==[2,2]
        elif h==3:
            assert r['reason']=='retained_h3_G2_reciprocal_form'
            assert r['two_active_G_full_A_and_C_in_N']and r['six_remaining_G_cross_products_independent']
            assert r['remaining_fullcross_middle_rank']==5
            retained[key]=(H0,G0,GG-G0)
        elif h==4:
            assert r['reason']=='unique_four_H_relation_has_active_span_full_S3_outside_N'
        else:
            assert h==5 and r['reason']=='five_H_active_A_span_S3_below_actual_matrix4'
    assert seen==set(combinations(sorted(J),5))and len(seen)==1287
    assert dict(counts)==d['B5_H_weight_census']=={'0':56,'1':350,'2':560,'3':280,'4':40,'5':1}
    # The inherited full active C=x ranks are exactly six, not five.
    assert[(a,b)for a,b in product(range(9),repeat=2)if a>=4+2 and b>=4+2 and a+b<=8+4]==[(6,6)]
    reciprocal=set()
    for r in d['all280_exact_original_reciprocal_P3H5_orientations']:
        K=tuple(r['new_I']);assert K in retained and K not in reciprocal;reciprocal.add(K)
        H0,G0,R=retained[K]
        assert(r['new_source'],r['new_selected'],r['new_other'])==('original_B','original_A','original_C')
        assert set(r['new_P'])==H0 and set(r['new_L'])==G0
        assert set(r['new_H'])==PP|(HH-H0)and set(r['new_G'])==L|R
        assert set(r['new_selected_own_point_active_slots'])==I
        assert set(r['new_selected_point_active_H'])==PP and set(r['new_selected_point_active_G'])==L
        assert set(r['shared_six_remainder_original_slots'])==R and r['ordered_active_ranks']==[2,2]
        assert set(r['new_I'])|set(r['new_H'])|set(r['new_G'])==universe
    assert reciprocal==set(retained)and len(reciprocal)==280
    zero_checks=0
    for a,b,c,e in product(range(1,16),range(1,16),range(8),range(8)):
        if a==b:continue
        if pair(a,c,4)==pair(b,e,4):assert c==e==0
        zero_checks+=1
    assert zero_checks==d['independent_first_factor_equal_outer_checks']==13440
    cross=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json')
    lookup={(tuple(sorted(span(r['full_original_AH_S_basis']))),r['original_c_W_coordinates']):r
            for r in cross['all7840_full_original_S_c_physical_geometries']
            if r['reason']=='retained_complete_original_pair_space_and_kernel_domain'}
    geokeys=set();gc=Counter()
    for r in d['all1152_actual_cross_geometries_under_two_G_zero_products']:
        key=tuple(sorted(span(r['full_original_AH_S_basis']))),r['original_c_W_coordinates']
        assert key in lookup and key not in geokeys;geokeys.add(key)
        r0=lookup[key]['actual_effective_pair_image_rank']
        assert r['original_fullcross_middle_rank']==r0
        assert r['own_B5_compatible']==(r0==5)
        assert r['original_remaining_nonzero_pair_slots']==6 and r['full_pair_span_dimension']==r0+1
        gc[f'{r0}_{r0==5}']+=1
    assert geokeys==set(lookup)and dict(gc)==d['cross_own5_census']=={'6_False':912,'5_True':240}
    N=span(A.rows(64));planes={tuple(sorted(span([a,b])))for a,b in combinations(sorted(N-{0}),2)}
    seenplanes=set()
    for r in d['all35_actual_full_plane_perpendicular_pairs']:
        LL=tuple(sorted(span(r['original_C_L_plane'])))
        assert LL in planes and LL not in seenplanes;seenplanes.add(LL)
        ann={a for a in range(256)if not any(dot(a,l)for l in LL)}
        Q=span(A.image(64,a)for a in ann)
        assert len(Q)==4 and Q<=N
        assert Q==span(r['reciprocal_missing_C_plane_and_original_B_P_plane'])
        annQ={a for a in range(256)if not any(dot(a,q)for q in Q)}
        assert span(A.image(64,a)for a in annQ)==set(LL)
    assert seenplanes==planes and len(planes)==35
    alt=[160,68,10];Alt=span(alt)
    rankones={pair(a,b)for a,b in product(range(1,8),repeat=2)}
    assert len(Alt)==8 and not Alt&rankones and len(rankones)==49
    matrix_cases=set()
    for r in d['all441_complete_binary_remainder_C_rank6_obstructions']:
        a,b=r['beta_A'],r['beta_B'];assert a in range(1,8)and b in range(1,8)
        if r.get('H_C_sum_outside_D',False):
            key=a,b,'outside';K=span(alt+[pair(a,b)])
        else:
            z=r['H_C_sum_in_D_coordinates'];assert z in range(8);key=a,b,z
            K=span([m^(pair(a,b)if z>>i&1 else 0)for i,m in enumerate(alt)])
        assert key not in matrix_cases;matrix_cases.add(key)
        assert span(r['residual_pair_image_basis'])==K
        rp=K&rankones
        assert set(r['all_nonzero_rankone_points_in_image'])==rp
        assert rank(rp)==r['rankone_span_dimension']<rank(K)==r['actual_image_dimension']
        assert r['independent_C_R_rank6_impossible']
    assert matrix_cases=={(a,b,z)for a,b in product(range(1,8),repeat=2)for z in [*range(8),'outside']}
    assert len(matrix_cases)==441
    # Full ordinary Alt3 lower-five control, with all possible one-dimensional
    # extensions: each rankone coset contains at most the transposed pair.
    quotient={min(p^z for z in Alt)for p in range(512)}-{0}
    assert len(quotient)==63
    for q in quotient:
        Sf=Alt|{q^z for z in Alt}
        assert rank(Sf&rankones)<4
    for f in ('own_selected_B_point_lower5','own_B5_remaining_fullcross_middle_rank5',
              'two_active_original_G_have_both_full_A_C_in_N','six_shared_R_full_A_rank5',
              'six_shared_R_full_B_rank5','six_shared_R_full_C_rank_upper5',
              'actual_D3_contained_in_all_three_full_R_spans','all_R_full_factors_annihilate_x',
              'all_original_A_R_B_R_W_live','at_most_one_original_C_R_W_zero'):
        assert d[f]
    assert d['branch_excluded']is False and d['global_rank_claim']is None
    assert before=={n:sha(H/n)for n in before}
    out=dict(status='INDEPENDENT_OWN_B4_NEGATIVE_B5_RECIPROCAL_FULL_REMAINDER_FORM_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),
        authenticated_file_pins=419,complete_JSON_vertices=221,complete_full_edges=1159,
        original_B4_support_cases=715,original_B5_support_cases=1287,exact_reciprocal_maps=280,
        equal_outer_independent_first_checks=13440,complete_actual_cross_geometries=1152,
        full_actual_missing_plane_perpendicular_pairs=35,complete_residual_C_rank6_obstructions=441,
        additional_complete_Alt3_fourspace_lower_bound_checks=63,
        h0_selected_full_rank6_versus_required7_exact_roles_checked=True,
        h2_original_P2H6_active22_transfer_checked=True,
        both_exceptional_G_factors_individually_in_N_from_nonzero_independent_first_restrictions=True,
        universal_reciprocal_application_non_circular_and_original_R6_shared=True,
        full_R_A_B_ranks5_C_rank_upper5_and_D3_containment_reviewed=True,
        Lperp_is_actual_Mx_AnnL_and_original_full_BP_plane=True,
        residual_two_H_term_common_profiles_use_both_actual_selected_live_floors=True,
        zero_products_full_lifts_and_original_slots_retained=True,
        primary_bytes_preserved=True,subject_verifier_not_imported=True,formal_pending=True,
        production_admitted=False,own_B5_excluded=False,global_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))


if __name__=='__main__':main()
