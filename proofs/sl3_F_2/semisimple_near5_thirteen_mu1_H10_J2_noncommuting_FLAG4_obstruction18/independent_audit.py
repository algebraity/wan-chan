"""Separate positive actual FLAG4 reconstruction; no child code execution.
Direct tuple arithmetic, descending actual bases, last-pivot source gauges,
and B-first full tight quadruples preserve all original full factor lifts.
"""
from pathlib import Path
from itertools import product, permutations
from collections import Counter
import ast, hashlib, importlib.util, json, time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SUBJECT={
 'README.md':'1431f3cb72ba3e96c659da02416f229d66fe6577bfc5fab8bd863b9a385ef2d8',
 'CALIBRATION_PLAN.md':'b31c66c1440a16431e2b1c1ffd24fcdcaa0b493095d52f1591e260fda1871822',
 'SECOND_MATHEMATICAL_REVIEW.md':'80ee8f5c8d3d6124d2fb65cc92ab308c33f99e2dc273636b9fcd17d56898287c',
 'INDEPENDENT_MATHEMATICAL_REVIEW.md':'ae047fc2643e53f75868ab0e3e88cdee656c5ae6692317a31a05ace3b9b40aab',
 'SECOND_SOURCE_MATHEMATICAL_REVIEW.md':'d805d04861ba109bb691fa14be1d5ccdbc51871e9075e4c706f0017dafb882aa',
 'PRE_FREEZE_SOURCE_REVIEW.json':'a5a80f84c52bae8f029d154678c9ca7eb8e29fc3468b3ad7773f9ee373a56c83',
 'verify.py':'2b2a1ddaaf1c824e7e0413499071f552b237d3fcbfcf5508863d0c85e72679fb',
 'data.json':'74bc2948f2eb358783fdffaa2fedb23f215501b1e8086e7b9730f25c6b2e42b6',
 'verification.json':'203d14cb2122c7cb1dc7ae4c62de253595eb47a050b4becb2556187a95b87f37',
 'ORDINARY_REPLAY.md':'6c8fae17ecf396aacd759fabb380120763c1f82c7f38b48da634e7143c810deb'}
ORDINARY='7b8a43e8ad8a0293e0d0829721fd153aac0e5a98d45943264ce88beebb7102e2'
HELPERS={
 'independent_geometry.py':'58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205',
 'independent_source_frames.py':'365dfd6ab63ffd8075c43b5b034aa91d70d4b0ad8a484607ad3bec35ef3778fa',
 'independent_transport.py':'d482c922f1de8aeb6e27fe5f852fbf74a2799f293e6087e0c8f91ffcade211d2'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name):
    spec=importlib.util.spec_from_file_location(name,H/(name+'.py'));m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
def assigned(path,name):
    return next(ast.literal_eval(n.value) for n in ast.parse(path.read_text()).body if isinstance(n,ast.Assign)
        and any(isinstance(t,ast.Name) and t.id==name for t in n.targets))
def literal(w):
    a,b,c,d,e=[w>>i&1 for i in range(5)];rows=[[b,c,0,0],[a,0,d,e],[0,d,c,0],[0,0,c,b]]
    return sum(rows[i][j]<<(4*i+j) for i,j in product(range(4),repeat=2))

