"""Separate whole-H10 composition and unconditional positive S5 audit.
Only own literal arithmetic, changed-basis positive geometry and metadata
helpers execute. All completed child negative programs remain unopened as code.
"""
from pathlib import Path
from itertools import combinations,permutations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];P=H.parent;RESULTS=ROOT/'results/sl3_F_2'
PRIOR='semisimple_near5_thirteen_mu1_H9_complete_obstruction18'
CAP='semisimple_radical_shared_middle_capacity_char2'
J3='semisimple_near5_thirteen_mu1_H10_J3_complete_obstruction18'
FR='semisimple_near5_thirteen_mu1_H10_J2_FLAG_regular_obstruction18'
CA='semisimple_near5_thirteen_mu1_H10_J2_Cartan_complete_obstruction18'
SE='semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM4_or5_obstruction18'
FL='semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_obstruction18'
PURE='semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18'
LEAVES=[J3,FR,CA,SE,FL]
SUBJECT={
 'README.md':'cfdba18b3a7706adc30a91f08f9d43ba09c58d1a9b72f35e634faa5f42c381bd',
 'CALIBRATION_PLAN.md':'a548b07de96d524f5829b0d110b05ad149b55ed608999fbafb30e773f4f58d40',
 'SECOND_MATHEMATICAL_REVIEW.md':'25434b2990043ced50e66d21279a5d9ac72426432cf4f9e7ab3338debb3db28e',
 'INDEPENDENT_MATHEMATICAL_REVIEW.md':'e6c0fca4c2085f537fbbbb87cf9a5c1ef1d3f7e96954d5ae47cf75ac30410173',
 'SECOND_SOURCE_MATHEMATICAL_REVIEW.md':'f1b09ab92e2690857cc0866c12b96bfa8fcb9e5b1686a18106c5b233f52b6af5',
 'INDEPENDENT_SOURCE_MATHEMATICAL_REVIEW.md':'ef07aace943f937163412b47bb32cebacb65d0e7b85a453c791df9baccdd3978',
 'POSITIVE_S5_PREFIX_SOURCE_REVIEW.md':'287c59fa917299347a1c2d10c38e25042634d465f630ada6f1fdaaa36f9e5b2f',
 'positive_s5_prefix.py':'4ee1b853b3523ffd929123d0077647b9309b97316497853b210fc8cbad1b95cb',
 'dependency_graph.py':'24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79',
 'completed_inputs.json':'42aa8845b5b6d293ba90184529ff31fca6b10ec7d64d2cc36da894cec2f1766b',
 'verify.py':'54ae4e7fc8ff922520b89ad684184cec71c4d0947d26ee840990625962f31222',
 'data.json':'2fee4625febe65bd5031ba7a620dbcf8c7adce19619891dbf58d79b79191d0cc',
 'verification.json':'b9bd0792e8c8d3224d23e073a780d895afae7de5e633ccb679390777eacb59a8',
 'PRE_FREEZE_SOURCE_REVIEW.json':'cc04d4e5e34ed27667678da8bf5fce9d7d39dfc816d261e812dee17aedd6439d',
 'ORDINARY_REPLAY.md':'e0561fcabca93c8f25545982384369bbe125312b04a43271ef03518ead17810a'}
HELPERS={'independent_geometry.py':'58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205',
 'independent_provenance.py':'c91f4654fbc6b00e2fe3a669be4c6fe2608b50a6ab068dfa36acb14c8f851d5e',
 'independent_positive_s5.py':'f1d457dadf8b3f5f833e94c0131b282154609d75d499f61c8ee585a0e0cf0238'}
ORDINARY='d25bc8fb111521f9f8365687bd372298c960d782c477a0fdf2feb2d8a65da842'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def semantic(d):return {k:v for k,v in d.items() if k!='seconds'}
def load(n):
    spec=importlib.util.spec_from_file_location(n,H/(n+'.py'));m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
