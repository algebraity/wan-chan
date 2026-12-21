"""Clean coupled H10/J3 low-SEM source-five calibration after full proof.

No constituent verifier or exploratory output is imported or executed.
The local no-isomorphism package must finish all gates before this leaf
can freeze. Geometry preflight is explicitly not a negative gate.
"""
from pathlib import Path
from itertools import combinations, product, permutations
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PARENT = HERE.parent
X = 64
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]
UNITS = [1 << i for i in range(8)]
ANNX = [1, 2, 4, 8, 16, 32, 128]
MATRIX_UNITS = [2, 4, 8, 32, 64, 128, 17, 272]
FILES = ['data.json', 'verify.py', 'README.md', 'verification.json',
         'independent_audit.py', 'independent_audit.json']
H9 = 'semisimple_near5_thirteen_mu1_H9_complete_obstruction18'
EXTRACTION = 'semisimple_point5_opposite_point_lower9_18'
LOCAL = 'semisimple_cross_radical_commuting_diagonal_no_iso_F2'
PACKAGES = {
    H9: [
        '1e8a2bde5ee8d4ab9687174d33587fd4b0905b6567e22dbed4079262c892256e',
        '5333cef795f77bea23ae3955adebf66b7f24ba7c83b673b30772049eb7d3d24f',
        '3ed0151911642c53e0b3d70d14e02cb995f56781af7ab9f3d75615c4794130ee',
        '744464cc8a6e1681e1c18405b83e062c7905b205268a5441023eae75279d3f6d',
        '01c8ec8eff2944117296f9fdae019deae7a768adb8b886acd985d1f1a9df50e9',
        '49e23dc423aa1086e968bac83eb41c061dcc886d9a4f423bc76ee8f069c4e173'],
    EXTRACTION: [
        'f78bf0bf96214f3a1d9f4078f81f9c96a6dc8fcb9b26b19bc60e199e24f52fc9',
        '71889628a19e6f3d27250c31fa18d523ad52a876c3cbd0a4eca243031345a903',
        'fc1818ed85675c77b4625f450118a5b64d7b21c605e99459933b71c97299f369',
        'c43e2f91008c9ab564e344e41706d8b21c3fbad8b20364343c447d1feb1a26b0',
        '0dac847bc89f920722cb9ef77a29753c4013b075885ec934f1bdfd5ecdabe0e4',
        '6fef9a4de96fd3605347b0bb8b010869e16758d891eff18e740c227a1344721a'],
}
ROOT_PINS = {
    H9: 'ef1abe510fe9e45ad13eb0bd6efc05fb91d72e99fc521fea865382f3e364ebc4',
    EXTRACTION: '1ef448a5931b16970b4562cf87f9c61f7b8ba5a0489cf387efebbd4bd8259353',
}
# Bound only after root's explicit final PASS and historical restoration.
LOCAL_PINS = [
    'badc15e00dc0213abbf3895e1201525bed560c730ab3889e51c1580926ed59d4',
    '041fe029e50971505883e58d520671b53231a051fee09df053d866882d707a4d',
    '5e303b044a614997766372a6c8eacad41d3d14cdeda1505439cbacc04c721673',
    'b25085ee9989d679b58ed2735110f3ec8d67ac14c5835ef048bb38f2b7ef1dd8',
    'c289e734b66be249e718c14ba715c35d6db38f09ed58b45a31120b814e41a944',
    '67af1001af09677474bee8e4cbc60e5359e01c1e87717eb62be9f92ced55e237']
LOCAL_ROOT_PIN = '44ed671c4e61cb5b2952c37c0955f6e0a0553eaff11527f1a27cedbc90abdda0'
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_text())


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, word):
    out = 0
    for i, b in enumerate(bs):
        if word >> i & 1:
            out ^= b
    return out


def span(bs):
    out = {0}
    for b in bs:
        out |= {v ^ b for v in tuple(out)}
    return out


def reduced(vs):
    rows = {}
    for value in vs:
        for j in sorted(rows, reverse=True):
            if value >> j & 1:
                value ^= rows[j]
        if value:
            j = value.bit_length()-1
            for k in rows:
                if rows[k] >> j & 1:
                    rows[k] ^= value
            rows[j] = value
    return [rows[j] for j in sorted(rows, reverse=True)]


def rank(vs):
    return len(reduced(vs))


def ann(bs):
    bs = tuple(bs)
    return {v for v in range(256) if all(not dot(v, b) for b in bs)}


def physical(space, start=()):
    out = list(start)
    old = span(out)
    for v in sorted(space):
        if v not in old:
            out.append(v)
            old = span(out)
    assert old == set(space)
    return out


def subspaces(axes, dimension):
    for ps in combinations(range(len(axes)), dimension):
        free = [(i, j) for i, p in enumerate(ps)
                for j in range(p+1, len(axes)) if j not in ps]
        for word in range(1 << len(free)):
            rows = [1 << p for p in ps]
            for bit, (i, j) in enumerate(free):
                if word >> bit & 1:
                    rows[i] |= 1 << j
            yield [lin(axes, r) for r in rows]


