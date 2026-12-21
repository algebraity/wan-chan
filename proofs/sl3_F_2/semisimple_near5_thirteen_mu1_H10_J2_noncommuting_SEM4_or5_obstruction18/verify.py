"""Clean positive actual SEM-four/five noncommuting J2 calibration.

Proof and both mathematical reviews precede this source. Literal arithmetic
is copied as arithmetic only, with no negative module import or execution.
The sole negative interfaces are compiled actual FLAG no-five/live-fourteen
and the completed pure binary ten-column relation-map obstruction.
"""
from pathlib import Path
from itertools import combinations,permutations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
X=64
WB=[1,4,64,128]
NB=[2,8,16,32]
UNITS=[1<<i for i in range(8)]
BM=[2,4,8,32,64,128,17,272]
TEN_NAME='semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18'
FLAG='proofs/sl3_F_2/flag_near5_exclusion18/'
FORMAL='lean/sl3_F_2/flag_near5_exclusion18/'
PINS={'proofs/sl3_F_2/flag_near5_exclusion18/README.md': '216b045edffdf0898efe06552d38018ab01315d89ac6a43d56b4632a3ce4e1ab', 'proofs/sl3_F_2/flag_near5_exclusion18/verify.py': '7e17a1c657777074abfc4ec056ca75b584d6ff1dad62fee16c6f05a4b70a30ad', 'proofs/sl3_F_2/flag_near5_exclusion18/data.json': 'a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d', 'proofs/sl3_F_2/flag_near5_exclusion18/verification.json': '6a9f2fbaa32f905b74f2cf8586d1569b46ad426f2c58cd9e69cd39dce9b4ee96', 'proofs/sl3_F_2/flag_near5_exclusion18/independent_audit.py': '27966ef72d12e98c256b2e74c7066922353e17fb11250edff1fa538076b784a8', 'proofs/sl3_F_2/flag_near5_exclusion18/independent_audit.json': '9df19c29e20c1a9b2a2343748a99b7196ef50ed894bda79ce891989a06628dc2', 'proofs/sl3_F_2/flag_near5_exclusion18/INDEPENDENT_REVIEW.md': '1a8519518651f692266ae1f48f44c16ca695aa75b14232877333d4f8ee955a7e', 'proofs/sl3_F_2/flag_near5_exclusion18/LEAN_ACTUAL_COMPOSITION.md': 'd41d819774eb0d9dfb4e07802af6c6d81b70b64d5801e795f36ed233205d705c', 'lean/sl3_F_2/flag_near5_exclusion18/Main.lean': 'bf00e20a56d01ccdb4098557820daeec74fb380077c14b045a778e4aa9f49ece', 'lean/sl3_F_2/flag_near5_exclusion18/ACTUAL_NO5.md': 'ce59f6cbfa216048b8e5ea642a799d92c50eecf955a5e82d271c80f07595bf40', 'lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json': '26702c77862cb3ba1412564676e3f90973a893ae3a8ca8800cec8bd0273f36f4', 'results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json': '6b52baef891227b75fed625acf431daee0755c6595215ea7312bcd302b159452', 'results/sl3_F_2/flag_near5_exclusion18/parent_audit.json': '9f47c4ea59fac98634525366424e3102346f72919dab4c5307cca52e902b351d', 'code/sl3_F_2/verify_flag_no5_from_fresh_leaves.py': 'a3415109aa3227e8e98546ff1c7da7c11abab466f51b6737618b032fa42cdade', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/README.md': '9584e5f5701c50479f5e302babe50955c66cca7626b099463009f3b13cd62c27', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/SECOND_MATHEMATICAL_REVIEW.md': 'b8240a9f1f951b6f04ccc20d4bc535185fc5780bdb41655425cc85b63fe73f74', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/SECOND_SOURCE_MATHEMATICAL_REVIEW.md': '5aa18facc473d60cd24b4239911b786af377d91dd43fbaf37168b0ab2c6719f1', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/PRE_FREEZE_SOURCE_REVIEW.json': '4ef0f67bbb41e729ad43cef17332374159d00d86264dda4abddabe285c013da5', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/verify.py': 'e3c9404fb5696846284085b5ba7c794cf9c498a40858e1d20c5d18d239dcce06', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/data.json': '68be8fb33f1b32d439709731149cc00a6b17f0e37b89f347a874a8c67fe46f68', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/verification.json': '3c8cbe5f8515bb9f628adeeb372ee786893deb6cad687d5aed2028e96a7b8cd5', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/ORDINARY_REPLAY.md': 'd761b2427faf8614a0009eac7518f944fe9a6cf8874bb9efff30c9108adca563', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md': '901c4fa4c43b07059f528108fc6aa1683bd60ed8f30c8c3ac57b3c1ad8329111', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/independent_audit.py': '64148d74e9afb42059df91ed1fba1dc89d4d940344fb02aa5f152023233b64fb', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/independent_verification.json': '4e26f005318ae8441385a5fa613125d91fe97f0eca59bc38d241c6ac014a9b82', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/INDEPENDENT_REVIEW.md': '6ad01bc63af531a9b166858ea394ff89d7e83e4ba256d6703de6332bd66efc47', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/ordinary_replay.json': '953c8759c8adba8ee9e7c7aa5d3d4bed30bc04ccdb3d369cd4acdd864328271e', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/parent_audit.json': 'a7ed8040670a21ed83be9f46526b5c9a53948c127989885ba26f1b552c6f839a', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_ten_relation_map_obstruction18/ROOT_REPLAY.md': 'a59b6d8fce55ea3d37d5f22b9a436182c12b99d6201ead347cf8f58ef6ad4b59', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM4_or5_obstruction18/README.md': '86595aff2460b71295df5cd3f19b2f73d7abae2e2d5e2b7a1b19ace183a1bfb9', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM4_or5_obstruction18/CALIBRATION_PLAN.md': '7a371db2544d570fcbf0d6532049ad397f1650de3e3d2aefed4f6a4d753870f7', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM4_or5_obstruction18/SECOND_MATHEMATICAL_REVIEW.md': '5df17028476ae2bfed1885f8199fc0a65096dbad22b089dd081ab74e33478757', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM4_or5_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md': '4f0d1b68c0adfd8dc8158f5058db44902cec124042239e8dc35e0608adc46221', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM4_or5_obstruction18/dependency_graph.py': '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'}

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, word):
    out = 0
    for i, b in enumerate(bs):
        if word >> i & 1:
            out ^= b
    return out


