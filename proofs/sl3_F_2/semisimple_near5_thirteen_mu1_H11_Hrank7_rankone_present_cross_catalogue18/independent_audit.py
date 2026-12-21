"""Separate physical multiset, full operator, original AH and same-G audit.
Source-only until full root reading and explicit execution authorization.
"""
from pathlib import Path
from itertools import product,permutations,combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];P=H.parent;RESULTS=ROOT/'results/sl3_F_2'
SEM='semisimple_minimal12_exclusion18';FLAG='lean/sl3_F_2/flag_near5_exclusion18/'
SUBJECT={
 'README.md':'d307d14e158b02b6597482420baf38397754f389a2dbd4c51818e80170cd5f67',
 'CALIBRATION_PLAN.md':'f45c3b977b5337e0bb77ccb86e310dbdd7f2a007a9fcddde2c2e80ee87747c62',
 'INDEPENDENT_MATHEMATICAL_REVIEW.md':'d4e7cdd0ffade385088e2585556007fc8dca21060446fb693639becb955c9590',
 'SECOND_MATHEMATICAL_REVIEW.md':'ca31436b7d4b836f87c886c25679c6ad8ccf2ea72473e7a1a5503ca2e3f636c5',
 'INDEPENDENT_SOURCE_MATHEMATICAL_REVIEW.md':'814e349983d2f6a4eaa73f9b0987fc954ff552ecc2fcc88cffd74b0af7c0d134',
 'SECOND_SOURCE_MATHEMATICAL_REVIEW.md':'c812e899257f2f4e32b52af9787fe5629d6372f8c76d6e2aace1184a9db232b5',
 'SOURCE_IMPLEMENTATION_NOTES.md':'52932d1723f82760276dd20d6114afb895cee6f5edfac33d53f409b62ec8efb1',
 'completed_inputs.json':'e30c9fd0c6c4042bf237e18545473cd97faa5bf729536ae01f1f2dfc5c907934',
 'verify.py':'078ec3ceae85eeee7845efb59343ec7b855f5c37ca1173d76cea935869261af1',
 'cross_geometry.py':'0ecf500537d726ca3aecf98c91a57c67a27f20d8879a1f8e9725f92364755779',
 'actual_maps.py':'d8daf19969ba62a53d6b17c93df42a934608f0171c30b63808817163ce494c1d',
 'membership.py':'851154a014623b77d98884d5c27adfe2e9b85a3d3a14aff2aa4df01756d97561',
 'original_residual.py':'798a0802af01733c2a003db7b27eed795a98c40491e64105f302a73b00d5031f',
 'provenance.py':'aec301e0400585bb8fa12b4fd8ab5f4cd6803d8a09036521b7b3443f05ecc3b5',
 'arithmetic.py':'b489769b34323c517f89849af6468c410d0f504850d6e4376ae79dcf52ef98b7',
 'linear.py':'5ec9235218e5dafb54cccd09ee21964e8fdfba0e827849a4aa4c5f56455e2dd8',
 'dependency_graph.py':'24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79',
 'PRE_CALIBRATION.md':'7a6e371fa882bae9eef8bba64f5f3705a5d9464bf26934e5d2eec3467aa9d376',
 'data.json':'2f75683ab8a33d8825ea23202322c2f1a45eb1690e4fddaa901a0192d5238fc7',
 'verification.json':'4f0af3c86bc54d7f4117b0952526f9ab4d6a9630610e09ccb23ee735adb43f67',
 'ORDINARY_REPLAY.md':'1dee871de6df2bc14231a750dd3540b4793fdc941c33c8d2e9a8e2c6668ecb18'}
HELPERS={'independent_geometry.py':'58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205',
 'independent_provenance.py':'c91f4654fbc6b00e2fe3a669be4c6fe2608b50a6ab068dfa36acb14c8f851d5e',
 'independent_linear.py':'15475d14c9661c59019b34cd0bfbdf59f7773a4234d080e7ff1a22ebdab63cf2',
 'independent_present_geometry.py':'5be25fb056ae74ebba301dc9481a73cf798bbb551a069d78205d2bbfeffb3381',
 'independent_present_operators.py':'f0fd12f00fd92c9edfd1acc354715126abaaa9033ac9fb523be58fcb09891d6c',
 'independent_present_residual.py':'de6b3b5b59f191a1f49ab5448d40745793d8ac7eb3c13b8cfbe940b8f241ccd3'}
