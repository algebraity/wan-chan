"""Fresh separate H11/AH6 original-factor, full-frame and interface audit.
Only own arithmetic/frame/provenance helpers execute; no child negative runs.
"""
from pathlib import Path
from itertools import product,permutations,combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];P=H.parent;RESULTS=ROOT/'results/sl3_F_2'
SEM='semisimple_minimal12_exclusion18';SMALL='semisimple_near5_thirteen_zero_mu_small_support18'
Z8='semisimple_near5_thirteen_zero_mu_point8_obstruction18';Z9='semisimple_near5_thirteen_zero_mu_point9_obstruction18'
MU='semisimple_near5_thirteen_mu1_H9_complete_obstruction18'
SUBJECT={
 'README.md':'ba12e88e14e8d4eee36a52fbf40477e01c03980133946571d9271145f36676f0',
 'CALIBRATION_PLAN.md':'8d8ba821d216ee101c34a7fae986730ee583ae5853ab8ca2aae8b3ce31a7a529',
 'SECOND_MATHEMATICAL_REVIEW.md':'d23aacad43597eb4e78d983362b6239c621c99ee635f5cb23cecaf3d8979bb8e',
 'INDEPENDENT_MATHEMATICAL_REVIEW.md':'36da6f4fbf9e6874358d821d587f6b78a4718e8290d66f55b99eb08efbf55213',
 'SECOND_SOURCE_MATHEMATICAL_REVIEW.md':'11cef0a047a056c38e8aef0857c20f65910c835ae74e3b540f4a462102753a64',
 'INDEPENDENT_SOURCE_MATHEMATICAL_REVIEW.md':'4c74d8431cab5009c5694e951ce2892b1c64a8e7626fd7312e58da4eea737b73',
 'arithmetic.py':'b489769b34323c517f89849af6468c410d0f504850d6e4376ae79dcf52ef98b7',
 'positive_cartan_frames.py':'a4545f953a07d8d0076546654667dedd1105b6904e3e3d519da17a40f39d3057',
 'dependency_graph.py':'24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79',
 'completed_inputs.json':'a7f34cc627776627bb58ef772a2966a4257dc047d4f63a48807fe1ce6d5b0753',
 'verify.py':'8d647088260e0822803ce7183b4d25462d3a678ec85c3419d1f72086da0e59ff',
 'PRE_FREEZE_SOURCE_REVIEW.json':'51b41f84b20e2f1d4f8a7e86e889b06c92a73b333bdcf6ea81cfd844b17b7d8e',
 'data.json':'2a56dafc882f45a6d0b77a6b43d05e9cf2b9663f377a07885f995f528716c652',
 'verification.json':'d7ca66f9cfd325761b03e24f10bcb6e043e30dcbc777c26b3e1ee21952a4cd9d',
 'ORDINARY_REPLAY.md':'c20e0745a7d9bdaa908c244b21c7e07465ac4b9b6c26bac801cca4579f15a3f5'}
HELPERS={'independent_geometry.py':'58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205',
 'independent_provenance.py':'c91f4654fbc6b00e2fe3a669be4c6fe2608b50a6ab068dfa36acb14c8f851d5e',
 'independent_frames.py':'6cf8f0d44bd8c3fc77897f42ff0c9e5f2b0403e49bab19d0acf775d994c4e9f1'}
ORDINARY='6455efec25a13d5f69a401c84fbaa77f655b892e1ccad3b248729d0e3cbd0c92'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def sem(r):return {k:v for k,v in r.items() if k!='seconds'}
def load(n):
    s=importlib.util.spec_from_file_location(n,H/(n+'.py'));m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def minor(G,rows,r):
    ri,ci=r['row_indices'],r['column_indices'];assert len(ri)==len(ci)==len(set(ri))==len(set(ci))
    q=[sum((rows[i]>>j&1)<<k for k,j in enumerate(ci)) for i in ri]
    assert q==r['literal_square_rows'] and G.rank(q)==len(ri) and r['determinant_F2']==1