def child_interface(d,pins):
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    name='semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18'
    child=ROOT/'proofs/sl3_F_2'/name;results=ROOT/'results/sl3_F_2'/name
    data=read(child/'data.json');v=read(child/'verification.json');peer=read(child/'independent_verification.json')
    ordinary=read(results/'ordinary_replay.json');parent=read(results/'parent_audit.json')
    prefix=str(child.relative_to(ROOT))+'/'
    assert data['complete_pure_FLAG_nine_and_ten_relation_map_obstruction'] and not data['actual_physical_sl3_application_complete']
    assert not data['even_kernel_or_equal_C_hypothesis'] and not data['original_C_assignment_enumeration']
    assert len(data['immutable_local_dependencies'])==3
    for f,h in data['immutable_local_dependencies'].items():assert pins[prefix+f]==h and sha(child/f)==h
    assert [r['packed_matrix'] for r in data['all32_actual_scalar_matrices']]==[literal(w) for w in range(32)]
    for key,f in [('source_sha256','verify.py'),('data_sha256','data.json'),('proof_sha256','README.md')]:assert v[key]==pins[prefix+f]
    assert peer['audit_source_sha256']==pins[prefix+'independent_audit.py']
    for f,h in peer['subject_hashes'].items():assert pins[prefix+f]==h
    assert peer['ordinary_result_sha256']==pins[str((results/'ordinary_replay.json').relative_to(ROOT))]
    assert peer['all_frozen_bytes_preserved'] and peer['original_C_assignments_enumerated']==0
    assert not peer['producer_child_solver_or_exploration_imported_or_executed']
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['full_receipts_equal_except_seconds'] and ordinary['complete_computed_payload_rebuilt_and_compared']
    for f,h in ordinary['frozen_sha256'].items():assert pins[prefix+f]==h
    assert {k:w for k,w in ordinary['full_ordinary_receipt'].items() if k!='seconds'}=={k:w for k,w in v.items() if k!='seconds'}
    assert parent['historical_frozen_bytes_and_receipts_preserved'] and parent['historical_primary_receipt_restored_before_peer']
    assert parent['complete_peer_written_receipt_compared'] and all(r['complete_semantic_receipt_match'] for r in parent['runs'])
    for f,h in parent['frozen_pins'].items():assert pins[prefix+f]==h
    assert parent['pure_FLAG_nine_ten_relation_map_obstruction_complete'] and not parent['physical_sl3_application_complete']
    assert data['exact_counts']==v['exact_counts']==ordinary['exact_counts']==peer['exact_counts']
    assert d['negative_mathematical_predecessors']==[name]
    assert d['completed_pure_FLAG_child_interface']==dict(sole_negative_interface='completed_pure_FLAG_nine_ten_relation_map_obstruction',
        actual_FLAG_no5_or_live14_or_analytic_SEM13_zero_mu_H9_negative_used=False,
        all3_custom_immutable_local_dependency_seeds_explicitly_authenticated=True,
        all_primary_ordinary_independent_written_receipt_and_restored_parent_semantics_authenticated=True,
        child_negative_verifier_imported_or_executed=False,child_exact_counts=data['exact_counts'],actual_Lean_and_production_still_separate=True)

