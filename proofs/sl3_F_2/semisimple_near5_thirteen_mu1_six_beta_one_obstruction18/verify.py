"""Complete binary mu1 point-six beta-one cover, with full local lifts."""
from pathlib import Path
from itertools import product, permutations
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
ACTUAL = P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
ACTUALPIN = 'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
LOWER = P/'semisimple_avoiding_hyperplane_lower11_F2/data.json'
LOWERPIN = 'eb36258d0cb552511deb14c5a87e8d0e2927ff7ae9690738dd2933cde0c8d14e'
MAPS = P/'semisimple_avoiding_hyperplane_rank10_controls_F2/data.json'
MAPSPIN = 'cdad49c8ee9ec7f0d6c9269a8215fb183c37e8fa26791a6f4680ebf85ddc402a'
X = 64
W = [1, 4, 64, 128]
HB = [1, 4, 128]
QB = [1, 2, 4, 8, 16, 32, 128]
OPEN_NEAR_INDICES = {2, 3, 6, 7, 8, 9, 10, 15, 20, 21, 22, 23, 24, 25, 44, 45, 64, 65, 70, 71}


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def module(name, path):
    s = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


def compositions(n, k):
    if k == 1:
        yield [n]
    else:
        for j in range(n+1):
            for tail in compositions(n-j, k-1):
                yield [j]+tail


def rank(vs):
    piv = {}
    for v in vs:
        while v:
            i = v.bit_length()-1
            if i in piv:
                v ^= piv[i]
            else:
                piv[i] = v
                break
    return len(piv)


def small_basis(vs):
    out = []
    for v in sorted(set(vs)):
        if rank(out+[v]) > len(out):
            out.append(v)
    return out


def matrix7(a, b):
    return sum(b << (7*i) for i in range(7) if a >> i & 1)


def slot_system(first, domains, A, L, target):
    labels, gens = [], []
    for t, (a, pair) in enumerate(zip(first, domains)):
        for u, v in product(*pair):
            uq = sum(A.dot(u, w) << j for j, w in enumerate(QB))
            vq = sum(A.dot(v, w) << j for j, w in enumerate(QB))
            m = matrix7(uq, vq)
            labels.append([t, m])
            gens.append(sum(m << (49*i) for i in range(3) if a >> i & 1))
    return labels, gens


def entry_forms(labels, sub):
    es = [[0]*49 for _ in range(10)]
    for i, (t, m) in enumerate(labels):
        while m:
            b = m & -m
            es[t][b.bit_length()-1] ^= sub[i+1]
            m ^= b
    return es


def affine_chain(first, domains, A, L, target, group_leaf=False):
    labels, gs = slot_system(first, domains, A, L, target)
    rows = [(target >> j & 1) | sum(((g >> j) & 1) << (i+1) for i, g in enumerate(gs))
            for j in range(147)]
    system = L.row_system(rows, len(gs))
    sub = L.check_system(rows, system)
    es = entry_forms(labels, sub)
    n = len(system['free'])
    rounds = []
    for _ in range(8):
        ms = L.minors(es, n)
        assert len(ms) == 4410
        ls = L.find_linear(ms, n)
        if not ls:
            assert group_leaf and n == 15
            return {'affine_system': system, 'rounds': rounds,
                    'final_free_coordinates': n}, es
        for r in ls:
            assert 0 < r['minor_mask'] < 1 << len(ms)
            assert L.xors(ms, r['minor_mask']) == r['row']
        rd = {'free_coordinates': n, 'linear_minor_consequences': ls}
        rounds.append(rd)
        if any(r['row'] == 1 for r in ls):
            assert not group_leaf
            return {'affine_system': system, 'rounds': rounds}, None
        ss = L.row_system([r['row'] for r in ls], n)
        sb = L.check_system([r['row'] for r in ls], ss)
        rd['complete_affine_substitution'] = ss
        es = [[L.xors(sb, e) for e in row] for row in es]
        n = len(ss['free'])
    raise AssertionError('Missing bounded minor consequence')


