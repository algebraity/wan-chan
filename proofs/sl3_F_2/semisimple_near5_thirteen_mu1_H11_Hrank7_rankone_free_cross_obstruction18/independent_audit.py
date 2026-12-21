"""Separate original-factor rank-one-free H11 reconstruction and positive audit.
Only own arithmetic/relation/provenance modules run; no child negative executes.
"""
from pathlib import Path
from itertools import product, permutations, combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];P=H.parent;RESULTS=ROOT/'results/sl3_F_2'
SEM='semisimple_minimal12_exclusion18';FLAG='lean/sl3_F_2/flag_near5_exclusion18/'
SUBJECT={
 'README.md':'0ff045afe74f039e81743d9882cd5c6a91268c9c466461ba60f7437bf9c8f227',
 'CALIBRATION_PLAN.md':'db11e60c20eaf5511af7aba2896ff71958451c0650b1e4deb50da9f4a59969b3',
 'CERTIFICATE_COMPRESSION_PLAN.md':'82b2704f860cd6234b14ee762a30cf4b367c0587585495b88bb3c41d536e9c01',
 'INDEPENDENT_MATHEMATICAL_REVIEW.md':'fcd1c6356209a8a946b8d8618b258d68ad9b3a66469e61b2e6aca66f72dccbf4',
 'SECOND_MATHEMATICAL_REVIEW.md':'6d3f97f0a66dd5a4a8d35a9a7f8b98fe03dce09ab46576adc10fb85c8c29e5d1',
 'INDEPENDENT_SOURCE_MATHEMATICAL_REVIEW.md':'b68116c14be7e454ac751c9f1905fc84b7f9342c854bf597bc266104dfc29a08',
 'SECOND_SOURCE_MATHEMATICAL_REVIEW.md':'824dff51109f150e6e4983cb225d54cbec007324da9da32cd41b4249185517ff',
 'arithmetic.py':'b489769b34323c517f89849af6468c410d0f504850d6e4376ae79dcf52ef98b7',
 'linear.py':'5ec9235218e5dafb54cccd09ee21964e8fdfba0e827849a4aa4c5f56455e2dd8',
 'dependency_graph.py':'24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79',
 'completed_inputs.json':'90f82a859e378aa313d6cf86f0e3d01d3677611dc55c28d08f81bbc24b826d5b',
 'verify.py':'448b557daaefee7914a377832bf5cbc679bd4c3b0d38593037ef4d675aa85ab8',
 'PRE_FREEZE_SOURCE_REVIEW.json':'096fc32a38fc2c1db8db24bfd62386a13a4f1cffcb58d5aa1dc549eb037f6bbb',
 'data.json':'42d66903f35f974387817028c74c45a0058ba871722ad43a92b5443f33437059',
 'verification.json':'718ad2a4bdbe94bab0641eef46e27e9d197e4a979609b66837afeb9055ce10fe',
 'ORDINARY_REPLAY.md':'84bf8d038c0fdd74ee7455b14c8d86d923592e78139c00e497ca6d5b2a5ff307'}
HELPERS={'independent_geometry.py':'58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205',
 'independent_provenance.py':'c91f4654fbc6b00e2fe3a669be4c6fe2608b50a6ab068dfa36acb14c8f851d5e',
 'independent_rankfree.py':'daf7201c01880a30e2bc72d2a4c5da1642a0313bbf5bdd994ef393938d9af7f1'}
ORDINARY='dba5b4832f3bcc3d87afdef26654186c16bd62df356fc88686d438b1f32ccfff'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def semantic(r):return {k:v for k,v in r.items() if k!='seconds'}
def load(name):
    spec=importlib.util.spec_from_file_location(name,H/(name+'.py'));m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m