def minor(G,rows,r):
    ri,ci=r['row_indices'],r['column_indices'];assert len(ri)==len(ci)==len(set(ri))==len(set(ci))
    small=[sum((rows[i]>>j&1)<<k for k,j in enumerate(ci)) for i in ri]
    assert small==r['literal_square_rows'] and G.rank(small)==len(ri) and r['determinant_F2']==1
def cross(G,T,first,middle,third):return [sum(G.dot(T[a][w],v)<<(4*i+j) for i,w in enumerate(middle) for j,v in enumerate(third)) for a in first]

def children(manifest):
    pins=manifest['immutable_dependencies'];assert len(pins)==150 and manifest['all_constituent_explicit_root_restoration_signals_received']
    assert set(manifest['packages'])=={PRIOR,CAP,PURE,*LEAVES}
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    out={}
    for name,a in manifest['packages'].items():
        home=P/name;result=RESULTS/name;prefix=str(home.relative_to(ROOT))+'/'
        path_to_anchor={'verify.py':'source_sha256','data.json':'data_sha256','README.md':'specification_sha256',
            'verification.json':'primary_receipt_sha256','independent_audit.py':'peer_source_sha256',a['peer_receipt']:'peer_receipt_sha256'}
        for f,k in path_to_anchor.items():assert pins[prefix+f]==a[k] and sha(home/f)==a[k]
        for f,k in [('ordinary_replay.json','ordinary_sha256'),('parent_audit.json','restored_parent_sha256')]:
            assert pins[str((result/f).relative_to(ROOT))]==a[k] and sha(result/f)==a[k]
        d=read(home/'data.json');v=read(home/'verification.json');peer=read(home/a['peer_receipt'])
        ordinary=read(result/'ordinary_replay.json');parent=read(result/'parent_audit.json')
        assert v['status'].endswith('PASS') and peer['status'].endswith('PASS')
        assert v['source_sha256']==a['source_sha256'] and v['data_sha256']==a['data_sha256']
        if 'source_sha256' in d:assert d['source_sha256']==a['source_sha256']
        assert d.get('proof_sha256',d.get('mathematical_specification_sha256'))==a['specification_sha256']
        assert peer['audit_source_sha256']==a['peer_source_sha256']
        if 'subject_hashes' in peer:
            for f,h in peer['subject_hashes'].items():assert pins[prefix+f]==h
            assert peer['subject_hashes']['verification.json']==a['primary_receipt_sha256']
        else:assert peer['subject_source_sha256']==a['source_sha256'] and peer['subject_data_sha256']==a['data_sha256']
        frozen=next(ordinary[k] for k in ['all_frozen_file_sha256','frozen_pins','frozen_file_pins','frozen_sha256'] if isinstance(ordinary.get(k),dict))
        for f,h in frozen.items():assert pins[prefix+f]==h
        full=next((ordinary[k] for k in ['full_ordinary_receipt','ordinary_complete_result','receipt'] if isinstance(ordinary.get(k),dict)),None)
        if full is not None:assert semantic(full)==semantic(v)
        if name==PRIOR:assert ordinary['full_frozen_payload_regenerated_and_equal'] and ordinary['JSON_roundtrip_guard_passed'] and ordinary['historical_primary_verification_bytes_unchanged']
        elif name==CAP:assert ordinary['status']=='COMPLETE_ORDINARY_PASS'
        elif name==J3:assert ordinary['complete_semantic_receipt_match_except_timing'] and ordinary['all_frozen_bytes_unchanged']
        else:assert ordinary['complete_computed_payload_rebuilt_and_compared'] and ordinary['full_receipts_equal_except_seconds']
        assert parent['status']=='MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
        for key in ['historical_frozen_bytes_and_receipts_preserved','full_primary_specification_source_helpers_and_peer_read','full_mathematical_original_factor_scope_review_pass']:assert parent[key]
        assert len(parent['runs'])==2 and all(r['complete_semantic_receipt_match'] for r in parent['runs'])
        for f,h in parent['frozen_pins'].items():assert pins[prefix+f]==h
        if name in [CA,SE,FL,PURE]:assert parent['historical_primary_receipt_restored_before_peer']
        if name==PURE:
            assert parent['complete_peer_written_receipt_compared']
            assert d['immutable_local_dependencies']==manifest['pure_FLAG_explicit_custom_three_seeds'] and len(d['immutable_local_dependencies'])==3
            for f,h in d['immutable_local_dependencies'].items():assert pins[prefix+f]==h
        out[name]=d
    assert out[PRIOR]['complete_precise_mu1_H9_original_factor_exclusion'] and out[PRIOR]['precise_mu1_inside_H_lower_bound']==10
    assert out[CAP]['full_original_CG_annihilator_kept_without_pair_independence'] and out[CAP]['same_H_supplies_entire_common_kernel_tensor']
    assert {r['physical_R_dimension_lower']:r['joint_middle_image_dimension_lower'] for r in out[CAP]['all_joint_middle_capacity_dimension_implications']}[5]==4
    formal=read(ROOT/'lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json');root=read(RESULTS/'flag_near5_exclusion18/actual_parent_audit.json')
    assert 'Sl3Rank.Sl3.FlagNoFive.all_weights_ne_five' in formal['theorems']
    assert formal['axiom_count']==len(root['qualified_axioms'])==74 and sorted(formal['qualified_axioms'])==sorted(root['qualified_axioms'])
    assert formal['new_native_premises']==root['new_native_premises']==0 and root['actual_no_FLAG_five_complete']
    assert formal['formal_source_hashes']['lean/sl3_F_2/flag_near5_exclusion18/Main.lean']==pins['lean/sl3_F_2/flag_near5_exclusion18/Main.lean']
    return out