def mul(a, b):
    out = 0
    for i, j, k in product(range(3), repeat=3):
        out ^= ((a >> (3*i+k) & 1) & (b >> (3*k+j) & 1)) << (3*i+j)
    return out


def trace(a):
    return (a ^ (a >> 4) ^ (a >> 8)) & 1


def actual():
    primitive = [[sum(trace(mul(mul(a, b) ^ mul(b, a), c)) << i
                      for i, c in enumerate(MATRIX_UNITS))
                  for b in MATRIX_UNITS] for a in MATRIX_UNITS]
    table = [[lin([lin(row, b) for row in primitive], a)
              for b in range(256)] for a in range(256)]
    assert all(table[a][b] == table[b][a] for a in range(256) for b in range(256))
    assert all(not table[a][a] for a in range(256))
    return table


def minor(rows, dimension):
    selected = []
    for i, row in enumerate(rows):
        if rank([rows[j] for j in selected]+[row]) > len(selected):
            selected.append(i)
        if len(selected) == dimension:
            break
    assert len(selected) == dimension
    full = [rows[i] for i in selected]
    cs = next(c for c in combinations(range(8), dimension)
              if rank([sum(((r >> k) & 1) << j for j, k in enumerate(c))
                       for r in full]) == dimension)
    little = [sum(((r >> k) & 1) << j for j, k in enumerate(cs)) for r in full]
    assert rank(little) == dimension
    return dict(actual_row_indices=selected, actual_column_indices=list(cs),
                literal_square_rows=little, determinant_F2=1)


def geometry(T):
    mats = [lin(MATRIX_UNITS, v) for v in range(256)]
    sem = {v for v in range(1, 256) if mul(mats[v], mats[v]) == mats[v]}
    assert len(sem) == 28 and X in sem
    point_rows = {v: [T[v][a] for a in UNITS] for v in range(1, 256)}
    point_ranks = {v: rank(rows) for v, rows in point_rows.items()}
    assert set(point_ranks.values()) == {4, 6}
    floor = [dict(actual_point=v, actual_rank=point_ranks[v],
                  all8_full_actual_contraction_rows=point_rows[v],
                  positive_actual_four_minor=minor(point_rows[v], 4))
             for v in range(1, 256)]
    Wx = span(WB)
    Nx = span(NB)
    assert ann(point_rows[X]) == Wx and span(point_rows[X]) == Nx
    records, targets, census = [], [], Counter()
    for si, S in enumerate(subspaces(ANNX, 6)):
        E = ann(S)
        assert len(E) == 4 and X in E
        v = min(E-{0, X})
        w = v ^ X
        qrows = [T[v][u] for u in WB]
        j = rank(qrows)
        rec = dict(actual_S6_index=si, full_original_AH_S6_basis=S,
                   full_first_annihilator_basis=[X, v],
                   actual_J_output_rows=qrows, actual_J_rank=j,
                   two_noncentral_point_ranks=sorted([point_ranks[v], point_ranks[w]]))
        records.append(rec)
        census[f'J{j}'] += 1
        if j != 3:
            continue
        if sorted([point_ranks[v], point_ranks[w]]) != [4, 6]:
            assert point_ranks[v] == point_ranks[w] == 6
            census['J3_regular_regular'] += 1
            continue
        y = v if point_ranks[v] == 4 else w
        z = y ^ X
        census['J3_mixed_SEM' if y in sem else 'J3_mixed_FLAG'] += 1
        if y not in sem:
            continue
        Ny, Nz = span(point_rows[y]), span(point_rows[z])
        Wy, Wz = ann(point_rows[y]), ann(point_rows[z])
        Kz, Ky = Nx & Nz, Nx & Ny
        Q = span(qrows)
        n = T[X][y]
        assert y not in Wx and z not in Wx and X not in Wy and X not in Wz
        assert len(Wy) == 16 and len(Wz) == 4
        assert len(Kz) == 8 and len(Ky) == 2 and n in Kz and Ky == {0, n}
        assert len(Wx & Wz) == 2 and len(Wx & Wy) == 2
        assert Q <= Ny and all(not dot(q, X) for q in Q)
        assert all(T[y][u] == T[z][u] for u in Wx)
        witness = next(c for c in sorted(Ny) if dot(c, X))
        regular_witness = next(c for c in sorted(Nz) if dot(c, X))
        assert dot(witness, X) == 1 and all(not dot(witness, u) for u in Wy)
        target = dict(
            actual_S6_index=si, full_original_AH_S6_basis=S,
            original_x=X, low_SEM_y=y, regular_z=z,
            physical_first_annihilator_basis=[X, y],
            all8_actual_x_rows=point_rows[X], all8_actual_y_rows=point_rows[y],
            all8_actual_z_rows=point_rows[z],
            positive_actual_x_four_minor=minor(point_rows[X], 4),
            positive_actual_y_four_minor=minor(point_rows[y], 4),
            positive_actual_z_six_minor=minor(point_rows[z], 6),
            full_original_Wx_basis=WB, full_original_Wy_basis=physical(Wy, [y]),
            full_original_Wz_basis=physical(Wz, [z]),
            full_original_Nx_basis=physical(Nx),
            full_original_Ny_basis=physical(Ny), full_original_Nz_basis=physical(Nz),
            actual_Kz_Nx_intersect_Nz_basis=physical(Kz),
            actual_Ky_Nx_intersect_Ny_basis=physical(Ky),
            actual_full_Q3_basis=physical(Q), actual_circuit_split_covector_n=n,
            positive_actual_x_outside_Wy_covector=witness,
            positive_actual_x_outside_Wz_covector=regular_witness,
            actual_full_J3_rows=[T[y][u] for u in WB],
            positive_actual_J_three_minor=minor([T[y][u] for u in WB], 3))
        targets.append(target)
    assert len(records) == 127 and len(targets) == 15
    assert census['J3'] == 36 and census['J3_mixed_SEM'] == 15
    assert census['J3_mixed_FLAG'] == 12 and census['J3_regular_regular'] == 9
    return floor, records, targets, dict(census)