def children(m):
    pins=m['immutable_dependencies'];assert len(pins)==34 and set(m['packages'])=={SEM}
    assert m['negative_predecessors']==['completed_analytic_SEM13','compiled_actual_FLAG14']
    assert m['formal_inventory_is_historical'] and not m['new_Lean_compilation_or_fresh_full_closure_claim']
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    a=m['packages'][SEM];home=P/SEM;result=RESULTS/SEM;prefix=str(home.relative_to(ROOT))+'/'
    for f,k in [('verify.py','source_sha256'),('data.json','data_sha256'),('verification.json','primary_sha256'),
                ('independent_audit.py','peer_source_sha256'),('independent_audit.json','peer_receipt_sha256')]:
        assert pins[prefix+f]==a[k] and sha(home/f)==a[k]
    parent=read(result/'parent_audit.json');primary=read(home/'verification.json');peer=read(home/'independent_audit.json')
    assert sha(result/'parent_audit.json')==a['restored_parent_sha256']
    assert primary['status'].endswith('PASS') and peer['status'].endswith('PASS')
    assert primary['data_sha256']==peer.get('subject_data_sha256',peer.get('data_sha256'))==a['data_sha256']
    assert primary.get('source_sha256',primary.get('verifier_sha256'))==a['source_sha256']
    assert peer.get('subject_source_sha256',peer.get('primary_source_sha256'))==a['source_sha256']
    assert peer.get('audit_source_sha256',peer.get('independent_source_sha256'))==a['peer_source_sha256']
    assert a['parent_schema']=='legacy_embedded_primary_and_independent'
    assert parent['status']=='MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
    assert parent['mathematical_argument_read_and_reviewed'] and parent['frozen_receipts_preserved'] and parent['semantic_receipts_unchanged']
    assert semantic(parent['primary'])==semantic(primary) and semantic(parent['independent'])==semantic(peer)
    for f,h in parent['pins'].items():assert pins[prefix+f]==h
    sem=read(home/'data.json');assert len(sem['all84_ownSEM_live13_instances'])==84
    assert not sem['ordinary_SEM_restriction_rank13_claim'] and not sem['solver_result_used_as_premise']
    formal=read(ROOT/(FLAG+'actual_verification.json'));fp=read(RESULTS/'flag_near5_exclusion18/actual_parent_audit.json')
    assert formal['status']=='ACTUAL_UNIVERSAL_NO_FLAG_FIVE_AND_FLAG_LIVE_FOURTEEN_LEAN_VERIFIED'
    theorem='Sl3Rank.Sl3.FlagNoFive.all_radical_lives_ge_fourteen'
    assert theorem in formal['theorems'] and m['actual_FLAG_live14_theorem']==theorem
    assert formal['formal_source_hashes'][FLAG+'Main.lean']==pins[FLAG+'Main.lean']
    assert formal['axiom_count']==len(fp['qualified_axioms'])==74
    assert sorted(formal['qualified_axioms'])==sorted(fp['qualified_axioms']) and formal['new_native_premises']==fp['new_native_premises']==0
    assert fp['actual_no_FLAG_five_complete'] and fp['original_frozen_composition_receipt_preserved']
    main=(ROOT/(FLAG+'Main.lean')).read_text()
    assert '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)' in main and 'theorem all_radical_lives_ge_fourteen' in main
    return sem

