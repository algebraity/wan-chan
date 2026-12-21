"""Separate complete actual FLAG/regular J2 and original outside-frame audit.
No subject producer, graph function, negative verifier, compiler or solver
is imported. Literal actual no-FLAG-five receipt is an inherited completed
snapshot; its 9372 source inventory is not advertised as freshly replayed.
"""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import argparse,hashlib,json,time
import independent_geometry as G
import independent_provenance as P
import independent_frames as F
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
PINS={
 'README.md':'5eb98cf3a15c434907ee2a1ba3393262497a3c92cc13b637a0b324c0a815f89b',
 'verify.py':'1674bf1ebcc1dab5e62de125c75873e6f7e3c5dbcd5d5b7bf52594db9ac7bd11',
 'data.json':'0858b8937b091ac81af24df038160c72af7b52fdcb5873dd7c46f27ee82f1b73',
 'verification.json':'26a872cbaf78177baf03a81229aca5ec6584a41043e0daca9034f098aff3147b',
 'dependency_graph.py':'24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79',
 'INDEPENDENT_MATHEMATICAL_REVIEW.md':'6c693387044aa092116dbcdc6843f5e148eb947c63029dd83b29e8b22a31a0d6',
 'PRE_FREEZE_SOURCE_REVIEW.json':'5bc1f397db294131b778bc37886d50cc7b16e7dc5cfd3a7af23f2a118ac88298'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def minor(rows,p,n):
    ii,jj=p['row_indices'],p['column_indices'];assert len(ii)==len(jj)==len(set(ii))==len(set(jj))==n
    a=[sum((rows[i]>>j&1)<<k for k,j in enumerate(jj)) for i in ii]
    assert a==p['literal_square_rows'] and G.rank(a)==n and p['determinant_F2']==1
def lifts_for(T,x):
    classes={}
    for d in range(256):classes.setdefault(T[x][d],[]).append(d)
    assert len(classes)==16 and all(len(ds)==16 for ds in classes.values())
    lifts={c:max(ds) for c,ds in classes.items()};Nx=set(classes)
    assert Nx==G.span(T[x][a] for a in G.U)
    assert all(G.dot(b,ds[0]^d)==0 for b in Nx for ds in classes.values() for d in ds)
    return Nx,lifts
def run():
    start=time.monotonic()
    for n,h in PINS.items():assert sha(H/n)==h,n
    d=read(H/'data.json');primary=read(H/'verification.json');op=ROOT/'results/sl3_F_2'/H.name/'ordinary_replay.json';ordinary=read(op)
    assert ordinary['frozen_file_pins']==PINS and ordinary['complete_computed_payload_rebuilt_and_compared'] and ordinary['full_receipts_equal_except_seconds'] and ordinary['all_frozen_primary_bytes_unchanged']
    assert {k:v for k,v in primary.items() if k!='seconds'}=={k:v for k,v in ordinary['full_ordinary_receipt'].items() if k!='seconds'}
    assert d['source_sha256']==PINS['verify.py'] and d['proof_sha256']==PINS['README.md'] and d['field']=='F2'
    graph=P.audit(ROOT,d['immutable_dependencies'],d['declared_dependency_graph'],H/'dependency_graph.py')
    assert graph['JSON_nodes']==43 and graph['unique_pins']==92
    formal=read(ROOT/'lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json');parent=read(ROOT/'results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json')
    assert formal['status']=='ACTUAL_UNIVERSAL_NO_FLAG_FIVE_AND_FLAG_LIVE_FOURTEEN_LEAN_VERIFIED' and formal['axiom_count']==len(formal['qualified_axioms'])==74
    assert sorted(formal['qualified_axioms'])==sorted(parent['qualified_axioms']) and formal['new_native_premises']==parent['new_native_premises']==0
    assert parent['actual_no_FLAG_five_complete'] and parent['original_frozen_composition_receipt_preserved'] and parent['frozen_composition_receipt_sha256']==sha(ROOT/'lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json')
    main=(ROOT/'lean/sl3_F_2/flag_near5_exclusion18/Main.lean').read_text()
    assert 'theorem first_weight_ne_five {r : ℕ} (hr : r≤18)' in main and '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)' in main and '(x : ℕ) (hx : x∈flagsL) : D.wt1 (vec 8 x)≠5' in main
    interface=d['completed_actual_no_FLAG_five_interface']
    assert interface['qualified_first_family_theorem']=='Sl3Rank.Sl3.FlagNoFive.first_weight_ne_five' and interface['exact_hypotheses']==['r<=18','D.eval=tau','actual x in flagsL']
    assert interface['inherited_formal_source_snapshot_count']==len(formal['formal_source_hashes'])==9372 and interface['inherited_qualified_axioms']==74 and interface['new_native_premises']==0 and interface['actual_parent_completed'] and interface['no_new_formal_replay_claim']
    T=G.actual();R={a:[T[a][u] for u in G.U] for a in range(256)};ranks={a:G.rank(rs) for a,rs in R.items()}
    gram=[sum(G.tr(G.mm(G.mat(a),G.mat(b)))<<j for j,b in enumerate(G.U)) for a in G.U]
    assert d['literal_matrix_basis']==[sum(v<<i for i,v in enumerate(G.mat(a))) for a in G.U] and gram==d['literal_trace_Gram_rows'] and G.rank(gram)==8
    assert d['all512_actual_trace_coefficients']==[[T[a][b] for b in G.U] for a in G.U]
    sem={a for a in range(1,256) if G.mm(G.mat(a),G.mat(a))==G.mat(a)};flags={a for a in range(1,256) if not any(G.mm(G.mat(a),G.mat(a)))}
    assert len(sem)==28 and len(flags)==21 and all(ranks[a]==4 for a in sem|flags)
    Nx,lifts=lifts_for(T,64);Wx=G.ann(Nx);assert Wx==G.span(G.W) and Nx==G.span(G.N)
    # Decode only the displayed canonical table ordering; all actual inverse
    # pairings below are obtained from physical T[x][d]=c solutions.
    displayN=sorted(set(R[64])-{0},reverse=True);assert G.rank(displayN)==4
    codeN=[G.combo(displayN,i) for i in range(16)]
    assert d['canonical_full_inverse_alternating_form']==[[G.dot(b,lifts[c]) for c in codeN] for b in codeN]
    spaces=G.all_spaces();seen=set();census=Counter();target_y=set()
    for a in d['all127_actual_original_S6_E2_domains']:
        E=G.span(a['actual_E2_basis']);S=frozenset(G.span(a['full_S6_annihilator_basis']));assert S in spaces and S not in seen and G.ann(S)==E;seen.add(S)
        v=min(E-{0,64});z=v^64;out=[T[v][w] for w in [1,4,64,128]];j=G.rank(out)
        assert a['actual_E2_basis']==[64,v] and a['actual_all4_full_third_outputs']==out and a['actual_small_image_rank']==j and a['actual_source_rank_pair']==[ranks[v],ranks[z]];census[str(j)]+=1
        ys={y for y in E-{0,64} if y in flags and not T[64][y] and ranks[y^64]==6}
        if ys:
            assert len(ys)==1 and j==2;target_y|=ys;assert a['FLAG_regular_target_y']==next(iter(ys))
        else:assert 'FLAG_regular_target_y' not in a
    assert seen==set(spaces) and dict(census)==d['actual_small_image_rank_census']=={'2':13,'3':36,'4':78} and target_y=={1,4,69}
    targets=d['all3_actual_FLAG_regular_J2_targets'];assert len(targets)==3 and {t['actual_FLAG_y'] for t in targets}==target_y
    for t in targets:
        y=t['actual_FLAG_y'];assert t['actual_regular_z']==y^64 and G.span(t['actual_E2_basis'])=={0,64,y,y^64}
        Ny=G.span(R[y]);K=Nx&Ny;kb=t['full_K2_basis'];assert len(K)==4 and G.span(kb)==K and G.span(t['full_Ny_basis'])==Ny
        vals=[G.combo(kb,i) for i in range(4)];pair=[[G.dot(b,lifts[c]) for c in vals] for b in vals]
        assert pair==t['all16_inverse_form_pairings'] and all(not x for row in pair for x in row)
        minor(R[y],t['positive_FLAG_four_minor'],4);minor(R[y^64],t['positive_regular_six_minor'],6)
    mx=sum(T[64][a]<<(8*i) for i,a in enumerate(G.U));circuits={};lift_count=0
    for a in d['all31_original_selected_circuit_frames']:
        word=a['original_kernel_word'];B=a['canonical_full_BI_columns'];others=a['canonical_independent_slot_indices']
        assert word not in circuits and 0<word<32 and len(B)==5 and G.rank(B)==4 and G.span(B)==Nx
        assert [w for w in range(1,32) if not G.combo(B,w)]==[word]
        pivot=next(i for i in range(5) if i not in others);assert len(others)==4 and len(set(others))==4 and word>>pivot&1
        dual={sum(G.dot(B[k],v)<<j for j,k in enumerate(others)):v for v in sorted(Nx)};assert len(dual)==16
        ds={i:dual[1<<j] for j,i in enumerate(others)};families=a['all128_full_CI_outside_lift_families'];got=set()
        for C in families:
            assert len(C)==5;lam=C[pivot];assert G.dot(lam,64)==1 and 0<=lam<256
            expected=[0]*5;expected[pivot]=lam
            for i in others:expected[i]=T[64][ds[i]]^(lam if word>>i&1 else 0)
            assert C==expected and tuple(C) not in got;got.add(tuple(C))
            total=0
            for b,c in zip(B,C):total^=F.outer(b,c)
            assert total==mx and G.rank(C)==5 and sum(G.dot(c,64)<<i for i,c in enumerate(C))==word
            assert all(G.dot(c,w)==((word>>i&1)*G.dot(lam,w)) for i,c in enumerate(C) for w in Wx)
        assert len(got)==128 and {C[pivot] for C in families}=={c for c in range(256) if G.dot(c,64)}
        circuits[word]=a;lift_count+=len(got)
    assert set(circuits)==set(range(1,32)) and lift_count==3968
    zero=set()
    for a in d['all75_original_zero_circuit_coordinate_readouts']:
        word,i=a['original_kernel_word'],a['original_tight_I_slot'];assert (word,i) not in zero and not(word>>i&1);zero.add((word,i))
        B=circuits[word]['canonical_full_BI_columns'];dual=a['physical_dual_input'];c=T[64][dual]
        assert G.rank(B[:i]+B[i+1:])==3 and B[i]==a['full_BI_column'] and [G.dot(b,dual) for b in B]==a['all5_original_B_evaluations']==[int(j==i) for j in range(5)]
        assert c==a['exact_original_CI_column'] and all(C[i]==c for C in circuits[word]['all128_full_CI_outside_lift_families']) and G.dot(B[i],lifts[c])==a['inverse_form_pairing']==1
    assert len(zero)==75 and zero=={(p,i) for p in range(1,32) for i in range(5) if not(p>>i&1)}
    full_frames=F.audit(G,T,Nx,lifts)
    activity={};outcomes=Counter();tight=set()
    for a in d['all256_complete_original_two_point_activity_words']:
        iw,gw=a['original_I_y_word'],a['original_G_y_word'];assert 0<=iw<32 and 0<=gw<8 and (iw,gw) not in activity
        ay,az=iw.bit_count()+gw.bit_count(),5-iw.bit_count()+gw.bit_count()
        assert a['A_y']==ay and a['A_z']==az and a['exact_activity_sum']==ay+az==5+2*gw.bit_count()
        kind='ACTUAL_FLAG_RANK4_POINT_FLOOR' if ay<4 else 'ACTUAL_REGULAR_RANK6_POINT_FLOOR' if az<6 else 'COMPLETED_ACTUAL_SOURCE_FAMILY_NO_FLAG_FIVE' if ay==5 else 'ONE_ORIGINAL_I_SLOT_PLUS_ALL_THREE_G_TIGHT'
        if kind.endswith('_TIGHT'):assert ay==4 and az==7 and iw.bit_count()==1 and gw==7;tight.add((iw&-iw).bit_length()-1)
        assert a['case']==kind;outcomes[kind]+=1;activity[iw,gw]=kind
    assert set(activity)==set(product(range(32),range(8))) and tight==set(range(5)) and dict(outcomes)==d['activity_outcome_census']
    joins=set()
    for a in d['all155_same_original_tight_slot_circuit_joins']:
        p,i=a['original_kernel_word'],a['original_tight_I_slot'];assert (p,i) not in joins;joins.add((p,i))
        assert a['case']==('TIGHT_CI_X_ZERO_CONTRADICTS_ORIGINAL_PI_ONE' if p>>i&1 else 'ESSENTIAL_FULL_COLUMN_PAIRING_ONE_VS_ACTUAL_K_ISOTROPY_ZERO')
    assert joins==set(product(range(1,32),range(5)))
    gl=set(G.gl3());physical=set();form_checks=0
    transports=d['all28_actual_input_inverse_original_covector_transports'];assert len(transports)==28 and {r['actual_SEM_source'] for r in transports}==sem
    for r in transports:
        x=r['actual_SEM_source'];im,bk,du=r['full_input_map'],r['full_inverse_input_map'],r['full_original_covector_map']
        g=tuple(r['physical_conjugating_matrix']>>i&1 for i in range(9));gi=tuple(r['physical_inverse_matrix']>>i&1 for i in range(9));assert (g,gi) in gl
        assert im==[G.coord(G.mm(G.mm(g,G.mat(v)),gi)) for v in range(256)] and bk==[G.coord(G.mm(G.mm(gi,G.mat(v)),g)) for v in range(256)]
        assert im[64]==x and all(bk[im[v]]==v for v in range(256))
        assert du==[sum(G.dot(c,bk[u])<<i for i,u in enumerate(G.U)) for c in range(256)]
        for a,b,c in product(G.U,repeat=3):assert G.dot(T[im[a]][im[b]],im[c])==G.dot(T[a][b],c)
        for c,u in product(range(256),G.U):assert G.dot(du[c],im[u])==G.dot(c,u)
        Ncenter,lc=lifts_for(T,x);assert Ncenter=={du[n] for n in Nx}
        for b,c in product(Nx,repeat=2):assert G.dot(du[b],lc[du[c]])==G.dot(b,lifts[c]);form_checks+=1
        pairs=r['all3_original_pair_bindings'];assert len(pairs)==3
        for a in pairs:
            y=a['actual_commuting_FLAG'];assert x==a['actual_SEM_source'] and a['actual_regular_point']==x^y and y==im[a['canonical_FLAG_preimage']] and a['canonical_FLAG_preimage'] in target_y
            assert y in flags and not T[x][y] and ranks[x^y]==6 and (x,y) not in physical;physical.add((x,y))
            K=Ncenter&G.span(R[y]);kb=a['full_actual_K2_basis'];assert len(K)==4 and G.span(kb)==K
            vv=[G.combo(kb,i) for i in range(4)];pp=[[G.dot(b,lc[c]) for c in vv] for b in vv]
            assert pp==a['all16_direct_inverse_form_pairings'] and all(not v for row in pp for v in row)
    expected={(x,y) for x in sem for y in flags if not T[x][y]};assert physical==expected and len(physical)==84 and form_checks==7168
    assert d['all6_original_family_role_permutations']==[list(p) for p in permutations(range(3))]
    for p in permutations(range(3)):
        for a in product(G.U,repeat=3):assert G.dot(T[a[0]][a[1]],a[2])==G.dot(T[a[p[0]]][a[p[1]]],a[p[2]])
    assert d['exact_counts']==dict(actual_S6_planes=127,canonical_targets=3,physical_pairs=84,circuit_words=31,full_outside_lift_families=3968,distinguished_zero_coordinates=75,tight_slot_circuit_joins=155,direct_K_inverse_form_pairings=1344,actual_tensor_transport_coefficients=14336,full_original_covector_transport_pairings=57344)
    assert d['complete_precise_mu1_H10_J2_FLAG_regular_exclusion'] and d['all_original_zero_repeated_columns_and_full_lifts_retained']
    assert not d['arbitrary_GL4_frame_change_claimed_actual_tensor_symmetry'] and not d['whole_H10_or_remaining_J2_exclusion_claim'] and not d['new_actual_Lean_proof_or_production_admission_claim'] and not d['extension_field_or_global_rank_claim']
    for n,h in PINS.items():assert sha(H/n)==h,n
    return dict(status='INDEPENDENT_COMPLETE_FLAG_REGULAR_J2_ACTUAL_ISOTROPY_AND_ALL_ORIGINAL_FRAMES_PASS',subject_hashes=PINS,audit_source_sha256=sha(H/'independent_audit.py'),independent_geometry_sha256=sha(H/'independent_geometry.py'),independent_provenance_sha256=sha(H/'independent_provenance.py'),independent_frames_sha256=sha(H/'independent_frames.py'),ordinary_replay_sha256=sha(op),independent_BFS_Kahn_provenance=graph,completed_actual_source_A_FLAG_no5_r_le18_used=True,inherited_formal_inventory9372_is_cached_snapshot_not_new_replay=True,exact_old_formal_axioms=74,new_native_premises=0,all127_actual_S6_E_planes=127,actual_FLAG_regular_J2_targets=[1,4,69],all84_actual_physical_pairs=84,all_direct_physical_K_inverse_form_pairings=1344,additional_full_inverse_form_transport_pairs=form_checks,all31_circuit_frames_and3968_full_C_lifts_checked=True,all75_original_essential_readouts_checked=True,complete_all_physical_original_BI_frames=full_frames,all256_original_activity_patterns_and155_tight_circuit_joins_checked=True,full_actual_tensor_transport_coefficients=14336,full_original_covector_transport_pairings=57344,all6_original_family_roles_and3072_trace_coefficients_checked=True,precise_three_FLAG_regular_J2_only=True,remaining_J2_or_whole_H10_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19],subject_bytes_unchanged=True,seconds=time.monotonic()-start)
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();out=run();p=H/'independent_verification.json'
    if a.freeze:assert not p.exists();p.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))
if __name__=='__main__':main()