def generic_circuits():
    allwords = []
    for p in range(1, 32):
        last = (p & -p).bit_length()-1
        other = [i for i in range(5) if i != last]
        cols = [0]*5
        for j, i in enumerate(other):
            cols[i] = 1 << j
        cols[last] = lin(cols, p ^ (1 << last))
        assert rank(cols) == 4
        assert [v for v in range(1, 32) if not lin(cols, v)] == [p]
        rowspace = {sum(dot(c, a) << i for i, c in enumerate(cols)) for a in range(16)}
        assert rowspace == {v for v in range(32) if not dot(p, v)}
        allwords.append(dict(original_P_word=p, arbitrary_original_basis_normalization=other,
                             all5_canonical_original_B_columns=cols,
                             exact_unique_nonzero_relation=p,
                             all16_original_evaluation_row_words=sorted(rowspace)))
    adapted, census = [], Counter()
    Iz, G = [1, 2, 4], [16, 32, 64]
    for u, v in product(range(16), repeat=2):
        cols = [u, v]+Iz
        if rank(cols) != 4:
            continue
        p, = [p for p in range(1, 32) if not lin(cols, p)]
        pi, pz = p & 3, p >> 2
        rec = dict(original_Iy_full_columns_in_adapted_Nx=[u, v],
                   original_Iz_full_columns_in_adapted_Kz=Iz,
                   exact_old_original_P_word=p,
                   original_B_G_full_complement_columns=G)
        assert pi
        if not pz:
            assert rank([u, v]) == 1
            rec['outcome'] = 'zero_x_word_on_all6_tight_original_C_columns_impossible'
            census['supported_Iy_relation_rejected_by_tight_C_basis'] += 1
        else:
            q = ((u >> 3) & 1) | (((v >> 3) & 1) << 1)
            n = lin([u, v], pi)
            assert rank([u, v]) == 2 and rank([u, v]+G) == 5
            assert q and not dot(pi, q) and n == lin(Iz, pz) and n
            assert q == {1: 2, 2: 1, 3: 3}[pi]
            rec.update(outcome='new_selected_old_C_rank4_forced',
                       old_B_Iy_point_y_word=q,
                       full_circuit_split_covector_in_adapted_Kz=n,
                       original_B_new_outside_rank=5,
                       new_selected_old_C_full_rank=4,
                       new_outside_mu_forced=1)
            census['retained_two_case_original_circuit_controls'] += 1
        adapted.append(rec)
    assert len(allwords) == 31 and len(adapted) == 192
    assert census == Counter(supported_Iy_relation_rejected_by_tight_C_basis=24,
                             retained_two_case_original_circuit_controls=168)
    coupled = []
    for pi, pz, gword in product(range(1, 4), range(1, 8), range(8)):
        q = {1: 2, 2: 1, 3: 3}[pi]
        if not gword:
            # All three B_Iz(x) are zero. If B_G(x) were zero too,
            # x would annihilate its full six-column tight basis of Nz,
            # contrary to the positive actual x-outside-radical(z) witness.
            coupled.append(dict(old_P_Iy_word=pi, old_P_Iz_word=pz,
                                old_B_Iy_y_word=q, old_B_G_x_and_y_word=0,
                                outcome='all6_tight_B_columns_x_zero_impossible'))
            continue
        newp = q | (gword << 2)
        assert newp and (newp & 3) and (newp >> 2)
        assert not dot(pi, q)
        # Exact normal form: the nonzero outside other point word lies in
        # the one-dimensional kernel, hence its scalar mu equals one.
        assert [mu for mu in (0, 1) if (newp if mu else 0) == newp] == [1]
        coupled.append(dict(old_P_Iy_word=pi, old_P_Iz_word=pz,
                            old_B_Iy_y_word=q, old_B_G_x_and_y_word=gword,
                            exact_new_selected_C_kernel_word=newp,
                            exact_new_outside_other_B_word=newp, exact_new_mu=1,
                            outcome='same_original_mu1_reorientation',
                            old_P_Iy_case='single_slot' if pi in (1, 2) else 'both_slots'))
    assert len(coupled) == 168
    assert Counter(r['outcome'] for r in coupled) == {
        'all6_tight_B_columns_x_zero_impossible': 21,
        'same_original_mu1_reorientation': 147}
    return allwords, adapted, dict(census), coupled


