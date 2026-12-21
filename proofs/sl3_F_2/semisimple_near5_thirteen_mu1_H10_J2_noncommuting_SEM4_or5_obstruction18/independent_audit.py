"""Separate physical SEM4/5 interface audit; never executes a child producer.

Tuple-matrix trace arithmetic, low-pivot descending subspaces, direct five-
tuples, last-pivot source gauges and B-first tight quads differ from the
producer. Published coordinates are used only to compare explicit witnesses.
"""
from pathlib import Path
from itertools import product, permutations, combinations
from collections import Counter
import ast, hashlib, importlib.util, json, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
SUBJECT = {
 'README.md':'86595aff2460b71295df5cd3f19b2f73d7abae2e2d5e2b7a1b19ace183a1bfb9',
 'CALIBRATION_PLAN.md':'7a371db2544d570fcbf0d6532049ad397f1650de3e3d2aefed4f6a4d753870f7',
 'SECOND_MATHEMATICAL_REVIEW.md':'5df17028476ae2bfed1885f8199fc0a65096dbad22b089dd081ab74e33478757',
 'INDEPENDENT_MATHEMATICAL_REVIEW.md':'4f0d1b68c0adfd8dc8158f5058db44902cec124042239e8dc35e0608adc46221',
 'SECOND_SOURCE_MATHEMATICAL_REVIEW.md':'2845af7204858a0ab26cb74cfcab7c14c17c32eb4fc0ede77f35956ca38b6f05',
 'PRE_FREEZE_SOURCE_REVIEW.json':'50faeb7b5376c3edaf05a10fbae42dfdeca4c1e6484336787ff0d36e37018180',
 'verify.py':'63775c02339f76364c64054eb0f23daf51808055d6c2b7f4baab7c954a8093aa',
 'data.json':'c92fe0c1e0da9c75209b9dc982c67908ccaa8bb1175843497c224a2bab052ae6',
 'verification.json':'c7384679ce63ae2398866c13d7e2826a8098438d7c21b65d8b6137d733a35487',
 'ORDINARY_REPLAY.md':'97d7b683e9b34c417638ad41a7e13f5e9a5bc76777a9f45266f4f85895c68cf2',
 'dependency_graph.py':'24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'}
HELPERS = {
 'independent_geometry.py':'58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205',
 'independent_provenance.py':'c91f4654fbc6b00e2fe3a669be4c6fe2608b50a6ab068dfa36acb14c8f851d5e',
 'independent_source_frames.py':'04d229497ab26c3e6c8c23e93bddff6d60c0995d280f903fefa4290e8b07af72'}
ORDINARY = '9243d2428401a5544bfda26cf4af7f280b77652c215293128ebde18e22fa0edf'

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())
def load(name):
    spec=importlib.util.spec_from_file_location(name,H/(name+'.py'))
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module);return module
def assignment(path,name):
    tree=ast.parse(path.read_text())
    return next(ast.literal_eval(n.value) for n in tree.body if isinstance(n,ast.Assign)
                and any(isinstance(t,ast.Name) and t.id==name for t in n.targets))
def packed(m): return sum(v<<i for i,v in enumerate(m))
def literal_sem(word):
    a,b,c,d,e=[word>>i&1 for i in range(5)]
    entries=[[b,c^e,0,0],[a,0,d,e],[0,d,c,0],[0,a,c,b]]
    return sum(entries[i][j]<<(4*i+j) for i,j in product(range(4),repeat=2))
def cross(G,T,first,middle,third):
    return [sum(G.dot(T[a][w],r)<<(4*i+j) for i,w in enumerate(middle)
                for j,r in enumerate(third)) for a in first]
def fibers(G,rows):
    space=G.span(rows)
    return [dict(middle_word=b,all_nonzero_third_words=cs) for b in range(1,16)
            if (cs:=[c for c in range(1,16) if sum(c<<(4*i) for i in range(4) if b>>i&1) in space])]
def minor(G,rows,p):
    rr=p['row_indices'];cc=p['column_indices']
    assert len(rr)==len(cc)==len(set(rr))==len(set(cc))==4
    small=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(cc)) for i in rr]
    assert small==p['literal_square_rows'] and G.rank(small)==4 and p['determinant_F2']==1