def children(manifest):
    pins=manifest['immutable_dependencies'];assert len(pins)==69 and set(manifest['packages'])=={SEM,SMALL,Z8,Z9,MU}
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    history=manifest['positive_arithmetic_source_history_only'];assert history['source_code_copied_as_pure_arithmetic_only'] and not history['H10_negative_conclusion_used'] and not history['negative_verifier_or_compute_imported_or_executed']
    assert pins[history['path']]==history['sha256'];out={}
    for name,a in manifest['packages'].items():
        home=P/name;result=RESULTS/name;prefix=str(home.relative_to(ROOT))+'/'
        for f,k in [('verify.py','source_sha256'),('data.json','data_sha256'),('verification.json','primary_sha256'),('independent_audit.py','peer_source_sha256'),('independent_audit.json','peer_receipt_sha256')]:assert pins[prefix+f]==a[k] and sha(home/f)==a[k]
        assert sha(result/'parent_audit.json')==a['restored_parent_sha256']
        d=read(home/'data.json');v=read(home/'verification.json');q=read(home/'independent_audit.json');parent=read(result/'parent_audit.json')
        assert v['status'].endswith('PASS') and q['status'].endswith('PASS')
        assert v['data_sha256']==a['data_sha256'] and v.get('source_sha256',v.get('verifier_sha256'))==a['source_sha256']
        assert q.get('subject_data_sha256',q.get('data_sha256'))==a['data_sha256'] and q.get('subject_source_sha256',q.get('primary_source_sha256'))==a['source_sha256']
        assert q.get('audit_source_sha256',q.get('independent_source_sha256'))==a['peer_source_sha256']
        assert parent['status']=='MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
        if a['parent_schema']=='legacy_embedded_primary_and_independent':
            assert parent['mathematical_argument_read_and_reviewed'] and parent['frozen_receipts_preserved'] and parent['semantic_receipts_unchanged']
            assert sem(parent['primary'])==sem(v) and sem(parent['independent'])==sem(q);pinned=parent['pins']
        else:
            assert a['parent_schema']=='explicit_runs' and parent['historical_frozen_bytes_and_receipts_preserved']
            assert parent['full_primary_specification_source_helpers_and_peer_read'] and parent['full_mathematical_original_factor_scope_review_pass']
            assert len(parent['runs'])==2 and all(r['complete_semantic_receipt_match'] for r in parent['runs']);pinned=parent['frozen_pins']
            ordinary=read(result/'ordinary_replay.json');assert ordinary['full_frozen_payload_regenerated_and_equal'] and ordinary['JSON_roundtrip_guard_passed'] and ordinary['historical_primary_verification_bytes_unchanged']
        for f,h in pinned.items():assert pins[prefix+f]==h
        out[name]=d
    assert out[SEM]['inherited_ordinary_SEM_restriction_lower']==12 and len(out[SEM]['all84_ownSEM_live13_instances'])==84
    assert not out[SEM]['ordinary_SEM_restriction_rank13_claim'] and not out[SEM]['solver_result_used_as_premise']
    assert 'weights5,6,7 excluded' in out[SMALL]['scope'] and out[Z8]['complete_precise_zero_mu_otherC8_exclusion'] and out[Z8]['precise_zero_mu_other_C_point_lower_bound']==9
    assert 'exclude precise zero-mu Cx9' in out[Z9]['scope'] and out[MU]['complete_precise_mu1_H9_original_factor_exclusion'] and out[MU]['precise_mu1_inside_H_lower_bound']==10 and out[MU]['selected_own_B_point_lower_bound'] is None
    formal=read(ROOT/'lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json');parent=read(RESULTS/'flag_near5_exclusion18/actual_parent_audit.json')
    assert formal['status']=='ACTUAL_UNIVERSAL_NO_FLAG_FIVE_AND_FLAG_LIVE_FOURTEEN_LEAN_VERIFIED'
    assert 'Sl3Rank.Sl3.FlagNoFive.all_weights_ne_five' in formal['theorems'] and formal['axiom_count']==len(parent['qualified_axioms'])==74
    assert sorted(formal['qualified_axioms'])==sorted(parent['qualified_axioms']) and formal['new_native_premises']==parent['new_native_premises']==0
    assert parent['actual_no_FLAG_five_complete'] and parent['original_frozen_composition_receipt_preserved']
    assert formal['formal_source_hashes']['lean/sl3_F_2/flag_near5_exclusion18/Main.lean']==pins['lean/sl3_F_2/flag_near5_exclusion18/Main.lean']
    return out