def basis(vs):
    pivots = {}
    for v in sorted(vs):
        while v:
            j = v.bit_length()-1
            if j in pivots:
                v ^= pivots[j]
            else:
                pivots[j] = v
                break
    return [pivots[j] for j in sorted(pivots, reverse=True)]


def rank(vs):
    return len(basis(vs))


def span(bs):
    return [lin(bs, word) for word in range(1 << len(bs))]


def ann(bs):
    return [v for v in range(256) if all(not dot(v, b) for b in bs)]


def mul(a, b):
    out = 0
    for i, j, k in product(range(3), repeat=3):
        out ^= ((a >> (3*i+k) & 1) & (b >> (3*k+j) & 1)) << (3*i+j)
    return out


def trace(a):
    return (a ^ (a >> 4) ^ (a >> 8)) & 1


def encode(a):
    assert trace(a) == 0
    return (sum(((a >> j) & 1) << i for i, j in enumerate([1, 2, 3, 5, 6, 7]))
            + ((a & 1) << 6) + (((a >> 8) & 1) << 7))


def actual():
    matrices = [lin(BM, a) for a in range(256)]
    assert all(encode(matrices[a]) == a for a in range(256))
    primitive = [[sum(trace(mul(mul(a, b) ^ mul(b, a), c)) << i
                      for i, c in enumerate(BM)) for b in BM] for a in BM]
    table = [[lin([lin(row, b) for row in primitive], a) for b in range(256)]
             for a in range(256)]
    assert all(table[a][a] == 0 and table[a][b] == table[b][a]
               for a in range(256) for b in range(256))
    gram = [sum(trace(mul(a, b)) << j for j, b in enumerate(BM)) for a in BM]
    assert rank(gram) == 8
    return matrices, primitive, table, gram


def outer8(b, c):
    return sum(c << (8*i) for i in range(8) if b >> i & 1)


def positive_minor(rows, d, width=8):
    inds, chosen = [], []
    for i, row in enumerate(rows):
        if rank(chosen+[row]) > len(chosen):
            inds.append(i)
            chosen.append(row)
        if len(chosen) == d:
            break
    assert len(chosen) == d
    for cs in combinations(range(width), d):
        square = [sum(((r >> c) & 1) << j for j, c in enumerate(cs)) for r in chosen]
        if rank(square) == d:
            return dict(row_indices=inds, column_indices=list(cs),
                        literal_square_rows=square, determinant_F2=1)
    raise AssertionError('missing positive minor')


def inverse_form(T, x):
    N = basis(T[x][u] for u in UNITS)
    W = basis(ann(N))
    assert len(N) == len(W) == 4
    lifts = {}
    for d in range(256):
        lifts.setdefault(T[x][d], d)
    assert set(lifts) == set(span(N))
    assert all(T[x][lifts[c]] == c for c in span(N))
    form = [[dot(b, lifts[c]) for c in span(N)] for b in span(N)]
    assert all(form[i][i] == 0 and form[i][j] == form[j][i]
               for i in range(16) for j in range(16))
    assert rank([sum(dot(b, lifts[c]) << j for j, c in enumerate(N)) for b in N]) == 4
    return N, W, lifts, form


def xor_all(vs):
    result=0
    for v in vs:result^=v
    return result


def coords_map(bs):
    assert rank(bs)==len(bs)
    return {lin(bs,w):w for w in range(1<<len(bs))}


def complement_x(R):
    found=[X]
    for v in R:
        if rank(found+[v])>len(found):found.append(v)
    assert len(found)==5 and set(span(found))==set(ann(ann(R)))
    return found[1:]