def domains(G,M,T,d,sems,flags,checked):
    Nx=G.span(T[64][u] for u in G.U);Wx=G.ann(Nx);assert Nx==G.span(G.N) and Wx==G.span(G.W)
    sections={c:max(v for v in range(256) if T[64][v]==c) for c in Nx};order=[G.combo(G.N,w) for w in range(16)]
    assert d['canonical_full_source_inverse_form']==[[G.dot(b,sections[c]) for c in order] for b in order]
    actual=G.all_spaces();seen=set();census=Counter();pairs=set()
    for r in d['all127_actual_original_S6_E2_domains']:
        E=set(r['actual_E2_nonzero_points'])|{0};S=frozenset(G.ann(E));assert S in actual and S not in seen and actual[S][0]==E;seen.add(S)
        assert G.span(r['full_original_AH_S6_basis'])==S
        v=min(E-{0,64});outs=[T[v][w] for w in [1,4,64,128]];j=G.rank(outs)
        assert r['actual_all4_G_only_full_third_outputs']==outs and r['actual_J_rank']==j
        assert r['actual_non_source_point_ranks']==[G.rank(T[t][u] for u in G.U) for t in [v,v^64]];census[j]+=1
        fs=[f for f in [v,v^64] if f in flags and f^64 in sems and T[64][f]]
        if fs:assert len(fs)==1 and j==2;pairs.add((fs[0],fs[0]^64));assert r['original_FLAG_four_target']==fs[0]
        else:assert 'original_FLAG_four_target' not in r
    assert len(seen)==127 and census=={2:13,3:36,4:78} and d['actual_S6_output_rank_census']=={str(k):v for k,v in census.items()}
    targets=d['all6_actual_Uf_FLAG_L5_full_first_kernel_charts'];assert len(targets)==6
    assert {(r['actual_FLAG_f'],r['actual_SEM_s']) for r in targets}==pairs
    for r in targets:
        f,s=r['actual_FLAG_f'],r['actual_SEM_s'];Nf=G.span(T[f][u] for u in G.U);Ns=G.span(T[s][u] for u in G.U)
        Q=Nx&Ns;Uf={c for c in Nf if not G.dot(c,64)};R=G.ann(Uf);n=T[64][s]
        assert G.span(r['full_Nf_basis'])==Nf and G.span(r['full_Ns_basis'])==Ns
        assert len(Q)==4 and Q==Nx&Nf==Ns&Nf and G.span(r['full_Q2_basis'])==Q
        assert n==r['actual_nonzero_n'] and n in Q-{0} and T[f][64]==n
        assert all(not G.dot(b,sections[c]) for b,c in product(Q,repeat=2))
        assert len(G.span(list(Ns)+list(Nx)))==64 and r['actual_Ns_quotient_Nx_dimension']==2 and r['old_T_quotient_Nx_dimension']==1
        assert G.span(T[s][w] for w in Wx)==Q and r['all4_G_only_output_columns']==[T[s][w] for w in [1,4,64,128]]
        assert G.span(r['full_G_third_Uf3_basis'])==Uf and len(Uf)==8 and G.span(r['full_Rf5_basis'])==R
        stab=d['all12_actual_x_fixing_conjugation_transpose_maps'][r['same_actual_stabilizer_index']];im,back,cv=checked[id(stab)]
        mid=r['actual_middle_chart_basis'];third=r['actual_third_complement_chart_basis'];first=r['actual_first_chart_basis']
        assert im[2]==f and mid==[im[w] for w in [1,4,64,128]] and third==[im[v] for v in [128,8,2,1]] and first==[im[u] for u in G.U]
        rows=M.cross(G,T,first,mid,third);assert rows==r['all8_literal_FLAG_cross_first_rows']==[literal(w) for w in [1,0,2,0,4,8,0,16]]
        assert G.span(rows)=={literal(w) for w in range(32)} and G.rank(rows)==r['actual_FLAG_cross_rank']==5
        assert M.fibers(G,rows)==r['complete_nonempty_rankone_fibers']==[dict(middle_word=2,all_nonzero_third_words=[1,8,9])]
        ownmid=G.greedy(Wx);full=[64];ownthird=[]
        for v in sorted(R,reverse=True):
            if G.rank(full+[v])>len(full):full.append(v);ownthird.append(v)
        assert len(ownthird)==4 and G.span(full)==R
        ownrows=M.cross(G,T,G.U,ownmid,ownthird);assert G.rank(ownrows)==5
        assert sum(len(q['all_nonzero_third_words']) for q in M.fibers(G,ownrows))==3
        kernel={a for a in range(256) if all(not G.dot(T[a][w],v) for w,v in product(ownmid,R))}
        assert kernel==G.span(r['full_first_kernel_F3_basis'])=={im[a] for a in G.span([2,8,64])}
        assert len(kernel)==8 and {64,s,f}<=kernel
        mw={G.combo(ownmid,w):w for w in range(16)};tw={G.combo(full,w):w for w in range(32)}
        assert all(not G.dot(T[a][w],64) for a,w in product(G.U,Wx))
        for a,w,v in product(first,mid,third):
            word=mw[w];tword=tw[v]>>1;value=0
            for i,j in product(range(4),repeat=2):
                if word>>i&1 and tword>>j&1:value^=G.dot(T[a][ownmid[i]],ownthird[j])
            assert value==G.dot(T[a][w],v)
        M.minor(G,[T[f][u] for u in G.U],r['positive_FLAG4_minor']);M.minor(G,[T[s][u] for u in G.U],r['positive_SEM4_minor'])
    return Nx,targets