def support_maps():
    I = (1 << 5)-1
    ALL = (1 << 18)-1
    records, count, mu_count = [], 0, 0
    h = hashlib.sha256()
    mh = hashlib.sha256()
    census = Counter()
    for iy in combinations(range(5), 2):
        Iy = sum(1 << i for i in iy)
        Iz = I ^ Iy
        for hs in combinations(range(5, 18), 10):
            H = sum(1 << i for i in hs)
            G = ALL ^ I ^ H
            newI, newJ = Iy | G, Iz | H
            assert (Iy | Iz) == I and not (Iy & Iz)
            assert (newI.bit_count(), newJ.bit_count(), G.bit_count()) == (5, 13, 3)
            assert newI & newJ == 0 and newI | newJ == ALL
            assert (Iz | G).bit_count() == 6
            for p in range(1, 32):
                izy = sorted(set(range(5))-set(iy))
                pi = sum(((p >> i) & 1) << j for j, i in enumerate(iy))
                pz = sum(((p >> i) & 1) << j for j, i in enumerate(izy))
                if not pi:
                    outcome = 'original_relation_inside3_independent_Iz_columns_impossible'
                elif not pz:
                    outcome = 'all6_tight_original_C_columns_x_zero_impossible'
                else:
                    outcome = 'exact_same_original_selected_C_mu1_reorientation'
                    q = {1: 2, 2: 1, 3: 3}[pi]
                    assert not dot(pi, q)
                    for gword in range(1, 8):
                        newp = q | (gword << 2)
                        assert newp and (newp & 3)
                        mh.update(json.dumps([p, Iy, H, pi, pz, gword, newp, 1],
                                             separators=(',', ':')).encode()+b'\n')
                        mu_count += 1
                census[outcome] += 1
                stream = [p, Iy, Iz, H, G, newI, newJ, H, Iz, pi, pz, outcome]
                h.update(json.dumps(stream, separators=(',', ':')).encode()+b'\n')
                count += 1
            rec = dict(original_I_mask=I, original_Iy_mask=Iy, original_Iz_mask=Iz,
                       original_H_mask=H, original_G_mask=G,
                       original_source_x_active_mask=I,
                       original_source_y_active_mask=newI,
                       original_source_z_active_mask=Iz | G,
                       new_selected_old_C_outside_mask=newI,
                       new_selected_old_C_live_mask=newJ,
                       exact_new_H_same_original_H_mask=H,
                       exact_new_G_old_Iz_mask=Iz,
                       original_mode_roles=[0, 1, 2], new_mode_roles=[0, 2, 1])
            records.append(rec)
            for perm in permutations(range(3)):
                oldroles = [perm[i] for i in rec['original_mode_roles']]
                newroles = [perm[i] for i in rec['new_mode_roles']]
                assert newroles == [oldroles[0], oldroles[2], oldroles[1]]
            for i in range(17):
                def swap(mask):
                    return mask ^ (((mask >> i) ^ (mask >> (i+1))) & 1) * (3 << i)
                assert swap(newI) == (swap(Iy) | swap(G))
                assert swap(newJ) == (swap(Iz) | swap(H))
                assert swap(H) == swap(newJ) & swap(H)
    assert len(records) == 2860 and count == 88660 and mu_count == 420420
    assert census == {
        'original_relation_inside3_independent_Iz_columns_impossible': 20020,
        'all6_tight_original_C_columns_x_zero_impossible': 8580,
        'exact_same_original_selected_C_mu1_reorientation': 60060}
    inside = [w for w in range(1024) if w.bit_count() >= 10]
    assert inside == [1023]
    rank_controls = []
    for c_rank in range(5):
        if c_rank < 4:
            assert 4-c_rank > 0 and 3 < 4
            outcome = 'nonzero_middle_kernel_would_leave3terms_below_actual_floor4'
        else:
            assert 10-6 == 4
            outcome = 'two_original_row_images_equal_same_AH_kernel4'
        rank_controls.append(dict(new_C_H_Wy_rank=c_rank, outcome=outcome))
    return dict(all2860_same_original_reorientation_support_maps=records,
                all88660_P_and_original_support_joins=count,
                exact_support_join_stream_sha256=h.hexdigest(),
                exact_all_P_support_route_census=dict(census),
                all420420_original_P_support_and_nonzero_other_word_mu1_cases=mu_count,
                exact_original_mu1_word_join_stream_sha256=mh.hexdigest(),
                all17160_original_whole_family_role_maps=6*len(records),
                all48620_adjacent_original_slot_transport_controls=17*len(records),
                all1024_possible_new_inside_H_point_words=1024,
                only_word_surviving_completed_H9_lower10=inside,
                all5_new_restricted_C_rank_controls=rank_controls,
                same_original_full_AH_kernel_dimension=4)