ORDINARY='d815d404a5edf30ed78f449f9a705c55c20bd16123247eb6c788bdea07cbe703'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def semantic(r):return {k:v for k,v in r.items() if k!='seconds'}
def load(name):
    s=importlib.util.spec_from_file_location(name,H/(name+'.py'));m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m

def children(manifest):
    pins=manifest['immutable_dependencies'];assert len(pins)==33 and set(manifest['packages'])=={SEM}
    assert manifest['negative_predecessors']==['completed_analytic_SEM13','compiled_actual_FLAG14']
    assert manifest['formal_inventory_is_historical'] and not manifest['new_Lean_compilation_or_fresh_full_closure_claim']
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    a=manifest['packages'][SEM];home=P/SEM;result=RESULTS/SEM;prefix=str(home.relative_to(ROOT))+'/'
    for f,k in [('verify.py','source_sha256'),('data.json','data_sha256'),('verification.json','primary_sha256'),
                ('independent_audit.py','peer_source_sha256'),('independent_audit.json','peer_receipt_sha256')]:
        assert pins[prefix+f]==a[k] and sha(home/f)==a[k]
    v=read(home/'verification.json');q=read(home/'independent_audit.json');parent=read(result/'parent_audit.json')
    assert sha(result/'parent_audit.json')==a['restored_parent_sha256']
    assert v['status'].endswith('PASS') and q['status'].endswith('PASS')
    assert v['data_sha256']==q.get('subject_data_sha256',q.get('data_sha256'))==a['data_sha256']
    assert v.get('source_sha256',v.get('verifier_sha256'))==q.get('subject_source_sha256',q.get('primary_source_sha256'))==a['source_sha256']
    assert q.get('audit_source_sha256',q.get('independent_source_sha256'))==a['peer_source_sha256']
    assert a['parent_schema']=='legacy_embedded_primary_and_independent'
    assert parent['status']=='MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
    assert parent['mathematical_argument_read_and_reviewed'] and parent['frozen_receipts_preserved'] and parent['semantic_receipts_unchanged']
    assert semantic(parent['primary'])==semantic(v) and semantic(parent['independent'])==semantic(q)
    for f,h in parent['pins'].items():assert pins[prefix+f]==h
    sem=read(home/'data.json');assert len(sem['all84_ownSEM_live13_instances'])==84
    assert not sem['ordinary_SEM_restriction_rank13_claim'] and not sem['solver_result_used_as_premise']
    formal=read(ROOT/(FLAG+'actual_verification.json'));fp=read(RESULTS/'flag_near5_exclusion18/actual_parent_audit.json')
    theorem='Sl3Rank.Sl3.FlagNoFive.all_radical_lives_ge_fourteen'
    assert formal['status']=='ACTUAL_UNIVERSAL_NO_FLAG_FIVE_AND_FLAG_LIVE_FOURTEEN_LEAN_VERIFIED'
    assert theorem in formal['theorems'] and manifest['actual_FLAG_live14_theorem']==theorem
    assert formal['formal_source_hashes'][FLAG+'Main.lean']==pins[FLAG+'Main.lean']
    assert formal['axiom_count']==len(fp['qualified_axioms'])==74 and sorted(formal['qualified_axioms'])==sorted(fp['qualified_axioms'])
    assert formal['new_native_premises']==fp['new_native_premises']==0 and fp['actual_no_FLAG_five_complete']
    assert fp['original_frozen_composition_receipt_preserved']
    main=(ROOT/(FLAG+'Main.lean')).read_text()
    assert '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)' in main and 'theorem all_radical_lives_ge_fourteen' in main
    return {(r['SEM_input'],r['selected_mode']):r for r in sem['all84_ownSEM_live13_instances']},formal