def pure_matrix(word):
    a,b,c,d,e=[word>>i&1 for i in range(5)]
    return sum(v<<(4*r) for r,v in enumerate([b|((c^e)<<1),a|(d<<2)|(e<<3),(d<<1)|(c<<2),(a<<1)|(c<<2)|(b<<3)]))


def cross_rows(T,middle,third,first=UNITS):
    return [sum(dot(T[a][w],r)<<(len(third)*i+j)
                for i,w in enumerate(middle) for j,r in enumerate(third)) for a in first]


def rankone_fibers(rows):
    space=set(span(basis(rows)))
    return [dict(middle_word=b,all_nonzero_third_words=cs)
            for b in range(1,16)
            if (cs:=[c for c in range(1,16)
                     if sum(c<<(4*i) for i in range(4) if b>>i&1) in space])]


def authenticate_inputs():
    for f,h in PINS.items():assert sha(ROOT/f)==h,f
    formal=read(ROOT/(FORMAL+'actual_verification.json'))
    fp=read(ROOT/'results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json')
    assert formal['status']=='ACTUAL_UNIVERSAL_NO_FLAG_FIVE_AND_FLAG_LIVE_FOURTEEN_LEAN_VERIFIED'
    required=['Sl3Rank.Sl3.FlagNoFive.all_weights_ne_five','Sl3Rank.Sl3.FlagNoFive.all_radical_lives_ge_fourteen']
    assert all(t in formal['theorems'] for t in required)
    assert formal['formal_source_hashes'][FORMAL+'Main.lean']==PINS[FORMAL+'Main.lean']
    assert formal['axiom_count']==len(fp['qualified_axioms'])==74
    assert sorted(formal['qualified_axioms'])==sorted(fp['qualified_axioms'])
    assert formal['new_native_premises']==fp['new_native_premises']==0
    assert fp['status'].endswith('_PASS') and fp['actual_no_FLAG_five_complete']
    assert fp['original_frozen_composition_receipt_preserved']
    assert fp['frozen_composition_receipt_sha256']==PINS[FORMAL+'actual_verification.json']
    main=(ROOT/(FORMAL+'Main.lean')).read_text()
    assert 'theorem all_radical_lives_ge_fourteen' in main and 'theorem all_weights_ne_five' in main
    assert '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)' in main
    prefix='proofs/sl3_F_2/'+TEN_NAME+'/'
    tp=ROOT/prefix
    data=read(tp/'data.json');v=read(tp/'verification.json');peer=read(tp/'independent_verification.json')
    parent=read(ROOT/'results/sl3_F_2'/TEN_NAME/'parent_audit.json')
    ordinary=read(ROOT/'results/sl3_F_2'/TEN_NAME/'ordinary_replay.json')
    assert data['complete_pure_ten_relation_map_obstruction'] and not data['even_kernel_hypothesis_used']
    assert data['actual_physical_sl3_application_complete'] is False
    assert v['source_sha256']==PINS[prefix+'verify.py'] and v['data_sha256']==PINS[prefix+'data.json']
    assert v['proof_sha256']==PINS[prefix+'README.md']
    assert peer['audit_source_sha256']==PINS[prefix+'independent_audit.py']
    assert peer['subject_hashes']['verify.py']==v['source_sha256']
    assert peer['subject_hashes']['data.json']==v['data_sha256']
    assert peer['subject_hashes']['verification.json']==PINS[prefix+'verification.json']
    for f,h in peer['subject_hashes'].items():assert PINS[prefix+f]==h
    assert peer['all_frozen_bytes_preserved']
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['full_receipts_equal_except_seconds']
    assert ordinary['complete_computed_payload_rebuilt_and_compared']
    assert len(ordinary['frozen_sha256'])==8
    for f,h in ordinary['frozen_sha256'].items():assert PINS[prefix+f]==h
    assert {k:w for k,w in ordinary['full_ordinary_receipt'].items() if k!='seconds'}=={k:w for k,w in v.items() if k!='seconds'}
    assert parent['status']=='MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
    assert parent['historical_frozen_bytes_and_receipts_preserved'] and parent['historical_primary_receipt_restored_before_peer']
    assert parent['pure_ten_relation_map_obstruction_complete'] and parent['physical_sl3_application_complete'] is False
    assert all(r['complete_semantic_receipt_match'] for r in parent['runs'])
    for f,h in parent['frozen_pins'].items():assert PINS[prefix+f]==h
    assert data['exact_counts']==v['exact_counts']==ordinary['exact_counts']
    spec=importlib.util.spec_from_file_location('owned_positive_provenance_graph',HERE/'dependency_graph.py')
    graph=importlib.util.module_from_spec(spec);spec.loader.exec_module(graph)
    closure=graph.compute(PINS)
    assert not closure['errors'] and closure['all_transitive_shortcuts_redundant']
    return closure,dict(negative_interfaces=required+['completed_displayed_binary_L5_ten_relation_map_obstruction'],
        exact_FLAG_hypotheses=['r<=18','D.eval=tau','actual FLAG point'],
        inherited_FLAG_axioms=74,new_native_premises=0,
        inherited_FLAG_formal_snapshot_count=len(formal['formal_source_hashes']),
        old_formal_snapshot_authenticated_without_fresh_full_source_replay=True,
        all_child_complete_primary_ordinary_independent_root_metadata_authenticated=True,
        constituent_negative_verifier_executed=False,pure_ten_even_kernel_premise=False)