def interfaces(d,seed):
    formal=read(ROOT/'lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json')
    parent=read(ROOT/'results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json')
    required=['Sl3Rank.Sl3.FlagNoFive.all_weights_ne_five',
              'Sl3Rank.Sl3.FlagNoFive.all_radical_lives_ge_fourteen']
    assert all(t in formal['theorems'] for t in required)
    assert formal['axiom_count']==len(parent['qualified_axioms'])==74
    assert formal['qualified_axioms']==parent['qualified_axioms']
    assert formal['new_native_premises']==parent['new_native_premises']==0
    assert len(formal['formal_source_hashes'])==9372
    assert parent['actual_no_FLAG_five_complete'] and parent['original_frozen_composition_receipt_preserved']
    assert parent['frozen_composition_receipt_sha256']==seed['lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json']
    main=(ROOT/'lean/sl3_F_2/flag_near5_exclusion18/Main.lean').read_text()
    assert all('theorem '+t in main for t in ['all_weights_ne_five','all_radical_lives_ge_fourteen'])
    assert '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)' in main
    ten=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18'
    td=read(ten/'data.json');tv=read(ten/'verification.json');tp=read(ten/'independent_verification.json')
    tr=ROOT/'results/sl3_F_2'/ten.name;to=read(tr/'ordinary_replay.json');root=read(tr/'parent_audit.json')
    assert td['complete_pure_ten_relation_map_obstruction'] and not td['even_kernel_hypothesis_used']
    assert not td['actual_physical_sl3_application_complete']
    assert tv['source_sha256']==seed[str((ten/'verify.py').relative_to(ROOT))]
    assert tv['data_sha256']==seed[str((ten/'data.json').relative_to(ROOT))]
    assert tp['audit_source_sha256']==seed[str((ten/'independent_audit.py').relative_to(ROOT))]
    for f,h in tp['subject_hashes'].items():assert seed[str((ten/f).relative_to(ROOT))]==h
    assert tp['all_frozen_bytes_preserved'] and to['all_frozen_bytes_preserved']
    assert to['complete_computed_payload_rebuilt_and_compared'] and to['full_receipts_equal_except_seconds']
    assert root['historical_frozen_bytes_and_receipts_preserved'] and root['historical_primary_receipt_restored_before_peer']
    assert root['pure_ten_relation_map_obstruction_complete'] and not root['physical_sl3_application_complete']
    assert all(r['complete_semantic_receipt_match'] for r in root['runs'])
    for f,h in root['frozen_pins'].items():assert seed[str((ten/f).relative_to(ROOT))]==h
    assert d['completed_negative_interfaces']==dict(negative_interfaces=required+['completed_displayed_binary_L5_ten_relation_map_obstruction'],
        exact_FLAG_hypotheses=['r<=18','D.eval=tau','actual FLAG point'],inherited_FLAG_axioms=74,
        new_native_premises=0,inherited_FLAG_formal_snapshot_count=9372,
        old_formal_snapshot_authenticated_without_fresh_full_source_replay=True,
        all_child_complete_primary_ordinary_independent_root_metadata_authenticated=True,
        constituent_negative_verifier_executed=False,pure_ten_even_kernel_premise=False)