def planes(G,T,d):
    sems={v for v in range(1,256) if G.mm(G.mat(v),G.mat(v))==G.mat(v)};flags={v for v in range(1,256) if not any(G.mm(G.mat(v),G.mat(v)))}
    assert len(sems)==28 and len(flags)==21
    records=d['all127_actual_original_S6_planes_and_fresh_H11_routes'];assert len(records)==127
    expected=G.all_spaces();seen=set();census=Counter();index={};Nx=G.span(T[64][u] for u in G.U)
    for r in records:
        E=frozenset([0]+r['actual_E2_nonzero_points']);S=frozenset(G.ann(E));assert S in expected and expected[S][0]==E and E not in seen;seen.add(E)
        v=min(E-{0,64});z=v^64;rows=[T[v][w] for w in [1,4,64,128]];j=G.rank(rows)
        assert G.span(r['actual_original_S6_basis'])==S and rows==r['actual_small_full_outputs'] and j==r['actual_small_image_rank']
        minor(G,rows,r['positive_full_output_minor']);ranks=[G.rank(T[t][u] for u in G.U) for t in [v,z]]
        assert ranks==r['actual_non_source_point_ranks']
        if j>2:route='ACTUAL_FULL_THIRD_IMAGE_RANK_EXCEEDS_TWO_ORIGINAL_G'
        elif v in sems and z in sems:route='CARTAN_FRESH_ELEVEN_H_COUNT_ARGUMENT';assert T[64][v]==0 and r['Cartan_two_active_G_target']
        elif ranks==[6,6]:route='REGULAR_REGULAR_POINT_FLOORS_12_EXCEED_ORIGINAL_ACTIVITY9'
        elif sorted(ranks)==[4,6]:route='FLAG_REGULAR_POINT_FLOORS_10_EXCEED_ORIGINAL_ACTIVITY9';assert (v in flags)!=(z in flags)
        else:route='NONCOMMUTING_FLAG5_OR_FULL_Ns_QUOTIENT_CONTRADICTION';assert T[64][v] and ((v in flags and z in sems) or (z in flags and v in sems))
        assert r['exact_fresh_H11_original_factor_route']==route;index[E]=r;census[route]+=1
    assert census==d['exact_fresh_actual_plane_routes']=={'ACTUAL_FULL_THIRD_IMAGE_RANK_EXCEEDS_TWO_ORIGINAL_G':114,'CARTAN_FRESH_ELEVEN_H_COUNT_ARGUMENT':3,'REGULAR_REGULAR_POINT_FLOORS_12_EXCEED_ORIGINAL_ACTIVITY9':1,'FLAG_REGULAR_POINT_FLOORS_10_EXCEED_ORIGINAL_ACTIVITY9':3,'NONCOMMUTING_FLAG5_OR_FULL_Ns_QUOTIENT_CONTRADICTION':6}
    controls=d['all6_noncommuting_full_Q_Ns_T_quotient_controls'];assert len(controls)==6;seen=set()
    for r in controls:
        s,f=r['actual_SEM_s'],r['actual_FLAG_f'];E=frozenset([0,64,s,f]);assert E in index and E not in seen;seen.add(E)
        assert s in sems and f in flags and s^f==64 and T[64][s]
        Q=G.span(T[s][w] for w in G.W);Ns=G.span(T[s][u] for u in G.U)
        assert G.span(r['full_actual_Q2_basis'])==Q<=Nx and len(Q)==4 and G.span(r['full_actual_Ns_basis'])==Ns
        # The published minor refers to the producer's actual chosen row basis.
        # Reconstruct its highest-pivot basis without importing its arithmetic.
        pp={}
        for v in sorted(list(r['full_actual_Ns_basis'])+[2,8,16,32]):
            while v:
                k=v.bit_length()-1
                if k in pp:v^=pp[k]
                else:pp[k]=v;break
        minor(G,[pp[k] for k in sorted(pp,reverse=True)],r['positive_Nx_plus_Ns_rank6_minor'])
        assert G.rank(Nx|Ns)==6 and len(Ns)==16
        cs=set();assert len(r['all128_actual_full_T_quotient_controls'])==128
        for a in r['all128_actual_full_T_quotient_controls']:
            c=a['original_full_common_C'];assert G.dot(c,64) and c not in cs;cs.add(c)
            V=G.span(a['full_T_basis']);assert V==G.span(list(Nx)+[c]) and len(V)==32 and not Ns<=V
            assert a['actual_Ns_mod_Nx_dimension']==2 and a['full_T_mod_Nx_dimension']==1
        assert cs=={c for c in range(256) if G.dot(c,64)}
        assert r['full_Q_contained_in_Nx'] and r['FLAG_five_uses_completed_original_source_A_theorem'] and r['SEM5_FLAG4_uses_full_Ns_not_subset_T_contradiction']
    assert seen=={e for e,r in index.items() if r['exact_fresh_H11_original_factor_route']=='NONCOMMUTING_FLAG5_OR_FULL_Ns_QUOTIENT_CONTRADICTION'}
    return sems,index