def map_record(units,T,primitive):
    inputs=[lin(units,w) for w in range(256)]
    assert len(set(inputs))==256
    inverse=[0]*256
    for i,v in enumerate(inputs):inverse[v]=i
    covectors=[sum(dot(c,inverse[u])<<i for i,u in enumerate(UNITS)) for c in range(256)]
    assert all(inverse[inputs[u]]==u for u in range(256))
    for a,b,c in product(range(8),repeat=3):
        assert dot(T[units[a]][units[b]],units[c])==(primitive[a][b]>>c&1)
    for c,u in product(range(256),UNITS):assert dot(covectors[c],inputs[u])==dot(c,u)
    return dict(full_input_map=inputs,full_inverse_input_map=inverse,full_original_covector_map=covectors,
                all512_actual_coefficients_match=True,all2048_full_covector_pairings_match=True)


def actual_transport_group(matrices,T,primitive,sems):
    gl3=[g for g in range(512) if rank((g>>(3*i))&7 for i in range(3))==3]
    assert len(gl3)==168
    inverses={g:next(h for h in gl3 if mul(g,h)==mul(h,g)==273) for g in gl3}
    normalized={};stabilizers=[]
    def transpose(a):return sum((a>>(3*i+j)&1)<<(3*j+i) for i,j in product(range(3),repeat=2))
    for g in gl3:
        gi=inverses[g];units=[encode(mul(mul(g,a),gi)) for a in BM]
        center=lin(units,X)
        normalized.setdefault(center,(g,gi,units))
        if center==X:
            for tr in [False,True]:
                us=[encode(transpose(mul(mul(g,a),gi))) if tr else u for a,u in zip(BM,units)]
                rec=map_record(us,T,primitive)
                assert rec['full_input_map'][X]==X
                rec.update(conjugating_matrix=g,inverse_matrix=gi,full_transpose=tr)
                stabilizers.append(rec)
    assert set(normalized)==set(sems) and len(stabilizers)==12
    assert len({tuple(r['full_input_map']) for r in stabilizers})==12
    normalizations=[]
    for center in sorted(normalized):
        g,gi,units=normalized[center];rec=map_record(units,T,primitive)
        rec.update(actual_SEM_source=center,conjugating_matrix=g,inverse_matrix=gi)
        normalizations.append(rec)
    return stabilizers,normalizations


