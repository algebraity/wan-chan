"""Actual input/inverse/full-covector transports, not free middle GL4 maps."""
from itertools import permutations, product

X, W, UNITS = 64, [1, 4, 64, 128], [1 << i for i in range(8)]


def transpose(m):
    return sum(((m >> (3*j+i)) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))


def one_map(A, L, T, primitive, g, gi, use_transpose=False):
    units = []
    for a in A.BM:
        value = A.mul(A.mul(g, a), gi)
        units.append(A.encode(transpose(value) if use_transpose else value))
    inputs = [L.lin(units, v) for v in range(256)]
    back = {v: i for i, v in enumerate(inputs)}
    assert len(back) == 256
    inverse = [back[v] for v in range(256)]
    covectors = [sum(L.dot(c, inverse[u]) << i for i, u in enumerate(UNITS)) for c in range(256)]
    assert all(inverse[inputs[v]] == v for v in range(256))
    for i, j, k in product(range(8), repeat=3):
        assert L.dot(T[units[i]][units[j]], units[k]) == (primitive[i][j] >> k & 1)
    for c, u in product(range(256), UNITS):
        assert L.dot(covectors[c], inputs[u]) == L.dot(c, u)
    return dict(conjugator=g, inverse_conjugator=gi, transpose=use_transpose,
                inputs=inputs, inverse_inputs=inverse, covectors=covectors,
                center=inputs[X])


def construct(A, L, T, primitive, sems):
    gl = [g for g in range(512) if L.rank((g >> (3*i)) & 7 for i in range(3)) == 3]
    assert len(gl) == 168
    inverses = {g: next(h for h in gl if A.mul(g, h) == A.mul(h, g) == 273) for g in gl}
    normal = {}
    stabilizers = []
    for g in gl:
        gi = inverses[g]
        units = [A.encode(A.mul(A.mul(g, a), gi)) for a in A.BM]
        center = L.lin(units, X)
        normal.setdefault(center, (g, gi))
        if center == X:
            for tr in (False, True):
                stabilizers.append(one_map(A, L, T, primitive, g, gi, tr))
    assert set(normal) == set(sems) and len(stabilizers) == 12
    assert len({tuple(m['inputs']) for m in stabilizers}) == 12
    assert all(m['center'] == X for m in stabilizers)
    normalizations = [one_map(A, L, T, primitive, *normal[c]) for c in sorted(normal)]
    assert len(normalizations) == 28
    for perm in permutations(range(3)):
        for i, j, k in product(range(8), repeat=3):
            values = [1 << i, 1 << j, 1 << k]
            assert L.dot(T[values[perm[0]]][values[perm[1]]], values[perm[2]]) == (primitive[i][j] >> k & 1)
    return stabilizers, normalizations


def bind_sources(L, T, domains, normalizations, models, radicals, slice_geometry):
    """Check the complete shared full-covector rule on each original AH list.

    Every coefficient/candidate witness is transported by these same maps.
    Full maps plus these exact bindings avoid copying identical certificate
    bodies28 times; no C assignment or factor label is independently chosen.
    """
    import hashlib
    bindings = []
    for move in normalizations:
        center, inputs, cov = move['center'], move['inputs'], move['covectors']
        units = [inputs[u] for u in UNITS]
        wb = [inputs[w] for w in W]
        q_bindings = []
        for domain in domains:
            if not domain['rankone_present']:
                continue
            q = [cov[c] for c in domain['Q_basis']]
            rb = [inputs[r] for r in domain['R_basis']]
            assert L.rank(q) == 2 and L.rank(rb) == 6
            assert all(not L.dot(a, b) for a in q for b in rb)
            assert all(not L.dot(a, center) for a in q)
            actual = [sum(L.dot(T[a][w], r) << (6*i+k)
                          for i, w in enumerate(wb) for k, r in enumerate(rb)) for a in units]
            assert actual == domain['actual_first_images']
            q_bindings.append([domain['index'], q, rb])
        radical_bindings = {}
        for rec in radicals:
            v = inputs[rec['point']]
            rw = [inputs[w] for w in rec['W']]
            assert set(L.span(rw)) == set(L.span(L.kernel([T[v][u] for u in UNITS], 8)))
            radical_bindings[rec['point']] = (v, rw)
        for v in range(1, 256):
            assert L.rank([T[inputs[v]][u] for u in UNITS]) == slice_geometry[v-1]['rank']
        digest = hashlib.sha256()
        checked_witnesses = 0
        for model in models:
            first = [cov[a] for a in model['full_original_AH']]
            assert len(first) == 11 and all(not L.dot(a, center) for a in first)
            assert all(L.dot(first[i], units[k]) == ((model['full_original_AH'][i] >> k) & 1)
                       for i in range(11) for k in range(8))
            digest.update(bytes(first))
            if model['route'] == 'H_RADICAL_FAILURE':
                w = model['positive_H_radical_witness']
                v, rw = radical_bindings[w['point']]
                assert all(not L.dot(first[i], r) for i in w['same_original_H_indices'] for r in rw)
                digest.update(bytes([v]+w['same_original_H_indices']))
                checked_witnesses += 1
            else:
                # Each residual filter is one actual a and one original point.
                # The globally verified full dual map transports their values.
                for a, kind, v in model['same_G_residual']['individual_first_rejections']:
                    assert L.dot(cov[a], inputs[v]) == L.dot(a, v)
                    if kind == 0:
                        assert all(not L.dot(cov[a], w) for w in radical_bindings[v][1])
                    else:
                        assert kind == 1 and inputs[v] ^ inputs[v ^ X] == center
                    digest.update(bytes([cov[a], kind, inputs[v]]))
                    checked_witnesses += 1
        assert len(q_bindings) == 847
        bindings.append(dict(center=center, all847_actual_cross_bindings=q_bindings,
                             full_original_AH_models_bound=len(models),
                             same_first_witness_bindings_checked=checked_witnesses,
                             ordered_original_binding_stream_sha256=digest.hexdigest(),
                             full_input_inverse_covector_map_is_shared=True))
    assert len(bindings) == 28
    return bindings