def counts_supports(G,d):
    words={};wc=Counter()
    for iw,gw in product(range(32),range(4)):
        g=gw.bit_count();a,b=iw.bit_count()+g,5-iw.bit_count()+g
        route='ACTUAL_Q2_FORCES_BOTH_ORIGINAL_G_ACTIVE_AND_FULL_CG_BASIS' if g<2 else 'ACTUAL_RANK_FOUR_POINT_FLOOR' if min(a,b)<4 else 'EXACT_TIGHT_FOUR_AND_FIVE_CARTAN_POINT_LABELS'
        if route.startswith('EXACT_'):assert g==2 and a+b==9 and sorted([a,b])==[4,5]
        words[iw,gw]=dict(original_I_v_word=iw,original_G_v_word=gw,original_A_v=a,original_A_v_plus_x=b,exact_original_route=route);wc[route]+=1
    assert list(words.values())==d['all128_original_I5_G2_point_activity_words'] and dict(wc)==d['point_activity_route_census']
    maps=[];joins=[];supported=0
    for Iy in combinations(range(5),2):
        Iz=[i for i in range(5) if i not in Iy];outside=Iz+[16,17];live=list(Iy)+list(range(5,16))
        maps.append(dict(old_original_Iy=list(Iy),old_original_Iz=Iz,old_original_H=list(range(5,16)),old_original_G=[16,17],new_same_original_outside_I_prime=outside,new_same_original_selected_live_J_prime=live,new_original_source_selected_other_roles=['oldA','oldB','oldC'],new_kernel_P_support_positions=[0,1,2],inactive_G_slot_exists=False))
        for p in range(1,32):
            order=list(Iy)+Iz;new=sum((p>>k&1)<<i for i,k in enumerate(order));ok=not new&3;P3=new>>2
            assert ok==all(not p>>i&1 for i in Iy)
            if ok:assert P3 and P3.bit_count()==p.bit_count();supported+=1
            joins.append(dict(original_Iy=list(Iy),original_P_word=p,exact_original_route='SAME_OLD_P_SUPPORTED_ON_Iz' if ok else 'FULL_TIGHT_CIy_X_ZERO_VS_PI_ONE',new_P_word_when_supported=P3 if ok else None))
    assert maps==d['all10_exact_original_new_outside_and_live_maps'] and joins==d['all310_original_Iy_P_circuit_support_joins'] and supported==70
    controls={};cc=Counter()
    for mu,hword,P3 in product(range(2),range(2047,-1,-1),range(7,0,-1)):
        p,h=P3.bit_count(),hword.bit_count();inside=11-h;Cz=p*mu+inside;Cy=p*(1-mu)+h
        if h>=2:code=0 if mu else 1;assert inside<10 and (mu or Cz<10)
        elif mu:code=2;assert Cy<=1<4
        else:code=3;assert Cy<=p+1<p+3
        controls[P3,hword,mu]=[P3,hword,mu,inside,Cz,Cy,code];cc[str(code)]+=1
    got=d['all28672_labeled_ELEVEN_H_mu_P_count_controls'];assert len(got)==len(controls)==28672 and {tuple(r[:3]):r for r in got}==controls
    assert dict(cc)==d['fresh_count_contradiction_census']=={'0':14252,'1':14252,'2':84,'3':84}
    assert d['exact_new_count_control_schema']==['original_P_on_Iz_word','old_ELEVEN_H_y_word','new_mu','inside_H_prime_EQUALS_11_minus_h_y','total_C_z','total_C_y','contradiction_code']
    records=d['all2418_original_P_H11_G2_whole_slot_support_maps'];assert len(records)==2418;seen=set();digest=hashlib.sha256()
    for r in records:
        p=r['original_nonzero_P_word'];hs=tuple(r['original_H']);gs=sorted(set(range(5,18))-set(hs));key=p,hs
        assert key not in seen and p in range(1,32) and len(hs)==11 and tuple(sorted(hs))==hs;seen.add(key)
        order=list(range(5))+list(hs)+gs;assert r['original_I']==list(range(5)) and r['original_G']==gs and r['canonical_to_original_whole_slot_order']==order and sorted(order)==list(range(18))
        expected=[dict(original_Iy=m['old_original_Iy'],exact_same_original_new_outside=[order[i] for i in m['new_same_original_outside_I_prime']],exact_same_original_new_selected_live=[order[i] for i in m['new_same_original_selected_live_J_prime']]) for m in maps]
        assert r['all10_exact_same_original_reorientations']==expected;digest.update(json.dumps(r,sort_keys=True,separators=(',',':')).encode()+b'\n')
    assert seen=={(p,hs) for p in range(1,32) for hs in combinations(range(5,18),11)} and digest.hexdigest()==d['exact_support_stream_sha256']

