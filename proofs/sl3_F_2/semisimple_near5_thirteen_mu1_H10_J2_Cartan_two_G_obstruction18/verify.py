"""Actual original-frame calibration for Cartan J2 with two active G slots.

The full README proof precedes this source. Only literal arithmetic is
implemented here. Completed negative inputs are authenticated as exact
source/data/primary/separate/root receipts and are never executed.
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
PINS = {'proofs/sl3_F_2/semisimple_minimal12_exclusion18/data.json': '025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/verify.py': '77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/README.md': '2e285635ccc5e4de2d310fd78a18fa11b9f19dccbcc2e724199b2db5bec18e3b', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/verification.json': '4f2cf0ff392280a1bdff6f36bcaeec5341a0d494fed612b497ad1a38d93d8ef9', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/independent_audit.py': 'd161ebc630fd2f755f462196b2e235646d814f28aebf43bcdca97826493ceeba', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/independent_audit.json': '096b7cb85523ab6b2582f96e466febb826c1ae46fa8162a13940d3fce21606f4', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/INDEPENDENT_REVIEW.md': 'ca35eefcf90adcdcf9e57afae3882f70f4b672d1ea827756ae5af238f1d050f9', 'results/sl3_F_2/semisimple_minimal12_exclusion18/parent_audit.json': '977794f066cd3dec6f16e397b799e95a227312ebfc9548696e66160e1c8743fe', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/data.json': 'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/verify.py': 'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/README.md': '29edc1acae06ae1cbe4dc4fc66bc31b4238c3f1dc38dad595ac2db8f5cefc238', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/verification.json': 'a93a1a033d399a12f0b6f12f69c2ecd141c8169f90789518aca87078d58a1361', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/independent_audit.py': '6cf67ee2e2c6cf72d9e55497fad58f7788888ab36c9523aa8aa66a44d46fdbf8', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/independent_audit.json': '3d3635b551414f9ac3803e305034f18ea84a206dec24c503ed8347b54bdced3d', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/INDEPENDENT_REVIEW.md': '7a2c5de82136be2c8c626fdca0a1b404c07b7a1b5f05bac5e5d0b5f67b0c4213', 'results/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/parent_audit.json': '47c3d872c2dfaa6213e220a9e55fbddd14c7fd0dd3825bf5b0a9d8df6e4b6393', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/data.json': 'e74411038a17c97e7832798fdc27764cd987375956313393de9da4909f3d3d51', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/verify.py': 'eb3c73124782d2c005bcb812691b6bd956cef43d6933ca32378aa5dba9dabad9', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/README.md': 'e8e9ec09615c2f5896198aeb69cf99d1e294b13f37ac88e56c281fef0119e2bc', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/verification.json': '5e428c3a883114c62ff42d69b2f42c25c5ae6cd5fbac742646c8d231600bee88', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/independent_audit.py': '4a3b19b753c59c515ce1acc103ae4564fdacecce7618501eddf853e916f2b011', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/independent_audit.json': 'c7cb09c123c3a0307b84f6147fb06eed0daab02e1f30bfceba3001d589688a25', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/INDEPENDENT_REVIEW.md': 'cae07de0e9d330d3434651f1b3b1d2eda2ff24ed0fcc5cbb584edc129a75b0be', 'results/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/parent_audit.json': '0a8d9b22b9663dda6ed5b09c8fd970526ad7a94bc8fe64e0c28773cb4b48dee7', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/data.json': 'c6e0b36963b2690f3770d1800c8e6ae46469f85fe28c6aab8a8bea9e8d4905bb', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/verify.py': '26ef0eef2ced5f0ccdae91235c0c3198e7caa7d42c1093f4f89a90a5d3d2ea75', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/README.md': '60978df834747b40bd123385cbc54e0de2cba2283197eac1bf261017fe567e37', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/verification.json': '0ee1a2803bd5bbba1a2f402b25eebddabb1dd97e57a21792328f1f5f8a97bcc1', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/independent_audit.py': 'b740198a3d29f8bacd0e9688cfe6795b8ac4a90a751f8eefd0c19258f17b5ce3', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/independent_audit.json': '4a035a687a9fc57cce7839c8ff78c09db4877d552509b76ffddc74df27e05ce8', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/INDEPENDENT_REVIEW.md': 'b4bb96a17390ffc738e23bd28a04c79b52e8e51b86468dd96a21a4e946857611', 'results/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/parent_audit.json': '5bcfb49ac990bbe7a35e05bb945ad25e2e064a0b6f50766f24a70d0d12d98b49', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/data.json': '1e8a2bde5ee8d4ab9687174d33587fd4b0905b6567e22dbed4079262c892256e', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/verify.py': '5333cef795f77bea23ae3955adebf66b7f24ba7c83b673b30772049eb7d3d24f', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/README.md': '3ed0151911642c53e0b3d70d14e02cb995f56781af7ab9f3d75615c4794130ee', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/verification.json': '744464cc8a6e1681e1c18405b83e062c7905b205268a5441023eae75279d3f6d', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/independent_audit.py': '01c8ec8eff2944117296f9fdae019deae7a768adb8b886acd985d1f1a9df50e9', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/independent_audit.json': '49e23dc423aa1086e968bac83eb41c061dcc886d9a4f423bc76ee8f069c4e173', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/INDEPENDENT_REVIEW.md': 'ffe7eaadb9695f05037e7414a8a8e05add1b9313a538e799ee24cce596c6ced5', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/parent_audit.json': 'ef1abe510fe9e45ad13eb0bd6efc05fb91d72e99fc521fea865382f3e364ebc4'}

PINS['proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md'] = '7ff471c1edd026a27a3e82d62b5c4d6c15dcfac9b02d6deb707ba447dcaf2e4b'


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


def compute():
    pins, closure, interfaces = authenticate_inputs()
    matrices, primitive, T, gram = actual()
    sems = [a for a in range(1, 256) if mul(matrices[a], matrices[a]) == matrices[a]]
    assert len(sems) == 28
    Nx, Wx, Ji, omega = inverse_form(T, X)
    assert set(span(Nx)) == set(span(NB)) and set(span(Wx)) == set(span(WB))
    mx = sum(T[X][u] << (8*i) for i, u in enumerate(UNITS))

    # All physical planes through the source, then both Cartan point roles.
    seen, planes, roles, census = set(), [], [], Counter()
    for v in range(1, 256):
        if v == X:
            continue
        E = tuple(sorted([X, v, X ^ v]))
        if E in seen:
            continue
        seen.add(E)
        v = min(set(E)-{X})
        z = X ^ v
        j = rank(T[v][w] for w in WB)
        census[j] += 1
        row = dict(actual_E2_nonzero_points=list(E),
                   actual_original_S6_basis=basis(ann([X, v])),
                   actual_small_full_outputs=[T[v][w] for w in WB],
                   actual_small_image_rank=j)
        if v in sems and z in sems and not T[X][v]:
            assert j == 2
            row['Cartan_two_active_G_target'] = True
            for y in [v, z]:
                zz = X ^ y
                Ny, Nz = [basis(T[a][u] for u in UNITS) for a in [y, zz]]
                Ky = basis(set(span(Nx)) & set(span(Ny)))
                Kz = basis(set(span(Nx)) & set(span(Nz)))
                Q = basis(set(span(Ny)) & set(span(Nz)))
                assert [len(Ky), len(Kz), len(Q)] == [2, 2, 2]
                assert set(span(Ky+Kz)) == set(span(Nx))
                assert set(span(Ky+Q)) == set(span(Ny))
                assert set(span(Kz+Q)) == set(span(Nz))
                assert rank(Ky+Kz+Q) == 6
                assert set(span(Q)) == set(span(basis(T[y][w] for w in WB)))
                form = [[dot(b, Ji[c]) for c in span(Ky)] for b in span(Ky)]
                assert rank([sum(dot(b, Ji[c]) << k for k, c in enumerate(Ky)) for b in Ky]) == 2
                orth = [[dot(b, Ji[c]) for c in span(Ky)] for b in span(Kz)]
                assert all(not q for rr in orth for q in rr)
                assert all(dot(c, X) == dot(c, y) == dot(c, zz) == 0 for c in span(Q))
                roles.append(dict(original_source=X, actual_tight_y=y,
                                  actual_new_source_z=zz, full_Ny_basis=Ny, full_Nz_basis=Nz,
                                  full_Ky_basis=Ky, full_Kz_basis=Kz, full_Q_basis=Q,
                                  full_Ky_inverse_form_table=form, full_Kz_Ky_orthogonality=orth,
                                  actual_y_positive_rank4_minor=positive_minor([T[y][u] for u in UNITS],4),
                                  actual_z_positive_rank4_minor=positive_minor([T[zz][u] for u in UNITS],4)))
        planes.append(row)
    roles.sort(key=lambda r:r['actual_tight_y'])
    assert len(planes) == 127 and census == Counter({2:13, 3:36, 4:78})
    assert len(roles) == 6 and [r['actual_tight_y'] for r in roles] == [128,129,132,192,193,196]

    # Same labeled slots Iy=(0,1), Iz=(2,3,4); all 10 physical slot choices
    # are transported explicitly below. Every rank-two three-column circuit,
    # every ordered Ky basis, and every common full C lift is retained.
    odd = [c for c in range(256) if dot(c,X)]
    assert len(odd) == 128
    frames, roots, frame_checks, readout_checks, lift_checks = [], [], 0, 0, 0
    lift_stream = hashlib.sha256()
    for ri, r in enumerate(roles):
        y,z = r['actual_tight_y'],r['actual_new_source_z']
        Ky,Kz,Q,Ny,Nz = [r[k] for k in ['full_Ky_basis','full_Kz_basis','full_Q_basis','full_Ny_basis','full_Nz_basis']]
        ky_bases = [[a,b] for a,b in permutations(span(Ky)[1:],2) if rank([a,b]) == 2]
        kz_bases = [[a,b] for a,b in permutations(span(Kz)[1:],2) if rank([a,b]) == 2]
        q_bases = [[a,b] for a,b in permutations(span(Q)[1:],2) if rank([a,b]) == 2]
        assert len(ky_bases) == len(kz_bases) == len(q_bases) == 6
        for kyi, By in enumerate(ky_bases):
            Cy = [next(c for c in span(Ky) if [dot(b,Ji[c]) for b in By] == [int(j==i) for j in range(2)])
                  for i in range(2)]
            assert rank(Cy) == 2
            residual = [T[y][u] ^ lin(Cy, sum(dot(b,u)<<i for i,b in enumerate(By))) for u in UNITS]
            assert rank(residual) == 2 and set(span(basis(residual))) == set(span(Q))
            for Cg in q_bases:
                duals = [next(t for t in range(256) if [dot(c,t) for c in Cg] == [int(k==i) for k in range(2)])
                         for i in range(2)]
                Bg = [sum(dot(row,t)<<j for j,row in enumerate(residual)) for t in duals]
                assert set(span(Bg)) == set(span(Q))
                assert all(lin(Cg,sum(dot(b,u)<<i for i,b in enumerate(Bg))) == residual[j]
                           for j,u in enumerate(UNITS))
                assert rank(By+Bg) == rank(Cy+Cg) == 4
                roots.append(dict(actual_role_index=ri, ordered_Ky_B_basis_index=kyi,
                                  same_original_BIy=By, same_original_CIy=Cy,
                                  same_original_BGon=Bg, same_original_CGon=Cg,
                                  exact_full_tight_y_residual_rows=residual))
            for P3 in range(1,8):
                pivot3 = (P3 & -P3).bit_length()-1
                remaining3 = [j for j in range(3) if j != pivot3]
                P = P3 << 2
                for Kzb in kz_bases:
                    Bz = [0]*3
                    for j,k in enumerate(remaining3):
                        Bz[k] = Kzb[j]
                    Bz[pivot3] = lin(Bz,P3 ^ (1<<pivot3))
                    B = By+Bz
                    assert rank(B) == 4 and [w for w in range(1,32) if not lin(B,w)] == [P]
                    assert rank([B[i] for i in range(5) if P>>i&1]) == P.bit_count()-1
                    assert rank([B[i] for i in range(5) if P>>i&1]+Ny) == 4+P.bit_count()-1
                    pivot = pivot3+2
                    other = [i for i in range(5) if i != pivot]
                    ds = [next(d for d in range(256) if [dot(B[k],d) for k in other] == [int(k==i) for k in other])
                          for i in other]
                    firstC = None
                    for c0 in odd:
                        C = [0]*5
                        C[pivot] = c0
                        for i,d in zip(other,ds):
                            C[i] = T[X][d] ^ (c0 if P>>i&1 else 0)
                        assert C[:2] == Cy
                        assert sum(dot(c,X)<<i for i,c in enumerate(C)) == P
                        total = 0
                        for b,c in zip(B,C):
                            total ^= outer8(b,c)
                        assert total == mx and rank(C) == 5
                        assert rank(C[2:]) == 3 and rank(C+Q) == 7
                        assert rank(Bz+Q) == 4 and set(span(Bz+Q)) == set(span(Nz))
                        assert all(dot(C[i],z) == 0 for i in range(2))
                        assert [dot(C[i],z) for i in range(2,5)] == [((P3>>j)&1)*dot(c0,z) for j in range(3)]
                        assert [dot(C[i],y) for i in range(2,5)] == [((P3>>j)&1)*(1^dot(c0,z)) for j in range(3)]
                        lift_stream.update(bytes(C))
                        lift_checks += 1
                        if firstC is None:
                            firstC = C
                    for i in range(2):
                        d = next(d for d in range(256) if [dot(b,d) for b in B] == [int(k==i) for k in range(5)])
                        assert T[X][d] == Cy[i]
                        assert [dot(b,Ji[Cy[i]]) for b in B] == [int(k==i) for k in range(5)]
                        readout_checks += 1
                    assert firstC is not None
                    frames.append(dict(actual_role_index=ri, ordered_Ky_B_basis_index=kyi,
                                       full_original_BI_columns=B, original_unique_P_word=P,
                                       original_P_weight=P.bit_count(), full_source_dual_inputs=ds,
                                       original_independent_slots=other, common_C_pivot_slot=pivot,
                                       exact_full_CI_at_first_odd_parameter=firstC,
                                       first_odd_parameter=odd[0],
                                       exact_affine_CI_lift_coefficients=[(P>>i)&1 for i in range(5)],
                                       all128_common_lift_parameters_shared=True,
                                       P_active_B_rank=P.bit_count()-1,
                                       Ny_plus_P_active_B_rank=4+P.bit_count()-1))
                    frame_checks += 1
    assert len(frames) == frame_checks == 1512 and len(roots) == 216
    assert lift_checks == 193536 and readout_checks == 3024

    activities, activity_counts = [],Counter()
    for Iword in range(32):
        for Gword in range(8):
            if Gword.bit_count() != 2:
                continue
            av = Iword.bit_count()+2
            az = 5-Iword.bit_count()+2
            assert av+az == 9
            if av < 4 or az < 4:
                case='ACTUAL_POINT_RANK4_FLOOR'
                side=None
            else:
                assert sorted([av,az]) == [4,5]
                side = 0 if av == 4 else 1
                case='EXACT_TIGHT_FOUR_ROLE_RETAINED'
            activity_counts[case] += 1
            activities.append(dict(original_I_v_word=Iword,original_G_v_word=Gword,
                                   A_v=av,A_v_plus_x=az,case=case,tight_point_side=side))
    assert len(activities) == 96 and activity_counts == Counter({'EXACT_TIGHT_FOUR_ROLE_RETAINED':60,'ACTUAL_POINT_RANK4_FLOOR':36})
    maps=[]
    for Iy in combinations(range(5),2):
        Iz=[i for i in range(5) if i not in Iy]
        for Gon in combinations(range(15,18),2):
            g0=next(i for i in range(15,18) if i not in Gon)
            outside=Iz+list(Gon)
            live=list(Iy)+list(range(5,15))+[g0]
            assert len(outside)==5 and len(live)==13 and sorted(outside+live)==list(range(18))
            maps.append(dict(old_original_Iy=list(Iy),old_original_Iz=Iz,
                             old_original_Gon=list(Gon),old_original_g0=g0,
                             new_same_original_outside_I_prime=outside,
                             new_same_original_selected_live_J_prime=live,
                             source_selected_other_roles=['oldA','oldB','oldC'],
                             new_kernel_P_support_positions=[0,1,2],
                             all_original_Iy_other_values_at_z_zero=True))
    assert len(maps)==30

    # Labeled H words: no aggregate h census replaces this complete stream.
    counts, cases = [],Counter()
    for P3,Hword,d,mu in product(range(1,8),range(1024),range(2),range(2)):
        p,h = P3.bit_count(),Hword.bit_count()
        inside=10-h+d
        Cz=p*mu+inside
        Cy=p*(1-mu)+h+d
        if inside < 10:
            code=0 if mu else 1
            if not mu:
                assert Cz < 10
        elif mu:
            assert h<=d and Cy<=2 and Cy<4
            code=2
        else:
            assert h<=d and Cy<=p+2 and 4+(p-1)==p+3>Cy
            code=3
        cases[code]+=1
        counts.append([P3,Hword,d,mu,inside,Cz,Cy,code])
    assert len(counts)==28672 and cases==Counter({0:14252,1:14252,2:84,3:84})

    gl3=[g for g in range(512) if rank((g>>(3*i))&7 for i in range(3))==3]
    assert len(gl3)==168
    inverse3={g:next(h for h in gl3 if mul(g,h)==mul(h,g)==273) for g in gl3}
    norms={}
    for g in gl3:
        gi=inverse3[g]
        units=[encode(mul(mul(g,a),gi)) for a in BM]
        norms.setdefault(lin(units,X),(g,gi,units))
    assert set(norms)==set(sems)
    transports,pairs,tensor_checks,dual_checks=[],[],0,0
    for center in sorted(norms):
        g,gi,units=norms[center]
        invunits=[encode(mul(mul(gi,a),g)) for a in BM]
        inputs=[lin(units,a) for a in range(256)]
        inverses=[lin(invunits,a) for a in range(256)]
        covectors=[sum(dot(c,inverses[u])<<i for i,u in enumerate(UNITS)) for c in range(256)]
        assert all(inverses[inputs[a]]==a for a in range(256))
        for a,b,c in product(range(8),repeat=3):
            assert dot(T[units[a]][units[b]],units[c])==(primitive[a][b]>>c&1)
            tensor_checks+=1
        for c,u in product(range(256),UNITS):
            assert dot(covectors[c],inputs[u])==dot(c,u)
            dual_checks+=1
        bindings=[]
        for r in roles:
            y,z=inputs[r['actual_tight_y']],inputs[r['actual_new_source_z']]
            assert y in sems and z in sems and y^z==center and not T[center][y]
            for name,aa,bb in [('Ky',center,y),('Kz',center,z),('Q',y,z)]:
                K=basis(set(span(basis(T[aa][u] for u in UNITS))) & set(span(basis(T[bb][u] for u in UNITS))))
                assert set(span(K))=={covectors[c] for c in span(r['full_'+name+'_basis'])}
            bindings.append(dict(actual_source=center,actual_tight_y=y,actual_new_source_z=z,
                                 canonical_tight_y_preimage=r['actual_tight_y'],
                                 same_original_slot_role_map_indices=list(range(30))))
            pairs.append((center,y))
        transports.append(dict(actual_source=center,physical_conjugating_matrix=g,physical_inverse_matrix=gi,
                               full_input_map=inputs,full_inverse_input_map=inverses,
                               full_original_covector_map=covectors,all6_actual_tight_new_source_role_bindings=bindings))
    complete={(x,y) for x in sems for y in sems if x!=y and not T[x][y] and (x^y) in sems}
    assert set(pairs)==complete and len(pairs)==168
    assert tensor_checks==14336 and dual_checks==57344
    perms=[]
    for perm in permutations(range(3)):
        for a,b,c in product(range(8),repeat=3):
            args=[1<<a,1<<b,1<<c]
            assert dot(T[args[perm[0]]][args[perm[1]]],args[perm[2]])==(primitive[a][b]>>c&1)
        perms.append(list(perm))
    return dict(
        scope='Precise original mu1 I5/H10/G3 Cartan J2 with exactly two first-active original G slots only',
        field='F2',source_sha256=sha(Path(__file__)),proof_sha256=sha(HERE/'README.md'),
        immutable_dependencies=pins,declared_dependency_graph=closure,completed_negative_interfaces=interfaces,
        literal_matrix_basis=BM,literal_trace_Gram_rows=gram,all512_actual_trace_coefficients=primitive,
        all127_actual_E2_S6_domains=planes,all6_actual_Cartan_tight_y_new_source_z_roles=roles,
        all128_common_original_full_CI_parameters=odd,
        all1512_exact_original_BI_and_affine_full_CI_frames=frames,
        full_CI_affine_formula='C(c)=C(first_parameter)+P*(c+first_parameter) in every same original slot',
        all193536_full_lift_families_checked_actual_coefficient_stream_sha256=lift_stream.hexdigest(),
        all216_exact_tight_y_two_original_G_factor_frames=roots,
        all96_original_I_G_point_activity_words=activities,activity_outcome_census=dict(activity_counts),
        all30_same_original_reoriented_outside_live_support_maps=maps,
        all28672_labeled_H_g0_mu_P_count_controls=counts,
        count_control_schema=['P_on_Iz_three_slots','old_H_y_word','old_g0_y_bit','new_mu',
                              'inside_H_prime','total_C_z','total_C_y','contradiction_code'],
        count_contradiction_codes={str(k):v for k,v in enumerate([
            'MU1_INSIDE_BELOW_COMPLETED_H9_FRONTIER',
            'ZERO_MU_OTHER_POINT_BELOW_COMPLETED_LOWER10',
            'MU1_C_Y_BELOW_ACTUAL_RANK4',
            'ZERO_MU_C_Y_BELOW_SAME_ORIGINAL_B_IMAGE_SPAN'])},
        count_contradiction_census={str(k):v for k,v in sorted(cases.items())},
        all28_actual_input_inverse_covector_transports=transports,all6_original_family_role_permutations=perms,
        exact_counts=dict(all_E2_planes=127,Cartan_planes=3,ordered_tight_point_roles=6,
                          physical_ordered_Cartan_pairs=168,exact_BI_affine_CI_frames=1512,
                          full_common_CI_lifts_checked=193536,essential_full_column_readouts=3024,
                          exact_two_original_G_tight_frames=216,labeled_point_activity_words=96,
                          same_original_outside_live_support_maps=30,labeled_H_g0_mu_P_controls=28672,
                          mu1_rank4_deficits=84,zero_mu_full_B_image_deficits=84,
                          actual_tensor_transport_coefficients=tensor_checks,
                          full_original_covector_transport_pairings=dual_checks),
        complete_Cartan_J2_two_active_G_original_factor_exclusion=True,
        selected_thirteen_liveness_derived_at_new_source=True,
        total_other_point_and_inside_H_prime_kept_distinct=True,
        all_original_zero_repeated_columns_and_full_lifts_retained=True,
        arbitrary_GL4_frame_change_claimed_actual_tensor_symmetry=False,
        three_active_G_Cartan_or_whole_H10_exclusion_claim=False,
        new_actual_Lean_proof_or_production_admission_claim=False,
        extension_field_or_global_rank_claim=False)


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--freeze',action='store_true')
    args=parser.parse_args()
    start=time.monotonic()
    payload=compute()
    assert payload==json.loads(json.dumps(payload))
    dp,vp=HERE/'data.json',HERE/'verification.json'
    if args.freeze:
        assert not dp.exists() and not vp.exists()
        dp.write_text(json.dumps(payload,indent=2)+'\n')
        assert read(dp)==payload
    else:
        assert read(dp)==payload
    receipt=dict(status='COMPLETE_CARTAN_J2_TWO_ACTIVE_G_ORIGINAL_FACTOR_OBSTRUCTION_PASS',
                 source_sha256=sha(Path(__file__)),data_sha256=sha(dp),proof_sha256=sha(HERE/'README.md'),
                 exact_counts=payload['exact_counts'],complete_two_active_G_exclusion=True,
                 whole_H10_claim=False,global_rank_claim=None,seconds=time.monotonic()-start)
    if args.freeze:
        vp.write_text(json.dumps(receipt,indent=2)+'\n')
    print(json.dumps(receipt,indent=2))


if __name__=='__main__':
    main()