def bindings(G,L,T,data,radicals,ranks):
    normal=data['all28_actual_source_normalizations'];records=data['all28_same_original_physical_bindings'];assert len(records)==len(normal)==28
    allmodels=data['all12302_original_j7_models'];total_cross=total_models=total_witness=0
    for move,record in zip(normal,records):
        inputs,cov=move['inputs'],move['covectors'];center=move['center'];assert record['center']==center
        qbind=[]
        for domain in data['all2667_actual_cross_domains']:
            if not domain['rankone_present']:continue
            q=[cov[c] for c in domain['Q_basis']];rb=[inputs[r] for r in domain['R_basis']]
            assert L.rank(q)==2 and L.rank(rb)==6 and all(not G.dot(c,v) for c in q for v in rb)
            assert all(not G.dot(c,center) for c in q)
            actual=[sum(G.dot(T[inputs[a]][inputs[w]],c)<<(6*i+k) for i,w in enumerate([1,4,64,128]) for k,c in enumerate(rb)) for a in G.U]
            assert actual==domain['actual_first_images'];qbind.append([domain['index'],q,rb]);total_cross+=1
        assert qbind==record['all847_actual_cross_bindings']
        physical_rad={}
        for v,rad in radicals.items():
            u=inputs[v];rw=[inputs[w] for w in rad['W']]
            assert G.span(rw)==G.ann([T[u][a] for a in G.U]);physical_rad[v]=(u,rw)
        for v in range(1,256):assert L.rank(T[inputs[v]][a] for a in G.U)==ranks[v]
        digest=hashlib.sha256();witnesses=0
        for model in allmodels:
            first=[cov[a] for a in model['full_original_AH']]
            assert len(first)==11 and all(not G.dot(a,center) for a in first)
            assert all(G.dot(first[i],inputs[u])==(model['full_original_AH'][i]>>k&1) for i in range(11) for k,u in enumerate(G.U))
            digest.update(bytes(first));total_models+=1
            if model['route']=='H_RADICAL_FAILURE':
                w=model['positive_H_radical_witness'];v,rw=physical_rad[w['point']]
                assert all(not G.dot(first[i],a) for i in w['same_original_H_indices'] for a in rw)
                digest.update(bytes([v]+w['same_original_H_indices']));witnesses+=1
            else:
                checked_rad={};checked_pair={}
                for a,kind,v in model['same_G_residual']['individual_first_rejections']:
                    assert G.dot(cov[a],inputs[v])==G.dot(a,v)
                    if kind==0:
                        u,rw=physical_rad[v]
                        if v not in checked_rad:checked_rad[v]=sum(all(not G.dot(f,w) for w in rw) for f in first)
                        assert checked_rad[v]==radicals[v]['limit'] and all(not G.dot(cov[a],w) for w in rw)
                    else:
                        assert kind==1 and inputs[v]^inputs[v^64]==center
                        if v not in checked_pair:checked_pair[v]=sum(G.dot(f,inputs[v]) for f in first)
                        assert 5+2*(checked_pair[v]+G.dot(cov[a],inputs[v])+1)<ranks[v]+ranks[v^64]
                    digest.update(bytes([cov[a],kind,inputs[v]]));witnesses+=1
        assert record['full_original_AH_models_bound']==len(allmodels) and record['same_first_witness_bindings_checked']==witnesses
        assert record['ordered_original_binding_stream_sha256']==digest.hexdigest() and record['full_input_inverse_covector_map_is_shared']
        total_witness+=witnesses
    return dict(actual_source_normalizations=28,physical_Q_bindings=total_cross,full_original_AH_bindings=total_models,
                same_first_witness_bindings=total_witness,source_tensor_coefficients=14336,source_full_dual_pairings=57344)

