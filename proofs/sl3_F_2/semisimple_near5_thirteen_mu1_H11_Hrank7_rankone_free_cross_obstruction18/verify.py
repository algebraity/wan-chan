"""Clean proof-first original H11/AH7 rank-one-free certificate construction.

No exploratory file, negative producer or solver is imported or executed.
The full proof and both mathematical reviews preceded these sources.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import hashlib
import importlib.util
import json
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BINDINGS = '90f82a859e378aa313d6cf86f0e3d01d3677611dc55c28d08f81bbc24b826d5b'
ARITHMETIC = 'b489769b34323c517f89849af6468c410d0f504850d6e4376ae79dcf52ef98b7'
LINEAR = '5ec9235218e5dafb54cccd09ee21964e8fdfba0e827849a4aa4c5f56455e2dd8'
GRAPH = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
X, W, UNITS = 64, [1, 4, 64, 128], [1 << i for i in range(8)]
SEM = 'semisimple_minimal12_exclusion18'
FLAG = 'lean/sl3_F_2/flag_near5_exclusion18/'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def load(name, p):
    spec = importlib.util.spec_from_file_location(name, p)
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


def authenticate():
    assert sha(HERE/'completed_inputs.json') == BINDINGS
    m = read(HERE/'completed_inputs.json')
    pins = dict(m['immutable_dependencies'])
    pins[str((HERE/'completed_inputs.json').relative_to(ROOT))] = BINDINGS
    for p, h in pins.items():
        assert sha(ROOT/p) == h, p
    for f, h in [('arithmetic.py', ARITHMETIC), ('linear.py', LINEAR), ('dependency_graph.py', GRAPH)]:
        assert sha(HERE/f) == h
    assert set(m['packages']) == {SEM}
    home = ROOT/'proofs/sl3_F_2'/SEM
    data, primary, peer = [read(home/f) for f in ['data.json', 'verification.json', 'independent_audit.json']]
    parent = read(ROOT/'results/sl3_F_2'/SEM/'parent_audit.json')
    anchors = m['packages'][SEM]
    assert sha(home/'verify.py') == anchors['source_sha256']
    assert sha(home/'data.json') == primary['data_sha256'] == anchors['data_sha256']
    assert primary.get('source_sha256', primary.get('verifier_sha256')) == anchors['source_sha256']
    assert peer.get('subject_data_sha256', peer.get('data_sha256')) == anchors['data_sha256']
    assert peer.get('subject_source_sha256', peer.get('primary_source_sha256')) == anchors['source_sha256']
    assert peer.get('audit_source_sha256', peer.get('independent_source_sha256')) == anchors['peer_source_sha256']
    assert primary['status'].endswith('PASS') and peer['status'].endswith('PASS')
    assert parent['status'] == 'MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
    assert parent['mathematical_argument_read_and_reviewed'] and parent['frozen_receipts_preserved']
    assert parent['semantic_receipts_unchanged']
    semantic = lambda a: {k: v for k, v in a.items() if k != 'seconds'}
    assert semantic(parent['primary']) == semantic(primary) and semantic(parent['independent']) == semantic(peer)
    for f, h in parent['pins'].items():
        assert pins[str((home/f).relative_to(ROOT))] == h
    assert len(data['all84_ownSEM_live13_instances']) == 84
    assert not data['ordinary_SEM_restriction_rank13_claim'] and not data['solver_result_used_as_premise']
    formal = read(ROOT/(FLAG+'actual_verification.json'))
    fp = read(ROOT/'results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json')
    theorem = 'Sl3Rank.Sl3.FlagNoFive.all_radical_lives_ge_fourteen'
    assert formal['status'] == 'ACTUAL_UNIVERSAL_NO_FLAG_FIVE_AND_FLAG_LIVE_FOURTEEN_LEAN_VERIFIED'
    assert theorem in formal['theorems'] and m['actual_FLAG_live14_theorem'] == theorem
    assert formal['formal_source_hashes'][FLAG+'Main.lean'] == pins[FLAG+'Main.lean']
    assert formal['axiom_count'] == len(fp['qualified_axioms']) == 74
    assert set(formal['qualified_axioms']) == set(fp['qualified_axioms'])
    assert formal['new_native_premises'] == fp['new_native_premises'] == 0
    assert fp['actual_no_FLAG_five_complete'] and fp['original_frozen_composition_receipt_preserved']
    main = (ROOT/(FLAG+'Main.lean')).read_text()
    assert '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)' in main
    assert 'theorem all_radical_lives_ge_fourteen' in main
    graph = load('rankfree_provenance', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'] and graph['all_transitive_shortcuts_redundant'], graph['errors']
    return pins, data, graph


def membership(L, T, rec):
    """Return universal positive certificates or the unique full original AH."""
    bs, actual, lb = rec['B'], rec['actual_first_images'], rec['L_basis']
    D = L.kernel([sum(((b >> k) & 1) << i for i, b in enumerate(bs)) for k in range(4)], 11)
    ann = L.kernel(lb, 24)
    assert len(D) == 7 and len(ann) == 17
    blocks = [[sum(L.dot(f, L.outer(b, 1 << k, 6)) << k for k in range(6)) for b in bs] for f in ann]
    rows = [sum(blocks[z][i] << (6*i) for i in range(11) if d >> i & 1)
            for d in D for z in range(17)]
    assert len(rows) == 119 and all(0 <= v < 1 << 66 for v in rows)
    solutions = L.kernel(rows, 66)
    def images(c):
        return [L.lin([L.outer(b, (c >> (6*i)) & 63, 6) for i, b in enumerate(bs)], d) for d in D]
    maps = [images(c) for c in solutions]
    union = L.basis(v for values in maps for v in values)
    assert len(union) <= 7 and all(not L.dot(v, f) for v in union for f in ann)
    certificate = dict(original_D_basis=D, actual_ann_L_basis=ann)
    if len(union) < 7:
        ell = next(f for f in L.kernel(union, 24) if any(L.dot(f, v) for v in lb))
        target = next(v for v in lb if L.dot(ell, v))
        solve = L.row_solver(rows)
        masks = []
        for d in D:
            row = sum(sum(L.dot(ell, L.outer(b, 1 << k, 6)) << k for k in range(6)) << (6*i)
                      for i, b in enumerate(bs) if d >> i & 1)
            mask = solve(row)
            assert 0 <= mask < 1 << 119 and L.lin(rows, mask) == row
            masks.append(format(mask, '030x'))
        certificate.update(route='PROPER_IMAGE', output_separator=ell,
                           actual_nonzero_target=target, all7_membership_row_XOR_masks=masks)
        return certificate, None
    assert len(solutions) == 7
    gauges = [sum((1 << k) << (6*i) for i in range(11)) for k in range(6)]
    assert L.rank(gauges) == 6 and all(not any(images(c)) for c in gauges)
    chosen = next(c for c in solutions if any(images(c)))
    im = images(chosen)
    assert L.rank(gauges+[chosen]) == L.rank(im) == 7
    assert all(not L.dot(c, row) for c in gauges+[chosen] for row in rows)
    minor = L.positive_minor(rows, 66)
    assert L.check_minor(rows, 66, minor) == 59
    solve = L.row_solver(im)
    first_rows = [L.lin(D, solve(v)) for v in actual]
    AH = [sum(((row >> i) & 1) << k for k, row in enumerate(first_rows)) for i in range(11)]
    assert L.rank(AH) == 7 and all(a and not a & X for a in AH)
    assert all(L.lin(im, solve(v)) == v for v in actual)
    assert all(L.lin([L.outer(b, (chosen >> (6*i)) & 63, 6)
                      for i, b in enumerate(bs)], row) == value
               for row, value in zip(first_rows, actual))
    certificate.update(route='UNIQUE_ORIGINAL_AH', all6_common_C_gauges=gauges,
                       nonzero_induced_C_assignment=chosen, positive_E_rank59_minor=minor,
                       positive_induced_map_rank7_minor=L.positive_minor(im, 24),
                       all7_independent_relation_images=im, full_original_AH=AH,
                       all8_original_first_value_rows=first_rows)
    return certificate, AH


def same_G_and_witnesses(L, T, rec, AH, radicals):
    bs, Q, R = rec['B'], rec['Q_basis'], rec['R_basis']
    products = [L.outer(a, b, 4) for a, b in zip(AH, bs)]
    kh = L.pivots(products)
    assert len(kh) == 10 and not L.lin(products, 2047)
    units32 = [L.reduce(1 << i, kh) for i in range(32)]
    assert L.rank(units32) == 22 and all(not L.reduce(v, kh) for v in products)
    Z = [sum(L.dot(T[a][w], c) << (4*i+k) for i, a in enumerate(UNITS) for k, w in enumerate(W)) for c in UNITS]
    projected = [L.reduce(z, kh) for z in Z]
    assert all(not L.lin(projected, r) for r in R)
    sections = [next(v for v in range(256) if sum(L.dot(v, q) << i for i, q in enumerate(Q)) == word) for word in (1, 2)]
    targets = [L.lin(projected, v) for v in sections]
    assert L.rank(targets) == 2
    assert all(projected[i] == L.lin(targets, sum(((q >> i) & 1) << k for k, q in enumerate(Q))) for i in range(8))
    targets.append(targets[0] ^ targets[1])
    fibers = [[] for _ in range(3)]
    for a in range(1, 256):
        if a & X:
            continue
        for b in range(1, 16):
            value = L.reduce(L.outer(a, b, 4), kh)
            for i, target in enumerate(targets):
                if value == target:
                    fibers[i].append([a, b])
    labels = {(0, 1): Q, (0, 2): [Q[0] ^ Q[1], Q[1]], (1, 2): [Q[0] ^ Q[1], Q[0]]}
    variants = []
    for i, j in combinations(range(3), 2):
        for (a, b), (c, d) in product(fibers[i], fibers[j]):
            first, middle = AH+[a, c], bs+[b, d]
            assert all(not v & X for v in first)
            witness = None
            for radical in radicals:
                zero = [k for k, v in enumerate(first) if all(not L.dot(v, u) for u in radical['W'])]
                required = 6 if radical['type'] == 'SEM' else 5
                if len(zero) >= required:
                    witness = dict(kind='RADICAL_LIVENESS', point=radical['point'],
                                   type=radical['type'], radical_basis=radical['W'],
                                   same_original_zero_indices=zero[:required])
                    break
            if witness is None:
                v, w = 133, 197
                live = sum(L.dot(f, v) for f in first)
                assert w == v ^ X and live == 3 and 5+2*live == 11
                minors = []
                for u in [v, w]:
                    rows = [T[u][q] & 63 for q in UNITS[:6]]
                    assert L.rank(rows) == 6
                    minors.append(dict(point=u, rows=list(range(6)), columns=list(range(6)),
                                       square=rows, determinant_F2=1))
                witness = dict(kind='EXACT_ACTIVITY_PAIR', point=v, shifted_point=w,
                               known_live=live, exact_whole_activity_sum=11,
                               positive_actual_slice_minors=minors)
            for swapped in [False, True]:
                order = [1, 0] if swapped else [0, 1]
                fg, bg, cg = [a, c], [b, d], labels[i, j]
                ordered_first = AH+[fg[k] for k in order]
                for unit in range(8):
                    value = 0
                    for k in order:
                        if cg[k] >> unit & 1:
                            value ^= L.reduce(L.outer(fg[k], bg[k], 4), kh)
                    assert value == projected[unit]
                if witness['kind'] == 'RADICAL_LIVENESS':
                    index_map = list(range(11))+[12, 11] if swapped else list(range(13))
                    assert all(not L.dot(ordered_first[index_map[k]], u)
                               for k in witness['same_original_zero_indices'] for u in witness['radical_basis'])
                if witness['kind'] == 'EXACT_ACTIVITY_PAIR':
                    assert sum(L.dot(f, 133) for f in ordered_first) == 3
            variants.append(dict(full_original_A=first, original_b=middle,
                                 coupled_full_CG=labels[i, j], quotient_directions=[i, j],
                                 positive_first_family_witness=witness,
                                 ordered_G_slot_maps=[list(range(13)), list(range(11))+[12, 11]],
                                 whole_G_slot_swap_covers_second_order=True))
    return dict(KH_basis=list(kh.values()), exact_quotient_on_all32_units=units32,
                positive_KH_rank10_minor=L.positive_minor(products, 32),
                full_third_quotient_slices=projected, same_Q_sections=sections,
                independent_directions=targets, complete_rankone_fibers=fibers,
                all_canonical_G_pairs=variants)


def compute():
    pins, sem, graph = authenticate()
    A = load('rankfree_literal_arithmetic', HERE/'arithmetic.py')
    L = load('rankfree_binary_linear', HERE/'linear.py')
    matrices, primitive, T, gram = A.actual()
    sems = [v for v in range(1, 256) if A.mul(matrices[v], matrices[v]) == matrices[v]]
    flags = [v for v in range(1, 256) if A.mul(matrices[v], matrices[v]) == 0]
    assert len(sems) == 28 and len(flags) == 21
    assert set(L.span(W)) == set(L.span(L.kernel([T[X][u] for u in UNITS], 8)))
    radicals = []
    instances = {(r['SEM_input'], r['selected_mode']): r for r in sem['all84_ownSEM_live13_instances']}
    for typ, points in [('SEM', sems), ('FLAG', flags)]:
        for v in points:
            wb = L.kernel([T[v][u] for u in UNITS], 8)
            assert len(wb) == 4
            if typ == 'SEM':
                for mode in range(3):
                    inst = instances[v, mode]
                    assert inst['necessary_live_lower'] == 13
                    assert set(L.span(inst['radical_basis'])) == set(L.span(wb))
            radicals.append(dict(point=v, type=typ, W=wb))
    spaces = L.subspaces4()
    supports, masks = {}, {}
    for n in [9, 11]:
        supports[n] = [sum(1 << (b-1) for b in bs) for bs in combinations(range(1, 16), n)]
        masks[n] = []
        for U in spaces:
            buckets = [0]*8
            for i, support in enumerate(supports[n]):
                buckets[(support & U['support_mask']).bit_count()] |= 1 << i
            above, values = 0, [0]*8
            for k in range(7, -1, -1):
                values[k] = above
                above |= buckets[k]
            assert above == (1 << len(supports[n]))-1
            masks[n].append(values)
    points = [v for v in range(1, 256) if not v & X]
    planes = sorted({tuple(sorted([a, b, a ^ b])) for a, b in combinations(points, 2)})
    assert len(planes) == 2667
    domains, survivor_records, split, support_census = [], [], Counter(), Counter()
    covered_total, total_supports, minor_total = 0, 0, 0
    for qi, Q in enumerate(planes):
        qb = L.basis(Q)
        R = L.kernel(qb, 8)
        actual = [sum(L.dot(T[a][w], c) << (6*i+k) for i, w in enumerate(W) for k, c in enumerate(R)) for a in UNITS]
        lb = L.basis(actual)
        j = len(lb)
        assert j in (5, 6, 7) and len(R) == 6
        fibers = [[] for _ in range(15)]
        for m in L.span(lb):
            rows = [(m >> (6*i)) & 63 for i in range(4)]
            if L.rank(rows) == 1:
                c = next(v for v in rows if v)
                b = sum(bool(v) << i for i, v in enumerate(rows))
                assert m == L.outer(b, c, 6)
                fibers[b-1].append(c)
        free = not any(fibers)
        split[j, free] += 1
        domain = dict(Q_nonzero=list(Q), Q_basis=qb, R_basis=R,
                      actual_first_images=actual, L_basis=lb,
                      positive_L_rank_minor=L.positive_minor(actual, 24),
                      all15_complete_rankone_fibers=fibers, rankone_free=free)
        if free:
            n = j+4
            assert n in (9, 11)
            covered, pool = 0, []
            for ui, U in enumerate(spaces):
                cols = [L.projected(v, U['quotient_rows'], 6) for v in lb]
                rows = [sum(((v >> k) & 1) << i for i, v in enumerate(cols)) for k in range(6*len(U['quotient_rows']))]
                minor = L.positive_minor(rows, j)
                t = L.check_minor(rows, j, minor)
                threshold = len(U['basis'])+j-t
                if threshold < 7:
                    hit = masks[n][ui][threshold]
                    if hit:
                        covered |= hit
                        pool.append([ui, sum(1 << r for r in minor['rows']), sum(1 << c for c in minor['columns'])])
            remaining = ((1 << len(supports[n]))-1) ^ covered
            kept = [supports[n][i] for i in range(len(supports[n])) if remaining >> i & 1]
            assert covered.bit_count()+len(kept) == len(supports[n])
            covered_total += covered.bit_count()
            total_supports += len(supports[n])
            minor_total += len(pool)
            domain.update(positive_capacity_minor_pool=pool, full_support_count=len(supports[n]),
                          surviving_supports=kept, covered_failure_count=covered.bit_count())
            support_census[j, len(kept)] += 1
            for support in kept:
                bs = [b for b in range(1, 16) if support >> (b-1) & 1]
                assert n == 11 and j == 7 and len(bs) == 11 and L.rank(bs) == 4
                rec = dict(domain_index=qi, Q_basis=qb, R_basis=R, B=bs, L_basis=lb, actual_first_images=actual)
                certificate, AH = membership(L, T, rec)
                rec['membership_certificate'] = certificate
                if AH is not None:
                    assert set(Q) == {63, 156, 163}
                    rec['same_original_G_and_positive_witnesses'] = same_G_and_witnesses(L, T, rec, AH, radicals)
                survivor_records.append(rec)
        domains.append(domain)
    assert split == {(5, True): 2, (6, False): 7, (7, True): 1818, (7, False): 840}
    assert total_supports == 2491580 and covered_total == 2490746 and len(survivor_records) == 834
    assert support_census == {(5, 0): 2, (7, 0): 1368, (7, 1): 387, (7, 2): 12,
                             (7, 3): 18, (7, 6): 30, (7, 63): 3}
    proper = [r for r in survivor_records if r['membership_certificate']['route'] == 'PROPER_IMAGE']
    unique = [r for r in survivor_records if r['membership_certificate']['route'] == 'UNIQUE_ORIGINAL_AH']
    assert len(proper) == 780 and len(unique) == 54
    variants = [v for r in unique for v in r['same_original_G_and_positive_witnesses']['all_canonical_G_pairs']]
    witness_counts = Counter(v['positive_first_family_witness']['kind'] for v in variants)
    assert len(variants) == 528 and witness_counts == {'RADICAL_LIVENESS': 510, 'EXACT_ACTIVITY_PAIR': 18}
    # Physical source and full-covector transport is reconstructed below.
    transports = physical_transports(A, L, T, primitive, sems, domains, unique, instances)
    supports_original = []
    for p in range(1, 32):
        for hh in combinations(range(5, 18), 11):
            gg = sorted(set(range(5, 18))-set(hh))
            order = list(range(5))+list(hh)+gg
            assert sorted(order) == list(range(18))
            supports_original.append([p, list(hh), gg, order])
    assert len(supports_original) == 2418
    counts = dict(all_actual_Q=2667, rankone_free_Q=1820, rankone_present_controls=847,
                  all_domain_support_tests=total_supports, positive_capacity_failures=covered_total,
                  positive_capacity_minors=minor_total, surviving_supports=834, proper_image_systems=780,
                  coefficient_row_XOR_certificates=5460, coefficient_scalar_identities=360360,
                  unique_original_AH_maps=54, full_original_G_product_checks=102870,
                  canonical_G_pairs=528, ordered_G_pairs=1056, radical_witnesses=510, pair_witnesses=18,
                  original_P_H11_G2_supports=2418, actual_SEM_sources=28,
                  physical_Q_incidences=74676, physical_rankone_free_Q_incidences=50960,
                  tensor_transport_coefficients=14336, full_dual_pairings=57344, family_mode_coefficients=3072,
                  declared_JSON_vertices=graph['data_nodes'], declared_edges=graph['all_edges'], declared_pins=graph['unique_file_pins'])
    out = dict(scope='Precise binary original mu1 I5/H11/G2, fullAH7/BH4, any containing Q2 with rank-one-free actual cross image only.',
               field='F2', source_sha256=sha(HERE/'verify.py'), proof_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins, declared_dependency_graph=graph,
               literal_matrix_basis=A.BM, all512_actual_tensor_coefficients=primitive, trace_Gram_rows=gram,
               all49_actual_radicals=radicals, all50_middle_U_and_exact_quotients=spaces,
               complete_distinct_supports_9=supports[9], complete_distinct_supports_11=supports[11],
               all2667_actual_cross_domains=domains, all834_membership_systems_and_positive_certificates=survivor_records,
               actual_domain_census={str(k): v for k, v in sorted(split.items())},
               capacity_survivor_census={str(k): v for k, v in sorted(support_census.items())},
               all2418_original_whole_slot_supports=supports_original, all28_actual_transports=transports,
               exact_counts=counts, analytic_SEM13_is_full_decomposition_capacity_not_intrinsic_rank=True,
               formal_FLAG14_inventory_is_historical_not_new_full_Lean_replay=True,
               original_full_lifts_and_common_C_unconstrained=True,
               arbitrary_GL4_tensor_symmetry_used=False, smaller_CG_containing_plane_availability_asserted=False,
               exploratory_or_negative_producer_or_solver_executed=False,
               rankone_present_or_whole_H11_H12_H13_global_Lean_production_excluded=False,
               certified_interval=[18, 19])
    assert out == json.loads(json.dumps(out))
    return out


def physical_transports(A, L, T, primitive, sems, domains, unique, instances):
    gl = [g for g in range(512) if L.rank((g >> (3*i)) & 7 for i in range(3)) == 3]
    inverses3 = {g: next(h for h in gl if A.mul(g, h) == A.mul(h, g) == 273) for g in gl}
    normalizations = {}
    for g in gl:
        gi = inverses3[g]
        units = [A.encode(A.mul(A.mul(g, a), gi)) for a in A.BM]
        normalizations.setdefault(L.lin(units, X), (g, gi, units))
    assert len(gl) == 168 and set(normalizations) == set(sems)
    transports = []
    for center in sorted(normalizations):
        g, gi, units = normalizations[center]
        invunits = [A.encode(A.mul(A.mul(gi, a), g)) for a in A.BM]
        inputs = [L.lin(units, v) for v in range(256)]
        inverse = [L.lin(invunits, v) for v in range(256)]
        covectors = [sum(L.dot(c, inverse[u]) << i for i, u in enumerate(UNITS)) for c in range(256)]
        assert all(inverse[inputs[v]] == v for v in range(256))
        for i, j, k in product(range(8), repeat=3):
            assert L.dot(T[units[i]][units[j]], units[k]) == (primitive[i][j] >> k & 1)
        for c, u in product(range(256), UNITS):
            assert L.dot(covectors[c], inputs[u]) == L.dot(c, u)
        wb = [inputs[w] for w in W]
        bindings = []
        for domain in domains:
            q = [covectors[c] for c in domain['Q_basis']]
            rb = [inputs[r] for r in domain['R_basis']]
            assert L.rank(q) == 2 and L.rank(rb) == 6
            assert all(not L.dot(a, b) for a in q for b in rb) and all(not L.dot(a, center) for a in q)
            actual = [sum(L.dot(T[units[a]][w], c) << (6*i+k) for i, w in enumerate(wb) for k, c in enumerate(rb)) for a in range(8)]
            assert actual == domain['actual_first_images']
            bindings.append([q, rb, domain['rankone_free']])
        witnesses = []
        for rec in unique:
            family = rec['same_original_G_and_positive_witnesses']['all_canonical_G_pairs']
            for variant in family:
                first = [covectors[c] for c in variant['full_original_A']]
                witness = variant['positive_first_family_witness']
                u = inputs[witness['point']]
                if witness['kind'] == 'RADICAL_LIVENESS':
                    radical = [inputs[v] for v in witness['radical_basis']]
                    assert set(L.span(radical)) == set(L.span(L.kernel([T[u][v] for v in UNITS], 8)))
                    assert all(not L.dot(first[i], v) for i in witness['same_original_zero_indices'] for v in radical)
                    if witness['type'] == 'SEM':
                        assert all(instances[u, mode]['necessary_live_lower'] == 13 for mode in range(3))
                    else:
                        assert A.mul(A.lin(A.BM, u), A.lin(A.BM, u)) == 0
                else:
                    v = inputs[witness['shifted_point']]
                    assert u ^ v == center and sum(L.dot(a, u) for a in first) == 3
                    assert L.rank([T[u][a] for a in UNITS]) >= 6 and L.rank([T[v][a] for a in UNITS]) >= 6
                witnesses.append([rec['domain_index'], u, witness['kind']])
        assert len(bindings) == 2667 and len(witnesses) == 528
        transports.append(dict(center=center, conjugator=g, inverse_conjugator=gi,
                               inputs=inputs, inverse_inputs=inverse, covectors=covectors,
                               all2667_same_cross_bindings=bindings, all528_same_first_witness_bindings=witnesses))
    for perm in permutations(range(3)):
        for i, j, k in product(range(8), repeat=3):
            values = [1 << i, 1 << j, 1 << k]
            assert L.dot(T[values[perm[0]]][values[perm[1]]], values[perm[2]]) == (primitive[i][j] >> k & 1)
    return transports


if __name__ == '__main__':
    started = time.monotonic()
    data = compute()
    encoded = json.dumps(data, indent=2)+'\n'
    assert json.loads(encoded) == data
    (HERE/'data.json').write_text(encoded)
    receipt = dict(status='FRESH_ORIGINAL_H11_AH7_RANKONE_FREE_CROSS_OBSTRUCTION_PASS',
                   source_sha256=sha(HERE/'verify.py'), proof_sha256=sha(HERE/'README.md'),
                   data_sha256=sha(HERE/'data.json'), exact_counts=data['exact_counts'],
                   rankone_free_containing_Q_only=True, whole_H11_or_global_rank_claim=False,
                   seconds=time.monotonic()-started)
    (HERE/'verification.json').write_text(json.dumps(receipt, indent=2)+'\n')
    print(json.dumps(receipt, indent=2))