def maps(G,T,d,sems):
    group={packed(g):(g,gi) for g,gi in G.gl3()};all_images={};stabilizers=set()
    for key,(g,gi) in group.items():
        u=[G.coord(G.mm(G.mm(g,G.mat(a)),gi)) for a in G.U]
        all_images[key]=u
        if G.combo(u,64)==64:
            for transpose in [False,True]:
                images=[G.coord(tuple(G.mat(v)[3*j+i] for i in range(3) for j in range(3))) if transpose else v for v in u]
                stabilizers.add(tuple(images))
    assert len(group)==168 and len(stabilizers)==12
    checked={};normal={};observed=set()
    records=d['all12_actual_x_fixing_conjugation_transpose_maps']+d['all28_actual_SEM_input_inverse_full_covector_maps']
    assert len(records)==40
    for r in records:
        key=r['conjugating_matrix'];g,gi=group[key]
        assert packed(gi)==r['inverse_matrix']
        units=all_images[key]
        if r.get('full_transpose',False):units=[G.coord(tuple(G.mat(v)[3*j+i] for i in range(3) for j in range(3))) for v in units]
        inputs=[G.combo(units,v) for v in range(256)]
        inverse={v:i for i,v in enumerate(inputs)};assert len(inverse)==256
        back=[inverse[v] for v in range(256)]
        cv=[sum(G.dot(c,back[u])<<j for j,u in enumerate(G.U)) for c in range(256)]
        assert inputs==r['full_input_map'] and back==r['full_inverse_input_map'] and cv==r['full_original_covector_map']
        for a,b,c in product(G.U,repeat=3):assert G.dot(T[inputs[a]][inputs[b]],inputs[c])==G.dot(T[a][b],c)
        for c,u in product(range(256),G.U):assert G.dot(cv[c],inputs[u])==G.dot(c,u)
        assert r['all512_actual_coefficients_match'] and r['all2048_full_covector_pairings_match']
        checked[id(r)]=(inputs,back,cv)
        if 'actual_SEM_source' in r:
            center=r['actual_SEM_source'];assert center==inputs[64] and center not in normal
            assert key==min(k for k,us in all_images.items() if G.combo(us,64)==center)
            normal[center]=(inputs,back,cv)
        else:assert inputs[64]==64;observed.add(tuple(units))
    assert set(normal)==sems and observed==stabilizers
    return checked,normal