def physical_geometry(T,matrices,primitive,Nx,Ji,sems,flags):
    stabilizers,normalizations=actual_transport_group(matrices,T,primitive,sems)
    seen=set();planes=[];targets=[];jcounts=Counter()
    for v in range(1,256):
        if v==X:continue
        E=tuple(sorted([X,v,X^v]))
        if E in seen:continue
        seen.add(E);v=min(set(E)-{X});z=v^X
        j=rank(T[v][w] for w in WB);jcounts[j]+=1
        rec=dict(actual_E2_nonzero_points=list(E),full_AH_S6_basis=basis(ann([X,v])),
                 all4_actual_G_only_third_outputs=[T[v][w] for w in WB],actual_output_rank=j,
                 actual_point_ranks=[rank(T[t][u] for u in UNITS) for t in [v,z]])
        candidate=[t for t in [v,z] if t in flags and (t^X) in sems and T[X][t]]
        if candidate:
            assert len(candidate)==1 and j==2
            f=candidate[0];s=f^X
            Ns=basis(T[s][u] for u in UNITS);Nf=basis(T[f][u] for u in UNITS)
            Q=basis(set(span(Nx))&set(span(Ns)))
            assert len(Q)==2 and set(span(Q))==set(span(Nx))&set(span(Nf))==set(span(Ns))&set(span(Nf))
            n=T[X][s];assert n in span(Q) and n
            assert all(not dot(b,Ji[c]) for b,c in product(span(Q),repeat=2))
            assert rank(Ns+Nf)==6
            U=basis(c for c in span(Ns) if not dot(c,X));assert len(U)==3
            R=basis(ann(U));assert len(R)==5 and X in span(R)
            stabilizer=next(r for r in stabilizers if r['full_input_map'][2]==f)
            im=stabilizer['full_input_map'];cv=stabilizer['full_original_covector_map']
            middle=[im[w] for w in WB];third=[im[r] for r in [128,12,2,1]]
            first=[im[u] for u in UNITS]
            assert set(span([X]+third))==set(span(R)) and rank([X]+third)==5
            rows=cross_rows(T,middle,third,first)
            pure_rows=[pure_matrix(w) for w in [1,0,2,0,4,8,0,16]]
            assert rows==pure_rows and rank(rows)==5 and not rankone_fibers(rows)
            F=basis(a for a in range(256) if all(not dot(T[a][w],r) for w,r in product(WB,R)))
            assert len(F)==3 and set(span(F))=={im[a] for a in span([2,8,64])}
            UF=basis(c for c in span(Nf) if not dot(c,X));RF=basis(ann(UF));TF=complement_x(RF)
            flag_rows=cross_rows(T,WB,TF);flag_fibers=rankone_fibers(flag_rows)
            assert rank(flag_rows)==5 and flag_fibers
            D=basis(c for c in span(basis(Ns+Nf)) if not dot(c,X));assert len(D)==5
            extensions={tuple(basis(span(Q+[c]))) for c in span(D) if c not in span(Nx)}
            assert len(extensions)==4
            pre=[]
            for P in sorted(extensions):
                assert len(P)==3 and set(span(P))&set(span(Nx))==set(span(Q))
                assert rank(Nx+list(P))==5 and rank(Ns+Nf+list(P))==6
                pre.append(list(P))
            target=dict(actual_SEM_s=s,actual_FLAG_f=f,full_Ns_basis=Ns,full_Nf_basis=Nf,
                full_Q2_basis=Q,actual_nonzero_n=n,
                all16_inverse_form_Q_pairings=[[dot(b,Ji[c]) for c in span(Q)] for b in span(Q)],
                full_G_third_U3_basis=U,full_R5_ann_U_basis=R,
                actual_middle_Wx_chart_basis=middle,actual_third_complement_chart_basis=third,
                actual_first_chart_basis=first,all8_actual_cross_first_rows=rows,
                direct_first_kernel_F3_basis=F,actual_L5_rank=5,
                same_physical_stabilizer_index=stabilizers.index(stabilizer),
                positive_SEM4_minor=positive_minor([T[s][u] for u in UNITS],4),
                positive_FLAG4_minor=positive_minor([T[f][u] for u in UNITS],4),
                all4_original_preorientation_G3_extensions=pre,
                retained_FLAG4_control=dict(full_Uf_basis=UF,full_Rf_basis=RF,
                    actual_third_complement=TF,actual_cross_first_rows=flag_rows,
                    complete_nonempty_rankone_fibers=flag_fibers,
                    NOT_admitted_through_SEM_rankone_free_interface=True))
            targets.append(target);rec['noncommuting_SEM_target']=s
        planes.append(rec)
    targets.sort(key=lambda r:r['actual_FLAG_f'])
    assert len(planes)==127 and jcounts==Counter({2:13,3:36,4:78})
    assert [r['actual_FLAG_f'] for r in targets]==[2,8,10,16,32,48]
    assert {r['full_input_map'][2] for r in stabilizers}=={2,8,10,16,32,48}
    return planes,targets,stabilizers,normalizations,jcounts