def prefix_references(G,T,d,old):
    references={frozenset(G.span(r['full_original_AH_S5_basis'])):r for r in old['all2667_actual_original_AH_S5_literal_leaf_matches']}
    matches=d['all2667_exact_completed_positive_S5_reference_matches'];assert len(matches)==len(references)==2667
    published={frozenset(G.span(r['full_S5_covector_basis'])):r for r in d['full_positive_S5_prefix']['all2667_positive_S5_domains']}
    for r in matches:
        key=frozenset(G.span(r['full_original_S5_covector_basis']));z=references.pop(key);new=published[key]
        E=z['exact_full_first_annihilator_basis'];assert G.span(E)==G.ann(key) and E[0]==64
        cols=[sum(G.dot(T[a][w],u)<<(4*i+j) for i,a in enumerate(E[1:]) for j,w in enumerate([1,4,64,128])) for u in G.U]
        assert cols==z['all8_actual_projected_slice_columns'] and G.rank(cols)==r['actual_image_rank']==z['actual_J_rank']==new['actual_image_rank']
        assert r['necessary_provided_lower']==z['unconditional_provided_rank_lower']==new['necessary_provided_space_dimension_lower']
        assert r['exact_completed_positive_reference_index']==z['exact_original_AH5_leaf_S5_index']
    assert not references

