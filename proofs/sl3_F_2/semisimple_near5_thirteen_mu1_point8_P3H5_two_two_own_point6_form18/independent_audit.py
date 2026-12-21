"""Independent B6 original H4/G2 and actual two-cross necessity audit."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent
P=H.parent
ROOT=H.parents[2]
DATA='5adbf006dc4edebfb206e2ff4c9dd214b9a1c704b86a308a8e9a8e0199a6a38b'
SOURCE='20dfd22dd90c65768a846daec2bf240608f962814abcf096b8484585442e571b'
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
def lin(bs,z):
    v=0
    for i,b in enumerate(bs):
        if z>>i&1:v^=b
    return v
def pair(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i in range(4)for j in range(3))
def main():
    start=time.monotonic();before={n:sha(H/n)for n in ('data.json','verify.py','verification.json','dependency_graph.py')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    d=read(H/'data.json')
    gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(gp)==IGRAPH and sha(hp)==HELPER
    G,A=load('own6_independent_bfs',gp),load('own6_independent_actual',hp)
    pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
    assert(len(dag),sum(map(len,dag.values())),len(pins))==(225,1169,430)
    rankkeys=set()
    for r in d['all16_positive_active_restriction_rank_Sylvester_cases']:
        a,c=r['active_A_W_rank'],r['active_C_W_rank'];assert(a,c)not in rankkeys;rankkeys.add((a,c))
        assert r['active_full_A_rank']==4+a and r['active_full_C_rank']==4+c
        assert r['six_term_rank4_Sylvester_upper10']==(a+c<=2)
    assert rankkeys==set(product(range(1,5),repeat=2))
    HH,GG=set(range(5,10)),set(range(10,18));J=HH|GG
    cases=set();counts=Counter();retained={}
    for r in d['all1716_original_B6_support_cases']:
        K=set(r['original_B6_active_slots']);key=tuple(sorted(K))
        assert key not in cases and len(K)==6 and K<=J;cases.add(key)
        H0,G0=K&HH,K&GG;h,g=len(H0),len(G0);assert r['h']==h and r['g']==g
        assert set(r['active_original_H'])==H0 and set(r['active_original_G'])==G0
        counts[str(h)]+=1
        why={0:'six_active_small_U_W_products_span_at_most1_plus_two_inactive_below4',
             1:'full_original_H_unit_relation_impossible',
             2:'active_odd_C_H_line_forces_G_C_N_and_too_few_fullcross_products',
             3:'active_odd_C_H_line_forces_G_C_N_and_too_few_fullcross_products',
             4:'retained_H4_G2_original_two_cross_form',
             5:'active_A_full_span_at_most_S3_plus_one_below5'}[h]
        assert r['reason']==why
        if h==4:
            R=GG-G0;inactive=next(iter(HH-H0));retained[key]=(H0,G0,R,inactive)
            assert set(r['same_six_R_original_slots'])==R and r['sole_inactive_H_original_slot']==inactive
            assert r['active_H_full_span_rank']==3 and r['active_full_A_rank']==r['active_full_C_rank']==5
            assert r['active_G_full_C_in_N']and r['active_G_A_W_in_zero_or_beta']
    assert cases==set(combinations(sorted(J),6))and len(cases)==1716
    assert dict(counts)==d['B6_H_weight_census']=={'0':28,'1':280,'2':700,'3':560,'4':140,'5':8}
    maps=set()
    for r in d['all140_retained_original_H4_G2_support_maps']:
        H0,G0,R,inactive=set(r['active_H']),set(r['active_G']),set(r['R']),r['inactive_H']
        key=tuple(sorted(H0|G0));assert key in retained and key not in maps;maps.add(key)
        assert retained[key]==(H0,G0,R,inactive)
        assert r['Snew_original_middle_generators_P_slots']==[2,3,4]
        assert r['Snew_additional_original_middle_slot']==inactive
    assert maps==set(retained)and len(maps)==140
    ahkeys=set();ecensus=Counter()
    for r in d['all8232_full_AH_circuit_and_beta_point_maps']:
        aa=r['full_AH_S_coordinates'];beta=r['beta_quotient_coordinates']
        key=tuple(aa),beta;assert key not in ahkeys;ahkeys.add(key)
        assert len(aa)==5 and all(a in range(1,8)for a in aa)and beta in range(1,8)
        assert rank(aa[:4])==3 and not lin(aa[:4],15)
        e=sum(dot(a,beta)<<i for i,a in enumerate(aa))
        assert e==r['original_AH_W_beta_word']and r['original_H_W_zero_count']==5-e.bit_count()
        assert(e&15).bit_count()in(2,4);ecensus[f'{(e&15).bit_count()}_{e>>4}']+=1
    expectedah={(tuple(aa)+(a4,),beta)for aa in product(range(1,8),repeat=4)
                if rank(aa)==3 and not lin(aa,15)for a4,beta in product(range(1,8),repeat=2)}
    assert ahkeys==expectedah and len(ahkeys)==8232 and dict(ecensus)==d['active_H_beta_word_census']
    residualkeys=set()
    for r in d['all896_full_middle_residual_coefficient_identities']:
        e,eta,cb,cr=r['active_H_beta_word'],r['inactive_H_beta_bit'],r['active_C_line_on_old_T'],r['inactive_H_C_on_old_T']
        key=e,eta,cb,cr;assert key not in residualkeys;residualkeys.add(key)
        q=e|(eta<<4);assert r['full_q_symbolic_BH_word']==q
        left=[sum(((e>>i)&1)*((cb>>j)&1)<<i for i in range(4))|((eta*((cr>>j)&1))<<4)for j in range(3)]
        right=[(q if cb>>j&1 else 0)^((1<<4)if eta and((cb^cr)>>j&1)else 0)for j in range(3)]
        assert left==right==r['full_residual_symbolic_BH_words']
    assert residualkeys=={(e,eta,cb,cr)for e in range(1,16)if e.bit_count()in(2,4)
                         for eta,cb,cr in product(range(2),range(8),range(8))}
    livekeys=set()
    for r in d['all3584_original_first_live_budget_cases']:
        e,eta,delta,z=r['active_H_beta_word'],r['inactive_H_beta_bit'],r['active_G_beta_word'],r['original_R_A_W_zero_word']
        key=e,eta,delta,z;assert key not in livekeys;livekeys.add(key)
        zh,zg,zr=5-e.bit_count()-eta,2-delta.bit_count(),z.bit_count()
        assert(zh,zg,zr)==(r['H_W_zero_count'],r['active_G_W_zero_count'],r['R_W_zero_count'])
        assert r['completion_first_live13_allows']==(zh+zg+zr<=5)
    assert livekeys=={(e,eta,delta,z)for e in range(1,16)if e.bit_count()in(2,4)
                     for eta,delta,z in product(range(2),range(4),range(64))}
    assert len(livekeys)==3584
    cross=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json')
    original=cross['all7840_full_original_S_c_physical_geometries'];rone={pair(a,c)for a,c in product(range(1,16),range(1,8))}
    D=span([1,4,128]);census=Counter();geokeys=set();checks=0
    for r in d['all7840_universal_physical_cross_lower_bound_certificates']:
        gi=r['physical_geometry_index'];assert gi not in geokeys;geokeys.add(gi);g=original[gi]
        ab,tb=r['physical_first_AnnS_mod_x_basis'],r['physical_third_T_basis']
        assert ab==g['physical_AnnS_mod_x_basis']and tb==g['physical_T_basis']
        assert r['full_original_S_basis']==g['full_original_AH_S_basis']and r['original_odd_third_W_form']==g['original_c_W_coordinates']
        rows=[sum(A.tau(a,1<<m,t)<<(3*i+j)for i,a in enumerate(ab)for j,t in enumerate(tb))for m in range(8)]
        K=span(rows);rr=rank(rows);assert rr==r['actual_flattening_rank']and K==span(r['actual_pair_image_basis'])
        indices=r['positive_independent_full_middle_coordinate_indices']
        assert len(indices)==len(set(indices))==rr and rank(rows[j]for j in indices)==rr
        J=span(A.image(a,t)for a in ab for t in tb)
        assert rank(J)==rr and J==span(r['actual_full_middle_image_basis'])and D<=J
        assert r['D3_contained_in_actual_middle_image']
        if rr<7:
            rp=K&rone;assert rp==set(r['all_nonzero_rankone_points_in_actual_image'])
            assert rank(rp)==r['rankone_span_dimension']<rr and r['ordinary_rank_lower_bound']==rr+1
            checks+=105
        else:assert rr==7 and r['ordinary_rank_lower_bound']==7
        assert r['six_original_terms_can_only_have_middle_rank5']==(rr==5);census[str(rr)]+=1
    assert geokeys==set(range(7840))and dict(census)==d['physical_cross_flattening_rank_census']=={'5':1008,'6':1344,'7':5488}
    assert checks==d['actual_rankone_membership_checks']==246960
    bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');cells=0
    for tr in bg['all28_actual_simultaneous_transports']:
        fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
        for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);cells+=1
    assert cells==d['actual_transport_coefficient_checks']==14336
    for f in ('selected_B_point_lower6_with_predecessor','two_active_G_C_full_N','two_active_G_A_W_zero_or_beta',
        'same_original_R6_old_and_second_cross_products_are_bases','D3_contained_in_both_full_original_A_R_B_R_spans',
        'all_original_B_R_C_R_W_live','original_A_R_W_zero_slots_retained',
        'new_S_is_original_B_P_plane_plus_sole_inactive_original_B_H','second_cross_is_actual_restriction_not_source5_reorientation'):assert d[f]
    assert d['active_H_count']==4 and d['active_G_count']==2 and d['full_original_A_R_rank']==d['full_original_B_R_rank']==5
    assert d['full_original_A_R_B_R_W_restriction_ranks']==[3,3]
    assert not d['selected_B6_excluded']and not d['whole_P3H5_branch_excluded']and d['global_rank_claim']is None
    assert before=={n:sha(H/n)for n in before}
    out=dict(status='INDEPENDENT_SELECTED_B6_ORIGINAL_H4_G2_TWO_CROSS_NECESSITY_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),
        authenticated_file_pins=430,complete_JSON_vertices=225,complete_full_edges=1169,
        original_B6_supports=1716,retained_original_H4_G2_maps=140,full_H_circuit_beta_cases=8232,
        formal_full_middle_residual_identities=896,complete_first_live_budget_cases=3584,
        all_actual_second_cross_geometries=7840,rankone_membership_tests=246960,actual_transport_coefficients=14336,
        exact_active_full5_restricted1_ranks_and_original_H_support_reduction_reviewed=True,
        h0_uses_small_U_W_pair_span_only=True,
        actual_second_cross_same_R6_identity_does_not_assume_source5_or_selected_A_live13=True,
        all_original_A_R_W_zero_possibilities_retained=True,
        second_cross_rank5_and_six_pair_basis_force_full_A_R5_D3_containment=True,
        original_full_B_R_C_R_W_live_and_A_R_B_R_W_ranks3_preserved=True,
        C_R_upper_five_strengthening_is_separate=True,
        primary_bytes_preserved=True,subject_verifier_not_imported=True,formal_pending=True,
        production_admitted=False,selected_B6_excluded=False,global_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