def tight(G,T,d,targets):
    records={r['actual_FLAG_f']:r['all1344_full_original_tight_quadruples'] for r in d['all6_complete_full_FLAG4_tight_original_quad_domains']}
    assert len(records)==6;count=0
    for r in targets:
        f,n=r['actual_FLAG_f'],r['actual_nonzero_n'];Nf=G.span(T[f][u] for u in G.U);Uf={c for c in Nf if not G.dot(c,64)};own={}
        for tail in permutations(sorted(Nf-{0,n},reverse=True),3):
            B=[n]+list(tail)
            if G.rank(B)!=4:continue
            C=[T[f][max(v for v in range(256) if [G.dot(b,v) for b in B]==[int(i==j) for i in range(4)])] for j in range(4)]
            assert G.span(C)==Nf and G.span(C[1:])==Uf and G.dot(C[0],64)==1
            assert all(not G.dot(v,f) for v in B+C)
            for u in G.U:assert G.combo(C,sum(G.dot(b,u)<<j for j,b in enumerate(B)))==T[f][u]
            bx=sum(G.dot(b,64)<<j for j,b in enumerate(B[1:]));assert G.combo(C[1:],bx)==n
            key=(C[0],tuple(C[1:]));assert key not in own;own[key]=(B,bx)
        assert len(own)==len(records[f])==1344;seen=set()
        for q in records[f]:
            key=q['full_original_CIi'],tuple(q['full_ordered_original_CG_basis']);assert key not in seen;seen.add(key)
            B,bx=own[key];assert B==q['exact_same_full_BIi_and_BG_readout'] and bx==q['same_original_BG_x_word']
            assert q['original_BIi_equals_actual_n'] and q['word_is_n_in_SAME_CG_basis']
        assert seen==set(own);count+=len(own)
    assert count==8064
    joins=[]
    for r in targets:
        for i,P in product(range(5),range(1,32)):
            case='NONZERO_n_FORCES_ORIGINAL_PI_ONE' if not P>>i&1 else 'ORIGINAL_UNIT_P_FULL_BIi_ZERO_CONTRADICTS_n' if P==1<<i else 'SAME_ORIGINAL_PI_ONE_AND_FULL_BIi_n_RETAINED'
            joins.append(dict(actual_FLAG_f=r['actual_FLAG_f'],old_original_I_slot=i,old_original_P_word=P,case=case))
    assert joins==d['all930_same_original_I_slot_P_joins']

def words(d):
    result=[];census=Counter()
    for iw,gw in product(range(32),range(8)):
        g=gw.bit_count();af=iw.bit_count()+g;s=5-iw.bit_count()+g
        if af!=4:case='OUTSIDE_EXPLICIT_SOURCE_FLAG_FOUR_LEAF'
        elif g<2:case='ACTUAL_G_ONLY_Q2_REQUIRES_AT_LEAST_TWO_ACTIVE_G'
        elif g==2:assert s==5;case='FULL_ACTIVE_CG_Q2_PUTS_Ns_IN_T_IMPOSSIBLY'
        else:assert g==3 and s==7 and iw.bit_count()==1;case='ONE_ORIGINAL_I_AND_ALL_THREE_G_TIGHT_FLAG_FOUR'
        result.append(dict(original_I_f_word=iw,original_G_f_word=gw,source_FLAG_activity=af,source_SEM_activity=s,actual_active_G=g,case=case));census[case]+=1
    assert result==d['all256_original_first_activity_word_controls'] and dict(census)==d['original_activity_case_census']
    assert list(sorted(census.values()))==[5,30,35,186]