def literal(G,L,T,d,sem):
    assert d['literal_matrix_basis']==[2,4,8,32,64,128,17,272]
    primitive=[[T[a][b] for b in G.U] for a in G.U]
    gram=[sum(G.tr(G.mm(G.mat(a),G.mat(b)))<<j for j,b in enumerate(G.U)) for a in G.U]
    assert primitive==d['all512_actual_tensor_coefficients'] and gram==d['trace_Gram_rows'] and G.rank(gram)==8
    sems={v for v in range(1,256) if G.mm(G.mat(v),G.mat(v))==G.mat(v)}
    flags={v for v in range(1,256) if not any(G.mm(G.mat(v),G.mat(v)))}
    assert len(sems)==28 and len(flags)==21
    inst={(r['SEM_input'],r['selected_mode']):r for r in sem['all84_ownSEM_live13_instances']}
    rs=d['all49_actual_radicals'];assert len(rs)==49;seen=set();radicals=[]
    for r in rs:
        v=r['point'];typ='SEM' if v in sems else 'FLAG';assert v in sems|flags and v not in seen;seen.add(v)
        wb=G.greedy(G.ann([T[v][u] for u in G.U]));assert len(wb)==4
        assert r['type']==typ and G.span(r['W'])==G.span(wb) and len(r['W'])==4
        if typ=='SEM':
            for mode in range(3):
                x=inst[v,mode];assert x['necessary_live_lower']==13 and G.span(x['radical_basis'])==G.span(wb)
        radicals.append((v,typ,wb))
    assert seen==sems|flags
    spaces=d['all50_middle_U_and_exact_quotients'];assert len(spaces)==50
    sets=[frozenset(r['points']) for r in spaces]
    assert len(set(sets))==50 and Counter(len(s) for s in sets)=={4:35,8:15}
    for r in spaces:
        assert G.span(r['basis'])==set(r['points']) and len(r['basis']) in (2,3)
        q=r['quotient_rows'];assert len(q)==L.rank(q)==4-len(r['basis'])
        assert {v for v in range(16) if all(not L.dot(v,f) for f in q)}==set(r['points'])
    for perm in permutations(range(3)):
        for vals in product(G.U,repeat=3):
            moved=[vals[i] for i in perm];assert G.dot(T[moved[0]][moved[1]],moved[2])==G.dot(T[vals[0]][vals[1]],vals[2])
    return sems,radicals,inst

def original_supports(d):
    expected=[]
    for p in range(1,32):
        for hh in combinations(range(5,18),11):
            gg=sorted(set(range(5,18))-set(hh));order=list(range(5))+list(hh)+gg
            assert sorted(order)==list(range(18));expected.append([p,list(hh),gg,order])
    assert len(expected)==2418 and d['all2418_original_whole_slot_supports']==expected
    return len(expected)

def transports(G,L,T,d,sems,radicals,inst,unique):
    records=d['all28_actual_transports'];assert len(records)==28
    own_normal={G.coord(G.mm(G.mm(g,G.mat(64)),gi)) for g,gi in G.gl3()};assert own_normal==sems
    seen=set();coefficients=0;dual_count=0;cross_count=0;witness_count=0
    for r in records:
        center=r['center'];assert center in sems and center not in seen;seen.add(center)
        g=tuple(r['conjugator']>>i&1 for i in range(9));gi=tuple(r['inverse_conjugator']>>i&1 for i in range(9))
        identity=(1,0,0,0,1,0,0,0,1);assert G.mm(g,gi)==G.mm(gi,g)==identity
        images=[G.coord(G.mm(G.mm(g,G.mat(u)),gi)) for u in G.U]
        back=[G.coord(G.mm(G.mm(gi,G.mat(u)),g)) for u in G.U]
        inputs=[G.combo(images,u) for u in range(256)];inverse=[G.combo(back,u) for u in range(256)]
        covectors=[sum(G.dot(c,inverse[u])<<i for i,u in enumerate(G.U)) for c in range(256)]
        assert r['inputs']==inputs and r['inverse_inputs']==inverse and r['covectors']==covectors
        assert inputs[64]==center and all(inverse[inputs[v]]==v for v in range(256))
        for a,b,c in product(G.U,repeat=3):
            assert G.dot(T[inputs[a]][inputs[b]],inputs[c])==G.dot(T[a][b],c);coefficients+=1
        for c,u in product(range(256),G.U):assert G.dot(covectors[c],inputs[u])==G.dot(c,u);dual_count+=1
        bindings=r['all2667_same_cross_bindings'];assert len(bindings)==2667
        for domain,binding in zip(d['all2667_actual_cross_domains'],bindings):
            q,rb,free=binding
            assert q==[covectors[c] for c in domain['Q_basis']] and rb==[inputs[v] for v in domain['R_basis']]
            assert free==domain['rankone_free'] and L.rank(q)==2 and L.rank(rb)==6
            assert all(not G.dot(c,v) for c in q for v in rb) and all(not G.dot(c,center) for c in q)
            values=[sum(G.dot(T[inputs[a]][inputs[w]],c)<<(6*i+k) for i,w in enumerate([1,4,64,128]) for k,c in enumerate(rb)) for a in G.U]
            assert values==domain['actual_first_images'];cross_count+=1
        expected=[]
        for rec in unique:
            for variant in rec['same_original_G_and_positive_witnesses']['all_canonical_G_pairs']:
                first=[covectors[c] for c in variant['full_original_A']];w=variant['positive_first_family_witness'];u=inputs[w['point']]
                if w['kind']=='RADICAL_LIVENESS':
                    wb=[inputs[v] for v in w['radical_basis']]
                    assert G.span(wb)==G.ann([T[u][v] for v in G.U])
                    assert all(not G.dot(first[i],v) for i in w['same_original_zero_indices'] for v in wb)
                    if w['type']=='SEM':assert all(inst[u,mode]['necessary_live_lower']==13 for mode in range(3))
                    else:assert not any(G.mm(G.mat(u),G.mat(u)))
                else:
                    v=inputs[w['shifted_point']];assert u^v==center and sum(G.dot(a,u) for a in first)==3
                    assert L.rank(T[u][a] for a in G.U)>=6 and L.rank(T[v][a] for a in G.U)>=6
                expected.append([rec['domain_index'],u,w['kind']]);witness_count+=1
        assert expected==r['all528_same_first_witness_bindings']
    assert seen==sems
    return dict(actual_sources=28,physical_cross_bindings=cross_count,physical_first_witness_bindings=witness_count,
                direct_tensor_coefficients=coefficients,full_dual_pairings=dual_count,family_mode_coefficients=3072)