def transports(G,T,d,sems,canonical,sem13):
    records=d['all28_actual_input_inverse_full_original_covector_transports'];assert len(records)==28
    semindex={(r['SEM_input'],r['selected_mode']):r for r in sem13['all84_ownSEM_live13_instances']}
    roles={r['actual_tight_y']:r for r in d['all6_ordered_Cartan_tight_y_new_source_z_roles']};seen=set();incidences=set();pairs=set();tc=dc=0
    def mat9(w):return tuple(w>>i&1 for i in range(9))
    for r in records:
        x=r['actual_old_source'];im=r['full_input_map'];back=r['full_inverse_input_map'];dual=r['full_original_covector_map']
        assert x in sems and x not in seen;seen.add(x);assert len(im)==len(back)==len(dual)==256 and im[64]==x
        assert len(set(im))==len(set(back))==len(set(dual))==256 and all(back[im[v]]==v for v in range(256))
        g,gi=mat9(r['physical_conjugating_matrix']),mat9(r['physical_inverse_matrix']);assert G.mm(g,gi)==G.mm(gi,g)==(1,0,0,0,1,0,0,0,1)
        for v in range(256):assert im[v]==G.coord(G.mm(G.mm(g,G.mat(v)),gi))
        for c,u in product(range(256),G.U):assert G.dot(dual[c],im[u])==G.dot(c,u);dc+=1
        for a,b,c in product(G.U,repeat=3):assert G.dot(T[im[a]][im[b]],im[c])==G.dot(T[a][b],c);tc+=1
        ps=r['all127_actual_plane_bindings'];assert len(ps)==127
        for p in ps:
            E=frozenset([0]+p['actual_E2_nonzero_points']);K=frozenset(back[v] for v in E);z=canonical[K];assert (x,E) not in incidences;incidences.add((x,E))
            assert x in E and G.span(p['full_original_S6_basis'])==G.ann(E) and {back[v] for v in E}=={0,*z['actual_E2_nonzero_points']}
            assert {dual[v] for v in G.span(z['actual_original_S6_basis'])}==G.span(p['full_original_S6_basis'])
            q=G.span(T[min(E-{0,x})][im[w]] for w in [1,4,64,128]);assert q==G.span(p['actual_Q_basis'])=={dual[v] for v in G.span(z['actual_small_full_outputs'])}
            assert p['exact_fresh_H11_original_route']==z['exact_fresh_H11_original_factor_route']
        bs=r['all6_same_original_tight_new_source_bindings'];assert len(bs)==6;local=set()
        for b in bs:
            y,z=b['actual_tight_y'],b['actual_new_source_z'];cy=b['canonical_tight_y'];assert cy in roles and cy not in local;local.add(cy)
            assert b['actual_old_source']==x and (y,z)==(im[cy],im[cy^64]) and y^z==x and y in sems and z in sems and not T[x][y]
            assert b['all10_same_original_Iy_role_map_indices']==list(range(10)) and b['completed_analytic_SEM13_selected_old_B_instance']==[z,1]
            for mode in range(3):
                a=semindex[z,mode];assert a['necessary_live_lower']==13 and G.span(a['radical_basis'])==G.ann(T[z][u] for u in G.U)
            pairs.add((x,y))
    assert seen==sems and len(incidences)==3556 and pairs=={(x,y) for x,y in product(sems,repeat=2) if x!=y and not T[x][y] and x^y in sems} and len(pairs)==168
    assert tc==14336 and dc==57344
    assert d['all6_whole_original_family_roles']==[list(p) for p in permutations(range(3))]
    for p in permutations(range(3)):
        for a in product(G.U,repeat=3):assert G.dot(T[a[p[0]]][a[p[1]]],a[p[2]])==G.dot(T[a[0]][a[1]],a[2])