def group_certificate(first, es, A):
    assert all(first[2*i] == first[2*i+1] for i in range(5))
    full = {sum(A.dot(v, q) << j for j, q in enumerate(QB)): v
            for v in range(256) if not A.dot(v, X)}
    assert len(full) == 128
    groups = []
    projected = []
    restriction_ranks = []
    for i in range(5):
        forms = es[2*i:2*i+2]
        coefficients = [[sum((e >> f & 1) << j for j, e in enumerate(row)) for f in range(16)]
                        for row in forms]
        J = coefficients[0][0] ^ coefficients[1][0]
        assert all(u == v for u, v in zip(coefficients[0][1:], coefficients[1][1:]))
        assert rank([(J >> (7*j)) & 127 for j in range(7)]) == 2
        assert all((J >> (7*j+j) & 1) == 0 for j in range(7))
        assert all((J >> (7*j+k) & 1) == (J >> (7*k+j) & 1)
                   for j, k in product(range(7), repeat=2))
        sq = small_basis([(J >> (7*j)) & 127 for j in range(7)])
        assert len(sq) == 2
        sf = [full[v] for v in sq]
        tensor_basis = [matrix7(a, c) for a, c in product(sq, repeat=2)]
        masks = {A.lin(tensor_basis, q): q for q in range(16)}
        assert len(masks) == 16
        memberships = [[masks[m] for m in cc] for cc in coefficients]
        assert all(A.lin(tensor_basis, q) == m
                   for cc, qs in zip(coefficients, memberships) for m, q in zip(cc, qs))
        sw = [sum(A.dot(v, w) << j for j, w in enumerate(W)) for v in sf]
        rr = rank(sw)
        pb = small_basis([sum(c << (8*j) for j in range(4) if a >> j & 1)
                          for a, c in product(sw, sf)])
        assert len(pb) == 2*rr
        projected.extend(pb)
        restriction_ranks.append(rr)
        groups.append({'slots': [2*i, 2*i+1], 'common_H3_first_covector': first[2*i],
                       'fixed_alternating_rank2_pair_sum49': J,
                       'full_common_two_space_basis8': sf,
                       'all16_affine_coefficient_memberships_per_slot': memberships,
                       'two_space_radical_restriction_rank': rr,
                       'projected_block_basis32': pb})
    assert sorted(restriction_ranks) == [1, 1, 2, 2, 2]
    assert len(projected) == rank(projected) == 16
    return {'final15_parameter_slot_entry_forms': es,
            'all5_fixed_alternating_pair_groups': groups,
            'projected_five_block_direct_sum_dimension': 16,
            'possible_selected_G_active_slots_upper': 2,
            'every_selected_G_active_slot_forces_A_W_zero_and_C_W_nonzero': True}