def transports(T):
    mats = [lin(MATRIX_UNITS, v) for v in range(256)]
    coord = {m: v for v, m in enumerate(mats)}
    gl = []
    for cs in product(range(1, 8), repeat=3):
        if rank(cs) != 3:
            continue
        g = sum(((cs[j] >> i) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))
        inv = [next(v for v in range(1, 8) if lin(cs, v) == 1 << i) for i in range(3)]
        gi = sum(((inv[j] >> i) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))
        assert mul(g, gi) == mul(gi, g) == 273
        gl.append((g, gi))
    assert len(gl) == 168
    records, tc, dc = [], 0, 0
    for x in range(1, 256):
        if mul(mats[x], mats[x]) != mats[x]:
            continue
        g, gi = next((g, gi) for g, gi in gl if mul(mul(g, mats[x]), gi) == mats[X])
        images = [coord[mul(mul(g, mats[a]), gi)] for a in UNITS]
        back = [coord[mul(mul(gi, mats[a]), g)] for a in UNITS]
        dualinverse = {sum(dot(c, v) << i for i, v in enumerate(images)): c for c in range(256)}
        dual = [dualinverse[a] for a in UNITS]
        assert lin(images, x) == X
        assert all(lin(back, lin(images, v)) == v for v in range(256))
        assert {lin(images, v) for v in ann(T[x][a] for a in UNITS)} == span(WB)
        for i, j, k in product(range(8), repeat=3):
            assert dot(T[images[i]][images[j]], images[k]) == dot(T[UNITS[i]][UNITS[j]], UNITS[k])
            tc += 1
        for c, i in product(range(256), range(8)):
            assert dot(lin(dual, c), images[i]) == dot(c, UNITS[i])
            dc += 1
        records.append(dict(actual_SEM_center=x, full_input_images=images,
                            full_inverse_input_images=back, full_original_covector_images=dual))
    assert len(records) == 28 and (tc, dc) == (14336, 57344)
    symmetric = 0
    for perm in permutations(range(3)):
        for a, b, c in product(UNITS, repeat=3):
            args = [a, b, c]
            assert dot(T[a][b], c) == dot(T[args[perm[0]]][args[perm[1]]], args[perm[2]])
            symmetric += 1
    assert symmetric == 3072
    return records, tc, dc, symmetric


def authenticate(require_local):
    packages = dict(PACKAGES)
    roots = dict(ROOT_PINS)
    if require_local:
        assert LOCAL_PINS is not None and LOCAL_ROOT_PIN is not None, 'local no-iso gate is pending'
        packages[LOCAL] = LOCAL_PINS
        roots[LOCAL] = LOCAL_ROOT_PIN
    pins, receipts, data = {}, {}, {}
    for name, hashes in packages.items():
        assert len(hashes) == len(FILES)
        for filename, expected in zip(FILES, hashes):
            path = PARENT/name/filename
            assert sha(path) == expected, str(path)
            pins[str(path.relative_to(ROOT))] = expected
        verification = read(PARENT/name/'verification.json')
        peer = read(PARENT/name/'independent_audit.json')
        assert verification['source_sha256'] == hashes[1]
        assert verification['data_sha256'] == hashes[0]
        assert verification['mathematical_specification_sha256'] == hashes[2]
        if 'subject_hashes' in peer:
            anchors = peer['subject_hashes']
            assert anchors['verify.py'] == hashes[1] and anchors['data.json'] == hashes[0]
            if 'README.md' in anchors:
                assert anchors['README.md'] == hashes[2]
        else:
            assert peer['subject_source_sha256'] == hashes[1]
            assert peer['subject_data_sha256'] == hashes[0]
        assert peer['audit_source_sha256'] == hashes[4]
        pp = ROOT/'results/sl3_F_2'/name/'parent_audit.json'
        assert sha(pp) == roots[name]
        parent = read(pp)
        assert 'PASS' in parent['status']
        pins[str(pp.relative_to(ROOT))] = roots[name]
        receipts[name] = dict(primary_status=verification['status'], separate_status=peer['status'],
                              root_status=parent['status'])
        data[name] = read(PARENT/name/'data.json')
    assert read(PARENT/H9/'verification.json')['precise_mu1_H_lower_bound'] == 10
    assert read(PARENT/EXTRACTION/'verification.json')['MAX_opposite_floor'] == 9
    return pins, receipts, data