def main():
    start=time.monotonic();dest=H/'independent_verification.json';assert not dest.exists()
    for f,h in {**SUBJECT,**HELPERS}.items():assert sha(H/f)==h,f
    op=RESULTS/H.name/'ordinary_replay.json';assert sha(op)==ORDINARY
    d=read(H/'data.json');v=read(H/'verification.json');ordinary=read(op)
    assert d==json.loads(json.dumps(d)) and d['source_sha256']==v['source_sha256']==SUBJECT['verify.py'] and d['proof_sha256']==v['proof_sha256']==SUBJECT['README.md'] and v['data_sha256']==SUBJECT['data.json']
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['complete_computed_payload_rebuilt_and_compared'] and ordinary['full_receipts_equal_except_seconds'] and sem(ordinary['full_ordinary_receipt'])==sem(v)
    for f,h in ordinary['frozen_sha256'].items():assert SUBJECT[f]==h
    manifest=read(H/'completed_inputs.json');c=children(manifest);G=load('independent_geometry');F=load('independent_frames');PG=load('independent_provenance');T=G.actual()
    assert d['literal_matrix_basis']==[sum(b<<i for i,b in enumerate(G.mat(u))) for u in G.U] and d['all512_actual_trace_coefficients']==[[T[a][b] for b in G.U] for a in G.U]
    assert d['actual_trace_Gram_rows']==[sum(G.tr(G.mm(G.mat(a),G.mat(b)))<<j for j,b in enumerate(G.U)) for a in G.U]
    sems,index=planes(G,T,d);frames=F.audit(G,T,d,minor);counts_supports(G,d);transports(G,T,d,sems,index,c[SEM])
    seed=dict(manifest['immutable_dependencies']);seed[str((H/'completed_inputs.json').relative_to(ROOT))]=SUBJECT['completed_inputs.json'];assert seed==d['immutable_dependencies']
    graph=PG.audit(ROOT,seed,d['declared_dependency_graph'],H/'dependency_graph.py')
    expected=dict(actual_S6_planes=127,positive_output_scalar_coefficients=127*32,output_rank3_or4_deficits=114,rank2_planes=13,Cartan_planes=3,FLAG_regular_planes=3,regular_regular_planes=1,noncommuting_planes=6,
        full_noncommuting_quotient_controls=6*128,ordered_Cartan_roles=6,original_full_BI_frames=1512,full_shared_C_lifts=193536,essential_full_source_readouts=3024,coupled_full_tight_G_pairs=216,exact_new_outside_full_frames=9072,
        exact_new_source_scalar_coefficients=9072*64,new_source_shared_full_C_lift_coverage=9072*128,original_I_G_words=128,original_Iy_P_joins=310,supported_Iy_P_joins=70,exact_reorientation_slot_maps=10,fresh_ELEVEN_H_mu_P_controls=7*2048*2,
        canonical_original_H11_supports=78,original_P_support_maps=31*78,exact_same_original_reorientation_support_joins=31*78*10,physical_source_centers=28,physical_ordered_Cartan_pairs=168,physical_source_plane_incidences=28*127,
        actual_tensor_transport_coefficients=28*512,full_original_covector_pairings=28*256*8,whole_family_symmetry_coefficients=6*512,declared_JSON_vertices=graph['JSON_nodes'],declared_edges=graph['full_edges'],declared_pins=graph['unique_pins'])
    assert expected==d['exact_counts']==v['exact_counts']
    assert d['completed_analytic_SEM_full_decomposition_live_lower']==13 and not d['intrinsic_SEM_restriction_rank13_claim']
    assert d['new_inside_H_lower_in_mu1']==d['new_total_other_C_lower_in_zero_mu']==10 and d['new_inside_and_total_other_point_counts_kept_distinct']
    assert not d['H10_count_specific_or_whole_H10_negative_used'] and not d['predecessor_negative_verifier_imported_or_executed'] and not d['inactive_third_original_G_slot_exists'] and d['all_original_full_lifts_zeros_repetitions_and_roles_retained']
    assert d['precise_mu1_H11_full_original_AH_rank6_excluded'] and not d['H11_full_AH_rank7_or_H12_H13_or_whole_H11_excluded'] and not d['whole_mu1_general_SEM13_or_actual_Lean_production_global_extension_claim'] and d['global_certified_interval']==[18,19]
    for f,h in {**SUBJECT,**HELPERS}.items():assert sha(H/f)==h,f
    out=dict(status='SEPARATE_COMPLETE_FRESH_H11_AH6_SAME_ORIGINAL_FACTOR_AUDIT_PASS',audit_source_sha256=sha(__file__),subject_hashes=SUBJECT,helper_sha256=HELPERS,ordinary_result_sha256=ORDINARY,
        exact_counts=expected,independent_full_source_and_coupled_frames=frames,provenance=graph,all_frozen_bytes_preserved=True,
        no_H10_negative_count_transfer_or_inactive_G=True,all5_completed_negative_packages_and_actual_FLAG_interface_authenticated=True,
        historical_formal_snapshots_not_fresh_Lean_replay=True,producer_child_negative_solver_or_exploration_executed=False,
        H11_AH7_whole_H11_H12_H13_mu1_global_Lean_admission_claim=False,seconds=time.monotonic()-start)
    assert out==json.loads(json.dumps(out));dest.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
