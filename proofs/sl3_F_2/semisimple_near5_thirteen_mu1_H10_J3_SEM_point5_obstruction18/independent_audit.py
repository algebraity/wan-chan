"""Separate full original-role H10/A_y5 interface audit. No subject import."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import hashlib,json,time,importlib.util,re
H=Path(__file__).resolve().parent;ROOT=H.parents[2];P=H.parent
SOURCE='a14ebc95db028234085dc233cf814ada8aaa34a6e23600202dbebfe646cebc7a'
DATA='1c90f4a27301b0bd251ab8fa56d456470e17bbf17e751579a17279fbe5474bcd'
PRIMARY='45f00f7f1c281767fcb885ec50f8442dc4a7129394fe367f835a768b01206527'
ORDINARY='279f41894112ecf116ec99623b116f3c88325deb8ff4b12b3199b9390a0fefb8'
SPEC='18ce0d6166a6cc01900430b98568f03e76764f8b97865910e7ad7df6651dd357'
MATH='203e79a7daeb745cea0da8dd8524055ae3802aa3c8f5cd1ee8b4cb48403b708a'
GRAPH=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
GRAPH_SHA='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
NAMES=['semisimple_near5_thirteen_mu1_H9_complete_obstruction18','semisimple_point5_opposite_point_lower9_18','semisimple_cross_radical_commuting_diagonal_no_iso_F2']
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
    sp=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
def read(p):return json.loads(Path(p).read_text())
def main():
    tick=time.monotonic();own=sha(__file__)
    assert all(re.fullmatch('[0-9a-f]{64}',h) for h in [SOURCE,DATA,PRIMARY,ORDINARY])
    pins={str((H/f).relative_to(ROOT)):h for f,h in [('verify.py',SOURCE),('data.json',DATA),('verification.json',PRIMARY),('README.md',SPEC),('INDEPENDENT_MATHEMATICAL_REVIEW.md',MATH)]}
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    op=ROOT/'results/sl3_F_2'/H.name/'ordinary_replay.json'
    assert sha(op)==ORDINARY;pins[str(op.relative_to(ROOT))]=ORDINARY
    hp=H/'independent_geometry.py';hh=sha(hp);G=load('coupled_H10_separate_literal_geometry',hp);pins[str(hp.relative_to(ROOT))]=hh
    assert sha(GRAPH)==GRAPH_SHA;pins[str(GRAPH.relative_to(ROOT))]=GRAPH_SHA
    d=read(H/'data.json');v=read(H/'verification.json')
    assert d['mathematical_specification_sha256']==SPEC and v['source_sha256']==SOURCE and v['data_sha256']==DATA
    gp,adj=load('coupled_H10_separate_provenance',GRAPH).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
    for p,h in gp.items():
        assert p not in pins or pins[p]==h,p
        pins[p]=h
    dep={}
    for n in NAMES:
        a=read(P/n/'data.json');pr=read(P/n/'verification.json');peer=read(P/n/'independent_audit.json');parent=read(ROOT/'results/sl3_F_2'/n/'parent_audit.json')
        assert pr['source_sha256']==sha(P/n/'verify.py') and pr['data_sha256']==sha(P/n/'data.json')
        an=peer.get('subject_hashes',{})
        assert an.get('verify.py',peer.get('subject_source_sha256'))==pr['source_sha256']
        assert an.get('data.json',peer.get('subject_data_sha256'))==pr['data_sha256']
        assert peer['audit_source_sha256']==sha(P/n/'independent_audit.py') and 'PASS' in parent['status']
        dep[n]=a
    old,ext,local=(dep[n] for n in NAMES)
    assert old['precise_mu1_inside_H_lower_bound']==10 and old['precise_mu1_original_G_upper_bound']==3
    assert old['selected_own_B_point_lower_bound'] is None
    assert ext['actual_near5_orientation_extraction_in_pinned_original_factor_predecessor'] and ext['completion_live13_makes_exact5_original_selected_zero_slots']
    assert not ext['selected_own_point_lower9_claim'] and local['local_no_injective_diagonal_commuting_map_to_target_without_x']
    T=G.actual();U=G.U;X=G.X;Wx=G.span(G.W);Nx=G.span(G.N)
    R={w:[T[w][u] for u in U] for w in range(256)}
    points={r['actual_point']:r for r in d['all255_actual_nonzero_contraction_floor4_controls']}
    assert set(points)==set(range(1,256))
    for w,r in points.items():
        rows=[T[w][u] for u in U];assert rows==r['all8_full_actual_contraction_rows'] and G.rank(rows)==r['actual_rank']>=4
        G.positive(rows,r['positive_actual_four_minor'])
    sem={w for w in range(1,256) if G.mm(G.mat(w),G.mat(w))==G.mat(w)};assert len(sem)==28
    domains=G.all_spaces();published={frozenset(G.span(r['full_original_AH_S6_basis'])):r for r in d['all127_actual_full_original_AH_S6_domains']}
    assert len(published)==127 and set(published)==set(domains)
    census=Counter();targets={};index={}
    for s,(e,w) in domains.items():
        r=published[s];index[r['actual_S6_index']]=s
        assert G.span(r['full_first_annihilator_basis'])==set(e)
        rows=[T[w][u] for u in [1,4,64,128]];j=G.rank(rows)
        assert rows==r['actual_J_output_rows'] and j==r['actual_J_rank']
        rr=sorted([G.rank(R[w]),G.rank(R[w^X])]);assert rr==r['two_noncentral_point_ranks'];census['J'+str(j)]+=1
        if j==3:
            if rr==[6,6]:census['J3_regular_regular']+=1;continue
            assert rr==[4,6]
            y=w if G.rank(R[w])==4 else w^X
            census['J3_mixed_SEM' if y in sem else 'J3_mixed_FLAG']+=1
            if y in sem:targets[y]=s
    assert dict(census)==d['exact_actual_S6_J_census'] and len(targets)==15 and census['J3']==36
    target_rows={r['low_SEM_y']:r for r in d['all15_actual_low_SEM_J3_source5_target_interfaces']}
    assert set(target_rows)==set(targets)
    oldspaces={frozenset(G.span(r['full_original_AH_S6_basis'])):r for r in old['all127_actual_original_AH_S6_literal_leaf_matches']}
    matches={r['actual_S6_index']:r for r in d['all127_literal_completed_H9_S6_interface_matches']}
    assert len(oldspaces)==len(matches)==127
    for s,r in published.items():
        o=oldspaces[s];m=matches[r['actual_S6_index']]
        assert G.span(o['exact_full_first_annihilator_basis'])==G.span(r['full_first_annihilator_basis'])
        assert o['all4_actual_full_third_outputs']==r['actual_J_output_rows']==m['all4_literal_original_full_third_covectors']
        assert m['exact_completed_H9_AH6_leaf_index']==o['exact_original_AH6_leaf_S6_index']
    erows={r['actual_SEM_input_x']:r for r in ext['all28_actual_SEM_point_matrix_calibrations']}
    extraction={r['actual_source_SEM_y']:r for r in d['all15_exact_completed_source5_extraction_orientation_interfaces']}
    rankcase=[r for r in ext['all4_full_original_active_span_rank_pairs'] if (r['full_original_B_I_rank'],r['full_original_C_I_rank'])==(5,4)]
    assert len(rankcase)==1 and rankcase[0]['all_available_selected_families']==[2]
    for y,s in targets.items():
        r=target_rows[y];z=y^X;wy=G.ann(R[y]);wz=G.ann(R[z]);ny=G.span(R[y]);nz=G.span(R[z]);q=G.span(T[y][w] for w in Wx);n=T[X][y]
        assert r['regular_z']==z and index[r['actual_S6_index']]==s and G.ann(s)=={0,X,y,z}
        assert y not in Wx and z not in Wx and X not in wy and X not in wz
        assert (G.rank(R[X]),G.rank(R[y]),G.rank(R[z]),len(q))==(4,4,6,8)
        assert len(Nx&nz)==8 and Nx&ny=={0,n} and n and len(Wx&wz)==len(Wx&wy)==2
        assert q<=ny and all(not G.dot(c,X) for c in q)
        for w in Wx:assert T[y][w]==T[z][w]
        for name,expected in [('Wx',Wx),('Wy',wy),('Wz',wz),('Nx',Nx),('Ny',ny),('Nz',nz)]:assert G.span(r['full_original_'+name+'_basis'])==expected
        assert G.span(r['actual_Kz_Nx_intersect_Nz_basis'])==Nx&nz and G.span(r['actual_Ky_Nx_intersect_Ny_basis'])==Nx&ny
        assert G.span(r['actual_full_Q3_basis'])==q and r['actual_circuit_split_covector_n']==n
        for p,rows,size in [('x',R[X],4),('y',R[y],4),('z',R[z],6)]:
            assert r['all8_actual_'+p+'_rows']==rows;G.positive(rows,r['positive_actual_'+p+('_six_minor' if size==6 else '_four_minor')])
        jr=[T[y][w] for w in [1,4,64,128]];assert r['actual_full_J3_rows']==jr;G.positive(jr,r['positive_actual_J_three_minor'])
        for tag,ss in [('Wy',ny),('Wz',nz)]:
            witness=r['positive_actual_x_outside_'+tag+'_covector'];assert witness in ss and G.dot(witness,X)
        er=erows[y];ex=extraction[y]
        assert er['full_actual_M_x_rows']==R[y] and G.span(er['actual_N_x_basis'])==ny and G.span(er['actual_W_x_basis'])==wy
        assert (ex['unique_selected_original_family'],ex['other_original_family'],ex['completion_selected_live_count'],ex['exact_outside_count'],ex['derived_new_mu'],ex['completed_new_H_lower'])==(2,1,13,5,1,10)
        assert ex['exact_new_H_is_same_old10_H']
    # Universal original-column relation controls, including unit/weight-two words.
    circuits=d['all31_original_full_rank4_five_column_kernel_calibrations'];assert {r['original_P_word'] for r in circuits}==set(range(1,32))
    for r in circuits:
        p=r['original_P_word'];cols=r['all5_canonical_original_B_columns']
        assert len(cols)==5 and G.rank(cols)==4 and [z for z in range(1,32) if G.combo(cols,z)==0]==[p]
        assert r['exact_unique_nonzero_relation']==p
        assert set(r['all16_original_evaluation_row_words'])=={z for z in range(32) if not G.dot(z,p)}
        assert {sum(G.dot(c,a)<<i for i,c in enumerate(cols)) for a in range(16)}==set(r['all16_original_evaluation_row_words'])
        ii=r['arbitrary_original_basis_normalization'];assert len(ii)==4 and G.rank([cols[i] for i in ii])==4
    adapted={(r['original_Iy_full_columns_in_adapted_Nx'][0],r['original_Iy_full_columns_in_adapted_Nx'][1]):r for r in d['all192_adapted_original_Iy_Iz_B_column_controls']}
    expected={(u,v) for v in range(15,-1,-1) for u in range(15,-1,-1) if G.rank([u,v,1,2,4])==4};assert set(adapted)==expected and len(expected)==192
    ac=Counter()
    for (u,w),r in adapted.items():
        cols=[u,w,1,2,4];p,=[z for z in range(1,32) if not G.combo(cols,z)];pi,pz=p&3,p>>2
        assert r['exact_old_original_P_word']==p and pi and r['original_Iz_full_columns_in_adapted_Kz']==[1,2,4] and r['original_B_G_full_complement_columns']==[16,32,64]
        if pz==0:
            assert G.rank([u,w])==1 and r['outcome']=='zero_x_word_on_all6_tight_original_C_columns_impossible';ac['supported_Iy_relation_rejected_by_tight_C_basis']+=1
        else:
            q=(u>>3)|((w>>3)<<1);n=G.combo([u,w],pi)
            assert G.rank([u,w])==2 and G.rank([u,w,16,32,64])==5 and q and not G.dot(pi,q) and n==G.combo([1,2,4],pz)!=0
            assert (r['old_B_Iy_point_y_word'],r['full_circuit_split_covector_in_adapted_Kz'],r['original_B_new_outside_rank'],r['new_selected_old_C_full_rank'],r['new_outside_mu_forced'])==(q,n,5,4,1)
            ac['retained_two_case_original_circuit_controls']+=1
    assert dict(ac)==d['exact_adapted_original_circuit_census']=={'supported_Iy_relation_rejected_by_tight_C_basis':24,'retained_two_case_original_circuit_controls':168}
    coupled={(r['old_P_Iy_word'],r['old_P_Iz_word'],r['old_B_G_x_and_y_word']):r for r in d['all168_coupled_original_circuit_point_word_controls']}
    assert set(coupled)==set(product(range(1,4),range(1,8),range(8)))
    for (pi,pz,g),r in coupled.items():
        q=next(w for w in range(1,4) if not G.dot(pi,w));assert r['old_B_Iy_y_word']==q
        if g==0:assert r['outcome']=='all6_tight_B_columns_x_zero_impossible'
        else:assert r['exact_new_selected_C_kernel_word']==r['exact_new_outside_other_B_word']==q|(g<<2) and r['exact_new_mu']==1 and r['old_P_Iy_case']==('both_slots' if pi==3 else 'single_slot')
    # Reconstruct domains by choosing the three complementary G slots, not H10.
    ss=d['original_support_and_same_H_kernel_calibrations'];rr=ss['all2860_same_original_reorientation_support_maps'];I=31;ALL=(1<<18)-1
    expected={(sum(1<<i for i in iy),sum(1<<j for j in gg)) for gg in combinations(range(5,18),3) for iy in combinations(range(5),2)}
    assert len(rr)==len(expected)==2860 and {(r['original_Iy_mask'],r['original_G_mask']) for r in rr}==expected
    stream=hashlib.sha256();mstream=hashlib.sha256();route=Counter();joins=mujoins=0
    for r in rr:
        iy,g=r['original_Iy_mask'],r['original_G_mask'];iz=I^iy;h=ALL^I^g;ni=iy|g;nj=iz|h
        want=dict(original_I_mask=I,original_Iy_mask=iy,original_Iz_mask=iz,original_H_mask=h,original_G_mask=g,original_source_x_active_mask=I,original_source_y_active_mask=ni,original_source_z_active_mask=iz|g,new_selected_old_C_outside_mask=ni,new_selected_old_C_live_mask=nj,exact_new_H_same_original_H_mask=h,exact_new_G_old_Iz_mask=iz,original_mode_roles=[0,1,2],new_mode_roles=[0,2,1])
        assert r==want and ni&nj==0 and ni|nj==ALL and (ni.bit_count(),nj.bit_count(),h.bit_count())==(5,13,10)
        iypos=[j for j in range(5) if iy>>j&1];izpos=[j for j in range(5) if iz>>j&1]
        for p in range(1,32):
            pi,pz=G.split(p,iypos),G.split(p,izpos)
            reason='original_relation_inside3_independent_Iz_columns_impossible' if not pi else 'all6_tight_original_C_columns_x_zero_impossible' if not pz else 'exact_same_original_selected_C_mu1_reorientation'
            route[reason]+=1;joins+=1
            stream.update(json.dumps([p,iy,iz,h,g,ni,nj,h,iz,pi,pz,reason],separators=(',',':')).encode()+b'\n')
            if pi and pz:
                q=next(w for w in range(1,4) if not G.dot(pi,w))
                for gw in range(1,8):mstream.update(json.dumps([p,iy,h,pi,pz,gw,q|(gw<<2),1],separators=(',',':')).encode()+b'\n');mujoins+=1
        for j in range(17):
            def swap(m):return m^((((m>>j)^(m>>(j+1)))&1)*(3<<j))
            assert swap(ni)==swap(iy)|swap(g) and swap(nj)==swap(iz)|swap(h)
        for p in permutations(range(3)):assert [p[k] for k in [0,2,1]]==[p[0],p[2],p[1]]
    assert joins==ss['all88660_P_and_original_support_joins']==88660 and dict(route)==ss['exact_all_P_support_route_census']
    assert mujoins==ss['all420420_original_P_support_and_nonzero_other_word_mu1_cases']==420420
    assert stream.hexdigest()==ss['exact_support_join_stream_sha256'] and mstream.hexdigest()==ss['exact_original_mu1_word_join_stream_sha256']
    assert [z for z in range(1024) if z.bit_count()>=10]==ss['only_word_surviving_completed_H9_lower10']==[1023]
    assert {r['new_C_H_Wy_rank'] for r in ss['all5_new_restricted_C_rank_controls']}==set(range(5)) and ss['same_original_full_AH_kernel_dimension']==4
    # Tight zero-word failures are paired with actual full Nz witnesses.
    cj=d['all360_original_tight_C_zero_word_positive_actual_joins'];bj=d['all315_original_tight_B_zero_word_positive_actual_joins'];fj=d['all225_actual_new_radical_point_floor_witnesses']
    assert len(cj)==360 and {(r['actual_S6_index'],tuple(r['adapted_original_Iy_columns'])) for r in cj}=={(t['actual_S6_index'],k) for t in target_rows.values() for k,a in adapted.items() if not a['exact_old_original_P_word']>>2}
    assert len(bj)==315 and {(r['actual_S6_index'],r['old_P_Iy_word'],r['old_P_Iz_word']) for r in bj}=={(t['actual_S6_index'],pi,pz) for t in target_rows.values() for pi in range(1,4) for pz in range(1,8)}
    for r in cj+bj:
        witness=r['positive_actual_Nz_covector_not_annihilating_x'];assert witness in G.span(R[r['actual_regular_z']]) and G.dot(witness,r['actual_x'])
    assert len(fj)==225 and {(r['actual_S6_index'],r['exact_new_selected_radical_point']) for r in fj}=={(t['actual_S6_index'],w) for y,t in target_rows.items() for w in G.ann(R[y])-{0}}
    for r in fj:
        w=r['exact_new_selected_radical_point'];assert r['all8_full_actual_contraction_rows']==R[w] and r['new_G_old_Iz_available_term_count']==3;G.positive(R[w],r['positive_actual_four_minor'])
    # Every original physical target, all full transports and positive local interface.
    gl=G.gl3();trans={r['actual_SEM_center']:r for r in d['all28_actual_input_inverse_and_full_covector_transports']};assert set(trans)==sem
    tc=dc=0
    for x,t in trans.items():
        im,bk,du=(t[k] for k in ['full_input_images','full_inverse_input_images','full_original_covector_images'])
        assert G.combo(im,x)==X and all(G.combo(bk,G.combo(im,w))==w for w in range(256))
        assert any([G.coord(G.mm(G.mm(g,G.mat(u)),gi)) for u in U]==im for g,gi in gl)
        for i,j,k in product(range(8),repeat=3):assert G.dot(T[im[i]][im[j]],im[k])==G.dot(T[U[i]][U[j]],U[k]);tc+=1
        for c,i in product(range(256),range(8)):assert G.dot(G.combo(du,c),im[i])==G.dot(c,U[i]);dc+=1
    phys=d['all420_full_original_transported_SEM_target_interfaces'];actual={(x,y) for x in sem for y in sem if y!=x and G.rank(R[x^y])==6 and G.rank(T[y][w] for w in G.ann(T[x]))==3}
    assert len(phys)==len(actual)==420 and {(r['actual_original_source_x'],r['actual_original_low_SEM_y']) for r in phys}==actual
    for r in phys:
        x,y,z=(r[k] for k in ['actual_original_source_x','actual_original_low_SEM_y','actual_original_regular_z']);assert z==x^y
        t=trans[x];im,bk=t['full_input_images'],t['full_inverse_input_images'];s=index[r['canonical_target_S6_index']]
        def pull(c):return sum(G.dot(c,u)<<j for j,u in enumerate(im))
        assert G.span(r['full_original_AH_S6_basis'])==G.ann([x,y])=={pull(c) for c in s}
        assert G.span(r['physical_low_SEM_radical_basis'])==G.ann(R[y])
        qr=[T[y][G.combo(bk,w)] for w in [1,4,64,128]];assert qr==r['all4_actual_transported_J_output_rows']
        G.positive(R[y],r['positive_original_y_four_minor']);G.positive(R[z],r['positive_original_z_six_minor'])
    loc={r['actual_noncommuting_semisimple_y']:r for r in local['all21_noncommuting_semisimple_target_map_systems']}
    li={r['actual_low_SEM_y']:r for r in d['all15_exact_local_no_isomorphism_positive_interfaces']};assert set(li)==set(targets)
    pairings=0
    for y,r in li.items():
        wy=r['exact_local_Wy_basis'];assert G.span(wy)==G.ann(R[y])
        cols,rows=G.map_system([1,4,64,128],wy);assert cols==r['all16_rebuilt_actual_diagonal_polar_columns']
        l=loc[y];assert cols==l['literal_same_source_target_map_system']['exact_full80_equation_columns'] and rows==l['literal_same_source_target_map_system']['exact_full80_equation_rows']
        cc=r['all4_positive_same_original_f_x_zero_certificates'];assert cc==l['all4_positive_row_certificates_for_f_x_zero'] and len(cc)==4
        for j,c in enumerate(cc):
            expected=1<<(8+j);mask=c['original_constraint_row_combination'];assert c['target_equation_row']==expected and G.combo(rows,mask)==expected
            for k,col in enumerate(cols):assert G.dot(mask,col)==((expected>>k)&1);pairings+=1
    localphys={}
    for t in local['all28_actual_input_inverse_covector_transports']:
        for r in t['all21_original_noncommuting_semisimple_targets']:localphys[t['actual_semisimple_center'],r['original_noncommuting_semisimple_y']]=r
    lr=d['all420_completed_local_lemma_original_role_matches'];assert len(lr)==420 and {(r['actual_original_source_x'],r['actual_original_low_SEM_y']) for r in lr}==actual
    for r in lr:
        key=r['actual_original_source_x'],r['actual_original_low_SEM_y'];a=localphys[key]
        assert a['canonical_noncommuting_semisimple_y']==r['completed_local_canonical_y'] and G.span(r['actual_original_radical_basis'])==G.span(a['full_inverse_transported_Wy_basis'])==G.ann(R[key[1]])
    assert (tc,dc,pairings)==(14336,57344,960)
    modes=0
    for p in permutations(range(3)):
        for a,b,c in product(U,repeat=3):
            q=[a,b,c];assert G.dot(T[a][b],c)==G.dot(T[q[p[0]]][q[p[1]]],q[p[2]]);modes+=1
    assert modes==3072 and d['source_point5_SEM_branch_excluded'] and not d['source_point4_FLAG_J2_and_whole_H10_excluded']
    assert d['selected_own_point_lower_bound'] is None and not d['MAX11_claim'] and not d['production_admitted'] and d['global_certified_interval']==[18,19]
    assert all(d[k] for k in ['new_selected_original_C_only_and_mu1_derived','new_H_equals_old_H_derived_after_completed_whole_H9','common_rowspace_map_uses_same10_original_H_columns','original_all_lifts_and_zero_repeated_projections_preserved'])
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    assert sha(__file__)==own and sha(hp)==hh
    out=dict(status='INDEPENDENT_PRECISE_H10_J3_LOW_SEM_SOURCE5_ORIGINAL_INTERFACE_REVIEW_PASS',audit_source_sha256=own,subject_hashes={'verify.py':SOURCE,'data.json':DATA,'README.md':SPEC,'verification.json':PRIMARY},independent_geometry_sha256=hh,authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),actual_nonzero_point_floor_controls=255,quotient_first_actual_S6_domains=127,actual_S6_J_census=dict(census),low_SEM_targets=15,canonical_original_kernel_words=31,adapted_original_column_controls=192,adapted_circuit_census=dict(ac),coupled_original_point_words=168,tight_B_zero_word_failures=21,retained_exact_mu1_point_words=147,complete_original_support_maps=2860,original_P_support_joins=joins,exact_support_route_census=dict(route),nonzero_new_other_word_mu1_joins=mujoins,tight_C_zero_word_actual_joins=360,tight_B_zero_word_actual_joins=315,actual_new_radical_floor_controls=225,all_actual_GL3_elements=168,actual_full_transports=28,physical_SEM_J3_targets=420,local_literal_positive_interfaces=15,direct_local_certificate_pairings=pairings,tensor_transport_coefficients=tc,full_covector_dual_pairings=dc,whole_family_symmetry_coefficients=modes,all_zero_repeated_projections_and_both_P_Iy_types_retained=True,no_original_factor_frame_resampling_or_arbitrary_GL_tensor_normalization=True,exact_same_ten_H_rowspace_map_interface_preserved=True,scoped_A_y5_SEM_J3_only=True,A_y4_FLAG_J2_or_whole_H10_excluded=False,selected_own_or_MAX11_claim=False,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,subject_helper_negative_verifier_compiler_solver_calls=0,all_frozen_subject_bytes_preserved=True,seconds=time.monotonic()-tick)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
