"""Separate original-factor Cartan tight4 calibration and provenance review.

No subject helper, negative producer or exploratory result is imported.
The two local pure helpers are exact copies of this reviewer's accepted
matrix/provenance helpers, with no prior negative outputs evaluated.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import ast, hashlib, json, math, time
import independent_geometry as G
import independent_provenance as P

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
ANCHORS = {
    'README.md': 'a732def4051bca600ce75c87e49d546566add91b1a8fa4ff2d185da98566b30e',
    'verify.py': 'bfe00af03448a4112c4ed6042ae66dc5a2a751d9e63245ca6927f94c744ca1a2',
    'data.json': 'fde2979f660f00cab6d624fa8c0070a71c28a89d9e817dd1474edafc968c7249',
    'verification.json': '6956d3baabff0895bdd10d16892faba4588335e5b4ab747e72b61c8da8c64030',
    'INDEPENDENT_MATHEMATICAL_REVIEW.md': '74631a96f6560e44799fedda83d56945260dfcba7b4a7752b282850132e2963d',
    'dependency_graph.py': '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79',
    'independent_geometry.py': '58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205',
    'independent_provenance.py': 'c91f4654fbc6b00e2fe3a669be4c6fe2608b50a6ab068dfa36acb14c8f851d5e',
    'PRE_FREEZE_SOURCE_REVIEW.json': '8311a4d5b479f03cca96fae904a93e0a5e7ea51be5842b1f6f6985491375232f',
    'ORDINARY_REPLAY.md': 'b8f2df9d80ccba5212990120f9a17919946710d1bf0a1c8ab69c38004a1c27c0',
}
X = 64
U8 = [1 << j for j in range(8)]
W = [1, 4, 64, 128]


def sha(p):
    h = hashlib.sha256()
    with Path(p).open('rb') as f:
        for block in iter(lambda: f.read(1 << 20), b''):
            h.update(block)
    return h.hexdigest()


def outer(b, c, width=4):
    return sum(c << (width * i) for i in range(4) if b >> i & 1)


def outer8(b, c):
    return sum(c << (8 * i) for i in range(8) if b >> i & 1)


def kernel_of_columns(cols, width):
    return G.kernel([sum((c >> j & 1) << i for i, c in enumerate(cols))
                     for j in range(width)], len(cols))


def minor(rows, m):
    ii, jj = m['row_indices'], m['column_indices']
    assert len(ii) == len(jj) == len(set(ii)) == len(set(jj))
    square = [sum((rows[i] >> j & 1) << k for k, j in enumerate(jj)) for i in ii]
    assert square == m['literal_square_rows']
    assert G.rank(square) == len(ii) and m['determinant_F2'] == 1


def domains(d, T):
    primitive = [[T[a][b] for b in U8] for a in U8]
    assert primitive == d['all512_actual_trace_coefficients']
    assert d['literal_trace_Gram_rows'] == [sum(G.tr(G.mm(G.mat(a), G.mat(b))) << j
                                               for j, b in enumerate(U8)) for a in U8]
    assert d['literal_matrix_basis'] == [sum(G.mat(a)[i] << i for i in range(9)) for a in U8]
    sem = {v for v in range(1, 256) if G.mm(G.mat(v), G.mat(v)) == G.mat(v)}
    assert len(sem) == 28
    spaces = G.all_spaces()
    published = {frozenset(G.span(r['actual_original_S6_basis'])): r
                 for r in d['all127_actual_original_S6_E2_domains']}
    assert len(published) == len(spaces) == 127 and set(published) == set(spaces)
    census, roles = Counter(), {}
    for s, (e, v) in spaces.items():
        r = published[s]
        assert set(r['actual_E_nonzero_points']) == set(e)-{0}
        y = min(e-{0, X})
        outputs = [T[y][w] for w in W]
        assert outputs == r['full_actual_small_outputs']
        j = G.rank(outputs)
        assert j == r['actual_small_image_rank']
        census[j] += 1
        is_cartan = e-{0} <= sem and T[X][y] == 0
        assert r.get('Cartan_target', False) == is_cartan
        if is_cartan:
            for yy in e-{0, X}:
                roles[yy] = X ^ yy
    assert census == {2: 13, 3: 36, 4: 78} and len(roles) == 6
    rs = d['all6_actual_ordered_tight_Cartan_roles']
    assert [(r['actual_tight_y'], r['actual_source_seven_z']) for r in rs] == sorted(roles.items())
    Nx = G.span([T[X][a] for a in U8])
    assert Nx == G.span([2, 8, 16, 32])
    for r in rs:
        y, z = r['actual_tight_y'], r['actual_source_seven_z']
        Ny, Nz = [G.span(T[v][a] for a in U8) for v in [y, z]]
        for name, values in [('full_Ny_basis', Ny), ('full_Nz_basis', Nz),
                             ('full_Ky_basis', Nx & Ny), ('full_Kz_basis', Nx & Nz),
                             ('full_Q_basis', Ny & Nz)]:
            assert G.span(r[name]) == values
        assert G.span(T[y][w] for w in W) == Ny & Nz
        assert all(G.dot(v, t) == 0 for v in Nx | (Ny & Nz) for t in [X, y, z])
        minor([T[y][a] for a in U8], r['actual_y_rank4_minor'])
        minor([T[z][a] for a in U8], r['actual_z_rank4_minor'])
    return rs, Nx, sem


def source_frames(d, T, roles, Nx):
    q = d['complete_original_source_and_reciprocal_G_calibration']
    section = {c: max(a for a in range(256) if T[X][a] == c) for c in Nx}
    omega = lambda b, c: G.dot(b, section[c])
    all_bases, direct_B, own_C, wanted_G = set(), set(), {}, set()
    dual_cache = {}
    def readout(base):
        key = tuple(base)
        if key not in dual_cache:
            ev = {sum(G.dot(b, a) << j for j, b in enumerate(base)): a
                  for a in sorted(section.values())}
            assert set(ev) == set(range(16))
            dual_cache[key] = [T[X][ev[1 << j]] for j in range(4)]
        return dual_cache[key]
    for ri, r in enumerate(roles):
        y = r['actual_tight_y']
        Ky, Q = G.span(r['full_Ky_basis']), G.span(r['full_Q_basis'])
        for b in sorted(Ky-{0}, reverse=True):
            for ci in sorted((c for c in Ky-{0} if omega(b, c)), reverse=True):
                hs = {v for v in Nx if not omega(v, ci)}
                assert len(hs) == 8 and b not in hs
                for hb in permutations(sorted(hs-{0}, reverse=True), 3):
                    if G.rank(hb) == 3:
                        all_bases.add((ri, b, ci, (b,)+hb))
                # Direct all8^4 ordered original columns, including zeros and repeats.
                for tail in product(sorted(hs, reverse=True), repeat=4):
                    if G.rank(tail) != 3:
                        continue
                    relation, = kernel_of_columns(tail, 8)
                    B = (b,)+tail
                    Pword = relation << 1
                    pivot = Pword.bit_length()-1
                    idx = [j for j in range(5) if j != pivot]
                    base = [B[j] for j in idx]
                    C = [0]*5
                    C[pivot] = 64
                    for j, c in zip(idx, readout(base)):
                        C[j] = c ^ (64 if Pword >> j & 1 else 0)
                    assert C[0] == ci and G.combo(B, Pword) == 0
                    image = 0
                    for bb, cc in zip(B, C):
                        image ^= outer8(bb, cc)
                    assert image == sum(T[X][a] << (8*j) for j, a in enumerate(U8))
                    assert G.rank(C) == 5 and sum(G.dot(c, X) << j for j, c in enumerate(C)) == Pword
                    key = (ri, B)
                    assert key not in direct_B
                    direct_B.add(key)
                    own_C[key] = (Pword, pivot, tuple(C))
                residual = [T[y][a] ^ (ci if G.dot(b, a) else 0) for a in U8]
                bg_space = G.span(list(Q)+[ci])
                for bg in permutations(sorted(bg_space-{0}, reverse=True), 3):
                    if G.rank(bg) != 3:
                        continue
                    duals = [max(a for a in range(256) if
                                 [G.dot(v, a) for v in bg] == [int(i == j) for i in range(3)])
                             for j in range(3)]
                    cg = tuple(G.combo(residual, a) for a in duals)
                    assert G.span(cg) == G.span(list(Q)+[b])
                    wanted_G.add((ri, b, ci, bg, cg))
    assert len(all_bases) == len(wanted_G) == 6048 and len(direct_B) == 90720
    published_bases, observed_B = set(), set()
    stream = hashlib.sha256()
    for r in q['all6048_physical_source_I_basis_and_dual_records']:
        ri, b, ci = r['actual_role_index'], r['same_original_tight_B'], r['same_original_tight_C']
        base = r['full_ordered_independent_BI_basis']
        key = (ri, b, ci, tuple(base))
        assert key not in published_bases
        published_bases.add(key)
        for j, a in enumerate(r['all4_physical_dual_inputs']):
            assert [G.dot(bb, a) for bb in base] == [int(i == j) for i in range(4)]
        CB = [T[X][a] for a in r['all4_physical_dual_inputs']]
        assert CB == r['all4_actual_source_readout_columns'] == readout(base)
        for p in range(1, 16):
            Pword = p << 1
            pivot = (Pword & -Pword).bit_length()-1
            idx = [j for j in range(5) if j != pivot]
            B, C = [0]*5, [0]*5
            C[pivot] = 64
            for j, bb, cc in zip(idx, base, CB):
                B[j], C[j] = bb, cc ^ (64 if Pword >> j & 1 else 0)
            B[pivot] = G.combo(B, Pword ^ (1 << pivot))
            key = (ri, tuple(B))
            assert key not in observed_B
            observed_B.add(key)
            pp, last, target = own_C[key]
            assert pp == Pword
            change = C[last] ^ 64
            assert tuple(c ^ (change if Pword >> j & 1 else 0) for j, c in enumerate(C)) == target
            stream.update(bytes(B+C))
    assert published_bases == all_bases and observed_B == direct_B
    assert stream.hexdigest() == q['all90720_exact_source_B_C_particular_stream_sha256']
    assert q['all128_original_full_common_C_parameters'] == [c for c in range(256) if G.dot(c, X)]
    assert q['all_full_C_lifts_kept_symbolically_by_exact_B_P_zero_coefficient']
    assert len(q['all15_original_zero_tight_coordinate_affine_circuit_controls']) == 15
    for p, r in enumerate(q['all15_original_zero_tight_coordinate_affine_circuit_controls'], 1):
        assert r['original_P'] == p << 1 and r['original_tight_slot'] == 0
        assert r['exact_common_C_lift_coefficients'] == [0]+[p >> j & 1 for j in range(4)]
        assert r['all128_full_common_C_parameters'] == 128 and r['full_matrix_lift_coefficient_B_P_is_zero']
    observed_G = set()
    for r in q['all6048_same_original_tight_three_G_factor_frames']:
        key = (r['actual_role_index'], r['same_original_I_tight_B'], r['same_original_I_tight_C'],
               tuple(r['full_original_BG_columns']), tuple(r['full_original_CG_columns']))
        assert key not in observed_G
        observed_G.add(key)
        ri, b, ci, bg, cg = key
        residual = [T[roles[ri]['actual_tight_y']][a] ^ (ci if G.dot(b, a) else 0) for a in U8]
        assert r['full_actual_G_residual_rows'] == residual
        assert all(G.combo(cg, sum(G.dot(bb, a) << j for j, bb in enumerate(bg))) == residual[i]
                   for i, a in enumerate(U8))
    assert observed_G == wanted_G
    for r in q['all5_tight_original_I_slot_maps']:
        perm = r['same_original_simultaneous_slot_permutation']
        assert sorted(perm) == list(range(18))
        assert perm[0] == r['original_tight_I_slot']
        assert perm[5:] == list(range(5, 18))
    return dict(direct_original_BI_tuples=90720, independent_source_bases=6048,
                all_full_C_lifts_symbolically_retained=90720*128,
                independent_middle_first_G_readout_frames=6048)


def cross_checks(d, T, roles):
    cross = d['positive_actual_cross_spaces_and_all_rank_one_fibers']
    keys, count = set(), 0
    for chart in cross['all24_actual_full_R_cross_charts']:
        ri = chart['actual_role_index']
        y = roles[ri]['actual_tight_y']
        U = G.span(chart['full_actual_CG_span'])
        key = (ri, frozenset(U))
        assert key not in keys
        keys.add(key)
        R = G.ann(U)
        assert G.span(chart['actual_full_R_basis']) == R
        oldtc = chart['physical_third_complement_to_x']
        width = len(oldtc)
        assert G.span([X]+oldtc) == R and G.rank([X]+oldtc) == width+1
        assert width in [4, 5] and y in G.span(oldtc)
        old = [sum(G.dot(T[a][w], t) << (width*i+j)
                   for i, w in enumerate(W) for j, t in enumerate(oldtc)) for a in U8]
        assert old == chart['all8_actual_first_slice_matrices']
        assert G.span(old) == G.span(chart['full_actual_first_image_basis'])
        assert [a for a in range(256) if G.combo(old, a) == 0] == chart['exact_full_actual_first_kernel']
        start = [X, y]
        for a in sorted(R, reverse=True):
            if G.rank(start+[a]) > len(start):
                start.append(a)
        newtc = start[1:]
        new = [sum(G.dot(T[a][w], t) << (width*i+j)
                   for i, w in enumerate(G.W) for j, t in enumerate(newtc)) for a in U8]
        LS = G.span(new)
        assert len(LS) == 64 and {a for a in range(256) if G.combo(new, a) == 0} == G.span([X, y])
        wc = {G.combo(W, j): j for j in range(16)}
        tc = {G.combo([X]+oldtc, j): j >> 1 for j in range(1 << (width+1))}
        move = lambda M: sum(G.dot(M, outer(wc[w], tc[t], width)) << (width*i+j)
                             for i, w in enumerate(G.W) for j, t in enumerate(newtc))
        assert {move(M) for M in G.span(old)} == LS
        ownfibers = {b: {c for c in range(1, 1 << width) if outer(b, c, width) in LS}
                     for b in range(1, 16)}
        actual = set()
        for f in chart['all15_rank_one_fibers']:
            b, cs = f['middle_b'], f['all_nonzero_third_c']
            assert cs == [c for c in range(1, 1 << width) if outer(b, c, width) in G.span(old)]
            assert G.rank(cs) == f['rank_one_fiber_dimension'] <= 2
            bnew = sum(G.dot(b, wc[w]) << i for i, w in enumerate(G.W))
            cnew = {sum(G.dot(c, tc[t]) << j for j, t in enumerate(newtc)) for c in cs}
            assert cnew == ownfibers[bnew]
            actual.add(bnew)
        assert actual == set(range(1, 16))
        count += 15*((1 << width)-1)
    expected = {(ri, frozenset(G.span(r['full_Q_basis']))) for ri, r in enumerate(roles)}
    expected |= {(ri, frozenset(G.span(r['full_Q_basis']+[b])))
                 for ri, r in enumerate(roles) for b in G.span(r['full_Ky_basis'])-{0}}
    assert keys == expected and len(keys) == 24
    canonical = {}
    for b, name in [(2, 'root'), (18, 'sum')]:
        tc = [128, 32, 16, 8] if b == 2 else [128, 32, 18, 8]
        rows = [sum(G.dot(T[a][w], t) << (4*i+j)
                    for i, w in enumerate(W) for j, t in enumerate(tc)) for a in U8]
        r = cross['canonical_root_and_sum_spaces'][name]
        assert rows[:6] == r['six_actual_parameter_matrices'] and rows[6:] == [0, 0]
        assert G.rank(rows) == 6 and G.span(rows) == G.span(r['actual_L_basis'])
        LS = G.span(rows)
        assert {(m >> 12) & 15 for m in LS} == {0, 4}
        assert LS & {outer(bb, 4) for bb in range(16)} == {0}
        minor(r['actual_L_basis'], r['full_actual_rank6_minor'])
        ann = r['all10_actual_L_annihilator_rows']
        assert len(ann) == G.rank(ann) == 10 and all(G.dot(f, m) == 0 for f in ann for m in LS)
        fibers = {str(bb): [c for c in range(1, 16) if outer(bb, c) in LS] for bb in range(1, 16)}
        assert fibers == r['all_nonzero_rank_one_fibers']
        canonical[name] = (LS, rows, fibers)
    return canonical, dict(full_actual_cross_charts=24, independently_rebuilt_nonzero_rankone_products=count,
                           all_cross_charts_compared_in_different_physical_bases=True)


def floor_controls(d):
    f = d['same_original_middle_floor_and_E_activity_calibration']
    supports = {tuple(r['old_H_only_middle_active_F']): r
                for r in f['all462_original_H_only_point4_or5_support_maps']}
    expected = {F for n in [4, 5] for F in combinations(range(5, 15), n)}
    assert len(supports) == 462 and set(supports) == expected
    for F, r in supports.items():
        assert r['new_same_original_outside'] == list(F)
        assert r['new_same_original_inside'] == [j for j in range(18) if j not in F]
        assert r['source_family'] == 'oldB' and r['other_family'] == 'oldC'
        assert r['selected_family'] == ('oldA' if len(F) == 5 else 'TIGHT4_OPPOSITE_C_IN_Nt_CONTRADICTS_ODD_X')
        assert r['exact_new_selected_kernel_word'] == (31 if len(F) == 5 else None)
    controls = set()
    for p in range(31, 0, -1):
        for i in range(5):
            if p >> i & 1:
                continue
            for ct, rem, mu in product(range(2), range(32), range(2)):
                inside = p.bit_count()*ct+rem.bit_count()
                assert inside < 10
                code = 'MU1_INSIDE_BELOW10' if mu else 'MU0_TOTAL_BELOW10'
                controls.add((p, i, ct, rem, mu, inside, 5*mu+inside, code))
    assert len(controls) == 9600 and controls == {tuple(v) for v in f['all9600_exact_original_mu_inside_total_point_controls']}
    characters, compatible, live = set(), 0, 0
    for n0 in range(11):
        for n1 in range(11-n0):
            for n2 in range(11-n0-n1):
                n3 = 10-n0-n1-n2
                weights = (n1+n3, n2+n3, n1+n2)
                ok = min(weights) >= 6
                characters.add((n0, n1, n2, n3, *weights, ok))
                if ok:
                    compatible += 1
                    live += math.factorial(10)//math.prod(math.factorial(n) for n in [n0, n1, n2, n3])
    assert characters == {tuple(v) for v in f['all286_complete_ten_slot_E_character_count_controls']}
    assert (len(characters), compatible, live) == (286, 7, 38850)
    scalar = {(k, r, n) for k, r, n in product(range(6, 9), range(1, 4), range(5))
              if n <= 10-k and k+2*n >= 12}
    assert scalar == {tuple(v) for v in f['all_scalar_k_rank_F0_activity_necessities']}
    assert f['same_original_B_floor_on_all_three_E_points'] == 6
    return dict(exact_original_support_maps=462, unchanged_original_point_controls=9600,
                all_character_count_profiles=286, compatible_labeled_character_words=38850)


def binary_controls(d, canonical):
    b = d['universal_binary_kernel_and_projection_interfaces']
    LS, rows, fibers = canonical['root']
    pi = lambda M: sum(sum((M >> (4*i+j) & 1) << k for k, j in enumerate([0, 1, 3])) << (3*i) for i in range(4))
    projected = {pi(M) for M in LS}
    assert len(projected) == 64
    planes = {frozenset(G.span([a, c])) for a, c in combinations(range(1, 8), 2)}
    assert len(planes) == 7
    cube = list(range(8, 16))
    assert G.combo(cube, 255) == 0
    for j, k in product(range(4), repeat=2):
        assert sum((a >> j & 1)*(a >> k & 1) for a in cube) % 2 == 0
    for linear in product(range(7, -1, -1), repeat=4):
        value = 0
        for a in cube:
            value ^= outer(a, G.combo(linear, a), 3)
        assert value == 0
    seen, allowed = set(), set()
    for r in b['all49_projected_two_plane_v_containment_controls']:
        plane = frozenset(G.span(r['full_B0_basis']))
        v = r['third_v_mod_f']
        key = (plane, v)
        assert key not in seen and plane in planes and 1 <= v < 8
        seen.add(key)
        ok = all(outer(a, v, 3) in projected for a in plane)
        assert r['contained'] == ok
        if ok:
            allowed.add((plane, v))
            assert r['positive_noncontainment_witness'] == []
        else:
            matrix, ff = r['positive_noncontainment_witness']
            assert matrix in {outer(a, v, 3) for a in plane}
            assert all(G.dot(ff, m) == 0 for m in projected) and G.dot(ff, matrix) == 1
    assert len(seen) == 49
    assert allowed == {(frozenset([0, 1, 2, 3]), 1), (frozenset([0, 2, 4, 6]), 2),
                       (frozenset([0, 1, 4, 5]), 4)}
    d1_keys, expected_d1 = set(), set()
    four_words = set()
    for plane in planes:
        ell, = [v for v in range(1, 8) if all(not G.dot(v, a) for a in plane)]
        for k in range(6, 9):
            for chosen in combinations(cube, k):
                layers = [[a for a in chosen if G.dot(ell, a) == bit] for bit in range(2)]
                if k == 6 and list(map(len, layers)) == [3, 3]:
                    expected_d1.add((plane, chosen))
                for bit, layer in enumerate(layers):
                    if len(layer) == 4:
                        word = sum(1 << chosen.index(a) for a in layer)
                        assert not G.combo(chosen, word)
                        four_words.add((plane, ell, chosen, bit, word))
    for r in b['all112_exact_D1_B0_relation_isomorphisms']:
        plane = frozenset(G.span(r['full_B0_basis']))
        chosen = tuple(r['actual_six_y_one_middle_points'])
        key = (plane, chosen)
        assert key not in d1_keys and key in expected_d1
        d1_keys.add(key)
        ell = r['ell']
        assert all(not G.dot(ell, a) for a in plane)
        word_map = dict(r['all3_exact_original_D1_relation_words'])
        assert set(word_map) == plane-{0}
        assert G.rank(word_map.values()) == 2
        for a, word in word_map.items():
            assert not G.combo(chosen, word)
            assert G.combo([v if G.dot(ell, v) else 0 for v in chosen], word) == a
        for a, c in product(plane-{0}, repeat=2):
            if a != c:
                assert word_map[a] ^ word_map[c] == word_map[a ^ c]
    assert d1_keys == expected_d1 and len(d1_keys) == 112
    published_four = {(frozenset(G.span(p)), ell, tuple(pts), bit, word)
                      for p, ell, pts, bit, word in b['all_complete_four_point_layer_relations']}
    assert published_four == four_words
    generic = {tuple(r['distinct_y_one_points']): r for r in b['all37_distinct_y_one_subset_rank_and_kernel_controls']}
    expected = {pts for k in range(6, 9) for pts in combinations(cube, k)}
    assert set(generic) == expected and len(generic) == 37
    for chosen, r in generic.items():
        own = kernel_of_columns(chosen, 4)
        assert r['rank'] == G.rank(chosen) == 4
        assert G.span(own) == G.span(r['all_relation_basis'])
    repeated = {(bb, m, dd, fd, ok) for bb, m, dd, fd, ok in b['all150_repetition_subspace_and_actual_fiber_dimension_controls']}
    expected_repeated = set()
    for bb, m in product(range(1, 16), range(1, 11)):
        dd = len(kernel_of_columns([bb]*m, 4))
        fd = G.rank(fibers[str(bb)])
        assert dd == m-1
        expected_repeated.add((bb, m, dd, fd, m <= fd+1))
    assert repeated == expected_repeated and len(repeated) == 150
    return dict(all_linear_affine_cube_maps=4096, projected_plane_vector_controls=49,
                independently_derived_D1_isomorphisms=112, all_y_one_subsets=37,
                repetition_dimension_controls=150, exact_complete_four_point_layers=len(four_words))


def final_relations(d, canonical):
    f = d['exact_final_shared_original_column_scalar_witnesses']
    LS, rows, fibers = canonical['root']
    B0 = [2, 4, 4, 6]
    D0 = G.span(kernel_of_columns(B0, 4))-{0}
    assert len(D0) == 3
    def image(B, C, word):
        out = 0
        for j, (bb, cc) in enumerate(zip(B, C)):
            if word >> j & 1:
                out ^= outer(bb, cc)
        return out
    own = set()
    for C in product(range(15, -1, -1), repeat=4):
        images = {image(B0, C, w) for w in D0}
        if images <= LS and len(images) == 3 and 0 not in images:
            own.add(C)
    records = {tuple(r['all4_original_c_words']): r for r in f['all32_exact_original_F0_injective_full_readouts']}
    assert set(records) == own and len(own) == 32
    for C, r in records.items():
        assert C[1] ^ C[2] == 8 and C[0] ^ C[3] == 1
        assert r['original_two_D0_images'] == [image(B0, C, 6), image(B0, C, 11)]
        norm = [c ^ C[3] for c in C]
        assert norm == r['exact_normalized_same_original_c_words']
        assert C[3] == r['common_gauge_C6']
        zero = r['original_duplicate4_zero_slot']
        assert zero in [1, 2] and norm[zero] == norm[3] == 0
        assert norm[0] == 1 and norm[3-zero] == 8
    assert G.span(f['first_exceptional_actual_full_F1_image_basis']) == {0, outer(1, 8), outer(4, 8), outer(5, 8)}
    assert G.span(f['first_exceptional_actual_full_F1_image_basis']) <= LS
    expected_repeat = set()
    for n1, n4, n5 in product(range(5), repeat=3):
        if n1+n4+n5 == 4 and n1 <= 1 and n4+n5 >= 3 and n4 <= 2 and n5 <= 2:
            expected_repeat.add(tuple([1]*n1+[4]*n4+[5]*n5))
    assert {tuple(r['original_F0_multiset']) for r in f['all3_first_exceptional_F0_repetition_controls']} == expected_repeat
    for r in f['all3_first_exceptional_F0_repetition_controls']:
        b = r['original_repeated_middle']
        assert r['original_F0_multiset'].count(b) >= 2 and fibers[str(b)] == [8]
    published = {tuple(r[:4]): r for r in f['all8192_shared_v0_same_original_layer_positive_witnesses']}
    expected = set(product([8, 10, 12, 14], [9, 11, 13, 15], range(8), range(64)))
    assert set(published) == expected and len(published) == 8192
    positive = 0
    for key in sorted(expected, reverse=True):
        m0, m1, vword, tword = key
        pts = [b for b in range(8, 16) if b not in [m0, m1]]
        v0 = G.combo([1, 2, 8], vword)
        C1 = [v0 ^ (2 if b & 1 else 0) ^ (4 if tword >> j & 1 else 0) for j, b in enumerate(pts)]
        failures = {}
        for i, j in combinations(range(6), 2):
            if pts[i] & 1 != pts[j] & 1:
                continue
            diff = pts[i] ^ pts[j]
            M = outer(pts[i], C1[i]) ^ outer(pts[j], C1[j]) ^ (outer(2, 1) if diff & 2 else 0)
            if M not in LS:
                failures[i, j] = M
        assert failures
        r = published[key]
        i, j, matrix, ff = r[4:8]
        assert failures[i, j] == matrix
        assert G.dot(ff, matrix) == 1 and all(G.dot(ff, M) == 0 for M in LS)
        for zero, word in zip([1, 2], r[8:10]):
            C0 = [1, 0, 8, 0] if zero == 1 else [1, 8, 0, 0]
            B, C = B0+pts, C0+C1
            assert G.combo(B, word) == 0
            assert image(B, C, word) == matrix and G.dot(ff, image(B, C, word)) == 1
            positive += 1
    assert positive == 16384
    assert f['all65536_full_F0_C_words_checked'] and f['full_shared_v0_after_original_F0_gauge_retained']
    assert not f['unconstrained_ten_column_C_model_enumeration_used']
    return dict(all_original_F0_C_words=65536, exact_injective_F0_readouts=32,
                complete_shared_v0_and_t_controls=8192, positive_original_relation_images=positive)


def transports(d, T, sem):
    p = d['all_physical_same_original_transports']
    own = {sum(g[i] << i for i in range(9)): (g, gi) for g, gi in G.gl3()}
    published = {r['actual_GL3_matrix']: r for r in p['all168_actual_ordered_Cartan_pair_input_inverse_full_dual_maps']}
    assert set(own) == set(published) and len(own) == 168
    roles, bindings = set(), 0
    for packed, (g, gi) in own.items():
        r = published[packed]
        assert sum(gi[i] << i for i in range(9)) == r['actual_inverse_GL3_matrix']
        forward = [G.coord(G.mm(G.mm(g, G.mat(a)), gi)) for a in U8]
        back = [G.coord(G.mm(G.mm(gi, G.mat(a)), g)) for a in U8]
        images = [G.combo(forward, a) for a in range(256)]
        inverse = [G.combo(back, a) for a in range(256)]
        dual = [sum(G.dot(c, inverse[a]) << j for j, a in enumerate(U8)) for c in range(256)]
        assert images == r['full_input_map'] and inverse == r['full_inverse_input_map']
        assert dual == r['full_same_original_covector_map']
        assert all(inverse[images[a]] == a for a in range(256))
        for a, b, c in product(U8, repeat=3):
            assert G.dot(T[images[a]][images[b]], images[c]) == G.dot(T[a][b], c)
        for c, a in product(range(256), U8):
            assert G.dot(dual[c], images[a]) == G.dot(c, a)
        x, y = images[X], images[128]
        assert (r['actual_source'], r['actual_tight_y']) == (x, y)
        roles.add((x, y))
        assert r['all3_original_Ky_line_images'] == [dual[b] for b in [2, 16, 18]]
        assert len(r['all3_same_original_physical_U_R_bindings']) == 3
        for binding in r['all3_same_original_physical_U_R_bindings']:
            b = binding['canonical_Ky_line']
            assert b in [2, 16, 18] and binding['actual_full_Ky_line'] == dual[b]
            target = G.span([dual[1], dual[4], dual[b]])
            assert G.span(binding['actual_full_CG_U_basis']) == target
            assert G.span(binding['actual_full_R_basis']) == G.ann(target)
            assert {images[a] for a in G.ann([1, 4, b])} == G.ann(target)
            assert binding['source_selected_other_roles'] == ['oldA', 'oldB', 'oldC']
            assert binding['original_I_H_G_slot_sets'] == [list(range(5)), list(range(5, 15)), [15, 16, 17]]
            bindings += 1
    actual = {(x, y) for x, y in product(sem, repeat=2) if x != y and T[x][y] == 0 and x ^ y in sem}
    assert roles == actual and len(roles) == 168 and bindings == 504
    tr = p['actual_full_matrix_transpose_map']
    matrix_transpose = lambda m: tuple(m[3*j+i] for i in range(3) for j in range(3))
    forward = [G.coord(matrix_transpose(G.mat(a))) for a in U8]
    images = [G.combo(forward, a) for a in range(256)]
    dual = [sum(G.dot(c, images[a]) << j for j, a in enumerate(U8)) for c in range(256)]
    assert tr['full_input_map'] == tr['full_inverse_map'] == images
    assert tr['full_original_covector_map'] == dual
    assert images[X] == X and images[128] == 128 and dual[2] == 16 and dual[18] == 18
    for a, b, c in product(U8, repeat=3):
        assert G.dot(T[images[a]][images[b]], images[c]) == G.dot(T[a][b], c)
    for c, a in product(range(256), U8):
        assert G.dot(dual[c], images[a]) == G.dot(c, a)
    perms = p['all6_original_family_role_permutations']
    assert {tuple(v) for v in perms} == set(permutations(range(3)))
    for perm in perms:
        for args in product(U8, repeat=3):
            a, b, c = [args[j] for j in perm]
            assert G.dot(T[a][b], c) == G.dot(T[args[0]][args[1]], args[2])
    return dict(actual_full_GL3_input_inverse_dual_maps=168, full_physical_ordered_Cartan_roles=168,
                exact_original_U_R_Ky_bindings=504, tensor_coefficients=168*512,
                full_dual_pairings=168*2048, actual_transpose_tensor_and_dual_checks=512+2048,
                all_six_original_family_permutation_coefficient_checks=6*512)


def main():
    start = time.monotonic()
    for n, h in ANCHORS.items():
        assert sha(H/n) == h, n
    d = json.loads((H/'data.json').read_text())
    verification = json.loads((H/'verification.json').read_text())
    assert d['source_sha256'] == verification['source_sha256'] == ANCHORS['verify.py']
    assert d['proof_sha256'] == verification['proof_sha256'] == ANCHORS['README.md']
    assert verification['data_sha256'] == ANCHORS['data.json']
    assert verification['exact_counts'] == d['exact_counts']
    ordinary_path = ROOT/'results/sl3_F_2'/H.name/'ordinary_replay.json'
    ordinary_hash = '78e34b0a8e3c8b0a437296459812318c5b145846a6ec875562a8dc7cee56f861'
    assert sha(ordinary_path) == ordinary_hash
    ordinary = json.loads(ordinary_path.read_text())
    assert ordinary['status'] == 'UNCHANGED_ORDINARY_COMPLETE_PAYLOAD_JSON_ROUNDTRIP_AND_SEMANTIC_RECEIPT_PASS'
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['exact_counts'] == d['exact_counts']
    for n, h in ordinary['frozen_sha256'].items():
        assert ANCHORS[n] == h
    tree = ast.parse((H/'verify.py').read_text())
    seed = next(ast.literal_eval(node.value) for node in tree.body if isinstance(node, ast.Assign)
                and any(isinstance(t, ast.Name) and t.id == 'PINS' for t in node.targets))
    seed[str((H/'dependency_graph.py').relative_to(ROOT))] = ANCHORS['dependency_graph.py']
    assert seed == d['immutable_dependencies']
    # This helper parses the dependency resolver's alias assignments as data only.
    provenance = P.audit(ROOT, seed, d['declared_dependency_graph'], H/'dependency_graph.py')
    interfaces = d['completed_negative_interfaces']
    assert interfaces['original_source_selected_other_roles'] == ['A', 'B', 'C']
    assert interfaces['SEM_full_decomposition_radical_live_lower'] == 13
    assert interfaces['precise_mu1_inside_H_lower_bound'] == interfaces['precise_zero_mu_other_C_point_lower_bound'] == 10
    assert not interfaces['SEM_intrinsic_restriction_rank13_claim']
    assert not interfaces['constituent_negative_verifiers_executed']
    assert interfaces['selected_own_B_point_lower_bound'] is None
    assert d['complete_Cartan_J2_three_G_tight4_seven_original_factor_exclusion']
    assert d['no_ten_column_model_or_exploratory_negative_input_used']
    assert not d['source5_or_two_G_negative_used_as_premise']
    assert d['all_original_zero_repeated_columns_full_lifts_and_common_gauge_retained']
    assert not d['actual_GL4_tensor_symmetry_claim']
    assert not d['noncommuting_J2_or_whole_H10_or_global_rank_claim']
    assert not d['actual_Lean_or_production_admission_claim'] and not d['extension_field_claim']
    T = G.actual()
    roles, Nx, sem = domains(d, T)
    source = source_frames(d, T, roles, Nx)
    canonical, cross = cross_checks(d, T, roles)
    floors = floor_controls(d)
    binary = binary_controls(d, canonical)
    final = final_relations(d, canonical)
    physical = transports(d, T, sem)
    for n, h in ANCHORS.items():
        assert sha(H/n) == h, n
    assert sha(ordinary_path) == ordinary_hash
    result = dict(
        status='INDEPENDENT_COMPLETE_CARTAN_J2_THREE_G_TIGHT4_SEVEN_ORIGINAL_FACTOR_CALIBRATION_PASS',
        audit_source_sha256=sha(__file__), subject_hashes=ANCHORS,
        ordinary_complete_payload_anchor_sha256=ordinary_hash,
        declared_dependency_graph=provenance, source_reconstruction=source,
        changed_basis_actual_cross_check=cross, exact_original_floor_controls=floors,
        complete_binary_kernel_and_projection_checks=binary,
        all_final_shared_original_relations=final, full_physical_transports=physical,
        literal_matrix_and_cross_bases_independent_of_subject_implementation=True,
        previous_owned_helpers_reused_only_as_pure_matrix_and_BFS_Kahn_functions=True,
        all_zero_repeated_columns_symbolic_full_lifts_and_one_common_gauge_retained=True,
        no_subject_helper_or_negative_verifier_imported=True,
        primary_or_constituent_negative_execution=False, compiler_or_solver_calls=0,
        all_subject_frozen_bytes_preserved=True, complete_precise_tight4_seven_scope_only=True,
        noncommuting_J2_whole_H10_global_actual_Lean_or_production_claim=False,
        extension_field_claim=False, seconds=time.monotonic()-start)
    dest = H/'independent_verification.json'
    assert not dest.exists()
    dest.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