def main():
    started=time.monotonic();destination=H/'independent_audit.json';assert not destination.exists()
    for n,h in SUBJECT.items():assert sha(H/n)==h,n
    for n,h in HELPERS.items():assert sha(H/n)==h,n
    assert sha(RESULTS/H.name/'ordinary_replay.json')==ORDINARY
    before={n:sha(H/n) for n in SUBJECT};d=read(H/'data.json');v=read(H/'verification.json');manifest=read(H/'completed_inputs.json')
    ordinary=read(RESULTS/H.name/'ordinary_replay.json')
    assert v['status']=='FRESH_ORIGINAL_H11_AH7_RANKONE_PRESENT_CATALOGUE_J7_OBSTRUCTION_PASS'
    assert v['source_sha256']==d['source_sha256']==SUBJECT['verify.py'] and v['data_sha256']==SUBJECT['data.json']
    assert d['proof_sha256']==v['proof_sha256']==SUBJECT['README.md'] and d==json.loads(json.dumps(d))
    assert ordinary['status']=='UNCHANGED_COMPLETE_RANKONE_PRESENT_PRIMARY_REPLAY_PASS' and ordinary['returncode']==0
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['full_receipts_equal_except_seconds']
    assert ordinary['complete_computed_payload_rebuilt_and_compared'] and ordinary['direct_immutable_input_count']==33
    assert ordinary['frozen_local_file_count']==20 and set(ordinary['frozen_sha256'])==set(SUBJECT)-{'ORDINARY_REPLAY.md'}
    assert all(SUBJECT[n]==h for n,h in ordinary['frozen_sha256'].items())
    assert ordinary['fresh_data.json_sha256']==SUBJECT['data.json'] and semantic(ordinary['full_ordinary_receipt'])==semantic(v)
    assert ordinary['exact_counts']==v['exact_counts'] and not ordinary['whole_H11_or_global_claim']
    G=load('independent_geometry');L=load('independent_linear');Geo=load('independent_present_geometry')
    Ops=load('independent_present_operators');Res=load('independent_present_residual');Prov=load('independent_provenance')
    instances,formal=children(manifest);T=G.actual()
    assert d['literal_matrix_basis']==[2,4,8,32,64,128,17,272]
    assert [[T[a][b] for b in G.U] for a in G.U]==d['all512_actual_tensor_coefficients']
    gram=[sum(G.tr(G.mm(G.mat(a),G.mat(b)))<<j for j,b in enumerate(G.U)) for a in G.U]
    assert gram==d['trace_Gram_rows'] and L.rank(gram)==8
    ranks,radicals=Res.points(G,L,T,d,instances);domains,geometry=Geo.build(G,L,T,d)
    assert d['actual_domain_census']==geometry['census']
    reps,orbit_summary=Geo.orbits(G,L,T,d,domains)
    certs=d['all17078_membership_certificates'];assert len(certs)==17078
    expected={(i,bs) for i in reps for bs in domains[i]['leaves']};seen=set();expected_models={};summaries=[]
    routes=Counter();zero=Counter();proper_j=Counter();full_j=Counter();surj_Q=Counter();operators=surjections=masks=0;low_ids=set()
    for ii,cert in enumerate(certs):
        i=cert['actual_domain_index'];bs=tuple(cert['original_B_occurrences']);assert cert['interface_index']==ii
        assert (i,bs) in expected and (i,bs) not in seen;seen.add((i,bs));assert bs==tuple(sorted(bs))
        ah,summary=Ops.audit(G,L,Geo,domains[i],cert);summaries.append([ii,summary]);routes[summary['route']]+=1;j=summary['j']
        if summary['route']=='PROPER_IMAGE':proper_j[j]+=1;masks+=j
        else:
            full_j[j]+=1;zero[summary['own_zero_operator_dimension']]+=1;operators+=summary['operators'];surjections+=summary['surjections']
            surj_Q[tuple(domains[i]['Q'])]+=summary['surjections']
            if j==6:low_ids.add(ii);assert not ah
            else:
                for word,first in ah.items():expected_models[ii,word]=first
    assert seen==expected and proper_j=={6:75,7:16729} and full_j=={6:9,7:265}
    assert zero=={6:267,12:7} and operators==264800 and surjections==12338 and masks==117553
    assert surj_Q=={(1,4,5):36,(1,162,163):198,(2,16,18):7592,(2,32,34):4512}
    low=d['positive_j6_nine_minimal_supports_and36_operators'];assert len(low)==9 and {r['interface_index'] for r in low}==low_ids
    for r in low:
        c=certs[r['interface_index']];i=c['actual_domain_index'];domain=domains[i]
        assert r['actual_domain_index']==i and r['actual_Q_basis']==domain['published']['Q_basis']
        assert r['minimal_B_occurrences']==c['original_B_occurrences'] and r['all_surjective_operators']==c['all_surjective_operators']
        assert G.span(r['actual_cross_first_kernel'])=={0,64,128,192}
        assert r['all_original_first_lambda_lifts_are_still_required'] and r['no_original_AH_or_full_CG_rank_inference']
    models=d['all12302_original_j7_models'];assert len(models)==len(expected_models)==12302;seen_models=set();model_routes=Counter();kh=Counter();results=[]
    products=permissible=0
    for mi,m in enumerate(models):
        key=m['interface_index'],m['operator_binary_word'];assert m['model_index']==mi and key in expected_models and key not in seen_models;seen_models.add(key)
        cert=certs[key[0]];i=cert['actual_domain_index'];assert m['actual_domain_index']==i
        assert m['full_original_AH']==expected_models[key] and m['original_BH_occurrences']==cert['original_B_occurrences']
        assert m['all8_full_original_first_rows']==[sum((a>>k&1)<<h for h,a in enumerate(m['full_original_AH'])) for k in range(8)]
        result=Res.model(G,L,T,domains[i],m,ranks,radicals);results.append([mi,m['full_original_AH'],result]);model_routes[result['route']]+=1
        if result['route']=='J7_SAME_ORIGINAL_G_IMPOSSIBLE':kh[result['KH_dimension']]+=1;products+=result['factor_domain'];permissible+=result['explicit_products']
    assert seen_models==set(expected_models) and model_routes=={'H_RADICAL_FAILURE':9424,'J7_SAME_ORIGINAL_G_IMPOSSIBLE':2878}
    assert products==5482590 and permissible==2565120
    support=[]
    for p in range(1,32):
        for hh in combinations(range(5,18),11):
            gg=sorted(set(range(5,18))-set(hh));order=list(range(5))+list(hh)+gg;swapped=order[:16]+list(reversed(order[16:]))
            assert sorted(order)==sorted(swapped)==list(range(18));support.append([p,list(hh),gg,order,swapped])
    assert len(support)==2418 and support==d['all2418_original_P_H_G_whole_slot_maps']
    physical=bindings(G,L,T,d,radicals,ranks)
    for perm in permutations(range(3)):
        for a,b,c in product(G.U,repeat=3):
            values=[a,b,c];x,y,z=[values[i] for i in perm];assert G.dot(T[x][y],z)==G.dot(T[a][b],c)
    pins=dict(manifest['immutable_dependencies']);pins[str((H/'completed_inputs.json').relative_to(ROOT))]=SUBJECT['completed_inputs.json']
    expected_local={n:SUBJECT[n] for n in ['arithmetic.py','linear.py','dependency_graph.py','cross_geometry.py','actual_maps.py','membership.py','original_residual.py','provenance.py']}
    assert d['local_positive_source_pins']==expected_local
    for n,h in expected_local.items():pins[str((H/n).relative_to(ROOT))]=h
    assert pins==d['immutable_dependencies'];graph=Prov.audit(ROOT,pins,d['declared_dependency_graph'],H/'dependency_graph.py')
    assert (graph['JSON_nodes'],graph['full_edges'],graph['unique_pins'])==(95,224,198)
    counts=d['exact_counts'];assert counts==v['exact_counts']
    expected_counts=dict(all_actual_Q2=2667,rankone_present_Q2=847,rankone_free_controls=1820,
        all65_middle_capacities_per_present_Q=True,positive_quotient_capacity_minors=55055,
        complete_physical_minimal_multisets=119371,physical_j6_multisets=192,physical_j7_multisets=119179,
        complete_capacity_recursion_nodes=sum(r['complete_recursive_nodes'] for r in d['all2667_actual_cross_domains'] if r['rankone_present']),
        actual_x_fixing_tensor_maps=12,actual_Q_orbits=105,representative_membership_systems=17078,
        proper_image_systems=16804,proper_image_row_XOR_masks=117553,full_operator_quotient_systems=274,
        zero_operator_kernel6_cases=267,zero_operator_kernel12_cases=7,all_induced_operators=264800,all_surjective_operators=12338,
        positive_j6_minimal_supports=9,positive_j6_surjective_operators=36,original_j7_AH_models=12302,
        positive_H_radical_failures=9424,fresh_residual_rank2_models=2878,all_original_G_product_domains=5482590,
        explicit_admissible_G_product_checks=2565120,no_two_permissible_G_directions=2878,
        original_P_H11_G2_support_maps=2418,ordered_G_support_maps=4836,physical_SEM_source_normalizations=28,
        physical_present_Q_incidences=23716,stabilizer_tensor_coefficients=6144,stabilizer_full_covector_pairings=24576,
        source_tensor_coefficients=14336,source_full_covector_pairings=57344,whole_family_mode_coefficients=3072,
        declared_JSON_vertices=95,declared_edges=224,declared_immutable_file_pins=198)
    assert counts==expected_counts
    history=d['completed_interface_semantics'];assert history['inventory_is_historical'] and history['inherited_axioms']==74 and history['new_native_premises']==0
    assert history['inherited_actual_FLAG_source_inventory_entries']==len(formal['formal_source_hashes'])
    assert not history['new_actual_Lean_or_fresh_full_inventory_replay'] and history['analytic_SEM13_is_full_decomposition_capacity_not_intrinsic_rank']
    assert history['consumed_actual_FLAG_theorem']==manifest['actual_FLAG_live14_theorem']
    for flag in ['any_containing_Q_allowed_before_residual','full_CG_rank_two_is_never_an_initial_hypothesis','j6_output_is_positive_minimal_catalogue_only',
                 'j7_rankone_present_containing_Q_obstruction','noncommon_zero_operator_gauges_retained','original_invisible_middle_third_and_outside_lifts_unfixed']:assert d[flag]
    for flag in ['arbitrary_GL4_tensor_symmetry_or_independent_factor_sorting_used','rankfree_H10_AH6_selectedB_FLAG_no5_negative_used',
                 'exploratory_or_other_negative_implementation_executed','whole_H11_H12_H13_actual_Lean_production_claim']:assert not d[flag]
    assert d['certified_interval']==[18,19]
    assert {n:sha(H/n) for n in SUBJECT}==before
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    result=dict(status='SEPARATE_ORIGINAL_H11_AH7_PRESENT_CATALOGUE_J7_AUDIT_PASS',audit_source_sha256=sha(__file__),subject_hashes=SUBJECT,
        own_helper_hashes=HELPERS,ordinary_replay_sha256=ORDINARY,
        geometry=dict(geometry,physical_multisets={str(k):v for k,v in geometry['physical_multisets'].items()}),actual_orbits=orbit_summary,
        membership_routes=dict(routes),proper_image_by_j={str(k):v for k,v in proper_j.items()},
        full_operator_systems_by_j={str(k):v for k,v in full_j.items()},full_zero_operator_kernel_dimensions={str(k):v for k,v in zero.items()},
        all_own_induced_operators=operators,all_own_surjections=surjections,positive_membership_row_XORs=masks,
        own_membership_certificate_digest=L.digest(summaries),positive_j6_supports=9,positive_j6_surjections=36,
        original_j7_AH_models=12302,original_model_routes=dict(model_routes),exact_KH_dimension_census={str(k):v for k,v in kh.items()},
        full_same_G_factor_domain=products,explicit_permissible_product_checks=permissible,
        complete_original_AH_and_residual_digest=L.digest(results),original_whole_slot_maps=2418,whole_G_order_maps=4836,
        physical_bindings=physical,independent_provenance=graph,subject_and_constituent_bytes_unchanged=True,
        j6_positive_minimal_only=True,j7_rankone_present_containing_Q_only=True,full_CG_rank_derived_before_labels=True,
        full_pointwise_zero_kernels_including12D_retained=True,SEM13_analytic_not_intrinsic_actual_Lean_pending=True,
        FLAG14_inventory_historical_only=True,no_whole_H11_H12_H13_Lean_production_global_claim=True,
        no_producer_child_negative_exploratory_solver_compiler_executed=True,seconds=time.monotonic()-started)
    assert result==json.loads(json.dumps(result));destination.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
if __name__=='__main__':main()