def domains(G,T,d,c,sems,flags):
    schemas={J3:('all127_actual_S6_planes','full_E2_basis','full_original_S6_basis','all4_actual_Wx_full_third_outputs','actual_J_rank'),
        FR:('all127_actual_original_S6_E2_domains','actual_E2_basis','full_S6_annihilator_basis','actual_all4_full_third_outputs','actual_small_image_rank'),
        CA:('all127_actual_first_kernel_domains','full_actual_E2_points','full_original_AH_span_basis','actual_small_output_rows','actual_small_rank'),
        SE:('all127_actual_original_E2_S6_domains','actual_E2_nonzero_points','full_AH_S6_basis','all4_actual_G_only_third_outputs','actual_output_rank'),
        FL:('all127_actual_original_S6_E2_domains','actual_E2_nonzero_points','full_original_AH_S6_basis','actual_all4_G_only_full_third_outputs','actual_J_rank')}
    child={n:{frozenset(G.span(z[e])):z for z in c[n][table]} for n,(table,e,*_) in schemas.items()}
    own=G.all_spaces();records=d['all127_actual_original_S6_E2_domains_and_exact_routes'];assert len(records)==127
    bykey={};partition=Counter();cells=0
    for r in records:
        E=frozenset(G.span(r['actual_E2_basis']));S=frozenset(G.ann(E));assert S in own and own[S][0]==E and E not in bykey
        assert G.span(r['full_original_AH_S6_basis'])==S;v=min(E-{0,64});rows=[T[v][w] for w in [1,4,64,128]];j=G.rank(rows)
        assert rows==r['all4_actual_full_third_outputs'] and j==r['actual_output_rank']
        ranks=[G.rank(T[t][u] for u in G.U) for t in [v,v^64]];assert ranks==r['actual_non_source_point_ranks']
        if j==4:route='ACTUAL_FULL_THIRD_OUTPUT_RANK4_EXCEEDS_THREE_G';minor(G,rows,r['positive_four_output_minor'])
        elif j==3:route=J3
        elif sorted(ranks)==[6,6]:
            route='REGULAR_REGULAR_J2_ACTIVITY_11_BELOW_12'
            for t,k in [(v,'positive_v_rank_six_minor'),(v^64,'positive_z_rank_six_minor')]:minor(G,[T[t][u] for u in G.U],r[k])
            assert r['same_original_A_activity_sum_upper']==11 and r['actual_rank_floor_sum']==12
        elif v in sems and v^64 in sems:route=CA;assert T[64][v]==0
        elif sorted(ranks)==[4,6]:route=FR;assert (v in flags) or (v^64 in flags)
        else:route='NONCOMMUTING_EXACT_FLAG4_OR_SEM4_OR5_PHYSICAL_LEAVES';assert T[64][v] and ((v in flags and v^64 in sems) or (v^64 in flags and v in sems))
        assert r['exact_original_route']==route and j in [2,3,4];partition[route]+=1;bykey[E]=r
        for n,(_,_,sk,qk,jk) in schemas.items():
            z=child[n].pop(E);assert G.span(z[sk])==S and z[qk]==rows and z[jk]==j;cells+=32
    assert all(not rows for rows in child.values())
    assert partition==d['exact_disjoint_canonical_plane_partition']=={'ACTUAL_FULL_THIRD_OUTPUT_RANK4_EXCEEDS_THREE_G':78,J3:36,FR:3,'REGULAR_REGULAR_J2_ACTIVITY_11_BELOW_12':1,CA:3,'NONCOMMUTING_EXACT_FLAG4_OR_SEM4_OR5_PHYSICAL_LEAVES':6}
    assert {E for E,r in bykey.items() if r['exact_original_route']==J3}=={frozenset(G.span(r['full_E2_basis'])) for r in c[J3]['all36_canonical_same_original_leaf_bindings']}
    assert {E for E,r in bykey.items() if r['exact_original_route']==FR}=={frozenset(G.span(r['actual_E2_basis'])) for r in c[FR]['all3_actual_FLAG_regular_J2_targets']}
    assert {E for E,r in bykey.items() if r['exact_original_route']==CA}=={frozenset([0,64,y,z]) for y,z in c[CA]['all6_ordered_Cartan_roles']}
    return bykey,cells