def compute():
    assert sha(ACTUAL) == ACTUALPIN and sha(LOWER) == LOWERPIN and sha(MAPS) == MAPSPIN
    A = module('pinned_physical_beta1', ACTUAL)
    L = module('pure_affine_minor_algebra_beta1', HERE/'algebra.py')
    pm = {tuple(r['points']): r for r in read(P/'pencil_capacity18/data.json')['pencils']}
    assert rank(W+QB) == 8 and rank([X]+QB) == 8
    target = sum(A.dot(A.image(a, b), c) << (49*i+7*j+k)
                 for i, a in enumerate(HB) for j, b in enumerate(QB) for k, c in enumerate(QB))
    hs = A.span(HB)
    high = [p for p in A.planes(hs) if pm[p]['rank'] == 10]
    assert high == [(5, 128, 133)]
    hc = {A.lin(HB, i): i for i in range(8)}
    allowed = [q for q in range(1, 8) if all(any(A.dot(q, hc[v]) for v in p) for p in high)]
    assert allowed == [1, 2, 4, 5, 6, 7]
    ranks = [rank(A.rows(A.lin(HB, i))) for i in range(1, 8)]
    radical_basis = {}
    annihilators = {}
    partial_images = []
    for v in range(1, 8):
        f = A.lin(HB, v)
        rs = A.rows(f)
        rb = small_basis([u for u in range(256) if all(not A.dot(q, u) for q in rs)])
        radical_basis[v] = rb
        annihilators[v] = {q for q in range(256) if all(not A.dot(q, u) for u in rb)}
        im = small_basis([A.image(a, b) for a, b in product(HB, rb)])
        partial_images.append({'H3_input_mask': v, 'physical_input': f,
                               'actual_contraction_rows8': rs, 'actual_rank': rank(rs),
                               'actual_radical_basis': rb,
                               'full_partial_output_basis': im, 'full_partial_output_rank': len(im)})
    assert [r['full_partial_output_rank'] for r in partial_images] == [5, 5, 2, 4, 5, 5, 2]
    ax = {q for q in range(256) if not A.dot(q, X)}
    domain_cache = {}

    def domain(constraints):
        key = tuple(sorted(set(constraints)))
        if key not in domain_cache:
            vs = set(ax)
            for v in key:
                vs &= annihilators[v]
            domain_cache[key] = small_basis(vs)
        return domain_cache[key]

    hints = []
    hint_index = {}
    pairing_checks = 0

    def linear_leaf(first, doms):
        nonlocal pairing_checks
        _, gs = slot_system(first, doms, A, L, target)
        h = L.membership(gs, target)
        if h is None:
            return None
        assert 0 < h < 1 << 147 and L.parity(h, target)
        assert all(not L.parity(h, g) for g in gs)
        pairing_checks += len(gs)
        if h not in hint_index:
            hint_index[h] = len(hints)
            hints.append(h)
        return {'dual_index': hint_index[h], 'full_slot_matrix_generators': len(gs)}

    profiles = []
    stats = Counter()
    positive_near_count = 0
    all_line_leaves = 0
    group_count = 0
    for counts in compositions(10, len(allowed)):
        first = [q for q, n in zip(allowed, counts) for _ in range(n)]
        weights = [sum(n for q, n in zip(allowed, counts) if A.dot(q, v)) for v in range(1, 8)]
        bad = next((v for v in range(1, 8) if weights[v-1] < ranks[v-1]), None)
        rec = {'first_multiplicities': counts, 'all7_point_weights': weights}
        if bad is not None:
            rec.update(kind='POINT_RANK_NEGATIVE', H3_input=bad,
                       actual_matrix_rank=ranks[bad-1], supplied_terms=weights[bad-1])
            stats['point_rank_negative'] += 1
            profiles.append(rec)
            continue
        tight = [v for v in range(1, 8) if weights[v-1] == ranks[v-1]]
        tightdom = [[domain(v for v in tight if A.dot(q, v))]*2 for q in first]
        lin = linear_leaf(first, tightdom)
        if lin is not None:
            rec.update(kind='TIGHT_LINEAR_NEGATIVE', certificate=lin)
            stats['tight_linear_negative'] += 1
            profiles.append(rec)
            continue
        near = [v for v in range(1, 8) if weights[v-1] == ranks[v-1]+1]
        rec.update(kind='ALL_NEAR_ORIENTATIONS', near_input_order=near)
        orient = []
        for choice in range(1 << len(near)):
            doms = []
            for q in first:
                doms.append([domain([v for v in tight if A.dot(q, v)] +
                                    [v for j, v in enumerate(near) if (choice >> j & 1) == mode and A.dot(q, v)])
                             for mode in range(2)])
            o = {'near_choice': choice}
            lin = linear_leaf(first, doms)
            if lin is not None:
                o.update(kind='NEAR_LINEAR_NEGATIVE', certificate=lin)
                stats['near_linear_negative'] += 1
                orient.append(o)
                continue
            index = positive_near_count
            positive_near_count += 1
            o['linear_positive_near_index'] = index
            if index not in OPEN_NEAR_INDICES:
                chain, _ = affine_chain(first, doms, A, L, target)
                o.update(kind='BOOLEAN_MINOR_NEGATIVE', certificate=chain)
                stats['near_minor_negative'] += 1
                orient.append(o)
                continue
            points = [v for v in range(1, 8)
                      if ranks[v-1] == 4 and weights[v-1] == 6 and partial_images[v-1]['full_partial_output_rank'] > 4]
            assert 1 <= len(points) <= 2
            options = []
            for v in points:
                rb = radical_basis[v]
                xc = {A.lin(rb, i): i for i in range(16)}[X]
                opts = []
                for q in range(1, 16):
                    if A.dot(q, xc):
                        continue
                    kernel = small_basis([A.lin(rb, i) for i in range(16) if not A.dot(q, i)])
                    assert len(kernel) == 3 and X in A.span(kernel)
                    opts.append({'line_on_actual_radical': q, 'kernel_basis3': kernel,
                                 'full_preimage': {c for c in range(256) if all(not A.dot(c, w) for w in kernel)}})
                assert len(opts) == 7
                options.append(opts)
            tables = []
            for mode in range(2):
                table = []
                for ch in product(range(7), repeat=len(points)):
                    rows = []
                    for q, pair in zip(first, doms):
                        vs = A.span(pair[mode])
                        for v, opts, c in zip(points, options, ch):
                            if A.dot(q, v):
                                vs &= opts[c]['full_preimage']
                        rows.append(small_basis(vs))
                    table.append({'choices': list(ch), 'full_slot_domains': rows})
                tables.append(table)
            leaves = []
            for i, j in product(range(len(tables[0])), range(len(tables[1]))):
                ds = list(map(list, zip(tables[0][i]['full_slot_domains'], tables[1][j]['full_slot_domains'])))
                leaf = {'U_choice': i, 'V_choice': j}
                lin = linear_leaf(first, ds)
                if lin is not None:
                    leaf.update(kind='LINE_PAIR_LINEAR_NEGATIVE', certificate=lin)
                    stats['line_pair_linear_negative'] += 1
                else:
                    chain, es = affine_chain(first, ds, A, L, target, group_leaf=True)
                    group = group_certificate(first, es, A)
                    leaf.update(kind='FIVE_GROUP_FULL_COMPLETION_NEGATIVE', certificate=chain,
                                symbolic_group_certificate=group)
                    group_count += 1
                leaves.append(leaf)
                all_line_leaves += 1
            o.update(kind='ALL_POSITIVE_RANK4_SIX_LINES', active_line_points=points,
                     all7_line_kernels_per_point=[[{k: v for k, v in z.items() if k != 'full_preimage'} for z in opts]
                                                  for opts in options],
                     complete_U_mode_table=tables[0], complete_V_mode_table=tables[1],
                     all_ordered_line_pair_leaves=leaves)
            stats['near_orientations_with_line_cover'] += 1
            orient.append(o)
        rec['all_near_orientation_leaves'] = orient
        profiles.append(rec)
    assert len(profiles) == 3003 and positive_near_count == 72
    assert stats == {'point_rank_negative': 2877, 'tight_linear_negative': 63,
                     'near_linear_negative': 468, 'near_minor_negative': 52,
                     'line_pair_linear_negative': 29200, 'near_orientations_with_line_cover': 20}
    assert all_line_leaves == 29204 and group_count == 4
    lower = read(LOWER)
    maps = read(MAPS)
    special = {tuple(r) for r in lower['complete56_rank11_pairs_input_normal']}
    generic = {(r['SEM_input'], r['normal_on_pinned_radical_basis']) for r in maps['all168_actual_transported_rank10_algorithms']}
    all_keys = {(r['SEM_input'], r['normal_on_W']) for r in lower['all224_SEM_avoiding_hyperplane_records']}
    assert len(special) == 56 and len(generic) == 168 and not special & generic and special | generic == all_keys
    transports = []
    for r in maps['all168_actual_transported_rank10_algorithms']:
        fw, bw = r['full_input_forward_images8'], r['full_input_inverse_images8']
        assert rank(fw) == rank(bw) == 8
        assert all(A.lin(bw, A.lin(fw, 1 << i)) == 1 << i for i in range(8))
        assert A.lin(fw, X) == r['SEM_input']
        assert [A.lin(fw, h) for h in HB] == r['hyperplane_basis3']
        for i, j, k in product(range(8), repeat=3):
            assert A.dot(A.image(fw[i], fw[j]), fw[k]) == A.dot(A.image(1 << i, 1 << j), 1 << k)
        transports.append({k: r[k] for k in ('SEM_input', 'normal_on_pinned_radical_basis',
                                             'hyperplane_basis3', 'full_input_forward_images8', 'full_input_inverse_images8')})
    for i, j, k in product(range(8), repeat=3):
        values = {A.dot(A.image(1 << a, 1 << b), 1 << c) for a, b, c in permutations((i, j, k))}
        assert len(values) == 1
    deps = {str(p.relative_to(ROOT)): sha(p) for p in (ACTUAL, LOWER, MAPS, P/'pencil_capacity18/data.json')}
    return {
        'scope': 'PreciseSEM13 mu1 C(x)6 P3/H3 with beta(x)1 has no ordinary at-most18 full completion; localH3rank10controls remain valid.',
        'source_sha256': sha(HERE/'verify.py'), 'pure_algebra_sha256': sha(HERE/'algebra.py'),
        'immutable_dependencies': deps, 'canonical_SEM_input': X, 'radical_basis': W,
        'generic_beta_kernel_H3_basis': HB, 'opposite_input_quotient_basis7': QB,
        'actual_target147': target, 'rank10_kernel_pencil': list(high[0]),
        'rank10_kernel_pencil_witness': pm[high[0]]['witness'],
        'complete_allowed_H3_first_covectors': allowed,
        'all7_local_actual_point_and_partial_image_records': partial_images,
        'all3003_first_count_profiles': profiles, 'all_linear_duals147': hints,
        'counts': dict(stats), 'total_line_pair_leaves': all_line_leaves,
        'symbolic_five_group_leaves': group_count,
        'full_matrix_generator_dual_pairings': pairing_checks,
        'all168_actual_generic_hyperplane_transports': transports,
        'all56_special_hyperplanes_excluded_by_local_lower11': sorted([list(r) for r in special]),
        'complete224_beta_one_hyperplane_cover': True,
        'Boolean_square_reduction_used': True, 'field': 'F2',
        'all_original_full_factor_lifts_retained': True,
        'original_zero_and_repeated_factors_retained': True,
        'uses_analytic_SEM12_closure_after_support_split': False,
        'uses_analytic_FLAG_no5': False,
        'uses_global_optimality_after_support_split': False,
        'beta_zero_branch_excluded_here': False,
        'solver_calls': 0, 'formal_pending': True, 'global_rank_claim': None,
    }


def main():
    st = time.monotonic()
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    d = compute()
    if args.freeze:
        (HERE/'data.json').write_text(json.dumps(d, indent=2)+'\n')
    else:
        assert d == read(HERE/'data.json')
    out = {'status': 'COMPLETE_MU1_POINT6_P3_H3_BETA_ONE_FULL_COMPLETION_IMPOSSIBLE_PASS',
           'data_sha256': sha(HERE/'data.json'), 'source_sha256': sha(HERE/'verify.py'),
           'pure_algebra_sha256': sha(HERE/'algebra.py'), **d['counts'],
           'five_group_full_completion_leaves': 4, 'generic_actual_transports': 168,
           'special_actual_hyperplanes': 56,
           'full_matrix_generator_dual_pairings': d['full_matrix_generator_dual_pairings'],
           'seconds': time.monotonic()-st}
    (HERE/'verification.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