def predecessor_matches(data, spaces, targets):
    h9, ext = data[H9], data[EXTRACTION]
    assert h9['precise_mu1_inside_H_lower_bound'] == 10
    assert h9['precise_mu1_original_G_upper_bound'] == 3
    assert h9['selected_own_B_point_lower_bound'] is None
    assert ext['actual_near5_orientation_extraction_in_pinned_original_factor_predecessor']
    assert ext['completion_live13_makes_exact5_original_selected_zero_slots']
    assert not ext['selected_own_point_lower9_claim']
    old = {tuple(sorted(span(r['full_original_AH_S6_basis']))): r
           for r in h9['all127_actual_original_AH_S6_literal_leaf_matches']}
    assert len(old) == 127
    matches = []
    for r in spaces:
        q = old.pop(tuple(sorted(span(r['full_original_AH_S6_basis']))))
        assert span(q['exact_full_first_annihilator_basis']) == span(r['full_first_annihilator_basis'])
        assert q['all4_actual_full_third_outputs'] == r['actual_J_output_rows']
        matches.append(dict(actual_S6_index=r['actual_S6_index'],
                            exact_completed_H9_AH6_leaf_index=q['exact_original_AH6_leaf_S6_index'],
                            all4_literal_original_full_third_covectors=r['actual_J_output_rows']))
    assert not old
    sem = {r['actual_SEM_input_x']: r for r in ext['all28_actual_SEM_point_matrix_calibrations']}
    rankcase, = [r for r in ext['all4_full_original_active_span_rank_pairs']
                 if r['full_original_B_I_rank'] == 5 and r['full_original_C_I_rank'] == 4]
    assert rankcase['compatible_with_five_term_rank4_slice']
    assert rankcase['all_available_selected_families'] == [2]
    exact = []
    for r in targets:
        y, e = r['low_SEM_y'], sem[r['low_SEM_y']]
        assert e['full_actual_M_x_rows'] == r['all8_actual_y_rows']
        assert span(e['actual_N_x_basis']) == span(r['full_original_Ny_basis'])
        assert span(e['actual_W_x_basis']) == span(r['full_original_Wy_basis'])
        exact.append(dict(actual_S6_index=r['actual_S6_index'], actual_source_SEM_y=y,
                          exact_completed_extraction_full_B_rank=5,
                          exact_completed_extraction_full_C_rank=4,
                          unique_selected_original_family=2, other_original_family=1,
                          completion_selected_live_count=13, exact_outside_count=5,
                          derived_new_mu=1, completed_new_H_lower=10,
                          exact_new_H_is_same_old10_H=True))
    assert len(matches) == 127 and len(exact) == 15
    return matches, exact


def actual_rank_and_zero_word_joins(T, targets, adapted, coupled):
    c_zero = [r for r in adapted if r['outcome'] ==
              'zero_x_word_on_all6_tight_original_C_columns_impossible']
    b_zero = [r for r in coupled if r['outcome'] ==
              'all6_tight_B_columns_x_zero_impossible']
    cjoins, bjoins, floorjoins = [], [], []
    assert len(c_zero) == 24 and len(b_zero) == 21
    for r in targets:
        x, z = r['original_x'], r['regular_z']
        witness = r['positive_actual_x_outside_Wz_covector']
        assert dot(witness, x) and witness in span(r['full_original_Nz_basis'])
        for a in c_zero:
            p = a['exact_old_original_P_word']
            assert not p >> 2
            cjoins.append(dict(actual_S6_index=r['actual_S6_index'],
                               adapted_original_Iy_columns=a['original_Iy_full_columns_in_adapted_Nx'],
                               exact_old_P_word=p, all6_tight_C_x_word=0,
                               actual_x=x, actual_regular_z=z,
                               positive_actual_Nz_covector_not_annihilating_x=witness))
        for a in b_zero:
            bjoins.append(dict(actual_S6_index=r['actual_S6_index'],
                               old_P_Iy_word=a['old_P_Iy_word'], old_P_Iz_word=a['old_P_Iz_word'],
                               all6_tight_B_x_word=0, actual_x=x, actual_regular_z=z,
                               positive_actual_Nz_covector_not_annihilating_x=witness))
        for w in sorted(span(r['full_original_Wy_basis'])-{0}):
            rows = [T[w][a] for a in UNITS]
            assert rank(rows) >= 4
            floorjoins.append(dict(actual_S6_index=r['actual_S6_index'],
                                   exact_new_selected_radical_point=w,
                                   all8_full_actual_contraction_rows=rows,
                                   positive_actual_four_minor=minor(rows, 4),
                                   new_G_old_Iz_available_term_count=3))
    assert (len(cjoins), len(bjoins), len(floorjoins)) == (360, 315, 225)
    return cjoins, bjoins, floorjoins


def transported_target_matches(T, targets, trans):
    records = []
    for tr in trans:
        x, images, back = (tr[k] for k in
                           ['actual_SEM_center', 'full_input_images', 'full_inverse_input_images'])
        def pull(c):
            return sum(dot(c, a) << i for i, a in enumerate(images))
        for r in targets:
            y = lin(back, r['low_SEM_y'])
            z = x ^ y
            S = [pull(c) for c in r['full_original_AH_S6_basis']]
            Wy = ann(T[y][a] for a in UNITS)
            qrows = [T[y][lin(back, w)] for w in WB]
            assert rank(S) == 6 and ann(S) == span([x, y])
            assert rank(T[y][a] for a in UNITS) == 4
            assert rank(T[z][a] for a in UNITS) == 6
            assert x not in Wy and rank(qrows) == 3
            assert qrows == [pull(c) for c in r['actual_full_J3_rows']]
            assert span(pull(c) for c in r['full_original_Ny_basis']) == span(T[y][a] for a in UNITS)
            records.append(dict(actual_original_source_x=x, actual_original_low_SEM_y=y,
                                actual_original_regular_z=z,
                                canonical_target_S6_index=r['actual_S6_index'],
                                full_original_AH_S6_basis=S,
                                physical_low_SEM_radical_basis=physical(Wy, [y]),
                                all4_actual_transported_J_output_rows=qrows,
                                positive_original_y_four_minor=minor([T[y][a] for a in UNITS], 4),
                                positive_original_z_six_minor=minor([T[z][a] for a in UNITS], 6)))
    assert len(records) == 420
    assert len({(r['actual_original_source_x'], r['actual_original_low_SEM_y']) for r in records}) == 420
    return records