def charts_words(G,T,d,c):
    records=d['all12_same_original_noncommuting_CG_U3_and_actual_L5_interfaces'];assert len(records)==12
    sc={r['actual_SEM_s']:r for r in c[SE]['all6_actual_SEM_cross_charts_and_FLAG_controls']}
    fc={r['actual_FLAG_f']:r for r in c[FL]['all6_actual_Uf_FLAG_L5_full_first_kernel_charts']};seen=set()
    for r in records:
        kind=r['exact_physical_leaf_kind'];p=r['actual_original_source_point'];assert (kind,p) not in seen;seen.add((kind,p))
        if kind=='SEM4_OR5':z=sc[p];uk,rk,mk,tk,ak,rowk=('full_G_third_U3_basis','full_R5_ann_U_basis','actual_middle_Wx_chart_basis','actual_third_complement_chart_basis','actual_first_chart_basis','all8_actual_cross_first_rows')
        else:assert kind=='FLAG4';z=fc[p];uk,rk,mk,tk,ak,rowk=('full_G_third_Uf3_basis','full_Rf5_basis','actual_middle_chart_basis','actual_third_complement_chart_basis','actual_first_chart_basis','all8_literal_FLAG_cross_first_rows')
        U={v for v in G.span(T[p][u] for u in G.U) if not G.dot(v,64)};R=G.ann(U)
        assert G.span(z[uk])==G.span(r['full_same_original_CG_U3_basis'])==U and len(U)==8
        assert G.span(z[rk])==G.span(r['full_third_kernel_R5_basis'])==R and 64 in R
        rows=cross(G,T,z[ak],z[mk],z[tk]);assert rows==z[rowk]==r['all8_actual_chart_rows'] and G.rank(rows)==5
        F={a for a in range(256) if all(not G.dot(T[a][w],v) for w,v in product([1,4,64,128],z[rk]))}
        assert F==G.span(r['exact_full_first_kernel_F3_basis']) and len(F)==8 and G.span(r['actual_original_E2_basis'])<=F
    assert seen=={('SEM4_OR5',p) for p in sc}|{('FLAG4',p) for p in fc}
    sw={(r['original_I_s_word'],r['original_G_s_word']):r for r in c[SE]['all256_original_two_point_activity_words']}
    fw={(r['original_I_f_word'],r['original_G_f_word']):r for r in c[FL]['all256_original_first_activity_word_controls']}
    expected=[];counts=Counter()
    for iw,gw in product(range(32),range(8)):
        g=gw.bit_count();ay=iw.bit_count()+g;af=5-iw.bit_count()+g
        route='ACTUAL_Q2_REQUIRES_AT_LEAST_TWO_ORIGINAL_G' if g<2 else 'ACTUAL_RANK_FOUR_POINT_FLOOR' if min(ay,af)<4 else 'COMPLETED_ACTUAL_SOURCE_A_FLAG_NO_FIVE_R_LE18' if af==5 else FL if af==4 else SE
        if route==SE:assert g==3 and (ay,af) in [(4,7),(5,6)]
        assert sw[iw,gw]['source_SEM_activity']==fw[iw^31,gw]['source_SEM_activity']==ay
        assert sw[iw,gw]['source_FLAG_activity']==fw[iw^31,gw]['source_FLAG_activity']==af
        expected.append(dict(original_I_SEM_word=iw,exact_same_original_I_FLAG_word=iw^31,original_G_both_points_word=gw,
            source_SEM_activity=ay,source_FLAG_activity=af,same_original_activity_sum=5+2*g,exact_completed_or_positive_route=route));counts[route]+=1
    assert expected==d['all256_original_I_G_activity_words_and_exact_physical_leaf_routes'] and dict(counts)==d['noncommuting_original_word_route_census']

def source_supports(G,T,d):
    records=d['all31_original_P_circuits_and_full_shared_C_families'];assert len(records)==31;seen=set()
    for r in records:
        p=r['original_nonzero_P_word'];B=r['all5_full_original_BI'];assert p not in seen;seen.add(p)
        assert G.rank(B)==4 and [w for w in range(32) if G.combo(B,w)==0]==[0,p] and r['unique_nonzero_original_kernel_word']==p
        families=r['all128_full_shared_C_families'];assert len(families)==128;parameters=set();first=(p&-p).bit_length()-1
        for z in families:
            common=z['original_arbitrary_common_C'];C=z['all5_full_original_CI'];parameters.add(common)
            assert G.dot(common,64)==1 and C[first]==common and G.rank(C)==5
            assert sum(G.dot(v,64)<<i for i,v in enumerate(C))==p
            for u in G.U:assert G.combo(C,sum(G.dot(b,u)<<i for i,b in enumerate(B)))==T[64][u]
        assert parameters=={v for v in range(256) if G.dot(v,64)}
    assert seen==set(range(1,32));records=d['all8866_original_P_H10_G3_whole_slot_normalizations'];assert len(records)==8866
    seen=set();stream=hashlib.sha256()
    for r in records:
        p=r['original_nonzero_P_word'];hs=tuple(r['original_H']);gs=r['original_G'];key=p,hs;assert key not in seen;seen.add(key)
        assert r['original_I']==list(range(5)) and len(hs)==10 and len(gs)==3 and sorted(list(hs)+gs)==list(range(5,18))
        order=r['canonical_to_original_whole_slot_order'];back=r['full_inverse_whole_slot_order'];assert order==list(range(5))+list(hs)+gs
        assert all(order[back[i]]==i for i in range(18)) and r['all5_same_original_completed_leaf_applications']==LEAVES
        assert r['same_original_source_selected_other']==['A','B','C'];stream.update(json.dumps(r,sort_keys=True,separators=(',',':')).encode()+b'\n')
    assert seen=={(p,hs) for p in range(1,32) for hs in combinations(range(5,18),10)} and stream.hexdigest()==d['exact_original_support_stream_sha256']

