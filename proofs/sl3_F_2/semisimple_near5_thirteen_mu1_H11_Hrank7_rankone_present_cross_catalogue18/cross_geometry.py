"""Literal positive cross geometry and complete nonzero-column capacities.

No theorem producer, exploratory source or stored result is imported.
The full rank-one-present proof and both mathematical reviews precede code.
"""
from itertools import combinations
from collections import Counter

X, W, UNITS = 64, [1, 4, 64, 128], [1 << i for i in range(8)]


def unpack_multiset(word, n):
    assert len(word) == n
    value = int(word, 16)
    out = tuple((value >> (4*i)) & 15 for i in range(n))
    assert all(out) and tuple(sorted(out)) == out
    assert value < 1 << (4*n)
    return out


def pack_multiset(bs):
    assert all(0 < b < 16 for b in bs) and list(bs) == sorted(bs)
    word = format(sum(b << (4*i) for i, b in enumerate(bs)), f'0{len(bs)}x')
    assert unpack_multiset(word, len(bs)) == tuple(bs)
    return word


def middle_spaces(L):
    points = []
    for b in range(1, 16):
        quotient = L.kernel([b], 4)
        assert {v for v in range(16) if all(not L.dot(v, f) for f in quotient)} == {0, b}
        points.append(dict(points=[0, b], basis=[b], quotient_rows=quotient,
                           support_mask=1 << (b-1)))
    spaces = points+L.subspaces4()
    assert len(spaces) == 65 and Counter(len(u['basis']) for u in spaces) == {1: 15, 2: 35, 3: 15}
    return spaces


def capacity_multisets(L, capacities, spaces, n):
    """Try every multiplicity; prune only certified occupancy/suffix bounds."""
    pointcaps = {b: capacities[b-1] for b in range(1, 16)}
    order = sorted(pointcaps, key=lambda b: (-pointcaps[b], b))
    constraints = [set(u['points']) for u in spaces[15:]]
    budgets = list(capacities[15:])
    membership = {b: [j for j, u in enumerate(constraints) if b in u] for b in order}
    suffix = [0]*16
    for i in range(14, -1, -1):
        suffix[i] = suffix[i+1]+pointcaps[order[i]]
    leaves, chosen, nodes = [], [], 0

    def walk(i, left):
        nonlocal nodes
        nodes += 1
        if not left:
            bs = tuple(sorted(chosen))
            assert len(bs) == n and L.rank(bs) == 4
            assert all(sum(b in u['points'] for b in bs) <= cap
                       for u, cap in zip(spaces, capacities))
            leaves.append(bs)
            return
        if i == 15 or suffix[i] < left:
            return
        b, ix = order[i], membership[order[i]]
        top = min(left, pointcaps[b], min(budgets[j] for j in ix))
        assert top >= 0
        for m in range(top, -1, -1):
            if suffix[i+1] < left-m:
                continue
            for j in ix:
                budgets[j] -= m
                assert budgets[j] >= 0
            chosen.extend([b]*m)
            walk(i+1, left-m)
            if m:
                del chosen[-m:]
            for j in ix:
                budgets[j] += m
    walk(0, n)
    assert len(leaves) == len(set(leaves))
    return sorted(leaves), nodes