def original_source_frames(T,Nx,Ji,targets):
    mx=sum(T[X][u]<<(8*i) for i,u in enumerate(UNITS))
    bases=[];templates=[];digest=hashlib.sha256();source_checks=0
    qsets=[set(span(t['full_Q2_basis']))-{0} for t in targets]
    counts=[0]*6;readout_counts=[0]*6;qdigest=[hashlib.sha256() for _ in targets]
    pair_supports=list(combinations(range(5),2))
    full_qs=[span(t['full_Q2_basis'])[1:] for t in targets]
    direct_source_tensor_checks=0
    for ordered in permutations(span(Nx)[1:],4):
        if rank(ordered)!=4:continue
        evaluations={sum(dot(b,d)<<j for j,b in enumerate(ordered)):d for d in span(NB)}
        assert len(evaluations)==16
        dual_inputs=[evaluations[1<<j] for j in range(4)]
        C=[T[X][d] for d in dual_inputs]
        assert rank(C)==4 and all(not dot(c,X) for c in C)
        assert xor_all(outer8(b,c) for b,c in zip(ordered,C))==mx
        direct_source_tensor_checks+=64
        bases.append(dict(ordered_full_Nx_basis=list(ordered),full_physical_dual_inputs=dual_inputs,
                          constant_original_C_dual_columns=C))
        for P in range(1,32):
            pivot=(P&-P).bit_length()-1;others=[i for i in range(5) if i!=pivot]
            B=[0]*5;C0=[0]*5
            for j,i in enumerate(others):B[i]=ordered[j];C0[i]=C[j]
            B[pivot]=lin(B,P^(1<<pivot))
            assert rank(B)==4 and lin(B,P)==0
            assert xor_all(outer8(b,c) for b,c in zip(B,C0))==mx
            assert rank(C0)==4
            source_checks+=1
            digest.update(bytes([P]+B+C0))
            # Complete same-original conditional isotropic readouts. No C parameter
            # is enumerated: dot(P,word)=0 cancels the one shared arbitrary c.
            for ti,(target,qset,qs) in enumerate(zip(targets,qsets,full_qs)):
                for i,j in pair_supports:
                    if B[i] not in qset or B[j] not in qset or B[i]==B[j]:continue
                    pword=(P>>i&1)|((P>>j&1)<<1)
                    n=(B[i] if pword&1 else 0)^(B[j] if pword&2 else 0)
                    if n!=target['actual_nonzero_n']:continue
                    assert pword and (P&~((1<<i)|(1<<j)))
                    words=[]
                    for q in qs:
                        w=sum(dot(b,Ji[q])<<k for k,b in enumerate(B))
                        assert not(w>>i&1) and not(w>>j&1) and not dot(P,w)
                        assert lin(C0,w)==q
                        words.append(w);readout_counts[ti]+=1
                    counts[ti]+=1
                    qdigest[ti].update(bytes([P,i,j]+B+words))
    assert len(bases)==20160 and source_checks==624960
    assert counts==[40320]*6 and readout_counts==[120960]*6
    canonical_lifts=[]
    for P in range(1,32):
        pivot=(P&-P).bit_length()-1;others=[i for i in range(5) if i!=pivot]
        B=[0]*5;C0=[0]*5
        for j,i in enumerate(others):B[i]=NB[j]
        B[pivot]=lin(B,P^(1<<pivot))
        for i in others:
            d=next(d for d in range(256) if [dot(B[k],d) for k in others]==[int(k==i) for k in others])
            C0[i]=T[X][d]
        families=[]
        for c in range(256):
            if not dot(c,X):continue
            full=[v^(c if P>>i&1 else 0) for i,v in enumerate(C0)]
            assert rank(full)==5 and sum(dot(ci,X)<<i for i,ci in enumerate(full))==P
            assert xor_all(outer8(b,ci) for b,ci in zip(B,full))==mx
            families.append(full)
        assert len(families)==128
        templates.append(dict(original_circuit_word=P,canonical_full_BI_columns=B,
            original_pivot_slot=pivot,other_original_slots=others,constant_full_CI_columns=C0,
            arbitrary_full_common_C_parameter_x_value=1,all128_actual_canonical_full_CI_families=families))
        canonical_lifts.extend(families)
    assert len(templates)==31 and len(canonical_lifts)==3968
    readouts=[dict(actual_SEM_s=t['actual_SEM_s'],actual_FLAG_f=t['actual_FLAG_f'],
        all_same_original_source_frame_pair_joins=counts[i],all_original_q_readouts=readout_counts[i],
        complete_original_frame_pair_word_stream_sha256=qdigest[i].hexdigest(),
        shared_common_C_parameter_cancels_by_original_P_word=True)
        for i,t in enumerate(targets)]
    return dict(all20160_ordered_physical_Nx_bases_and_full_duals=bases,
        all31_full_original_circuit_templates_and_canonical_lifts=templates,
        all6_complete_same_original_isotropic_pair_readout_streams=readouts,
        complete624960_full_original_BI_C0_stream_sha256=digest.hexdigest(),
        generic_full_common_C_affine_parameter_is_shared_not_resampled=True,
        symbolic_full_C_families=source_checks*128),dict(
        ordered_physical_Nx_bases=20160,original_circuit_words=31,full_original_BI_frames=source_checks,
        full_common_C_symbolic_families=source_checks*128,canonical_explicit_C_lift_families=3968,
        direct_full_source_tensor_coefficients=direct_source_tensor_checks,
        original_isotropic_pair_frame_joins=sum(counts),original_full_q_readouts=sum(readout_counts))


def tight_SEM_four(T,targets):
    records=[];slot_joins=[]
    for target in targets:
        s=target['actual_SEM_s'];U=target['full_G_third_U3_basis'];Ns=target['full_Ns_basis']
        odd=[c for c in span(Ns) if dot(c,X)]
        assert len(odd)==8
        local=[]
        for G in permutations([v for v in span(U) if v],3):
            if rank(G)!=3:continue
            for ci in odd:
                C=[ci]+list(G);lookup=coords_map(C)
                B=[sum((lookup[T[s][u]]>>j&1)<<k for k,u in enumerate(UNITS)) for j in range(4)]
                assert rank(B)==4 and set(span(B))==set(span(Ns))
                assert B[0]==target['actual_nonzero_n']
                assert xor_all(outer8(b,c) for b,c in zip(B,C))==sum(T[s][u]<<(8*k) for k,u in enumerate(UNITS))
                assert sum(dot(c,X)<<j for j,c in enumerate(C))==1
                assert all(not dot(c,s) and not dot(b,s) for b,c in zip(B,C))
                local.append(dict(full_ordered_original_CG_basis=list(G),full_original_CIi=ci,
                    uniquely_read_full_original_BIi_and_BG=B,exact_full_original_BIi_is_n=True))
        assert len(local)==1344
        records.append(dict(actual_SEM_s=s,all1344_original_coupled_tight_quads=local))
        for i in range(5):
            for P in range(1,32):
                outcome=('ACTUAL_NONZERO_n_REQUIRES_PI_ONE' if not P>>i&1 else
                         'UNIT_ORIGINAL_P_FORCES_FULL_BIi_ZERO_VS_n' if P==1<<i else
                         'ORIGINAL_PI_ONE_AND_FULL_BIi_n_RETAINED')
                slot_joins.append(dict(actual_SEM_s=s,original_I_slot=i,original_P_word=P,case=outcome))
    return records,slot_joins,dict(tight_SEM4_full_C_quadruples=6*1344,
        all_original_I_slot_positions=5,coupled_tight_quad_slot_applications=6*1344*5,
        full_original_tight_I_slot_circuit_joins=len(slot_joins))