def transports(G,T,d,c,sems,bykey):
    maps=d['all28_actual_input_inverse_full_covector_source_normalizations'];assert len(maps)==28
    records=d['all3556_original_physical_source_plane_bindings'];assert len(records)==3556;lookup={};tc=dc=0
    for m in maps:
        x=m['actual_semisimple_center'];im=m['full_input_images'];back=m['full_inverse_input_images'];dual=m['full_original_covector_images']
        assert x in sems and x not in lookup and G.combo(im,x)==64 and G.rank(im)==G.rank(back)==G.rank(dual)==8
        assert all(G.combo(back,G.combo(im,v))==v for v in range(256))
        for cv,u in product(range(256),G.U):assert G.dot(G.combo(dual,cv),G.combo(im,u))==G.dot(cv,u);dc+=1
        for a,b,v in product(G.U,repeat=3):assert G.dot(T[G.combo(im,a)][G.combo(im,b)],G.combo(im,v))==G.dot(T[a][b],v);tc+=1
        lookup[x]=(im,back,dual)
    assert set(lookup)==sems;seen=set();routes=Counter();j3=set();noncomm=set()
    for r in records:
        x=r['actual_original_SEM_source'];E=frozenset(G.span(r['actual_original_E2_basis']));assert (x,E) not in seen;seen.add((x,E))
        im,back,dual=lookup[x];canonical=frozenset(G.combo(im,e) for e in E);base=bykey[canonical];v=min(E-{0,x})
        assert G.span(r['full_original_AH_S6_basis'])==G.ann(E)
        assert {G.combo(dual,cv) for cv in G.span(r['full_original_AH_S6_basis'])}==G.span(base['full_original_AH_S6_basis'])
        wx=[G.combo(back,w) for w in [1,4,64,128]];Q=G.span(T[v][w] for w in wx)
        assert Q==G.span(r['full_actual_Q_basis']) and {G.combo(dual,q) for q in Q}==G.span(base['all4_actual_full_third_outputs'])
        assert r['exact_same_original_route']==base['exact_original_route'];routes[r['exact_same_original_route']]+=1
        assert maps[r['source_normalization_index']]['actual_semisimple_center']==x
        if base['exact_original_route']==J3:j3.add((x,tuple(sorted(E))))
        if base['exact_original_route']=='NONCOMMUTING_EXACT_FLAG4_OR_SEM4_OR5_PHYSICAL_LEAVES':
            flags={a for a in E-{0,x} if not any(G.mm(G.mat(a),G.mat(a)))};assert len(flags)==1;f,=flags;noncomm.add((x,f^x,f))
    assert j3=={(r['original_SEM_x'],tuple(sorted(G.span(r['full_original_E2_basis'])))) for r in c[J3]['all1008_original_physical_J3_plane_bindings']}
    sp={(r['actual_SEM_source'],q['actual_SEM_s'],q['actual_FLAG_f']) for r in c[SE]['all168_physical_original_pair_bindings'] for q in r['all6_original_noncommuting_pair_bindings']}
    fp={(r['actual_SEM_source'],q['actual_SEM_s'],q['actual_FLAG_f']) for r in c[FL]['all168_same_original_physical_FLAG_pair_bindings'] for q in r['all6_same_original_FLAG_pair_bindings']}
    assert noncomm==sp==fp and len(noncomm)==168 and len(j3)==1008
    assert routes==d['exact_physical_route_census']=={k:28*v for k,v in d['exact_disjoint_canonical_plane_partition'].items()}
    assert tc==14336 and dc==57344