def physical(G,M,T,d,sems,flags,normal,targets):
    source={r['actual_FLAG_f']:r for r in targets};seen=set();records=d['all168_same_original_physical_FLAG_pair_bindings'];assert len(records)==28
    for r in records:
        x=r['actual_SEM_source'];im,back,cv=normal[x];assert len(r['all6_same_original_FLAG_pair_bindings'])==6
        for b in r['all6_same_original_FLAG_pair_bindings']:
            t=source[b['canonical_FLAG_preimage']];f,s=im[t['actual_FLAG_f']],im[t['actual_SEM_s']]
            assert (f,s)==(b['actual_FLAG_f'],b['actual_SEM_s']) and f in flags and s in sems and x^s==f and T[x][f]
            assert (x,f) not in seen;seen.add((x,f));Uf={c for c in G.span(T[f][u] for u in G.U) if not G.dot(c,x)};Rf=G.ann(Uf)
            assert G.span(b['actual_full_Uf_basis'])==Uf=={cv[c] for c in G.span(t['full_G_third_Uf3_basis'])}
            assert G.span(b['actual_Rf_basis'])==Rf
            for key,old in [('actual_middle_chart','actual_middle_chart_basis'),('actual_third_complement','actual_third_complement_chart_basis'),('actual_first_chart','actual_first_chart_basis')]:assert b[key]==[im[v] for v in t[old]]
            assert G.span([x]+b['actual_third_complement'])==Rf
            assert M.cross(G,T,b['actual_first_chart'],b['actual_middle_chart'],b['actual_third_complement'])==b['all8_exact_actual_FLAG_L5_rows']==t['all8_literal_FLAG_cross_first_rows']
            kernel={a for a in range(256) if all(not G.dot(T[a][w],v) for w,v in product(b['actual_middle_chart'],b['actual_Rf_basis']))}
            assert kernel==G.span(b['actual_first_kernel_F_basis'])=={im[a] for a in G.span(t['full_first_kernel_F3_basis'])}
    assert seen=={(x,f) for x,f in product(sems,flags) if x^f in sems and T[x][f]} and len(seen)==168