def activities_and_couplings():
    records=[];outcomes=Counter()
    for iw,gw in product(range(32),range(8)):
        g=gw.bit_count();a=iw.bit_count()+g;af=5-iw.bit_count()+g
        assert a+af==5+2*g
        if g<2:out='G_ONLY_ACTUAL_Q2_REQUIRES_TWO_ACTIVE_ORIGINAL_G'
        elif a<4 or af<4:out='ACTUAL_RANK_FOUR_POINT_FLOOR'
        elif af==5:out='COMPILED_ACTUAL_FLAG_NO_FIVE'
        elif g==2:
            assert (a,af)==(5,4);out='FULL_Ns_NOT_IN_OLD_T_QUOTIENT_DIMENSION_TWO_VS_ONE'
        else:
            assert g==3 and (a,af) in [(4,7),(5,6),(7,4)]
            out={4:'SEM4_TIGHT_FULL_CG_U',5:'SEM5_ISOTROPIC_FLAG14_FORCES_FULL_CG_U',7:'SEM7_FLAG4_RETAINED_SEPARATELY'}[a]
        outcomes[out]+=1
        records.append(dict(original_I_s_word=iw,original_G_s_word=gw,active_G=g,
            source_SEM_activity=a,source_FLAG_activity=af,case=out))
    pair_joins=[]
    for pair in combinations(range(5),2):
        mask=sum(1<<i for i in pair)
        for P in range(1,32):
            case=('ORIGINAL_NONZERO_n_EXCLUDES_P_RESTRICTION_ZERO_ON_Is' if not P&mask else
                  'ORIGINAL_SUPPORTED_P_RELATION_FORCES_n_ZERO' if not P&~mask else
                  'EXACT_ORIGINAL_P_NONZERO_ON_BOTH_Is_AND_If')
            pair_joins.append(dict(original_Is_slots=list(pair),original_P_word=P,case=case))
    assert len(records)==256 and len(pair_joins)==310
    assert outcomes['SEM4_TIGHT_FULL_CG_U']==5 and outcomes['SEM5_ISOTROPIC_FLAG14_FORCES_FULL_CG_U']==10
    assert outcomes['SEM7_FLAG4_RETAINED_SEPARATELY']==5
    return records,dict(outcomes),pair_joins


def physical_pair_transports(T,sems,flags,targets,normalizations):
    records=[];seen=set()
    for source in normalizations:
        im=source['full_input_map'];cv=source['full_original_covector_map'];x=source['actual_SEM_source']
        bindings=[]
        for t in targets:
            s=im[t['actual_SEM_s']];f=im[t['actual_FLAG_f']]
            assert s in sems and f in flags and f==x^s and T[x][s]
            Ns=basis(T[s][u] for u in UNITS);Nf=basis(T[f][u] for u in UNITS)
            U=basis(c for c in span(Ns) if not dot(c,x))
            assert set(span(U))=={cv[c] for c in span(t['full_G_third_U3_basis'])}
            W=[im[w] for w in t['actual_middle_Wx_chart_basis']]
            C=[im[r] for r in t['actual_third_complement_chart_basis']]
            first=[im[a] for a in t['actual_first_chart_basis']]
            assert cross_rows(T,W,C,first)==t['all8_actual_cross_first_rows']
            assert set(ann(U))==set(span([x]+C))
            bindings.append(dict(actual_SEM_s=s,actual_FLAG_f=f,canonical_SEM_preimage=t['actual_SEM_s'],
                actual_full_U3_basis=U,actual_middle_chart=W,actual_third_complement=C,
                actual_first_chart=first,all8_full_actual_L5_rows=t['all8_actual_cross_first_rows']))
            assert (x,s) not in seen;seen.add((x,s))
        records.append(dict(actual_SEM_source=x,all6_original_noncommuting_pair_bindings=bindings))
    expected={(x,s) for x in sems for s in sems if x!=s and (x^s) in flags and T[x][s]}
    assert seen==expected and len(seen)==168
    return records