def catalogue(L, T):
    points = [v for v in range(1, 256) if not v & X]
    planes = sorted({tuple(sorted([a, b, a ^ b])) for a, b in combinations(points, 2)})
    assert len(planes) == 2667
    spaces = middle_spaces(L)
    domains, internal, census = [], {}, Counter()
    total_leaves = total_nodes = 0
    for qi, q in enumerate(planes):
        qb, R = L.basis(q), L.kernel(q, 8)
        assert len(qb) == 2 and len(R) == 6 and X in L.span(R)
        actual = [sum(L.dot(T[a][w], r) << (6*i+k)
                      for i, w in enumerate(W) for k, r in enumerate(R)) for a in UNITS]
        lb = L.basis(actual)
        j = len(lb)
        assert j in (5, 6, 7)
        minor = L.positive_minor(actual, 24)
        assert L.check_minor(actual, 24, minor) == j
        assert all(not L.reduce(v, L.pivots(lb)) for v in actual)
        fibers = [[] for _ in range(15)]
        for m in L.span(lb):
            rows = [(m >> (6*i)) & 63 for i in range(4)]
            if L.rank(rows) == 1:
                c = next(v for v in rows if v)
                b = sum(bool(v) << i for i, v in enumerate(rows))
                assert m == L.outer(b, c, 6)
                fibers[b-1].append(c)
        present = any(fibers)
        census[j, present] += 1
        domain = dict(index=qi, Q_nonzero=list(q), Q_basis=qb, R_basis=R,
                      actual_first_images=actual, L_basis=lb,
                      positive_L_rank_minor=minor,
                      all15_complete_rankone_fibers=fibers, rankone_present=present)
        if present:
            caps, certificates = [], []
            for ui, U in enumerate(spaces):
                cols = [L.projected(v, U['quotient_rows'], 6) for v in lb]
                rows = [sum(((v >> k) & 1) << i for i, v in enumerate(cols))
                        for k in range(6*len(U['quotient_rows']))]
                m = L.positive_minor(rows, j)
                t = L.check_minor(rows, j, m)
                cap = len(U['basis'])+j-t
                caps.append(cap)
                certificates.append([ui, sum(1 << r for r in m['rows']),
                                     sum(1 << c for c in m['columns'])])
                if ui < 15:
                    assert cap == 1+L.rank(fibers[ui])
            leaves, nodes = capacity_multisets(L, caps, spaces, j+4)
            total_leaves += len(leaves)
            total_nodes += nodes
            domain.update(all65_capacity_upper_bounds=caps,
                          all65_positive_quotient_minor_descriptors=certificates,
                          minimal_multisets_packed_hex=[pack_multiset(bs) for bs in leaves],
                          complete_recursive_nodes=nodes)
            internal[qi] = dict(domain=domain, multisets=leaves)
        domains.append(domain)
    assert census == {(5, False): 2, (6, True): 7, (7, False): 1818, (7, True): 840}
    assert len(internal) == 847 and total_leaves == 119371
    assert Counter({j: sum(len(v['multisets']) for v in internal.values()
                           if len(v['domain']['L_basis']) == j) for j in (6, 7)}) == {6: 192, 7: 119179}
    return spaces, domains, internal, dict(census={str(k): v for k, v in sorted(census.items())},
                                          leaves=total_leaves, recursive_nodes=total_nodes)


def orbit_cover(L, T, domains, internal, maps):
    by_q = {tuple(d['Q_nonzero']): i for i, d in enumerate(domains) if d['rankone_present']}
    remaining, records, representative_ids = set(by_q), [], []
    while remaining:
        q = min(remaining)
        ri = by_q[q]
        rec = domains[ri]
        members = {}
        for mi, move in enumerate(maps):
            tq = tuple(sorted(move['covectors'][c] for c in q))
            assert tq in by_q
            members.setdefault(tq, mi)
        assert set(members) <= remaining
        remaining -= set(members)
        bindings = []
        for tq, mi in sorted(members.items()):
            ti, move = by_q[tq], maps[mi]
            target = domains[ti]
            # Coordinates of F^-1(w) in the canonical physical W basis.
            wcoords = {L.lin(W, u): u for u in range(16)}
            wc = [wcoords[move['inverse_inputs'][w]] for w in W]
            bc = [sum(L.dot(b, u) << k for k, u in enumerate(wc)) for b in range(16)]
            rcoords = {L.lin(rec['R_basis'], u): u for u in range(64)}
            rc = [rcoords[move['inverse_inputs'][v]] for v in target['R_basis']]
            assert sorted(bc) == list(range(16))
            def cross(m):
                rows = [(m >> (6*i)) & 63 for i in range(4)]
                return sum(L.dot(L.lin(rows, a), b) << (6*i+k)
                           for i, a in enumerate(wc) for k, b in enumerate(rc))
            assert {cross(m) for m in L.span(rec['L_basis'])} == set(L.span(target['L_basis']))
            moved = sorted(tuple(sorted(bc[b] for b in bs)) for bs in internal[ri]['multisets'])
            assert moved == internal[ti]['multisets']
            assert len(moved) == len(set(moved))
            for b in range(1, 16):
                transformed = {sum(L.dot(c, u) << k for k, u in enumerate(rc))
                               for c in rec['all15_complete_rankone_fibers'][b-1]}
                assert transformed == set(target['all15_complete_rankone_fibers'][bc[b]-1])
            bindings.append(dict(target_domain=ti, actual_map=mi,
                                 middle_covector_map=bc, R_inverse_coordinate_rows=rc,
                                 exact_transported_multiset_count=len(moved)))
        records.append(dict(representative_domain=ri, members=bindings,
                            representative_multiset_count=len(internal[ri]['multisets'])))
        representative_ids.append(ri)
    assert len(records) == 105 and sum(len(r['members']) for r in records) == 847
    assert sum(r['representative_multiset_count'] for r in records) == 17078
    assert sum(r['representative_multiset_count']*len(r['members']) for r in records) == 119371
    assert sum(len(internal[i]['multisets']) for i in representative_ids
               if len(domains[i]['L_basis']) == 6) == 84
    return records, representative_ids
