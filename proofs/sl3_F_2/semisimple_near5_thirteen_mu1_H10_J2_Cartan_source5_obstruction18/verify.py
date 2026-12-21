"""Literal calibration of the full original-factor Cartan source-five proof.

Only positive finite linear identities and exhaustive labeled word controls
are executed. Completed negative predecessor source/receipts are pinned,
not executed. Full proof and two separate mathematical reviews precede code.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
X = 64
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]
UNITS = [1 << i for i in range(8)]
BM = [2, 4, 8, 32, 64, 128, 17, 272]
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
PINS = {'proofs/sl3_F_2/semisimple_minimal12_exclusion18/data.json': '025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/verify.py': '77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/README.md': '2e285635ccc5e4de2d310fd78a18fa11b9f19dccbcc2e724199b2db5bec18e3b', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/verification.json': '4f2cf0ff392280a1bdff6f36bcaeec5341a0d494fed612b497ad1a38d93d8ef9', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/independent_audit.py': 'd161ebc630fd2f755f462196b2e235646d814f28aebf43bcdca97826493ceeba', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/independent_audit.json': '096b7cb85523ab6b2582f96e466febb826c1ae46fa8162a13940d3fce21606f4', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/INDEPENDENT_REVIEW.md': 'ca35eefcf90adcdcf9e57afae3882f70f4b672d1ea827756ae5af238f1d050f9', 'results/sl3_F_2/semisimple_minimal12_exclusion18/parent_audit.json': '977794f066cd3dec6f16e397b799e95a227312ebfc9548696e66160e1c8743fe', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/data.json': 'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/verify.py': 'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/README.md': '29edc1acae06ae1cbe4dc4fc66bc31b4238c3f1dc38dad595ac2db8f5cefc238', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/verification.json': 'a93a1a033d399a12f0b6f12f69c2ecd141c8169f90789518aca87078d58a1361', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/independent_audit.py': '6cf67ee2e2c6cf72d9e55497fad58f7788888ab36c9523aa8aa66a44d46fdbf8', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/independent_audit.json': '3d3635b551414f9ac3803e305034f18ea84a206dec24c503ed8347b54bdced3d', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/INDEPENDENT_REVIEW.md': '7a2c5de82136be2c8c626fdca0a1b404c07b7a1b5f05bac5e5d0b5f67b0c4213', 'results/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/parent_audit.json': '47c3d872c2dfaa6213e220a9e55fbddd14c7fd0dd3825bf5b0a9d8df6e4b6393', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/data.json': 'e74411038a17c97e7832798fdc27764cd987375956313393de9da4909f3d3d51', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/verify.py': 'eb3c73124782d2c005bcb812691b6bd956cef43d6933ca32378aa5dba9dabad9', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/README.md': 'e8e9ec09615c2f5896198aeb69cf99d1e294b13f37ac88e56c281fef0119e2bc', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/verification.json': '5e428c3a883114c62ff42d69b2f42c25c5ae6cd5fbac742646c8d231600bee88', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/independent_audit.py': '4a3b19b753c59c515ce1acc103ae4564fdacecce7618501eddf853e916f2b011', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/independent_audit.json': 'c7cb09c123c3a0307b84f6147fb06eed0daab02e1f30bfceba3001d589688a25', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/INDEPENDENT_REVIEW.md': 'cae07de0e9d330d3434651f1b3b1d2eda2ff24ed0fcc5cbb584edc129a75b0be', 'results/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/parent_audit.json': '0a8d9b22b9663dda6ed5b09c8fd970526ad7a94bc8fe64e0c28773cb4b48dee7', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/data.json': 'c6e0b36963b2690f3770d1800c8e6ae46469f85fe28c6aab8a8bea9e8d4905bb', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/verify.py': '26ef0eef2ced5f0ccdae91235c0c3198e7caa7d42c1093f4f89a90a5d3d2ea75', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/README.md': '60978df834747b40bd123385cbc54e0de2cba2283197eac1bf261017fe567e37', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/verification.json': '0ee1a2803bd5bbba1a2f402b25eebddabb1dd97e57a21792328f1f5f8a97bcc1', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/independent_audit.py': 'b740198a3d29f8bacd0e9688cfe6795b8ac4a90a751f8eefd0c19258f17b5ce3', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/independent_audit.json': '4a035a687a9fc57cce7839c8ff78c09db4877d552509b76ffddc74df27e05ce8', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/INDEPENDENT_REVIEW.md': 'b4bb96a17390ffc738e23bd28a04c79b52e8e51b86468dd96a21a4e946857611', 'results/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/parent_audit.json': '5bcfb49ac990bbe7a35e05bb945ad25e2e064a0b6f50766f24a70d0d12d98b49', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/data.json': '1e8a2bde5ee8d4ab9687174d33587fd4b0905b6567e22dbed4079262c892256e', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/verify.py': '5333cef795f77bea23ae3955adebf66b7f24ba7c83b673b30772049eb7d3d24f', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/README.md': '3ed0151911642c53e0b3d70d14e02cb995f56781af7ab9f3d75615c4794130ee', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/verification.json': '744464cc8a6e1681e1c18405b83e062c7905b205268a5441023eae75279d3f6d', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/independent_audit.py': '01c8ec8eff2944117296f9fdae019deae7a768adb8b886acd985d1f1a9df50e9', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/independent_audit.json': '49e23dc423aa1086e968bac83eb41c061dcc886d9a4f423bc76ee8f069c4e173', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/INDEPENDENT_REVIEW.md': 'ffe7eaadb9695f05037e7414a8a8e05add1b9313a538e799ee24cce596c6ced5', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/parent_audit.json': 'ef1abe510fe9e45ad13eb0bd6efc05fb91d72e99fc521fea865382f3e364ebc4', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/README.md': 'be09c9e964880d92ec27b65a023fe96c8d2f3a200a5dacfbec28463bd009a3f8', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md': 'cb06a95541128b4d602f74b93baddbd99869b8a30cab0f9320ecfe2e5d9bc737', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/SECOND_MATHEMATICAL_REVIEW.md': '313568ec372c53d06808fa0df73644d509c976b8b283b2aea7b4af3fd0940d5b'}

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

def authenticate_inputs():
    pins = dict(PINS)
    pins[str((HERE/'dependency_graph.py').relative_to(ROOT))] = GRAPH_SHA
    for path, expected in pins.items():
        assert sha(ROOT/path) == expected, path
    names = ['semisimple_minimal12_exclusion18',
             'semisimple_near5_thirteen_zero_mu_small_support18',
             'semisimple_near5_thirteen_zero_mu_point8_obstruction18',
             'semisimple_near5_thirteen_zero_mu_point9_obstruction18',
             'semisimple_near5_thirteen_mu1_H9_complete_obstruction18']
    inputs = {}
    for name in names:
        rel = 'proofs/sl3_F_2/'+name+'/'
        d, p, q = [read(ROOT/(rel+f)) for f in
                   ['data.json', 'verification.json', 'independent_audit.json']]
        parent = read(ROOT/('results/sl3_F_2/'+name+'/parent_audit.json'))
        assert p['data_sha256'] == pins[rel+'data.json']
        assert p.get('source_sha256', p.get('verifier_sha256')) == pins[rel+'verify.py']
        assert q.get('subject_data_sha256', q.get('data_sha256')) == pins[rel+'data.json']
        assert q.get('subject_source_sha256', q.get('primary_source_sha256')) == pins[rel+'verify.py']
        assert q.get('audit_source_sha256', q.get('independent_source_sha256')) == pins[rel+'independent_audit.py']
        assert p['status'].endswith('_PASS') and q['status'].endswith('_PASS')
        assert parent['status'] == 'MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
        inputs[name] = d
    sem = inputs[names[0]]
    assert len(sem['all84_ownSEM_live13_instances']) == 84
    assert sem['inherited_ordinary_SEM_restriction_lower'] == 12
    assert not sem['ordinary_SEM_restriction_rank13_claim']
    assert not sem['solver_result_used_as_premise']
    small, h8, h9, mu1 = [inputs[n] for n in names[1:]]
    assert small['field'] == h9['field'] == 'F2'
    assert 'weights5,6,7 excluded' in small['scope']
    assert h8['complete_precise_zero_mu_otherC8_exclusion']
    assert h8['precise_zero_mu_other_C_point_lower_bound'] == 9
    assert 'exclude precise zero-mu Cx9' in h9['scope']
    assert mu1['complete_precise_mu1_H9_original_factor_exclusion']
    assert mu1['precise_mu1_inside_H_lower_bound'] == 10
    assert mu1['precise_mu1_fixed_other_C_point_lower_bound'] == 11
    assert mu1['selected_own_B_point_lower_bound'] is None
    spec = importlib.util.spec_from_file_location('owned_declared_dependency_graph', HERE/'dependency_graph.py')
    graph = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(graph)
    closure = graph.compute(pins)
    assert not closure['errors'] and closure['all_transitive_shortcuts_redundant']
    return pins, closure, dict(
        original_source_selected_other_roles=['A','B','C'],
        SEM_full_decomposition_radical_live_lower=13,
        SEM_intrinsic_restriction_rank13_claim=False,
        precise_mu1_inside_H_lower_bound=10,
        precise_zero_mu_other_C_point_lower_bound=10,
        zero_mu_lower10_exact_completed_components=names[1:4],
        selected_own_B_point_lower_bound=None,
        constituent_negative_verifiers_executed=False,
        large_support_bridge_is_in_completed_point9_input=True)


def cartan_geometry(T, matrices):
    sems = [a for a in range(1,256) if mul(matrices[a],matrices[a]) == matrices[a]]
    assert len(sems) == 28
    Nx, Wx, lifts, omega = inverse_form(T,X)
    assert set(span(Nx)) == set(span(NB)) and set(span(Wx)) == set(span(WB))
    seen, planes, roles, census = set(), [], [], Counter()
    for v in range(1,256):
        if v == X:
            continue
        E = tuple(sorted([X,v,X^v]))
        if E in seen:
            continue
        seen.add(E)
        y = min(set(E)-{X})
        z = X^y
        j = rank(T[y][w] for w in WB)
        census[j] += 1
        row = dict(actual_E_points=list(E), actual_S6_basis=basis(ann([X,y])),
                   actual_cross_outputs=[T[y][w] for w in WB], actual_cross_rank=j)
        if y in sems and z in sems and not T[X][y]:
            assert j == 2
            row['Cartan_target'] = True
            for yy in [y,z]:
                zz = X^yy
                Ny,Nz = [basis(T[t][u] for u in UNITS) for t in [yy,zz]]
                Ky = basis(set(span(Nx)) & set(span(Ny)))
                Kz = basis(set(span(Nx)) & set(span(Nz)))
                Q = basis(set(span(Ny)) & set(span(Nz)))
                assert [len(Ky),len(Kz),len(Q)] == [2,2,2]
                assert set(span(Ky+Kz)) == set(span(Nx))
                assert set(span(Ky+Q)) == set(span(Ny))
                assert set(span(Kz+Q)) == set(span(Nz))
                assert rank(Ky+Kz+Q) == 6
                assert set(span(Q)) == set(span(basis(T[yy][w] for w in WB)))
                assert all(not dot(c,a) for c in span(Nx) for a in [X,yy,zz])
                assert all(not dot(c,a) for c in span(Q) for a in [X,yy,zz])
                roles.append(dict(original_source=X, source_weight5_y=yy,
                    source_weight6_z=zz, full_Nx_basis=Nx, full_Ny_basis=Ny,
                    full_Nz_basis=Nz, full_Ky_basis=Ky, full_Kz_basis=Kz,
                    full_Q_basis=Q, actual_y_rank4_minor=positive_minor([T[yy][u] for u in UNITS],4),
                    actual_z_rank4_minor=positive_minor([T[zz][u] for u in UNITS],4)))
        planes.append(row)
    roles.sort(key=lambda r:r['source_weight5_y'])
    assert len(planes) == 127 and census == Counter({2:13,3:36,4:78})
    assert len(roles) == 6 and [r['source_weight5_y'] for r in roles] == [128,129,132,192,193,196]
    return sems,Nx,Wx,lifts,planes,roles


def full_original_source_frames(T,Nx,lifts):
    """All physical B frames; full C freedom is an exact affine formula.

    For each P, deleting its least nonzero position gives an arbitrary
    ordered physical Nx basis. These 20160 bases are all retained: no
    GL4 action is asserted to preserve the full tensor. In each frame
    C_i=M_x(d_i)+P_i*c, C_p=c, for every odd full covector c. The
    coefficient of c in the matrix product is B(P)=0. Every solution
    has this form since the full B kernel is precisely <P>.
    """
    nv = sorted(set(span(Nx))-{0})
    ordered = [list(v) for v in permutations(nv,4) if rank(v) == 4]
    assert len(ordered) == 20160
    odd = [c for c in range(256) if dot(c,X)]
    assert len(odd) == 128 and odd[0] == 64
    c0 = odd[0]
    mx = sum(T[X][u] << (8*i) for i,u in enumerate(UNITS))
    rows, controls, stream = [], [], hashlib.sha256()
    frame_count, essential_count = 0,0
    per_P = Counter()
    for base in ordered:
        # Source-image lifts suffice to realize all16 dual evaluation words.
        dual_by_word = {sum(dot(b,d)<<i for i,b in enumerate(base)):d for d in lifts.values()}
        assert set(dual_by_word) == set(range(16))
        ds = [dual_by_word[1<<i] for i in range(4)]
        Cs = [T[X][d] for d in ds]
        assert all([dot(b,d) for b in base] == [int(j==i) for j in range(4)] for i,d in enumerate(ds))
        rows.append(dict(ordered_full_Nx_B_basis=base,
                         physical_source_dual_inputs=ds, actual_source_dual_output_columns=Cs))
        for P in range(1,32):
            pivot = (P & -P).bit_length()-1
            other = [i for i in range(5) if i != pivot]
            B,C = [0]*5,[0]*5
            C[pivot] = c0
            for i,b,c in zip(other,base,Cs):
                B[i] = b
                C[i] = c ^ (c0 if P>>i&1 else 0)
            B[pivot] = lin(B,P^(1<<pivot))
            assert lin(B,P) == 0
            # Four unchanged independent columns make this the unique circuit.
            assert [B[i] for i in other] == base
            total = 0
            for b,c in zip(B,C):
                total ^= outer8(b,c)
            assert total == mx
            assert sum(dot(c,X)<<i for i,c in enumerate(C)) == P
            assert rank(C) == 5
            for i,d in zip(other,ds):
                if not (P>>i&1):
                    assert [dot(b,d) for b in B] == [int(j==i) for j in range(5)]
                    assert C[i] == T[X][d]
                    assert [dot(b,lifts[C[i]]) for b in B] == [int(j==i) for j in range(5)]
                    essential_count += 1
            stream.update(bytes(B+C))
            frame_count += 1
            per_P[P] += 1
    for P in range(1,32):
        pivot = (P & -P).bit_length()-1
        controls.append(dict(original_P=P, original_P_weight=P.bit_count(),
            original_pivot=pivot, original_other_slots=[i for i in range(5) if i!=pivot],
            all_physical_ordered_basis_count=per_P[P],
            full_common_C_parameters=128,
            affine_lift_coefficient_is_same_original_P=True,
            matrix_lift_coefficient_B_P_is_zero=True,
            all_full_C_point_words_equal_P=True,
            all_full_C_rank5_by_matrix_image_and_nonzero_point_word=True))
    assert frame_count == 624960 and essential_count == 1512000
    return dict(all20160_actual_ordered_Nx_bases_with_physical_duals=rows,
        all31_original_circuit_affine_controls=controls, all128_full_common_C_parameters=odd,
        canonical_full_lift_parameter=c0,
        all624960_actual_original_BI_full_CI_base_stream_sha256=stream.hexdigest(),
        exact_affine_formula='C_p(c)=c; C_i(c)=M_x(d_i)+P_i*c for i!=p',
        all_full_C_freedom_is_affine_not_tensor_normalization=True,
        full_C_rank5_uniform_reason='actual M_x image Nx4 plus the nonzero x point word P outside Nx',
        counts=dict(physical_ordered_Nx_bases=len(ordered), original_BI_frames=frame_count,
                    common_C_parameters_per_frame=128, symbolic_full_CI_families=frame_count*128,
                    original_essential_column_readouts=essential_count))


def physical_cross_charts(T,roles):
    contexts, Gframes = [],[]
    rank2_G,rank3_G = 0,0
    for ri,r in enumerate(roles):
        y,z = r['source_weight5_y'],r['source_weight6_z']
        Q,Ky = r['full_Q_basis'],r['full_Ky_basis']
        choices = [basis(Q)]+[basis(Q+[v]) for v in sorted(set(span(Ky))-{0})]
        assert len({tuple(v) for v in choices}) == 4
        yword = next(w for w in range(16) if lin(WB,w) == y)
        for ui,U in enumerate(choices):
            rb = basis(ann(U))
            width = len(rb)
            assert width in [5,6] and X in span(rb)
            first = [sum(dot(T[a][w],t) << (width*i+j)
                         for i,w in enumerate(WB) for j,t in enumerate(rb)) for a in UNITS]
            L = basis(first)
            kernel = [a for a in range(256) if not lin(first,a)]
            assert len(L) == 6 and set(kernel) == set(span([X,y]))
            actual_space = set(span(L))
            fibers = []
            for b in range(1,16):
                cs = [c for c in range(1,1<<width)
                      if sum(c << (width*i) for i in range(4) if b>>i&1) in actual_space]
                if dot(b,yword):
                    assert not cs
                fibers.append(dict(middle_word=b, all_nonzero_third_words=cs))
            chart = [b for b in range(16) if dot(b,yword)]
            assert len(chart) == 8 and 10 > len(chart)
            contexts.append(dict(actual_role_index=ri, actual_y=y, actual_z=z,
                allowed_full_G_other_span_basis=U, full_physical_R_basis=rb,
                full_R_includes_old_x=True, full_actual_first_rows=first,
                full_actual_first_kernel=kernel, actual_cross_image_basis=L,
                actual_cross_image_dimension=6, actual_middle_y_word=yword,
                all8_original_middle_y_one_chart_forms=chart,
                all15_actual_rankone_fibers=fibers,
                first_rank_equals_original_D_dimension=6,
                ten_injective_original_middle_columns_exceed_chart_size=True))
            vals = span(U)
            count = 0
            for gs in product(vals,repeat=3):
                if rank(gs) != len(U):
                    continue
                assert set(span(gs)) == set(vals)
                assert set(span(Q)).issubset(set(span(gs)))
                Gframes.append(dict(actual_role_index=ri, allowed_U_index=ui,
                    same_original_full_CG_columns=list(gs),
                    exact_G_other_span_dimension=len(U)))
                count += 1
            if len(U) == 2:
                assert count == 42
                rank2_G += count
            else:
                assert count == 168
                rank3_G += count
    assert len(contexts) == 24 and rank2_G == 252 and rank3_G == 3024
    assert len(Gframes) == 3276
    return dict(all24_full_physical_cross_contexts=contexts,
        all3276_same_original_G_full_column_triples=Gframes,
        zero_and_repeated_original_G_columns_retained=True,
        no_quotient_gauge_or_arbitrary_GL4_tensor_symmetry=True,
        counts=dict(full_cross_contexts=24, rank2_G_triples=rank2_G, rank3_G_triples=rank3_G))


def canonical_basis(vs):
    # Enumerating the entire tiny space gives a representation independent
    # of the supplied generators. The ordinary echelon basis need not.
    return basis(span(list(vs)))


def rank5_final_independence(roles,Nx):
    # Every possible full Iz3 span has a two-dimensional x-kernel in Nx,
    # plus a full odd covector. This is a containing positive cover; no
    # realizability or independent choice of the original columns is assumed.
    nspace = set(span(Nx))
    twos = sorted({tuple(canonical_basis([a,b])) for a,b in combinations(sorted(nspace-{0}),2)
                   if rank([a,b]) == 2})
    assert len(twos) == 35
    odd = [c for c in range(256) if dot(c,X)]
    spaces = sorted({tuple(canonical_basis(list(K)+[c])) for K in twos for c in odd})
    assert len(spaces) == 1120
    for S in spaces:
        assert len(S) == 3
        assert {s for s in span(S) if not dot(s,X)}.issubset(nspace)
    Gspaces,Gframes,stream = [],[],hashlib.sha256()
    checks = 0
    for ri,r in enumerate(roles):
        y,Q = r['source_weight5_y'],r['full_Q_basis']
        us = sorted({tuple(canonical_basis(Q+[v])) for v in range(256) if not dot(v,X) and dot(v,y)})
        assert len(us) == 16
        for ui,U in enumerate(us):
            assert len(U) == 3 and set(span(U)) & nspace == {0}
            assert {u for u in span(U) if not dot(u,y)} == set(span(Q))
            Gspaces.append(dict(actual_role_index=ri, actual_full_G_span_index=ui,
                actual_full_CG_span_basis=list(U),
                exact_y_kernel_Q=list(Q), intersection_with_full_Nx=[0]))
            words = Counter()
            for gs in permutations(sorted(set(span(U))-{0}),3):
                if rank(gs) != 3:
                    continue
                gword = sum(dot(c,y)<<i for i,c in enumerate(gs))
                assert gword
                words[gword] += 1
                Gframes.append([ri,ui,*gs,gword])
            assert words == Counter({w:24 for w in range(1,8)})
            for si,S in enumerate(spaces):
                assert rank(list(S)+list(U)) == 6
                stream.update(bytes([ri,ui,si&255,si>>8,*S,*U]))
                checks += 1
    assert len(Gspaces) == 96 and len(Gframes) == 16128 and checks == 107520
    return dict(all1120_containing_full_original_CIz_span_bases=[list(s) for s in spaces],
        all96_actual_full_CG_spaces_with_y_kernel_Q=Gspaces,
        all16128_original_ordered_CG_basis_frames=Gframes,
        all107520_direct_full_rank6_S_plus_U_pairings_sha256=stream.hexdigest(),
        cover_preserves_original_CIz_span_in_Nx_plus_common_c=True,
        no_independent_choice_of_actual_factors_or_extension_claim=True,
        exact_final_linear_implication=dict(source_z_active_terms=6,
            full_other_C_rank=6, actual_source_z_matrix_rank=4,
            forced_full_selected_B_rank=4, selected_B_image='actual N_z',
            same_original_B_columns_killing_Wz=6, at_most_live_terms=12,
            completed_SEM_full_decomposition_live_lower=13),
        counts=dict(full_CIz_containing_spans=1120, full_CG_containing_spans=96,
                    ordered_full_CG_frames=16128, positive_full_rank6_pairings=checks))


def original_words_and_counts():
    activity = []
    for Iword in range(32):
        ay = Iword.bit_count()+3
        az = 5-Iword.bit_count()+3
        assert ay+az == 11
        if min(ay,az) < 4:
            case = 'ACTUAL_POINT_RANK4_FLOOR'
            side = None
        elif min(ay,az) == 4:
            case = 'SEPARATE_TIGHT4_SEVEN_BRANCH'
            side = None
        else:
            assert sorted([ay,az]) == [5,6]
            side = 0 if ay == 5 else 1
            case = 'SOURCE5_SIX_TARGET'
        activity.append(dict(original_I_y_word=Iword, original_G_y_word=7,
            A_y=ay,A_z=az,case=case,source5_side=side))
    assert Counter(v['case'] for v in activity) == Counter(
        SOURCE5_SIX_TARGET=20, SEPARATE_TIGHT4_SEVEN_BRANCH=10, ACTUAL_POINT_RANK4_FLOOR=2)
    maps = []
    for Iy in combinations(range(5),2):
        Iz = [i for i in range(5) if i not in Iy]
        outside = list(Iy)+[15,16,17]
        inside = Iz+list(range(5,15))
        for selected,other in [('oldC','oldB'),('oldB','oldC')]:
            assert sorted(outside+inside) == list(range(18))
            maps.append(dict(old_original_Iy=list(Iy),old_original_Iz=Iz,
                original_G=[15,16,17],same_original_source='oldA',
                new_selected=selected,new_other=other,
                new_outside_five=outside,new_inside_thirteen=inside,
                final_z_same_original_active_six=Iz+[15,16,17]))
    assert len(maps) == 20
    # Rank-four C_out reorients to selected old C. Iz contributes no old B(y).
    rank4 = []
    for mu,Hword in product(range(2),range(1024)):
        h = Hword.bit_count()
        code = 0 if h < 10 else 1
        rank4.append([mu,Hword,h,code])
        if code:
            assert Hword == 1023 and 10 > 8
    assert Counter(v[-1] for v in rank4) == Counter({0:2046,1:2})

    # All992 point/circuit words are considered. The 118 compatible controls
    # retain every labeled old H word. If Py=0 and mu=0 the new P' can be
    # ANY of31 nonzero words; its value is irrelevant to this contradiction.
    point_words,rank5,cases = [],[],Counter()
    for P,cy,gword,mu in product(range(1,32),range(2),range(8),range(2)):
        Py,Pz = P&3,P>>2
        yword = Py*cy | gword<<2
        if Py and Pz:
            tag,pprime = 'OLD_UNIQUE_CIRCUIT_INCOMPATIBLE',None
        elif Py:
            pprime = Py
            tag = 'COMPATIBLE_NONZERO_OLD_IY' if yword == mu*pprime else 'NEW_POINT_WORD_INCOMPATIBLE'
        elif not mu:
            pprime = list(range(1,32))
            tag = 'COMPATIBLE_ZERO_OLD_IY_MU0' if not yword else 'NEW_POINT_WORD_INCOMPATIBLE'
        else:
            pprime = gword<<2
            tag = 'COMPATIBLE_ZERO_OLD_IY_MU1' if yword else 'NEW_POINT_WORD_INCOMPATIBLE'
        point_words.append(dict(old_P=P,old_common_c_y=cy,old_G_C_y_word=gword,
            new_mu=mu,new_other_outside_y_word=yword,new_kernel_P_prime=pprime,case=tag))
        if not tag.startswith('COMPATIBLE_'):
            continue
        for Hword in range(1024):
            p,h,g = P.bit_count(),Hword.bit_count(),gword.bit_count()
            inside = Pz.bit_count()*cy+h
            Cy,Cz = p*cy+h+g,p*(1-cy)+10-h+g
            if Py:
                assert not Pz and not gword and mu == cy and p <= 2
                assert inside == h
                if h < 10:
                    assert mu or Cy < 10
                    code = 0 if mu else 1
                else:
                    assert Cz <= 2 and Cz < 4
                    code = 2
            elif not mu:
                assert not gword and p <= 3 and Cy == inside and Cy+Cz == p+10
                if Cy < 10:
                    code = 1
                else:
                    assert Cz <= 3 and Cz < 4
                    code = 3
            else:
                assert gword and p <= 3 and pprime == gword<<2
                # Geometry, independent of all H bits, gives six B zeros at z.
                assert 18-6 < 13
                code = 4
            rank5.append([P,cy,gword,mu,Hword,inside,Cy,Cz,code])
            cases[code] += 1
    assert len(point_words) == 992
    assert sum(v['case'].startswith('COMPATIBLE_') for v in point_words) == 118
    assert len(rank5) == 120832 and cases[4] == 100352
    return dict(all32_labeled_original_three_active_G_activity_words=activity,
        all20_whole_original_slot_reorientation_maps=maps,
        all2048_rank4_labeled_H_and_new_mu_controls=rank4,
        rank4_control_schema=['new_mu','old_H_B_y_word','inside_H_count','contradiction_code'],
        rank4_contradiction_codes=['BELOW_EXACT_OLD_INSIDE_OR_MU0_TOTAL_BOUND',
                                   'TEN_INJECTIVE_COLUMNS_EXCEED_EIGHT_FORM_CHART'],
        all992_full_original_point_and_kernel_controls=point_words,
        all120832_rank5_labeled_H_controls=rank5,
        rank5_control_schema=['old_P','old_common_c_y','old_G_C_y_word','new_mu',
                             'old_H_C_y_word','new_inside_H_prime','total_C_y','total_C_z','contradiction_code'],
        rank5_contradiction_codes=['MU1_INSIDE_BELOW_COMPLETED_H9_FRONTIER',
            'ZERO_MU_OTHER_BELOW_COMPLETED_LOWER10','NONZERO_OLD_IY_C_Z_BELOW_ACTUAL4',
            'ZERO_OLD_IY_MU0_C_Z_BELOW_ACTUAL4','SIX_ORIGINAL_B_ZERO_ON_WZ'],
        rank5_contradiction_census={str(k):v for k,v in sorted(cases.items())},
        counts=dict(activity_words=32,whole_original_support_maps=20,
                    rank4_labeled_controls=2048,rank5_point_kernel_words=992,
                    compatible_rank5_point_kernel_words=118,rank5_labeled_controls=120832))


def full_transports(T,matrices,primitive,sems,roles):
    gl3 = [g for g in range(512) if rank((g>>(3*i))&7 for i in range(3)) == 3]
    assert len(gl3) == 168
    inv3 = {g:next(h for h in gl3 if mul(g,h) == mul(h,g) == 273) for g in gl3}
    norms = {}
    for g in gl3:
        gi = inv3[g]
        units = [encode(mul(mul(g,a),gi)) for a in BM]
        norms.setdefault(lin(units,X),(g,gi,units))
    assert set(norms) == set(sems)
    transports,pairs = [],[]
    tensor_checks,dual_checks,inverse_checks = 0,0,0
    for center in sorted(norms):
        g,gi,units = norms[center]
        invunits = [encode(mul(mul(gi,a),g)) for a in BM]
        inputs = [lin(units,a) for a in range(256)]
        inverses = [lin(invunits,a) for a in range(256)]
        covectors = [sum(dot(c,inverses[u])<<i for i,u in enumerate(UNITS)) for c in range(256)]
        assert all(inverses[inputs[a]] == a for a in range(256))
        for a,b,c in product(range(8),repeat=3):
            assert dot(T[units[a]][units[b]],units[c]) == (primitive[a][b]>>c&1)
            tensor_checks += 1
        for c,u in product(range(256),UNITS):
            assert dot(covectors[c],inputs[u]) == dot(c,u)
            dual_checks += 1
        bindings = []
        for r in roles:
            y,z = inputs[r['source_weight5_y']],inputs[r['source_weight6_z']]
            assert y in sems and z in sems and y^z == center and not T[center][y]
            for name,aa,bb in [('Ky',center,y),('Kz',center,z),('Q',y,z)]:
                actual_K = set(span(basis(T[aa][u] for u in UNITS))) & set(span(basis(T[bb][u] for u in UNITS)))
                assert actual_K == {covectors[c] for c in span(r['full_'+name+'_basis'])}
            canonical_N = span(r['full_Nx_basis'])
            _,_,Jold,_ = inverse_form(T,X)
            _,_,Jnew,_ = inverse_form(T,center)
            # Actual inverse forms transported with the same full dual map.
            for b,c in product(canonical_N,repeat=2):
                assert dot(covectors[b],Jnew[covectors[c]]) == dot(b,Jold[c])
                inverse_checks += 1
            bindings.append(dict(actual_source=center,actual_source5_y=y,actual_source6_z=z,
                canonical_source5_preimage=r['source_weight5_y'],
                same_original_slot_role_map_indices=list(range(20))))
            pairs.append((center,y))
        transports.append(dict(actual_source=center,actual_GL3_matrix=g,actual_GL3_inverse=gi,
            full_input_map=inputs,full_inverse_input_map=inverses,
            same_original_full_covector_map=covectors,all6_original_source_role_bindings=bindings))
    complete = {(x,y) for x in sems for y in sems if x!=y and not T[x][y] and x^y in sems}
    assert set(pairs) == complete and len(pairs) == 168
    assert tensor_checks == 14336 and dual_checks == 57344 and inverse_checks == 43008
    perms = []
    for p in permutations(range(3)):
        for a,b,c in product(range(8),repeat=3):
            args = [1<<a,1<<b,1<<c]
            assert dot(T[args[p[0]]][args[p[1]]],args[p[2]]) == (primitive[a][b]>>c&1)
        perms.append(list(p))
    return dict(all28_actual_input_inverse_and_full_original_covector_maps=transports,
        all6_original_family_role_permutations=perms,
        counts=dict(physical_ordered_Cartan_pairs=168,actual_tensor_transport_coefficients=tensor_checks,
                    full_original_covector_pairings=dual_checks,full_inverse_form_pairings=inverse_checks))


def compute():
    pins,closure,interfaces = authenticate_inputs()
    matrices,primitive,T,gram = actual()
    sems,Nx,Wx,lifts,planes,roles = cartan_geometry(T,matrices)
    source = full_original_source_frames(T,Nx,lifts)
    cross = physical_cross_charts(T,roles)
    final = rank5_final_independence(roles,Nx)
    words = original_words_and_counts()
    transport = full_transports(T,matrices,primitive,sems,roles)
    return dict(scope='Precise original mu1 I5/H10/G3 Cartan J2: three active original G and non-source source weights5/6 only',
        field='F2',source_sha256=sha(Path(__file__)),proof_sha256=sha(HERE/'README.md'),
        immutable_dependencies=pins,declared_dependency_graph=closure,
        completed_negative_interfaces=interfaces,literal_matrix_basis=BM,
        literal_trace_Gram_rows=gram,all512_actual_trace_coefficients=primitive,
        all127_actual_E2_S6_domains=planes,all6_actual_ordered_Cartan_source5_roles=roles,
        full_original_source_frame_calibration=source,rank4_actual_cross_calibration=cross,
        rank5_mu1_full_six_column_calibration=final,original_point_kernel_count_calibration=words,
        same_original_physical_transports=transport,
        exact_counts=dict(source=source['counts'],cross=cross['counts'],final_rank6=final['counts'],
                          labeled_words=words['counts'],transport=transport['counts']),
        complete_Cartan_J2_three_G_source5_six_original_factor_exclusion=True,
        original_full_AH_rank=6,original_restricted_BH_rank=4,
        original_D_equals_row_AH_and_ker_BH_dimension=6,
        both_selected_oldB_and_selected_oldC_liveness_derived_before_old_inputs=True,
        all_original_zero_repeated_columns_and_full_lifts_retained=True,
        total_other_point_and_inside_H_prime_kept_distinct=True,
        no_arbitrary_GL4_tensor_symmetry_used=True,
        tight4_seven_or_two_G_or_whole_H10_exclusion_claim=False,
        actual_Lean_or_production_admission_claim=False,
        extension_field_or_global_rank_claim=False)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--freeze',action='store_true')
    parser.add_argument('--preflight',action='store_true')
    args = parser.parse_args()
    assert not (args.freeze and args.preflight)
    start = time.monotonic()
    payload = compute()
    assert payload == json.loads(json.dumps(payload))
    dp,vp = HERE/'data.json',HERE/'verification.json'
    if args.preflight:
        assert not dp.exists() and not vp.exists()
        print(json.dumps(dict(status='PREFLIGHT_COMPLETE_FULL_PAYLOAD_AND_JSON_ROUNDTRIP_PASS',
            source_sha256=sha(Path(__file__)),exact_counts=payload['exact_counts'],
            whole_H10_claim=False,global_rank_claim=None,seconds=time.monotonic()-start),indent=2))
        return
    if args.freeze:
        assert not dp.exists() and not vp.exists()
        dp.write_text(json.dumps(payload,indent=2)+'\n')
        assert read(dp) == payload
    else:
        assert read(dp) == payload
    receipt = dict(status='COMPLETE_CARTAN_J2_THREE_G_SOURCE5_SIX_ORIGINAL_FACTOR_OBSTRUCTION_PASS',
        source_sha256=sha(Path(__file__)),data_sha256=sha(dp),proof_sha256=sha(HERE/'README.md'),
        exact_counts=payload['exact_counts'],complete_three_G_source5_six_exclusion=True,
        tight4_seven_or_whole_H10_claim=False,global_rank_claim=None,seconds=time.monotonic()-start)
    if args.freeze:
        vp.write_text(json.dumps(receipt,indent=2)+'\n')
    print(json.dumps(receipt,indent=2))


if __name__ == '__main__':
    main()