def main():
    start=time.monotonic();dest=H/'independent_verification.json';assert not dest.exists()
    for f,h in SUBJECT.items():assert sha(H/f)==h,f
    for f,h in HELPERS.items():assert sha(H/f)==h,f
    op=RESULTS/H.name/'ordinary_replay.json';assert sha(op)==ORDINARY
    d=read(H/'data.json');v=read(H/'verification.json');ordinary=read(op)
    assert d==json.loads(json.dumps(d)) and d['source_sha256']==v['source_sha256']==SUBJECT['verify.py'] and d['proof_sha256']==v['proof_sha256']==SUBJECT['README.md']
    assert v['data_sha256']==SUBJECT['data.json']
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['complete_computed_payload_rebuilt_and_compared'] and ordinary['full_receipts_equal_except_seconds']
    assert semantic(ordinary['full_ordinary_receipt'])==semantic(v)
    for f,h in ordinary['frozen_sha256'].items():assert SUBJECT[f]==h
    manifest=read(H/'completed_inputs.json');c=children(manifest)
    seed=dict(manifest['immutable_dependencies']);seed[str((H/'completed_inputs.json').relative_to(ROOT))]=SUBJECT['completed_inputs.json'];assert seed==d['immutable_dependencies']
    G=load('independent_geometry');S5=load('independent_positive_s5');Pgraph=load('independent_provenance');T=G.actual()
    positive=S5.audit(G,T,d['full_positive_S5_prefix']);prefix_references(G,T,d,c[PRIOR])
    sems={a for a in range(1,256) if G.mm(G.mat(a),G.mat(a))==G.mat(a)};flags={a for a in range(1,256) if not any(G.mm(G.mat(a),G.mat(a)))}
    bykey,cells=domains(G,T,d,c,sems,flags);assert cells==20320
    for r in d['all15_SEPARATE_arbitrary_CG_kernel_middle_capacity_positive_controls']:
        u=r['actual_nonzero_middle_kernel_point'];rows=[T[u][a] for a in G.U];assert u in G.span([1,4,64,128])-{0}
        assert rows==r['all8_actual_matrix_rows'] and G.rank(rows)==r['actual_rank']>=4;minor(G,rows,r['positive_four_minor'])
    assert {r['actual_nonzero_middle_kernel_point'] for r in d['all15_SEPARATE_arbitrary_CG_kernel_middle_capacity_positive_controls']}==G.span([1,4,64,128])-{0}
    expected=[]
    for s,b in product(range(8),range(5)):
        route='UNCONDITIONAL_POSITIVE_S5_RHO_AT_LEAST4_AGAINST_G3' if s<6 else 'ARBITRARY_FULL_CG_KERNEL_DIMENSION_AT_LEAST5_FORCES_MIDDLE4' if b<4 else 'SAME_TEN_ORIGINAL_H_COLUMNS_ZERO_AB_PRODUCT' if s+b>10 else 'EXACT_AH6_BH4'
        expected.append(dict(full_original_AH_rank=s,restricted_original_BH_rank=b,route=route))
    assert expected==d['all40_same_ten_original_H_zero_product_rank_routes'] and d['exact_original_full_AH_and_restricted_BH_rank_pair']==[6,4]
    charts_words(G,T,d,c);source_supports(G,T,d);transports(G,T,d,c,sems,bykey)
    assert d['all6_whole_original_family_role_permutations']==[list(p) for p in permutations(range(3))]
    for p in permutations(range(3)):
        for args in product(G.U,repeat=3):assert G.dot(T[args[p[0]]][args[p[1]]],args[p[2]])==G.dot(T[args[0]][args[1]],args[2])
    frontier=[];fc=Counter()
    for p,h in product(range(1,6),range(14)):
        route='COMPLETED_PRIOR_WHOLE_H9_H_AT_LEAST10' if h<10 else 'NEW_WHOLE_H10_EXCLUSION' if h==10 else 'RETAINED_H11_H12_H13'
        frontier.append(dict(original_nonzero_P_weight=p,original_H_count=h,original_G_count=13-h,exact_fixed_other_C_point_weight=p+h,exact_original_frontier_route=route));fc[route]+=1
        if h>=11:assert 13-h<=2 and p+h>=12
    assert frontier==d['all70_original_fixed_other_C_frontiers'] and dict(fc)==d['original_frontier_census']
    provenance=Pgraph.audit(ROOT,seed,d['declared_dependency_graph'],H/'dependency_graph.py')
    assert not d['count_specific_H9_negative_used_for_AH_rank_reduction'] and d['actual_CG_kernel_never_identified_with_original_AH_annihilator']
    assert d['same_three_original_G_full_C_kernel_dimension_lower']==5 and d['all_original_zero_repeats_full_lifts_and_fixed_roles_retained']
    assert d['complete_precise_mu1_H10_original_factor_exclusion'] and d['precise_mu1_inside_H_lower_bound']==11 and d['precise_mu1_original_G_upper_bound']==2 and d['precise_mu1_fixed_other_C_point_lower_bound']==12
    assert d['selected_own_B_point_lower_bound'] is None and not d['MAX12_or_both_individual_opposite12_claim']
    assert not d['H11_H12_H13_or_whole_mu1_general_SEM13_excluded'] and not d['actual_Lean_assembly_complete'] and not d['production_admitted']
    assert d['global_certified_interval']==[18,19] and d['global_rank_claim'] is None and d['extension_field_rank_claim'] is None
    expected_counts=dict(positive_S5_domains=2667,positive_S5_reference_scalar_matches=2667*8*8,
        canonical_S6_E2_planes=127,actual_output_rank4=78,complete_J3=36,FLAG_regular_J2=3,
        regular_regular_J2=1,Cartan_J2=3,noncommuting_J2=6,literal_same_original_leaf_scalar_matches=cells,
        separate_common_C_kernel_capacity_point_minors=15,exact_original_rank_controls=40,
        noncommuting_actual_CG_charts=12,original_noncommuting_word_controls=256,
        same_original_six_plane_activity_applications=6*256,nonzero_original_P_words=31,
        full_shared_C_families=31*128,direct_full_source_slice_coefficients=31*128*8*8,
        original_H10_G3_supports=286,exact_original_P_support_normalizations=31*286,
        same_original_leaf_family_role_joins=31*286*5*6,physical_source_normalizations=28,
        all_physical_source_plane_incidences=28*127,actual_trace_transport_coefficients=28*512,
        full_original_covector_pairings=28*256*8,whole_family_symmetry_coefficients=6*512,
        original_fixed_other_C_frontiers=70,declared_JSON_vertices=provenance['JSON_nodes'],
        declared_dependency_edges=provenance['full_edges'],declared_file_pins=provenance['unique_pins'])
    assert expected_counts==d['exact_counts']==v['exact_counts'] and d['completed_child_negative_producer_calls']==d['solver_calls']==0
    for f,h in SUBJECT.items():assert sha(H/f)==h,f
    result=dict(status='SEPARATE_COMPLETE_PRECISE_WHOLE_H10_ORIGINAL_FACTOR_COMPOSITION_AUDIT_PASS',audit_source_sha256=sha(__file__),
        subject_hashes=SUBJECT,helper_sha256=HELPERS,ordinary_result_sha256=ORDINARY,exact_counts=d['exact_counts'],
        independent_complete_positive_S5_prefix=positive,provenance=provenance,all_frozen_bytes_preserved=True,
        all8_completed_child_primary_ordinary_separate_restored_parent_interfaces_checked=True,
        all_original_P_full_shared_C_support_and_physical_routes_reconstructed=True,
        historical9372_FLAG_snapshot_not_fresh_formal_replay=True,producer_child_negative_solver_or_exploration_executed=False,
        H11_plus_whole_mu1_global_extension_Lean_admission_claim=False,seconds=time.monotonic()-start)
    assert result==json.loads(json.dumps(result));dest.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
if __name__=='__main__':main()