def main():
    started=time.monotonic();destination=H/'independent_audit.json';assert not destination.exists()
    for name,h in SUBJECT.items():assert sha(H/name)==h,name
    for name,h in HELPERS.items():assert sha(H/name)==h,name
    assert sha(RESULTS/H.name/'ordinary_replay.json')==ORDINARY
    before={n:sha(H/n) for n in SUBJECT};d=read(H/'data.json');primary=read(H/'verification.json');manifest=read(H/'completed_inputs.json')
    ordinary=read(RESULTS/H.name/'ordinary_replay.json')
    assert primary['status']=='FRESH_ORIGINAL_H11_AH7_RANKONE_FREE_CROSS_OBSTRUCTION_PASS'
    assert primary['data_sha256']==SUBJECT['data.json'] and primary['source_sha256']==SUBJECT['verify.py'] and primary['proof_sha256']==SUBJECT['README.md']
    assert ordinary['status']=='UNCHANGED_COMPLETE_RANKONE_FREE_PRIMARY_REPLAY_PASS'
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['full_receipts_equal_except_seconds']
    assert ordinary['complete_computed_payload_rebuilt_and_compared'] and ordinary['all34_direct_constituent_pins_preserved']
    assert semantic(ordinary['full_ordinary_receipt'])==semantic(primary)
    for name,h in ordinary['frozen_sha256'].items():assert SUBJECT[name]==h
    assert d['source_sha256']==SUBJECT['verify.py'] and d['proof_sha256']==SUBJECT['README.md'] and d==json.loads(json.dumps(d))
    G=load('independent_geometry');L=load('independent_rankfree');P=load('independent_provenance')
    sem=children(manifest);T=G.actual();sems,radicals,inst=literal(G,L,T,d,sem)
    domains,geometry=L.geometry(G,T,d)
    records=d['all834_membership_systems_and_positive_certificates'];assert len(records)==834
    expected={(i,s) for i,r in domains.items() for s in r.get('kept',[])};seen=set();routes=Counter();unique=[];models=[];own_certificates=[];witness_counts=Counter()
    for rec in records:
        i=rec['domain_index'];own=domains[i];support=sum(1<<(b-1) for b in rec['B'])
        assert len(rec['B'])==11 and len(set(rec['B']))==11 and (i,support) in expected and (i,support) not in seen;seen.add((i,support))
        assert rec['Q_basis']==own['published']['Q_basis'] and rec['R_basis']==own['published']['R_basis']
        assert rec['L_basis']==own['published']['L_basis'] and rec['actual_first_images']==own['published']['actual_first_images']
        ah,certificate=L.membership(rec,own);routes[certificate['route']]+=1;own_certificates.append([i,support,certificate])
        if ah is not None:
            assert set(own['q'])=={63,156,163};model=L.same_g(G,T,rec,ah,radicals);models.append([i,support,model]);unique.append(rec)
            witness_counts.update(model['witness_counts'])
    assert seen==expected and routes=={'PROPER_IMAGE':780,'UNIQUE_ORIGINAL_AH':54}
    assert sum(len(m[2]['complete_physical_G_triples']) for m in models)==528
    assert witness_counts=={'RADICAL_LIVENESS':510,'EXACT_ACTIVITY_PAIR':18}
    slot_maps=original_supports(d);physical=transports(G,L,T,d,sems,radicals,inst,unique)
    pins=dict(manifest['immutable_dependencies']);pins[str((H/'completed_inputs.json').relative_to(ROOT))]=SUBJECT['completed_inputs.json']
    assert pins==d['immutable_dependencies']
    graph=P.audit(ROOT,pins,d['declared_dependency_graph'],H/'dependency_graph.py')
    counts=d['exact_counts'];assert counts==primary['exact_counts']
    expected_counts=dict(all_actual_Q=2667,rankone_free_Q=1820,rankone_present_controls=847,all_domain_support_tests=2491580,
        positive_capacity_failures=2490746,positive_capacity_minors=geometry['published_positive_minor_pool_checks'],surviving_supports=834,
        proper_image_systems=780,coefficient_row_XOR_certificates=5460,coefficient_scalar_identities=360360,unique_original_AH_maps=54,
        full_original_G_product_checks=102870,canonical_G_pairs=528,ordered_G_pairs=1056,radical_witnesses=510,pair_witnesses=18,
        original_P_H11_G2_supports=2418,actual_SEM_sources=28,physical_Q_incidences=74676,physical_rankone_free_Q_incidences=50960,
        tensor_transport_coefficients=14336,full_dual_pairings=57344,family_mode_coefficients=3072,
        declared_JSON_vertices=graph['JSON_nodes'],declared_edges=graph['full_edges'],declared_pins=graph['unique_pins'])
    assert counts==expected_counts
    assert d['analytic_SEM13_is_full_decomposition_capacity_not_intrinsic_rank'] and d['formal_FLAG14_inventory_is_historical_not_new_full_Lean_replay']
    assert d['original_full_lifts_and_common_C_unconstrained'] and not d['arbitrary_GL4_tensor_symmetry_used']
    assert not d['smaller_CG_containing_plane_availability_asserted'] and not d['exploratory_or_negative_producer_or_solver_executed']
    assert not d['rankone_present_or_whole_H11_H12_H13_global_Lean_production_excluded'] and d['certified_interval']==[18,19]
    assert {n:sha(H/n) for n in SUBJECT}==before
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    result=dict(status='SEPARATE_ORIGINAL_H11_AH7_RANKONE_FREE_CROSS_AUDIT_PASS',audit_source_sha256=sha(__file__),
        subject_hashes=SUBJECT,own_helper_hashes=HELPERS,ordinary_replay_sha256=ORDINARY,geometry=geometry,membership_routes=dict(routes),
        direct_positive_membership_row_XOR_checks=5460,complete_66_variable_coefficient_checks=360360,
        own_changed_basis_membership_certificate_digest=L.digest(own_certificates),complete_physical_same_G_model_digest=L.digest(models),
        first_family_positive_witness_counts=dict(witness_counts),original_whole_slot_maps=slot_maps,physical_transports=physical,
        independent_provenance=graph,all_exact_counts=expected_counts,subject_bytes_unchanged=True,
        only_rankone_free_containing_Q_scope=True,SEM13_analytic_not_intrinsic_and_actual_Lean_pending=True,
        FLAG14_historical_formal_inventory_only=True,whole_H11_H12_H13_Lean_production_global_claim=False,
        no_primary_child_negative_solver_or_compiler_executed=True,seconds=time.monotonic()-started)
    assert result==json.loads(json.dumps(result));destination.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))

if __name__=='__main__':main()