def geometry(G,T,d,sems,flags,checked):
    Nx=G.span(T[64][u] for u in G.U);Wx=G.ann(Nx)
    assert Nx==G.span(G.N) and Wx==G.span(G.W)
    section={c:max(v for v in range(256) if T[64][v]==c) for c in Nx}
    ordered=[G.combo(G.N,w) for w in range(16)]
    omega=[[G.dot(b,section[c]) for c in ordered] for b in ordered]
    assert omega==d['canonical_full_inverse_alternating_form']
    assert all(omega[i][i]==0 and omega[i][j]==omega[j][i] for i,j in product(range(16),repeat=2))
    assert G.rank(sum(omega[i][j]<<j for j in range(16)) for i in range(16))==4
    domains=G.all_spaces();records=d['all127_actual_original_E2_S6_domains']
    assert len(records)==len(domains)==127;seen=set();jcounts=Counter();expected_pairs=set()
    for r in records:
        e=set(r['actual_E2_nonzero_points'])|{0};s=frozenset(G.ann(e))
        assert s in domains and domains[s][0]==e and s not in seen;seen.add(s)
        assert G.span(r['full_AH_S6_basis'])==s and len(r['full_AH_S6_basis'])==6
        v=min(e-{0,64});z=v^64;outputs=[T[v][w] for w in [1,4,64,128]];j=G.rank(outputs)
        assert outputs==r['all4_actual_G_only_third_outputs'] and j==r['actual_output_rank']
        assert r['actual_point_ranks']==[G.rank(T[t][u] for u in G.U) for t in [v,z]];jcounts[j]+=1
        candidates=[f for f in [v,z] if f in flags and f^64 in sems and T[64][f]]
        if candidates:assert len(candidates)==1 and j==2;r_s=candidates[0]^64;expected_pairs.add((candidates[0],r_s));assert r['noncommuting_SEM_target']==r_s
        else:assert 'noncommuting_SEM_target' not in r
    assert jcounts=={2:13,3:36,4:78} and d['actual_small_output_rank_census']=={str(k):v for k,v in jcounts.items()}
    targets=d['all6_actual_SEM_cross_charts_and_FLAG_controls'];assert len(targets)==6
    assert {(r['actual_FLAG_f'],r['actual_SEM_s']) for r in targets}==expected_pairs
    actual=[]
    for r in targets:
        f,s=r['actual_FLAG_f'],r['actual_SEM_s'];Ns=G.span(T[s][u] for u in G.U);Nf=G.span(T[f][u] for u in G.U)
        Q=Nx&Ns;U={c for c in Ns if not G.dot(c,64)};R=G.ann(U);n=T[64][s]
        assert len(Q)==4 and Q==Nx&Nf==Ns&Nf and len(Ns|Nf)==28
        assert G.span(r['full_Ns_basis'])==Ns and G.span(r['full_Nf_basis'])==Nf and G.span(r['full_Q2_basis'])==Q
        assert n==r['actual_nonzero_n'] and n in Q-{0}
        assert all(not G.dot(b,section[c]) for b,c in product(Q,repeat=2))
        qs=[G.combo(r['full_Q2_basis'],w) for w in range(4)]
        assert r['all16_inverse_form_Q_pairings']==[[G.dot(b,section[c]) for c in qs] for b in qs]
        assert G.span(r['full_G_third_U3_basis'])==U and len(U)==8 and G.span(r['full_R5_ann_U_basis'])==R
        mid=r['actual_middle_Wx_chart_basis'];third=r['actual_third_complement_chart_basis'];first=r['actual_first_chart_basis']
        stab=d['all12_actual_x_fixing_conjugation_transpose_maps'][r['same_physical_stabilizer_index']];im,back,cv=checked[id(stab)]
        assert im[2]==f and mid==[im[w] for w in [1,4,64,128]] and third==[im[w] for w in [128,12,2,1]] and first==[im[u] for u in G.U]
        rows=cross(G,T,first,mid,third);assert rows==r['all8_actual_cross_first_rows'] and G.rank(rows)==r['actual_L5_rank']==5
        assert rows==[literal_sem(w) for w in [1,0,2,0,4,8,0,16]]
        assert G.span(rows)=={literal_sem(w) for w in range(32)}
        assert not fibers(G,rows)
        ownmid=G.greedy(Wx);ownthird=[];basis=[64]
        for v in sorted(R,reverse=True):
            if G.rank(basis+[v])>len(basis):basis.append(v);ownthird.append(v)
        assert len(ownthird)==4 and G.span(basis)==R
        ownrows=cross(G,T,G.U,ownmid,ownthird);assert G.rank(ownrows)==5 and not fibers(G,ownrows)
        firstkernel={a for a in range(256) if all(not G.dot(T[a][w],v) for w,v in product(ownmid,ownthird))}
        assert G.span(r['direct_first_kernel_F3_basis'])==firstkernel=={im[a] for a in G.span([2,8,64])}
        assert len(firstkernel)==8 and all(not G.dot(T[a][w],64) for a,w in product(G.U,Wx))
        # Explicit conversion of both small coordinate bases, including the
        # discarded actual x direction, rather than a tensor symmetry claim.
        mw={G.combo(ownmid,w):w for w in range(16)};tw={G.combo(basis,w):w for w in range(32)}
        for a,w,v in product(first,mid,third):
            word=mw[w];tword=tw[v]>>1
            reconstructed=0
            for i in range(4):
                for j in range(4):
                    if word>>i&1 and tword>>j&1:reconstructed^=G.dot(T[a][ownmid[i]],ownthird[j])
            assert reconstructed==G.dot(T[a][w],v)
        minor(G,[T[s][u] for u in G.U],r['positive_SEM4_minor']);minor(G,[T[f][u] for u in G.U],r['positive_FLAG4_minor'])
        fullD={v for v in G.span(list(Ns)+list(Nf)) if not G.dot(v,64)}
        extensions={frozenset(G.span(list(Q)+[v])) for v in fullD-Nx}
        assert len(extensions)==4 and {frozenset(G.span(b)) for b in r['all4_original_preorientation_G3_extensions']}==extensions
        for ext in extensions:assert len(ext)==8 and ext&Nx==Q
        control=r['retained_FLAG4_control'];UF={c for c in Nf if not G.dot(c,64)};RF=G.ann(UF)
        assert G.span(control['full_Uf_basis'])==UF and G.span(control['full_Rf_basis'])==RF
        tc=control['actual_third_complement'];assert G.span([64]+tc)==RF and len(tc)==4
        flagrows=cross(G,T,G.U,[1,4,64,128],tc)
        assert flagrows==control['actual_cross_first_rows'] and G.rank(flagrows)==5
        assert fibers(G,flagrows)==control['complete_nonempty_rankone_fibers'] and fibers(G,flagrows)
        assert control['NOT_admitted_through_SEM_rankone_free_interface']
        actual.append((f,s,Q,n,r['full_Q2_basis']))
    return Nx,Wx,section,actual