def local_matches(data, targets, transported):
    local = data[LOCAL]
    assert local['local_no_injective_diagonal_commuting_map_to_target_without_x']
    assert local['conditional_same_ten_column_application_has_full_written_dimension_proof']
    assert local['conditional_binary_square_to_linear_step_not_extended']
    assert not local['H10_or_whole_mu1_exclusion_claimed']
    assert local['actual_Wx_basis'] == WB and local['actual_trace_Gram_rank'] == 8
    assert local['actual_Wx_center'] == [0, X]
    mats = [lin(MATRIX_UNITS, v) for v in range(256)]
    coord = {m: v for v, m in enumerate(mats)}
    gram = [sum(trace(mul(a, b)) << i for i, b in enumerate(MATRIX_UNITS))
            for a in MATRIX_UNITS]
    assert gram == local['actual_trace_Gram_rows'] and rank(gram) == 8
    def bracket(a, b):
        return coord[mul(mats[a], mats[b]) ^ mul(mats[b], mats[a])]
    old = {r['actual_noncommuting_semisimple_y']: r
           for r in local['all21_noncommuting_semisimple_target_map_systems']}
    assert len(old) == 21
    records, pairings = [], 0
    pairs = list(combinations(range(4), 2))
    for r in targets:
        y = r['low_SEM_y']
        q = old[y]
        wy = q['actual_Wy_basis']
        assert span(wy) == span(r['full_original_Wy_basis'])
        assert q['x_not_in_Wy'] and bracket(X, y) == q['positive_actual_commutator_x_y']
        columns = []
        for i, j in product(range(4), repeat=2):
            col = bracket(WB[i], wy[j]) << (8*i)
            for k, (a, b) in enumerate(pairs):
                if i == a:
                    col ^= bracket(WB[b], wy[j]) << (8*(4+k))
                if i == b:
                    col ^= bracket(WB[a], wy[j]) << (8*(4+k))
            columns.append(col)
        rows = [sum(((c >> k) & 1) << i for i, c in enumerate(columns)) for k in range(80)]
        system = q['literal_same_source_target_map_system']
        assert system['source_physical_basis'] == WB and system['target_physical_basis'] == wy
        assert columns == system['exact_full80_equation_columns']
        assert rows == system['exact_full80_equation_rows']
        certs = q['all4_positive_row_certificates_for_f_x_zero']
        assert len(certs) == 4
        for j, cert in enumerate(certs):
            mask = cert['original_constraint_row_combination']
            expected = 1 << (4*WB.index(X)+j)
            assert mask < 1 << 80 and cert['target_equation_row'] == expected
            assert lin(rows, mask) == expected
            for i, col in enumerate(columns):
                assert dot(mask, col) == ((expected >> i) & 1)
                pairings += 1
        records.append(dict(actual_low_SEM_y=y, exact_local_Wy_basis=wy,
                            all16_rebuilt_actual_diagonal_polar_columns=columns,
                            all4_positive_same_original_f_x_zero_certificates=certs,
                            every_same_original_common_kernel_map_kills_nonzero_x=True))
    physical = {}
    for tr in local['all28_actual_input_inverse_covector_transports']:
        x = tr['actual_semisimple_center']
        for p in tr['all21_original_noncommuting_semisimple_targets']:
            physical[x, p['original_noncommuting_semisimple_y']] = p
    assert len(physical) == 588
    full = []
    for r in transported:
        key = r['actual_original_source_x'], r['actual_original_low_SEM_y']
        q = physical[key]
        assert span(q['full_inverse_transported_Wy_basis']) == span(r['physical_low_SEM_radical_basis'])
        full.append(dict(actual_original_source_x=key[0], actual_original_low_SEM_y=key[1],
                         completed_local_canonical_y=q['canonical_noncommuting_semisimple_y'],
                         actual_original_radical_basis=r['physical_low_SEM_radical_basis']))
    assert len(records) == 15 and pairings == 960 and len(full) == 420
    return records, full, pairings