def compute():
    closure,interfaces=authenticate_inputs()
    matrices,primitive,T,gram=actual()
    sems=[a for a in range(1,256) if mul(matrices[a],matrices[a])==matrices[a]]
    flags=[a for a in range(1,256) if mul(matrices[a],matrices[a])==0]
    ranks={a:rank(T[a][u] for u in UNITS) for a in range(1,256)}
    assert len(sems)==28 and len(flags)==21 and Counter(ranks.values())=={4:49,6:206}
    assert all(ranks[a]==4 for a in sems+flags)
    Nx,Wx,Ji,omega=inverse_form(T,X)
    assert set(span(Nx))==set(span(NB)) and set(span(Wx))==set(span(WB))
    planes,targets,stabilizers,normalizations,jcounts=physical_geometry(T,matrices,primitive,Nx,Ji,sems,flags)
    frames,fc=original_source_frames(T,Nx,Ji,targets)
    tight,slot_joins,tc=tight_SEM_four(T,targets)
    activities,ac,pair_joins=activities_and_couplings()
    bindings=physical_pair_transports(T,sems,flags,targets,normalizations)
    role_maps=[]
    for perm in permutations(range(3)):
        for a,b,c in product(range(8),repeat=3):
            args=[1<<a,1<<b,1<<c]
            assert dot(T[args[perm[0]]][args[perm[1]]],args[perm[2]])==(primitive[a][b]>>c&1)
        role_maps.append(list(perm))
    counts=dict(actual_E2_S6_planes=127,noncommuting_canonical_contexts=6,physical_original_source_SEM_pairs=168,
        positive_SEM_L5_charts=6,retained_FLAG_rankone_containing_controls=6,
        full_preorientation_Q_extensions=24,all_original_activity_words=256,
        all_original_SEM5_Is_pair_circuit_joins=310,**fc,**tc,
        actual_source_normalizations=28,actual_x_fixing_conjugation_transpose_maps=12,
        full_tensor_map_coefficients=40*512,full_original_covector_map_pairings=40*2048,
        original_family_permutations=6,all_literal_family_permutation_coefficients=6*512)
    return dict(scope='Precise original I5/H10/G3 mu1, full AH6 and middle BH_Wx4, six noncommuting J2 planes, SEM source activity FOUR OR FIVE only; SEM7/FLAG4 retained',
        field='F2',source_sha256=sha(Path(__file__)),proof_sha256=sha(HERE/'README.md'),
        immutable_dependencies=PINS,declared_dependency_graph=closure,completed_negative_interfaces=interfaces,
        literal_matrix_basis=BM,all512_literal_trace_tensor_coefficients=primitive,literal_trace_Gram_rows=gram,
        all255_actual_point_ranks=[dict(actual_point=a,actual_matrix_rank=ranks[a]) for a in range(1,256)],
        actual_SEM_points=sems,actual_FLAG_points=flags,canonical_full_inverse_alternating_form=omega,
        all127_actual_original_E2_S6_domains=planes,actual_small_output_rank_census={str(k):v for k,v in jcounts.items()},
        all6_actual_SEM_cross_charts_and_FLAG_controls=targets,full_original_source_frame_calibration=frames,
        all6_complete_tight_SEM4_original_quad_domains=tight,all930_same_original_tight_slot_circuit_joins=slot_joins,
        all256_original_two_point_activity_words=activities,original_activity_outcome_census=ac,
        all310_original_SEM5_pair_circuit_joins=pair_joins,
        all12_actual_x_fixing_conjugation_transpose_maps=stabilizers,
        all28_actual_SEM_input_inverse_full_covector_maps=normalizations,
        all168_physical_original_pair_bindings=bindings,all6_original_family_role_permutations=role_maps,
        exact_counts=counts,complete_precise_noncommuting_SEM4_or5_obstruction=True,
        original_selected_B_thirteen_live_is_explicit_premise=True,
        same_original_H_D6_equals_kernel_B4_and_maps_onto_actual_L5=True,
        individual_H_C_descends_mod_x_claim=False,third_x_column_zero_only_on_D=True,
        all_original_zero_repeated_columns_and_full_lifts_retained=True,
        arbitrary_GL4_frame_change_claimed_actual_tensor_symmetry=False,
        SEM7_FLAG4_excluded=False,whole_noncommuting_or_J2_or_H10_excluded=False,
        analytic_SEM13_or_zero_mu_or_H9_negative_used=False,
        physical_all6_positive_charts_and_transports_complete=True,
        new_actual_Lean_or_production_admission=False,global_or_extension_or_intrinsic_rank_claim=False)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--preflight',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
    assert not(a.preflight and a.freeze)
    start=time.monotonic();data=compute();assert data==json.loads(json.dumps(data))
    dp,vp=HERE/'data.json',HERE/'verification.json'
    if a.preflight:
        assert not dp.exists() and not vp.exists()
        print(json.dumps(dict(status='ACTUAL_NONCOMMUTING_SEM4_OR5_COMPLETE_POSITIVE_PREFLIGHT_PASS',source_sha256=sha(Path(__file__)),exact_counts=data['exact_counts'],seconds=time.monotonic()-start),indent=2));return
    if a.freeze:
        assert not dp.exists() and not vp.exists();dp.write_text(json.dumps(data,indent=2)+'\n')
    assert read(dp)==data
    result=dict(status='ACTUAL_NONCOMMUTING_J2_SEM4_OR5_ORIGINAL_FACTOR_OBSTRUCTION_PASS',source_sha256=sha(Path(__file__)),data_sha256=sha(dp),proof_sha256=sha(HERE/'README.md'),exact_counts=data['exact_counts'],SEM7_FLAG4_excluded=False,whole_J2_H10_or_global_claim=False,seconds=time.monotonic()-start)
    if a.freeze:vp.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))
if __name__=='__main__':main()