def tight_quads(G,T,d,targets):
    expected={r['actual_SEM_s']:r for r in d['all6_complete_tight_SEM4_original_quad_domains']};assert len(expected)==6
    total=0
    for _,s,Q,n,_ in targets:
        Ns=G.span(T[s][u] for u in G.U);U={v for v in Ns if not G.dot(v,64)};rebuilt={}
        for tail in permutations(sorted(Ns-{0,n},reverse=True),3):
            B=[n]+list(tail)
            if G.rank(B)!=4:continue
            C=[]
            for j in range(4):
                v=max(v for v in range(256) if [G.dot(b,v) for b in B]==[int(k==j) for k in range(4)])
                C.append(T[s][v])
            assert G.span(C)==Ns and G.span(C[1:])==U and G.dot(C[0],64)==1
            assert all(not G.dot(v,s) for v in B+C)
            for u in G.U:assert G.combo(C,sum(G.dot(b,u)<<j for j,b in enumerate(B)))==T[s][u]
            key=(C[0],tuple(C[1:]));assert key not in rebuilt;rebuilt[key]=B
        published=expected[s]['all1344_original_coupled_tight_quads'];assert len(published)==len(rebuilt)==1344
        seen=set()
        for r in published:
            key=(r['full_original_CIi'],tuple(r['full_ordered_original_CG_basis']))
            assert key not in seen and rebuilt[key]==r['uniquely_read_full_original_BIi_and_BG'];seen.add(key)
            assert r['exact_full_original_BIi_is_n']
        assert seen==set(rebuilt);total+=len(rebuilt)
    return total

def discrete(G,d):
    activities=[];census=Counter()
    for iw,gw in product(range(32),range(8)):
        g=gw.bit_count();a=iw.bit_count()+g;af=5-iw.bit_count()+g
        if g<2:case='G_ONLY_ACTUAL_Q2_REQUIRES_TWO_ACTIVE_ORIGINAL_G'
        elif min(a,af)<4:case='ACTUAL_RANK_FOUR_POINT_FLOOR'
        elif af==5:case='COMPILED_ACTUAL_FLAG_NO_FIVE'
        elif g==2:assert (a,af)==(5,4);case='FULL_Ns_NOT_IN_OLD_T_QUOTIENT_DIMENSION_TWO_VS_ONE'
        else:assert g==3;case={4:'SEM4_TIGHT_FULL_CG_U',5:'SEM5_ISOTROPIC_FLAG14_FORCES_FULL_CG_U',7:'SEM7_FLAG4_RETAINED_SEPARATELY'}[a]
        census[case]+=1;activities.append(dict(original_I_s_word=iw,original_G_s_word=gw,active_G=g,source_SEM_activity=a,source_FLAG_activity=af,case=case))
    assert activities==d['all256_original_two_point_activity_words'] and dict(census)==d['original_activity_outcome_census']
    joins=[]
    for pair in combinations(range(5),2):
        mask=sum(1<<i for i in pair)
        for P in range(1,32):
            case=('ORIGINAL_NONZERO_n_EXCLUDES_P_RESTRICTION_ZERO_ON_Is' if not P&mask else 'ORIGINAL_SUPPORTED_P_RELATION_FORCES_n_ZERO' if not P&~mask else 'EXACT_ORIGINAL_P_NONZERO_ON_BOTH_Is_AND_If')
            joins.append(dict(original_Is_slots=list(pair),original_P_word=P,case=case))
    assert joins==d['all310_original_SEM5_pair_circuit_joins']
    slots=[]
    for t in d['all6_actual_SEM_cross_charts_and_FLAG_controls']:
        for i,P in product(range(5),range(1,32)):
            case=('ACTUAL_NONZERO_n_REQUIRES_PI_ONE' if not P>>i&1 else 'UNIT_ORIGINAL_P_FORCES_FULL_BIi_ZERO_VS_n' if P==1<<i else 'ORIGINAL_PI_ONE_AND_FULL_BIi_n_RETAINED')
            slots.append(dict(actual_SEM_s=t['actual_SEM_s'],original_I_slot=i,original_P_word=P,case=case))
    assert slots==d['all930_same_original_tight_slot_circuit_joins']
    return dict(activity_words=256,SEM5_original_P_pair_joins=len(joins),SEM4_original_P_slot_joins=len(slots))