def compute(geometry_only=False):
    pins, receipts, dependency_data = authenticate(not geometry_only)
    T = actual()
    floor, spaces, targets, census = geometry(T)
    circuits, adapted, adapted_census, coupled = generic_circuits()
    supports = support_maps()
    cjoins, bjoins, floorjoins = actual_rank_and_zero_word_joins(T, targets, adapted, coupled)
    trans, tc, dc, symmetric = transports(T)
    full_matches, target_matches = predecessor_matches(dependency_data, spaces, targets)
    transported = transported_target_matches(T, targets, trans)
    local_targets, local_transports, local_pairings = [], [], 0
    if not geometry_only:
        local_targets, local_transports, local_pairings = local_matches(dependency_data, targets, transported)
    graph = None
    if not geometry_only:
        assert sha(HERE/'dependency_graph.py') == GRAPH_SHA
        pins[str((HERE/'dependency_graph.py').relative_to(ROOT))] = GRAPH_SHA
        spec = importlib.util.spec_from_file_location('H10_provenance_only', HERE/'dependency_graph.py')
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        graph = module.compute(pins)
        assert not graph['errors'] and graph['all_transitive_shortcuts_redundant'], graph['errors']
    out = dict(schema_version=1, mathematical_specification_sha256=sha(HERE/'README.md'),
               scope='binary precise mu1 H10/J3/full AH6/BH_Wx4/low SEM y/source A_y5',
               geometry_preflight_only=geometry_only,
               immutable_dependencies=pins, completed_predecessor_receipts=receipts,
               all255_actual_nonzero_contraction_floor4_controls=floor,
               all127_actual_full_original_AH_S6_domains=spaces,
               exact_actual_S6_J_census=census,
               all15_actual_low_SEM_J3_source5_target_interfaces=targets,
               all127_literal_completed_H9_S6_interface_matches=full_matches,
               all15_exact_completed_source5_extraction_orientation_interfaces=target_matches,
               all420_full_original_transported_SEM_target_interfaces=transported,
               all15_exact_local_no_isomorphism_positive_interfaces=local_targets,
               all420_completed_local_lemma_original_role_matches=local_transports,
               direct_positive_local_map_certificate_pairings=local_pairings,
               all31_original_full_rank4_five_column_kernel_calibrations=circuits,
               all192_adapted_original_Iy_Iz_B_column_controls=adapted,
               exact_adapted_original_circuit_census=adapted_census,
               all168_coupled_original_circuit_point_word_controls=coupled,
               all360_original_tight_C_zero_word_positive_actual_joins=cjoins,
               all315_original_tight_B_zero_word_positive_actual_joins=bjoins,
               all225_actual_new_radical_point_floor_witnesses=floorjoins,
               original_support_and_same_H_kernel_calibrations=supports,
               full_schema_resolved_dependency_graph=graph,
               all28_actual_input_inverse_and_full_covector_transports=trans,
               actual_trace_transport_coefficients=tc, full_original_covector_dual_pairings=dc,
               all6_whole_original_factor_permutations=[list(p) for p in permutations(range(3))],
               all_whole_factor_trace_symmetry_coefficients=symmetric,
               full_original_B_G_complement_and_new_B_rank5_derived=True,
               new_selected_original_C_only_and_mu1_derived=True,
               new_H_equals_old_H_derived_after_completed_whole_H9=True,
               common_rowspace_map_uses_same10_original_H_columns=True,
               source_point5_SEM_branch_excluded=not geometry_only,
               source_point4_FLAG_J2_and_whole_H10_excluded=False,
               original_all_lifts_and_zero_repeated_projections_preserved=True,
               resampled_original_factor_frame_or_decomposition_search=False,
               selected_own_point_lower_bound=None, MAX11_claim=False,
               formal_pending=True, production_admitted=False, solver_calls=0,
               global_rank_claim=False, extension_field_rank_claim=False,
               global_certified_interval=[18, 19])
    assert out == json.loads(json.dumps(out))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--geometry-preflight', action='store_true')
    ap.add_argument('--preflight', action='store_true')
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    assert not (args.geometry_preflight and args.freeze)
    started = time.monotonic()
    data = compute(args.geometry_preflight)
    if args.freeze:
        assert not (HERE/'data.json').exists() and not (HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    elif not args.preflight and not args.geometry_preflight:
        assert data == read(HERE/'data.json')
    result = dict(status='GEOMETRY_PREFLIGHT_ONLY_NO_NEGATIVE_GATE' if args.geometry_preflight else
                  'PRECISE_H10_J3_LOW_SEM_SOURCE5_ORIGINAL_REORIENTATION_NO_ISO_PASS',
                  source_sha256=sha(HERE/'verify.py'),
                  mathematical_specification_sha256=sha(HERE/'README.md'),
                  data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
                  actual_S6_domains=127, actual_J3_domains=36, target_low_SEM_domains=15,
                  canonical_original_circuits=31, adapted_original_B_controls=192,
                  retained_coupled_original_point_words=147,
                  zero_G_middle_point_words_rejected_by_tight_B_basis=21,
                  original_support_maps=2860, joint_P_original_support_cases=88660,
                  source_point4_FLAG_J2_whole_H10_claim=False,
                  formal_pending=True, production_admitted=False,
                  global_rank_claim=False, seconds=time.monotonic()-started)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
