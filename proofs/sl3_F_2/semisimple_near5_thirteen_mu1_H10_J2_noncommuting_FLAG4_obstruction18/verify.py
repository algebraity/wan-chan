"""Positive physical noncommuting FLAG-four original-factor calibration.

The full proof and both mathematical reviews precede this source. The sole
negative input is the completed pure FLAG-nine/ten coordinate obstruction.
All actual arithmetic is self-contained; no producer or negative helper is
imported or executed. All original outside lifts and tight-G couplings remain.
"""
from pathlib import Path
from itertools import combinations,permutations,product
from collections import Counter
import argparse,hashlib,json,time
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
X=64
WB=[1,4,64,128]
NB=[2,8,16,32]
UNITS=[1<<i for i in range(8)]
BM=[2,4,8,32,64,128,17,272]
CHILD='semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18'
PINS={'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/README.md': 'f1e7a26e8254c2e7b9dad575207b62fcad56423e7e2082e7599272650259d16d', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/CALIBRATION_PLAN.md': '1f004bca8e4c1691b5f44319fedee43dfd49620bc7d20e9de3e64d68ef5851cf', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/SECOND_MATHEMATICAL_REVIEW.md': '0c86e413a20aba05416b30bb3c1ac8e442cb2f508d55a8f12b45d8ff14d82596', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md': '469a50df05c76f0f2002c79ac5876fa3b0512bee0f96d429d3680c3b05814f7a', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/SECOND_SOURCE_MATHEMATICAL_REVIEW.md': 'ea0150406aeada1dc91ec3c6070de3f163a2135f2bbdcbf30a03c6f479a1fe80', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/PRE_FREEZE_SOURCE_REVIEW.json': '546617f162c97ab21614a5ea87982de6f4f79e334f4c118733546cf0c465711b', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/verify.py': 'edcc8a3682ef513822893551e74bb04aa360f7de0804796cdbec029836bb3692', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/data.json': '88eaa18f5fd33704ce39b86fe28cb81ed57e7020d4d99c93540ea46716b412d3', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/verification.json': '7531d6ed2079826a343ed135af6c2fd4c8fe6ab03661670985161d6067722d89', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/ORDINARY_REPLAY.md': '9df1b0ec23c064b9c03f27561eb1f005c41f20ffec5b0adf84438141e42791ad', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/independent_audit.py': '53633ad1351823fd9df4dfb048c6eb790b6f67612d5b012350a6b4832ec8401a', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/independent_verification.json': '61f748ccfa67c3bc1dc4322a8e3679a123e5b825502da95b2e4daad43db73e68', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/INDEPENDENT_REVIEW.md': '9be27df48936e7182728176ab3ba7fae483d44f0e89affb9b46e58aafe760d23', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/ordinary_replay.json': '75dae8705d9b136d87a4869c5c35a04234f8269ea38c98e734d98a9e644a4dc8', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/ROOT_REPLAY.md': '349a123f37b2c7fd661ca69e171e371172efaeb898e245be624bed1c790da36b', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18/parent_audit.json': '7591f893993b5b5dcd5ba0561a70a10e9733ee46beb6f171ab408f99a629708a', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_obstruction18/README.md': '1431f3cb72ba3e96c659da02416f229d66fe6577bfc5fab8bd863b9a385ef2d8', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_obstruction18/CALIBRATION_PLAN.md': 'b31c66c1440a16431e2b1c1ffd24fcdcaa0b493095d52f1591e260fda1871822', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_obstruction18/SECOND_MATHEMATICAL_REVIEW.md': '80ee8f5c8d3d6124d2fb65cc92ab308c33f99e2dc273636b9fcd17d56898287c', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md': 'ae047fc2643e53f75868ab0e3e88cdee656c5ae6692317a31a05ace3b9b40aab'}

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


def cross_rows(T,middle,third,first=UNITS):
    return [sum(dot(T[a][w],r)<<(len(third)*i+j)
                for i,w in enumerate(middle) for j,r in enumerate(third)) for a in first]


def rankone_fibers(rows):
    space=set(span(basis(rows)))
    return [dict(middle_word=b,all_nonzero_third_words=cs)
            for b in range(1,16)
            if (cs:=[c for c in range(1,16)
                     if sum(c<<(4*i) for i in range(4) if b>>i&1) in space])]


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


def pure_matrix(word):
    a,b,c,d,e=[word>>i&1 for i in range(5)]
    return sum(v<<(4*r) for r,v in enumerate([b|(c<<1),a|(d<<2)|(e<<3),(d<<1)|(c<<2),(c<<2)|(b<<3)]))


def authenticate_child():
    for f,h in PINS.items():assert sha(ROOT/f)==h,f
    prefix='proofs/sl3_F_2/'+CHILD+'/'
    child=ROOT/prefix;result=ROOT/'results/sl3_F_2'/CHILD
    data=read(child/'data.json');v=read(child/'verification.json')
    peer=read(child/'independent_verification.json');ordinary=read(result/'ordinary_replay.json');parent=read(result/'parent_audit.json')
    assert data['complete_pure_FLAG_nine_and_ten_relation_map_obstruction']
    assert data['actual_physical_sl3_application_complete'] is False
    assert data['even_kernel_or_equal_C_hypothesis'] is False and data['original_C_assignment_enumeration'] is False
    assert len(data['immutable_local_dependencies'])==3
    for f,h in data['immutable_local_dependencies'].items():assert PINS[prefix+f]==h
    assert v['source_sha256']==PINS[prefix+'verify.py'] and v['data_sha256']==PINS[prefix+'data.json']
    assert v['proof_sha256']==PINS[prefix+'README.md']
    assert peer['status']=='SEPARATE_PURE_FLAG_NINE_TEN_RELATION_MAP_POSITIVE_AUDIT_PASS'
    assert peer['audit_source_sha256']==PINS[prefix+'independent_audit.py']
    for f,h in peer['subject_hashes'].items():assert PINS[prefix+f]==h
    assert peer['subject_hashes']['verify.py']==v['source_sha256'] and peer['subject_hashes']['data.json']==v['data_sha256']
    assert peer['subject_hashes']['verification.json']==PINS[prefix+'verification.json']
    assert peer['all_frozen_bytes_preserved'] and peer['original_C_assignments_enumerated']==0
    assert peer['producer_child_solver_or_exploration_imported_or_executed'] is False
    ordinary_path='results/sl3_F_2/'+CHILD+'/ordinary_replay.json'
    assert peer['ordinary_result_sha256']==PINS[ordinary_path]
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['full_receipts_equal_except_seconds']
    assert ordinary['complete_computed_payload_rebuilt_and_compared'] and len(ordinary['frozen_sha256'])==9
    for f,h in ordinary['frozen_sha256'].items():assert PINS[prefix+f]==h
    assert {k:w for k,w in ordinary['full_ordinary_receipt'].items() if k!='seconds'}=={k:w for k,w in v.items() if k!='seconds'}
    assert parent['status']=='MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
    assert parent['historical_frozen_bytes_and_receipts_preserved'] and parent['historical_primary_receipt_restored_before_peer']
    assert parent['complete_peer_written_receipt_compared']
    assert all(r['complete_semantic_receipt_match'] for r in parent['runs'])
    for f,h in parent['frozen_pins'].items():assert PINS[prefix+f]==h
    assert parent['pure_FLAG_nine_ten_relation_map_obstruction_complete'] and not parent['physical_sl3_application_complete']
    assert data['exact_counts']==v['exact_counts']==ordinary['exact_counts']==peer['exact_counts']
    matrices=[r['packed_matrix'] for r in data['all32_actual_scalar_matrices']]
    assert matrices==[pure_matrix(w) for w in range(32)]
    return dict(sole_negative_interface='completed_pure_FLAG_nine_ten_relation_map_obstruction',
        actual_FLAG_no5_or_live14_or_analytic_SEM13_zero_mu_H9_negative_used=False,
        all3_custom_immutable_local_dependency_seeds_explicitly_authenticated=True,
        all_primary_ordinary_independent_written_receipt_and_restored_parent_semantics_authenticated=True,
        child_negative_verifier_imported_or_executed=False,
        child_exact_counts=data['exact_counts'],actual_Lean_and_production_still_separate=True)


def physical_geometry(T,matrices,primitive,Nx,Ji,sems,flags):
    stabilizers,normalizations=actual_transport_group(matrices,T,primitive,sems)
    seen=set();planes=[];targets=[];census=Counter()
    expected=[pure_matrix(w) for w in [1,0,2,0,4,8,0,16]]
    for v in range(1,256):
        if v==X:continue
        E=tuple(sorted([X,v,X^v]))
        if E in seen:continue
        seen.add(E);v=min(set(E)-{X});z=v^X
        j=rank(T[v][w] for w in WB);census[j]+=1
        record=dict(actual_E2_nonzero_points=list(E),full_original_AH_S6_basis=basis(ann([X,v])),
                    actual_all4_G_only_full_third_outputs=[T[v][w] for w in WB],actual_J_rank=j,
                    actual_non_source_point_ranks=[rank(T[t][u] for u in UNITS) for t in [v,z]])
        choices=[f for f in [v,z] if f in flags and (f^X) in sems and T[X][f]]
        if choices:
            assert len(choices)==1 and j==2
            f=choices[0];s=f^X
            Nf=basis(T[f][u] for u in UNITS);Ns=basis(T[s][u] for u in UNITS)
            Q=basis(set(span(Nx))&set(span(Nf)));n=T[X][s]
            assert len(Q)==2 and set(span(Q))==set(span(Nx))&set(span(Ns))==set(span(Ns))&set(span(Nf))
            assert n and n in span(Q) and rank(Ns+Nx)-rank(Nx)==2 and rank(Ns+Nf)==6
            assert set(span(Q))==set(span([T[s][w] for w in WB]))
            assert all(not dot(b,Ji[c]) for b,c in product(span(Q),repeat=2))
            Uf=basis(c for c in span(Nf) if not dot(c,X));R=basis(ann(Uf))
            assert len(Uf)==3 and len(R)==5 and X in span(R)
            stabilizer=next(r for r in stabilizers if r['full_input_map'][2]==f)
            im=stabilizer['full_input_map'];middle=[im[w] for w in WB]
            third=[im[r] for r in [128,8,2,1]];first=[im[u] for u in UNITS]
            assert rank([X]+third)==5 and set(span([X]+third))==set(span(R))
            rows=cross_rows(T,middle,third,first)
            assert rows==expected and rank(rows)==5
            fibers=rankone_fibers(rows)
            assert fibers==[dict(middle_word=2,all_nonzero_third_words=[1,8,9])]
            F=basis(a for a in range(256) if all(not dot(T[a][w],r) for w,r in product(WB,R)))
            assert len(F)==3 and set(span(F))=={im[a] for a in span([2,8,64])}
            assert X in span(F) and s in span(F) and f in span(F)
            target=dict(actual_FLAG_f=f,actual_SEM_s=s,full_Nf_basis=Nf,full_Ns_basis=Ns,
                full_Q2_basis=Q,actual_nonzero_n=n,
                actual_Ns_quotient_Nx_dimension=2,old_T_quotient_Nx_dimension=1,
                all4_G_only_output_columns=[T[s][w] for w in WB],
                full_G_third_Uf3_basis=Uf,full_Rf5_basis=R,
                actual_middle_chart_basis=middle,actual_third_complement_chart_basis=third,
                actual_first_chart_basis=first,all8_literal_FLAG_cross_first_rows=rows,
                actual_FLAG_cross_rank=5,complete_nonempty_rankone_fibers=fibers,
                full_first_kernel_F3_basis=F,same_actual_stabilizer_index=stabilizers.index(stabilizer),
                positive_FLAG4_minor=positive_minor([T[f][u] for u in UNITS],4),
                positive_SEM4_minor=positive_minor([T[s][u] for u in UNITS],4))
            targets.append(target);record['original_FLAG_four_target']=f
        planes.append(record)
    targets.sort(key=lambda r:r['actual_FLAG_f'])
    assert len(planes)==127 and census==Counter({2:13,3:36,4:78})
    assert [t['actual_FLAG_f'] for t in targets]==[2,8,10,16,32,48]
    return planes,targets,stabilizers,normalizations,census


def full_outside_source_frames(T,Nx):
    mx=sum(T[X][u]<<(8*i) for i,u in enumerate(UNITS))
    bases=[];templates=[];stream=hashlib.sha256();frames=0
    for ordered in permutations(span(Nx)[1:],4):
        if rank(ordered)!=4:continue
        sections={sum(dot(b,d)<<j for j,b in enumerate(ordered)):d for d in span(NB)}
        assert len(sections)==16
        dual=[sections[1<<j] for j in range(4)];C=[T[X][d] for d in dual]
        assert rank(C)==4 and all(not dot(c,X) for c in C)
        assert xor_all(outer8(b,c) for b,c in zip(ordered,C))==mx
        bases.append(dict(ordered_full_Nx_basis=list(ordered),full_physical_dual_inputs=dual,constant_full_C_duals=C))
        for P in range(1,32):
            pivot=(P&-P).bit_length()-1;others=[i for i in range(5) if i!=pivot]
            B=[0]*5;C0=[0]*5
            for j,i in enumerate(others):B[i]=ordered[j];C0[i]=C[j]
            B[pivot]=lin(B,P^(1<<pivot))
            assert rank(B)==4 and lin(B,P)==0 and rank(C0)==4
            assert xor_all(outer8(b,c) for b,c in zip(B,C0))==mx
            stream.update(bytes([P]+B+C0));frames+=1
    assert len(bases)==20160 and frames==624960
    for P in range(1,32):
        pivot=(P&-P).bit_length()-1;others=[i for i in range(5) if i!=pivot]
        B=[0]*5;C0=[0]*5
        for j,i in enumerate(others):B[i]=NB[j]
        B[pivot]=lin(B,P^(1<<pivot))
        for i in others:
            d=next(d for d in range(256) if [dot(B[k],d) for k in others]==[int(k==i) for k in others])
            C0[i]=T[X][d]
        lifts=[]
        for c in range(256):
            if not dot(c,X):continue
            full=[v^(c if P>>i&1 else 0) for i,v in enumerate(C0)]
            assert rank(full)==5 and sum(dot(ci,X)<<i for i,ci in enumerate(full))==P
            assert xor_all(outer8(b,ci) for b,ci in zip(B,full))==mx
            lifts.append(full)
        assert len(lifts)==128
        templates.append(dict(original_P_word=P,canonical_full_BI_columns=B,original_pivot_slot=pivot,
            other_original_slots=others,constant_full_CI_columns=C0,
            full_CI_parameter_is_one_SHARED_arbitrary_odd_c=True,all128_canonical_full_C_lifts=lifts))
    return dict(all20160_ordered_physical_Nx_bases_and_full_duals=bases,
        all31_original_circuit_templates_with3968_explicit_lifts=templates,
        complete624960_BI_C0_original_frame_stream_sha256=stream.hexdigest(),
        original_full_affine_C_family_count=frames*128,
        arbitrary_GL4_source_basis_change_is_not_actual_tensor_symmetry=True),dict(
        full_ordered_physical_Nx_bases=20160,original_circuit_words=31,full_original_BI_frames=frames,
        full_symbolic_shared_C_families=frames*128,canonical_explicit_C_lifts=3968,
        direct_source_tensor_coefficients=20160*64)


def tight_FLAG_four(T,targets):
    all_records=[];joins=[]
    for target in targets:
        f=target['actual_FLAG_f'];Nf=target['full_Nf_basis'];U=target['full_G_third_Uf3_basis']
        odd=[c for c in span(Nf) if dot(c,X)]
        assert len(odd)==8
        quads=[]
        for G in permutations([v for v in span(U) if v],3):
            if rank(G)!=3:continue
            gcoords=coords_map(list(G))
            for ci in odd:
                C=[ci]+list(G);lookup=coords_map(C)
                B=[sum((lookup[T[f][u]]>>j&1)<<k for k,u in enumerate(UNITS)) for j in range(4)]
                assert rank(B)==4 and set(span(B))==set(span(Nf))
                assert B[0]==target['actual_nonzero_n'] and not dot(B[0],X)
                assert xor_all(outer8(b,c) for b,c in zip(B,C))==sum(T[f][u]<<(8*k) for k,u in enumerate(UNITS))
                assert sum(dot(c,X)<<j for j,c in enumerate(C))==1
                assert all(not dot(c,f) and not dot(b,f) for b,c in zip(B,C))
                bx=sum(dot(b,X)<<j for j,b in enumerate(B[1:]))
                assert bx==gcoords[target['actual_nonzero_n']]
                quads.append(dict(full_ordered_original_CG_basis=list(G),full_original_CIi=ci,
                    exact_same_full_BIi_and_BG_readout=B,original_BIi_equals_actual_n=True,
                    same_original_BG_x_word=bx,word_is_n_in_SAME_CG_basis=True))
        assert len(quads)==1344
        all_records.append(dict(actual_FLAG_f=f,all1344_full_original_tight_quadruples=quads))
        for i in range(5):
            for P in range(1,32):
                case=('NONZERO_n_FORCES_ORIGINAL_PI_ONE' if not P>>i&1 else
                    'ORIGINAL_UNIT_P_FULL_BIi_ZERO_CONTRADICTS_n' if P==1<<i else
                    'SAME_ORIGINAL_PI_ONE_AND_FULL_BIi_n_RETAINED')
                joins.append(dict(actual_FLAG_f=f,old_original_I_slot=i,old_original_P_word=P,case=case))
    return all_records,joins,dict(full_tight_FLAG4_C_quadruples=8064,
        original_I_slot_positions=5,whole_original_tight_quad_slot_maps=40320,all_original_slot_P_joins=930,
        exact_same_original_BG_x_word_readouts=8064)


def original_activity_words():
    records=[];census=Counter()
    for iw,gw in product(range(32),range(8)):
        g=gw.bit_count();af=iw.bit_count()+g;asem=5-iw.bit_count()+g
        assert asem+af==5+2*g
        if af!=4:case='OUTSIDE_EXPLICIT_SOURCE_FLAG_FOUR_LEAF'
        elif g<2:case='ACTUAL_G_ONLY_Q2_REQUIRES_AT_LEAST_TWO_ACTIVE_G'
        elif g==2:
            assert asem==5;case='FULL_ACTIVE_CG_Q2_PUTS_Ns_IN_T_IMPOSSIBLY'
        else:
            assert g==3 and asem==7 and iw.bit_count()==1
            case='ONE_ORIGINAL_I_AND_ALL_THREE_G_TIGHT_FLAG_FOUR'
        census[case]+=1
        records.append(dict(original_I_f_word=iw,original_G_f_word=gw,source_FLAG_activity=af,
            source_SEM_activity=asem,actual_active_G=g,case=case))
    assert len(records)==256
    assert census==Counter(OUTSIDE_EXPLICIT_SOURCE_FLAG_FOUR_LEAF=186,
        ACTUAL_G_ONLY_Q2_REQUIRES_AT_LEAST_TWO_ACTIVE_G=35,
        FULL_ACTIVE_CG_Q2_PUTS_Ns_IN_T_IMPOSSIBLY=30,
        ONE_ORIGINAL_I_AND_ALL_THREE_G_TIGHT_FLAG_FOUR=5)
    return records,dict(census)


def physical_pair_bindings(T,sems,flags,targets,normalizations):
    records=[];seen=set()
    for source in normalizations:
        im=source['full_input_map'];cv=source['full_original_covector_map'];x=source['actual_SEM_source']
        local=[]
        for target in targets:
            f=im[target['actual_FLAG_f']];s=im[target['actual_SEM_s']]
            assert f in flags and s in sems and f==(x^s) and T[x][f]
            Nf=basis(T[f][u] for u in UNITS);U=basis(c for c in span(Nf) if not dot(c,x))
            assert set(span(U))=={cv[c] for c in span(target['full_G_third_Uf3_basis'])}
            R=basis(ann(U));W=[im[w] for w in target['actual_middle_chart_basis']]
            third=[im[r] for r in target['actual_third_complement_chart_basis']]
            first=[im[a] for a in target['actual_first_chart_basis']]
            assert set(span([x]+third))==set(span(R))
            assert cross_rows(T,W,third,first)==target['all8_literal_FLAG_cross_first_rows']
            F=basis(a for a in range(256) if all(not dot(T[a][w],r) for w,r in product(W,R)))
            assert set(span(F))=={im[a] for a in span(target['full_first_kernel_F3_basis'])}
            local.append(dict(actual_FLAG_f=f,actual_SEM_s=s,canonical_FLAG_preimage=target['actual_FLAG_f'],
                actual_full_Uf_basis=U,actual_Rf_basis=R,actual_middle_chart=W,actual_third_complement=third,
                actual_first_chart=first,actual_first_kernel_F_basis=F,
                all8_exact_actual_FLAG_L5_rows=target['all8_literal_FLAG_cross_first_rows']))
            assert (x,f) not in seen;seen.add((x,f))
        records.append(dict(actual_SEM_source=x,all6_same_original_FLAG_pair_bindings=local))
    expected={(x,f) for x in sems for f in flags if (x^f) in sems and T[x][f]}
    assert seen==expected and len(seen)==168
    return records


def compute():
    interface=authenticate_child();matrices,primitive,T,gram=actual()
    sems=[a for a in range(1,256) if mul(matrices[a],matrices[a])==matrices[a]]
    flags=[a for a in range(1,256) if mul(matrices[a],matrices[a])==0]
    point_ranks={a:rank(T[a][u] for u in UNITS) for a in range(1,256)}
    assert len(sems)==28 and len(flags)==21 and Counter(point_ranks.values())=={4:49,6:206}
    assert all(point_ranks[a]==4 for a in sems+flags)
    Nx,Wx,Ji,omega=inverse_form(T,X)
    assert set(span(Nx))==set(span(NB)) and set(span(Wx))==set(span(WB))
    planes,targets,stabilizers,normalizations,census=physical_geometry(T,matrices,primitive,Nx,Ji,sems,flags)
    source,sc=full_outside_source_frames(T,Nx)
    tight,joins,tc=tight_FLAG_four(T,targets)
    words,wc=original_activity_words()
    pairs=physical_pair_bindings(T,sems,flags,targets,normalizations)
    roles=[]
    for perm in permutations(range(3)):
        for a,b,c in product(range(8),repeat=3):
            args=[1<<a,1<<b,1<<c]
            assert dot(T[args[perm[0]]][args[perm[1]]],args[perm[2]])==(primitive[a][b]>>c&1)
        roles.append(list(perm))
    return dict(scope='Precise original mu1 I5/H10/G3, full AH6/BH_Wx4, six noncommuting J2 planes, original SOURCE FLAG ACTIVITY FOUR only',
        field='F2',source_sha256=sha(Path(__file__)),proof_sha256=sha(HERE/'README.md'),
        immutable_dependencies=PINS,completed_pure_FLAG_child_interface=interface,
        negative_mathematical_predecessors=[CHILD],literal_matrix_basis=BM,literal_trace_Gram_rows=gram,
        all512_actual_literal_trace_tensor_coefficients=primitive,
        all255_actual_point_ranks=[dict(point=a,rank=point_ranks[a]) for a in range(1,256)],
        actual_SEM_points=sems,actual_FLAG_points=flags,canonical_full_source_inverse_form=omega,
        all127_actual_original_S6_E2_domains=planes,actual_S6_output_rank_census={str(k):v for k,v in census.items()},
        all6_actual_Uf_FLAG_L5_full_first_kernel_charts=targets,
        all_original_full_outside_source_frame_calibrations=source,
        all6_complete_full_FLAG4_tight_original_quad_domains=tight,all930_same_original_I_slot_P_joins=joins,
        all256_original_first_activity_word_controls=words,original_activity_case_census=wc,
        all12_actual_x_fixing_conjugation_transpose_maps=stabilizers,
        all28_actual_SEM_input_inverse_full_covector_normalizations=normalizations,
        all168_same_original_physical_FLAG_pair_bindings=pairs,all6_full_original_family_role_permutations=roles,
        exact_counts=dict(actual_S6_domains=127,canonical_noncommuting_FLAG_targets=6,
            physical_original_source_FLAG_pairs=168,complete_actual_FLAG_L5_rankone_fibers=6,
            **sc,**tc,original_first_activity_words=256,explicit_FLAG4_words=70,
            actual_source_normalizations=28,actual_x_fixing_conjugation_transpose_maps=12,
            actual_tensor_transport_coefficients=40*512,full_original_covector_transport_pairings=40*2048,
            actual_family_role_permutation_coefficients=6*512),
        complete_precise_noncommuting_FLAG4_obstruction=True,
        original_selected_B_thirteen_live_is_explicit_premise=True,
        all_original_zero_repeated_restrictions_and_full_lifts_retained=True,
        exact_same_H_D6_equals_kernel_B4_and_maps_onto_actual_FLAG_L5=True,
        individual_C_H_descends_mod_x_claim=False,
        arbitrary_GL4_frame_change_claimed_actual_tensor_symmetry=False,
        actual_FLAG_no5_live14_or_analytic_SEM13_zero_mu_H9_negative_used=False,
        child_or_prior_negative_verifier_imported_or_executed=False,
        full_tensor_summand_merge_or_deletion=False,
        whole_noncommuting_J2_or_H10_excluded=False,actual_Lean_or_production_admission=False,
        intrinsic_global_or_extension_field_rank_claim=False)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--preflight',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
    assert not(a.preflight and a.freeze);start=time.monotonic();data=compute();assert data==json.loads(json.dumps(data))
    dp,vp=HERE/'data.json',HERE/'verification.json'
    if a.preflight:
        assert not dp.exists() and not vp.exists()
        print(json.dumps(dict(status='PHYSICAL_NONCOMMUTING_FLAG4_COMPLETE_POSITIVE_PREFLIGHT_PASS',source_sha256=sha(Path(__file__)),exact_counts=data['exact_counts'],seconds=time.monotonic()-start),indent=2));return
    if a.freeze:
        assert not dp.exists() and not vp.exists();dp.write_text(json.dumps(data,indent=2)+'\n')
    assert read(dp)==data
    result=dict(status='PHYSICAL_NONCOMMUTING_FLAG4_SAME_ORIGINAL_RELATION_MAP_OBSTRUCTION_PASS',source_sha256=sha(Path(__file__)),data_sha256=sha(dp),proof_sha256=sha(HERE/'README.md'),exact_counts=data['exact_counts'],whole_J2_H10_or_global_claim=False,seconds=time.monotonic()-start)
    if a.freeze:vp.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))
if __name__=='__main__':main()