def physical_bindings(G,T,d,sems,flags,normal):
    targets={r['actual_SEM_s']:r for r in d['all6_actual_SEM_cross_charts_and_FLAG_controls']};seen=set()
    records=d['all168_physical_original_pair_bindings'];assert len(records)==28
    for r in records:
        x=r['actual_SEM_source'];im,back,cv=normal[x];assert len(r['all6_original_noncommuting_pair_bindings'])==6
        for b in r['all6_original_noncommuting_pair_bindings']:
            t=targets[b['canonical_SEM_preimage']];s=im[t['actual_SEM_s']];f=im[t['actual_FLAG_f']]
            assert (s,f)==(b['actual_SEM_s'],b['actual_FLAG_f']) and s in sems and f in flags and x^s==f and T[x][s]
            assert (x,s) not in seen;seen.add((x,s))
            U={v for v in G.span(T[s][u] for u in G.U) if not G.dot(v,x)}
            assert U==G.span(b['actual_full_U3_basis'])=={cv[c] for c in G.span(t['full_G_third_U3_basis'])}
            for key,old in [('actual_middle_chart','actual_middle_Wx_chart_basis'),('actual_third_complement','actual_third_complement_chart_basis'),('actual_first_chart','actual_first_chart_basis')]:assert b[key]==[im[v] for v in t[old]]
            assert cross(G,T,b['actual_first_chart'],b['actual_middle_chart'],b['actual_third_complement'])==b['all8_full_actual_L5_rows']==t['all8_actual_cross_first_rows']
            assert G.ann(U)==G.span([x]+b['actual_third_complement'])
    assert seen=={(x,s) for x,s in product(sems,repeat=2) if x!=s and x^s in flags and T[x][s]} and len(seen)==168