def main():
    tick=time.monotonic();out=H/'independent_verification.json';assert not out.exists()
    for f,h in SUBJECT.items():assert sha(H/f)==h,f
    for f,h in HELPERS.items():assert sha(H/f)==h,f
    op=ROOT/'results/sl3_F_2'/H.name/'ordinary_replay.json';assert sha(op)==ORDINARY
    d=read(H/'data.json');v=read(H/'verification.json');ordinary=read(op)
    assert d==json.loads(json.dumps(d)) and d['source_sha256']==v['source_sha256']==SUBJECT['verify.py']
    assert d['proof_sha256']==v['proof_sha256']==SUBJECT['README.md'] and v['data_sha256']==SUBJECT['data.json']
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['full_receipts_equal_except_seconds'] and ordinary['complete_computed_payload_rebuilt_and_compared']
    assert {k:w for k,w in ordinary['full_ordinary_receipt'].items() if k!='seconds'}=={k:w for k,w in v.items() if k!='seconds'}
    for f,h in ordinary['frozen_sha256'].items():assert SUBJECT[f]==h
    pins=assigned(H/'verify.py','PINS');assert d['immutable_dependencies']==pins;child_interface(d,pins)
    G=load('independent_geometry');F=load('independent_source_frames');M=load('independent_transport');T=G.actual()
    assert [M.packed(G.mat(u)) for u in G.U]==d['literal_matrix_basis']
    assert [[T[a][b] for b in G.U] for a in G.U]==d['all512_actual_literal_trace_tensor_coefficients']
    assert [sum(G.tr(G.mm(G.mat(a),G.mat(b)))<<j for j,b in enumerate(G.U)) for a in G.U]==d['literal_trace_Gram_rows']
    ranks={a:G.rank(T[a][u] for u in G.U) for a in range(1,256)}
    assert d['all255_actual_point_ranks']==[dict(point=a,rank=ranks[a]) for a in range(1,256)] and Counter(ranks.values())=={4:49,6:206}
    sems={a for a in range(1,256) if G.mm(G.mat(a),G.mat(a))==G.mat(a)};flags={a for a in range(1,256) if not any(G.mm(G.mat(a),G.mat(a)))}
    assert sems==set(d['actual_SEM_points']) and flags==set(d['actual_FLAG_points']) and (len(sems),len(flags))==(28,21)
    checked,normal=M.maps(G,T,d,sems);Nx,targets=domains(G,M,T,d,sems,flags,checked)
    source=F.audit(G,T,Nx,d['all_original_full_outside_source_frame_calibrations']);tight(G,T,d,targets);words(d)
    physical(G,M,T,d,sems,flags,normal,targets)
    assert d['all6_full_original_family_role_permutations']==[list(p) for p in permutations(range(3))]
    for p in permutations(range(3)):
        for args in product(G.U,repeat=3):assert G.dot(T[args[p[0]]][args[p[1]]],args[p[2]])==G.dot(T[args[0]][args[1]],args[2])
    counts=dict(actual_S6_domains=127,canonical_noncommuting_FLAG_targets=6,physical_original_source_FLAG_pairs=168,
        complete_actual_FLAG_L5_rankone_fibers=6,full_ordered_physical_Nx_bases=20160,original_circuit_words=31,
        full_original_BI_frames=624960,full_symbolic_shared_C_families=79994880,canonical_explicit_C_lifts=3968,
        direct_source_tensor_coefficients=1290240,full_tight_FLAG4_C_quadruples=8064,original_I_slot_positions=5,
        whole_original_tight_quad_slot_maps=40320,all_original_slot_P_joins=930,exact_same_original_BG_x_word_readouts=8064,
        original_first_activity_words=256,explicit_FLAG4_words=70,actual_source_normalizations=28,
        actual_x_fixing_conjugation_transpose_maps=12,actual_tensor_transport_coefficients=20480,
        full_original_covector_transport_pairings=81920,actual_family_role_permutation_coefficients=3072)
    assert counts==d['exact_counts']==v['exact_counts']
    for key in ['complete_precise_noncommuting_FLAG4_obstruction','original_selected_B_thirteen_live_is_explicit_premise',
        'all_original_zero_repeated_restrictions_and_full_lifts_retained','exact_same_H_D6_equals_kernel_B4_and_maps_onto_actual_FLAG_L5']:assert d[key] is True
    for key in ['individual_C_H_descends_mod_x_claim','arbitrary_GL4_frame_change_claimed_actual_tensor_symmetry',
        'actual_FLAG_no5_live14_or_analytic_SEM13_zero_mu_H9_negative_used','child_or_prior_negative_verifier_imported_or_executed',
        'full_tensor_summand_merge_or_deletion','whole_noncommuting_J2_or_H10_excluded','actual_Lean_or_production_admission',
        'intrinsic_global_or_extension_field_rank_claim']:assert d[key] is False
    for f,h in SUBJECT.items():assert sha(H/f)==h,f
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    result=dict(status='SEPARATE_PHYSICAL_FLAG4_SAME_ORIGINAL_FULL_FACTOR_FINITE_AUDIT_PASS',audit_source_sha256=sha(Path(__file__)),
        helper_sha256=HELPERS,subject_hashes=SUBJECT,ordinary_result_sha256=ORDINARY,exact_counts=counts,
        independent_original_source_frames=source,all_frozen_bytes_preserved=True,
        sole_negative_child='completed_pure_FLAG_nine_ten_relation_map_obstruction',custom_child_local_seeds_explicitly_authenticated=True,
        original_BG_x_readouts_checked_in_the_same_CG_basis=8064,producer_child_solver_or_exploration_imported_or_executed=False,
        actual_FLAG_no5_live14_or_SEM13_zero_mu_H9_negative_used=False,
        whole_noncommuting_J2_H10_or_Lean_admission_global_claim=False,seconds=time.monotonic()-tick)
    assert result==json.loads(json.dumps(result));out.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))

if __name__=='__main__':main()
