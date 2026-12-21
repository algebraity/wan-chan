"""Full original AH liveness, fresh full-third quotient, same-G fibers.

Full C_G rank two is a DERIVED residual fact, never an initial assumption.
"""
from collections import Counter

X, W, UNITS = 64, [1, 4, 64, 128], [1 << i for i in range(8)]


def point_geometry(A, L, matrices, T, sem_instances):
    slices, radicals = [], []
    for v in range(1, 256):
        rows = [T[v][u] for u in UNITS]
        r = L.rank(rows)
        minor = L.positive_minor(rows, 8)
        assert L.check_minor(rows, 8, minor) == r and r >= 4
        wb, nb = L.kernel(rows, 8), L.basis(rows)
        assert len(wb)+r == 8 and all(not L.dot(c, u) for c in nb for u in wb)
        square = A.mul(matrices[v], matrices[v])
        typ = 'SEM' if square == matrices[v] else ('FLAG' if square == 0 else 'OTHER')
        slices.append(dict(point=v, rank=r, radical_basis=wb, full_image_basis=nb,
                           positive_actual_rank_minor=minor, type=typ))
        if typ in ('SEM', 'FLAG'):
            assert r == len(wb) == 4
            if typ == 'SEM':
                for mode in range(3):
                    inst = sem_instances[v, mode]
                    assert inst['necessary_live_lower'] == 13
                    assert set(L.span(inst['radical_basis'])) == set(L.span(wb))
            radicals.append(dict(point=v, type=typ, W=wb, N_basis=nb,
                                 known_zero_limit=5 if typ == 'SEM' else 4))
    assert Counter(r['type'] for r in radicals) == {'SEM': 28, 'FLAG': 21}
    radicals.sort(key=lambda r: (r['type'] != 'SEM', r['point']))
    return slices, radicals


def radical_failure(L, AH, radicals):
    for radical in radicals:
        zeros = [i for i, a in enumerate(AH) if all(not L.dot(a, u) for u in radical['W'])]
        need = radical['known_zero_limit']+1
        if len(zeros) >= need:
            return dict(point=radical['point'], type=radical['type'],
                        same_original_H_indices=zeros[:need], unknown_I_G_may_all_be_live=True)
    return None


def same_G(L, T, AH, bs, domain, radicals, slices):
    products = [L.outer(a, b, 4) for a, b in zip(AH, bs)]
    assert not L.lin(products, 2047)
    kh = L.pivots(products)
    khminor = L.positive_minor(products, 32)
    assert L.check_minor(products, 32, khminor) == len(kh)
    solve_kh = L.row_solver(products)
    basis_sources = [solve_kh(v) for v in kh.values()]
    assert all(L.lin(products, c) == v for c, v in zip(basis_sources, kh.values()))
    quotient = [L.reduce(1 << i, kh) for i in range(32)]
    assert L.rank(quotient) == 32-len(kh)
    assert all(not L.reduce(v, kh) for v in products)
    Z = [sum(L.dot(T[a][w], c) << (4*i+k) for i, a in enumerate(UNITS) for k, w in enumerate(W))
         for c in UNITS]
    projected = [L.reduce(z, kh) for z in Z]
    assert all(not L.lin(projected, r) for r in domain['R_basis'])
    positive_residual = L.positive_minor(projected, 32)
    assert L.check_minor(projected, 32, positive_residual) == 2
    # This is the first use of actual residual rank TWO: any original G2
    # completion now has independent full C_G spanning the containing Q.
    Q = domain['Q_basis']
    sections = [next(v for v in range(256) if sum(L.dot(v, q) << i for i, q in enumerate(Q)) == w)
                for w in (1, 2)]
    targets = [L.lin(projected, v) for v in sections]
    assert L.rank(targets) == 2
    assert all(projected[i] == L.lin(targets, sum(((q >> i) & 1) << k for k, q in enumerate(Q)))
               for i in range(8))
    targets.append(targets[0] ^ targets[1])
    rank_by_point = {r['point']: r['rank'] for r in slices}
    pairs = [v for v in range(1, 256) if not v & X]
    h_live = {v: sum(L.dot(a, v) for a in AH) for v in pairs}
    critical_pairs = []
    for v in pairs:
        s = rank_by_point[v]+rank_by_point[v ^ X]
        need = (s-4)//2-h_live[v]
        assert need <= 2
        if need == 2:
            critical_pairs.append(v)
    critical_radicals = []
    for rad in radicals:
        zeros = [i for i, a in enumerate(AH) if all(not L.dot(a, u) for u in rad['W'])]
        assert len(zeros) <= rad['known_zero_limit']
        if len(zeros) == rad['known_zero_limit']:
            critical_radicals.append(rad)
    first_candidates = [a for a in range(1, 256) if not a & X]
    good, rejections = [], []
    for a in first_candidates:
        witness = None
        for rad in critical_radicals:
            if all(not L.dot(a, u) for u in rad['W']):
                witness = [a, 0, rad['point']]
                break
        if witness is None:
            for v in critical_pairs:
                if not L.dot(a, v):
                    assert 5+2*(h_live[v]+L.dot(a, v)+1) < rank_by_point[v]+rank_by_point[v ^ X]
                    witness = [a, 1, v]
                    break
        if witness is None:
            good.append(a)
        else:
            rejections.append(witness)
    assert sorted(good+[r[0] for r in rejections]) == first_candidates
    fibers = [[] for _ in range(3)]
    for a in good:
        for b in range(1, 16):
            value = L.reduce(L.outer(a, b, 4), kh)
            for i, target in enumerate(targets):
                if value == target:
                    fibers[i].append([a, b])
    assert sum(bool(f) for f in fibers) <= 1
    labels = [[[0, 1], [Q[0], Q[1]]],
              [[0, 2], [Q[0] ^ Q[1], Q[1]]],
              [[1, 2], [Q[0] ^ Q[1], Q[0]]]]
    return dict(exact_KH_basis=list(kh.values()), KH_basis_original_H_words=basis_sources,
                positive_exact_KH_rank_minor=khminor, exact_quotient_all32_units=quotient,
                actual_full_third_slices=projected, positive_actual_residual_rank_two=positive_residual,
                full_CG_rank_two_DERIVED_here=True, no_initial_CG_rank_assumption=True,
                actual_Q_sections=sections, three_quotient_directions=targets,
                exact_direction_full_CG_label_pairs=labels,
                individual_first_rejections=rejections, rejection_route_0_radical_1_pair=True,
                complete_allowed_first_covectors=good, all3_complete_permissible_product_fibers=fibers,
                complete_original_factor_domain=1905,
                explicit_admissible_product_checks=15*len(good),
                rejected_a_witness_applies_to_all15_middle_values=True,
                at_most_one_direction_nonempty=True,
                no_selected_B_FLAG_no5_or_H10_or_AH6_negative_used=True)