def main():
    started=time.monotonic();out=H/'independent_verification.json';assert not out.exists()
    for f,h in SUBJECT.items():assert sha(H/f)==h,f
    for f,h in HELPERS.items():assert sha(H/f)==h,f
    op=ROOT/'results/sl3_F_2'/H.name/'ordinary_replay.json';assert sha(op)==ORDINARY
    d=read(H/'data.json');v=read(H/'verification.json');ordinary=read(op)
    assert d==json.loads(json.dumps(d)) and d['source_sha256']==v['source_sha256']==SUBJECT['verify.py']
    assert d['proof_sha256']==v['proof_sha256']==SUBJECT['README.md'] and v['data_sha256']==SUBJECT['data.json']
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['full_receipts_equal_except_seconds'] and ordinary['complete_computed_payload_rebuilt_and_compared']
    assert {k:w for k,w in ordinary['full_ordinary_receipt'].items() if k!='seconds'}=={k:w for k,w in v.items() if k!='seconds'}
    for f,h in ordinary['frozen_sha256'].items():assert SUBJECT[f]==h
    seed=assignment(H/'verify.py','PINS');assert seed==d['immutable_dependencies']
    G=load('independent_geometry');P=load('independent_provenance');F=load('independent_source_frames')
    provenance=P.audit(ROOT,seed,d['declared_dependency_graph'],H/'dependency_graph.py');interfaces(d,seed)
    T=G.actual();assert [packed(G.mat(u)) for u in G.U]==d['literal_matrix_basis']
    assert [[T[a][b] for b in G.U] for a in G.U]==d['all512_literal_trace_tensor_coefficients']
    assert [sum(G.tr(G.mm(G.mat(a),G.mat(b)))<<j for j,b in enumerate(G.U)) for a in G.U]==d['literal_trace_Gram_rows']
    ranks={a:G.rank(T[a][u] for u in G.U) for a in range(1,256)}
    assert d['all255_actual_point_ranks']==[dict(actual_point=a,actual_matrix_rank=ranks[a]) for a in range(1,256)]
    sems={a for a in range(1,256) if G.mm(G.mat(a),G.mat(a))==G.mat(a)};flags={a for a in range(1,256) if not any(G.mm(G.mat(a),G.mat(a)))}
    assert sems==set(d['actual_SEM_points']) and flags==set(d['actual_FLAG_points']) and (len(sems),len(flags))==(28,21)
    assert Counter(ranks.values())=={4:49,6:206}
    checked,normal=maps(G,T,d,sems);Nx,Wx,section,targets=geometry(G,T,d,sems,flags,checked)
    frame_counts=F.audit(G,T,Nx,Wx,section,targets,d['full_original_source_frame_calibration'])
    assert tight_quads(G,T,d,targets)==8064;word_counts=discrete(G,d);physical_bindings(G,T,d,sems,flags,normal)
    assert d['all6_original_family_role_permutations']==[list(p) for p in permutations(range(3))]
    for p in permutations(range(3)):
        for args in product(G.U,repeat=3):assert G.dot(T[args[p[0]]][args[p[1]]],args[p[2]])==G.dot(T[args[0]][args[1]],args[2])
    counts=dict(actual_E2_S6_planes=127,noncommuting_canonical_contexts=6,physical_original_source_SEM_pairs=168,
        positive_SEM_L5_charts=6,retained_FLAG_rankone_containing_controls=6,full_preorientation_Q_extensions=24,
        all_original_activity_words=256,all_original_SEM5_Is_pair_circuit_joins=310,ordered_physical_Nx_bases=20160,
        original_circuit_words=31,full_original_BI_frames=624960,full_common_C_symbolic_families=79994880,
        canonical_explicit_C_lift_families=3968,direct_full_source_tensor_coefficients=1290240,
        original_isotropic_pair_frame_joins=241920,original_full_q_readouts=725760,tight_SEM4_full_C_quadruples=8064,
        all_original_I_slot_positions=5,coupled_tight_quad_slot_applications=40320,full_original_tight_I_slot_circuit_joins=930,
        actual_source_normalizations=28,actual_x_fixing_conjugation_transpose_maps=12,full_tensor_map_coefficients=20480,
        full_original_covector_map_pairings=81920,original_family_permutations=6,all_literal_family_permutation_coefficients=3072)
    assert counts==d['exact_counts']==v['exact_counts']==ordinary['exact_counts']
    truth=['complete_precise_noncommuting_SEM4_or5_obstruction','original_selected_B_thirteen_live_is_explicit_premise',
        'same_original_H_D6_equals_kernel_B4_and_maps_onto_actual_L5','third_x_column_zero_only_on_D',
        'all_original_zero_repeated_columns_and_full_lifts_retained','physical_all6_positive_charts_and_transports_complete']
    false=['individual_H_C_descends_mod_x_claim','arbitrary_GL4_frame_change_claimed_actual_tensor_symmetry',
        'SEM7_FLAG4_excluded','whole_noncommuting_or_J2_or_H10_excluded','analytic_SEM13_or_zero_mu_or_H9_negative_used',
        'new_actual_Lean_or_production_admission','global_or_extension_or_intrinsic_rank_claim']
    assert all(d[k] is True for k in truth) and all(d[k] is False for k in false)
    for f,h in SUBJECT.items():assert sha(H/f)==h,f
    result=dict(status='SEPARATE_ACTUAL_NONCOMMUTING_SEM4_OR5_FINITE_INTERFACE_AUDIT_PASS',
        audit_source_sha256=sha(Path(__file__)),helper_sha256={f:sha(H/f) for f in HELPERS},
        subject_hashes=SUBJECT,ordinary_result_sha256=ORDINARY,exact_counts=counts,independent_source_frames=frame_counts,
        original_word_interfaces=word_counts,provenance=provenance,all_frozen_bytes_preserved=True,
        producer_or_child_negative_imported_or_executed=False,formal9372_snapshot_authenticated_without_new_source_replay=True,
        complete_precise_SEM4_or5_only=True,SEM7_FLAG4_or_whole_J2_H10_global_claim=False,
        new_Lean_or_production_admission=False,seconds=time.monotonic()-started)
    assert result==json.loads(json.dumps(result));out.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))

if __name__=='__main__': main()
