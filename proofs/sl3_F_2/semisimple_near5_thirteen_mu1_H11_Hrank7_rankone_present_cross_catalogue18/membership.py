"""Universal membership row identities and complete induced-operator cover.

No assignment sampling. Every original repeated occurrence has six variables.
"""
import base64


def image(L, bs, c, d):
    value = 0
    for i, b in enumerate(bs):
        if d >> i & 1:
            value ^= L.outer(b, (c >> (6*i)) & 63, 6)
    return value


def membership(L, domain, bs):
    n, j = len(bs), len(domain['L_basis'])
    assert n == j+4 and j in (6, 7) and L.rank(bs) == 4
    D = L.kernel([sum(((b >> k) & 1) << i for i, b in enumerate(bs)) for k in range(4)], n)
    ann = L.kernel(domain['L_basis'], 24)
    assert len(D) == j and len(ann) == 24-j
    blocks = [[sum(L.dot(f, L.outer(b, 1 << k, 6)) << k for k in range(6)) for b in bs] for f in ann]
    E = [sum(blocks[z][i] << (6*i) for i in range(n) if d >> i & 1)
         for d in D for z in range(len(ann))]
    assert len(E) == j*(24-j) and all(0 <= r < 1 << (6*n) for r in E)
    solutions = L.kernel(E, 6*n)
    images = [[image(L, bs, c, d) for d in D] for c in solutions]
    union = L.basis(v for row in images for v in row)
    assert all(not L.dot(v, f) for v in union for f in ann)
    assert len(union) <= j
    rec = dict(original_B_occurrences=list(bs), original_D_basis=D,
               actual_ann_L_basis=ann, E_rows=len(E), original_C_variables=6*n)
    if len(union) < j:
        ell = next(f for f in L.kernel(union, 24)
                   if any(L.dot(f, v) for v in domain['L_basis']))
        solve, masks = L.row_solver(E), []
        for d in D:
            row = sum(sum(L.dot(ell, L.outer(b, 1 << k, 6)) << k for k in range(6)) << (6*i)
                      for i, b in enumerate(bs) if d >> i & 1)
            mask = solve(row)
            assert mask < 1 << len(E) and L.lin(E, mask) == row
            masks.append(format(mask, f'0{(len(E)+3)//4}x'))
        rec.update(route='POSITIVE_PROPER_IMAGE', output_separator=ell,
                   actual_nonzero_L_generator=next(v for v in domain['L_basis'] if L.dot(ell, v)),
                   all_j_positive_membership_row_XOR_masks=masks)
        return rec, []

    minor = L.positive_minor(E, 6*n)
    assert L.check_minor(E, 6*n, minor) == 6*n-len(solutions)
    independent = L.positive_minor(solutions, 6*n)
    assert L.check_minor(solutions, 6*n, independent) == len(solutions)
    assert all(not L.dot(c, r) for c in solutions for r in E)
    packed = [sum(v << (24*i) for i, v in enumerate(row)) for row in images]
    # Preserve a full original C source while row-reducing the operator image.
    piv = {}
    for value, c in zip(packed, solutions):
        while value:
            k = (value & -value).bit_length()-1
            if k in piv:
                value ^= piv[k][0]
                c ^= piv[k][1]
            else:
                piv[k] = value, c
                break
    basis = [piv[k] for k in sorted(piv)]
    operators, sources = [p[0] for p in basis], [p[1] for p in basis]
    r = len(operators)
    assert 0 < r <= 11 and L.rank(operators) == r
    opminor = L.positive_minor(operators, 24*j)
    assert L.check_minor(operators, 24*j, opminor) == r
    spansolve = L.row_solver(operators)
    source_map_coordinates = [spansolve(v) for v in packed]
    assert all(L.lin(operators, w) == v for w, v in zip(source_map_coordinates, packed))
    assert all(sum(image(L, bs, c, d) << (24*i) for i, d in enumerate(D)) == op
               for c, op in zip(sources, operators))
    zero_words = L.kernel([sum(((v >> k) & 1) << i for i, v in enumerate(packed))
                           for k in range(24*j)], len(solutions))
    zero_sources = [L.lin(solutions, w) for w in zero_words]
    assert L.rank(zero_sources) == len(solutions)-r
    assert all(not any(image(L, bs, c, d) for d in D) for c in zero_sources)
    common = [sum((1 << k) << (6*i) for i in range(n)) for k in range(6)]
    assert L.rank(common) == 6 and all(not any(image(L, bs, c, d) for d in D) for c in common)
    assert L.rank(common+zero_sources) == len(zero_sources)
    if j == 6:
        assert len(zero_sources) == 6 and L.rank(common) == L.rank(zero_sources+common)
    rec.update(route='COMPLETE_OPERATOR_QUOTIENT', complete_E_kernel_basis=solutions,
               positive_E_rank_minor=minor, positive_kernel_independence_minor=independent,
               induced_operator_basis=operators, full_C_sources_of_operator_basis=sources,
               positive_operator_basis_minor=opminor,
               all_solution_operator_coordinates=source_map_coordinates,
               full_pointwise_zero_operator_kernel=zero_sources, all6_common_C_gauges=common,
               noncommon_zero_operators_are_not_tensor_symmetries=True)

    witnesses = bytearray(1 << r)
    surjections, current, source, previous = [], 0, 0, 0
    for t in range(1 << r):
        word = t ^ (t >> 1)
        if t:
            k = (word ^ previous).bit_length()-1
            current ^= operators[k]
            source ^= sources[k]
        previous = word
        vals = [(current >> (24*i)) & ((1 << 24)-1) for i in range(j)]
        p, failure = {}, 0
        for i, value in enumerate(vals):
            delta = 1 << i
            while value:
                k = (value & -value).bit_length()-1
                if k in p:
                    value ^= p[k][0]
                    delta ^= p[k][1]
                else:
                    p[k] = value, delta
                    break
            if not value:
                failure = delta
                break
        if failure:
            assert 0 < failure < 1 << j and not L.lin(vals, failure)
            witnesses[word] = failure
        else:
            assert len(p) == j and L.rank(vals) == j
            positive = L.positive_minor(vals, 24)
            assert L.check_minor(vals, 24, positive) == j
            assert all(image(L, bs, source, d) == v for d, v in zip(D, vals))
            assert all(not L.dot(source, row) for row in E)
            surjections.append(dict(operator_binary_word=word, original_C_source=source,
                                    original_relation_images=vals,
                                    positive_surjection_minor=positive))
    decoded = base64.b64decode(base64.b64encode(witnesses))
    assert decoded == bytes(witnesses)
    assert sum(v == 0 for v in witnesses) == len(surjections)
    rec.update(all_induced_operators=1 << r,
               nonzero_kernel_word_by_operator_base64=base64.b64encode(witnesses).decode(),
               zero_byte_means_explicit_surjection=True, all_surjective_operators=surjections)
    return rec, surjections


def recover_AH(L, domain, bs, D, op):
    images = op['original_relation_images']
    assert len(D) == len(images) == 7 and len(bs) == 11
    solve = L.row_solver(images)
    first_rows = [L.lin(D, solve(v)) for v in domain['actual_first_images']]
    AH = [sum(((row >> i) & 1) << k for k, row in enumerate(first_rows)) for i in range(11)]
    assert L.rank(AH) == 7 and all(a and not a & 64 for a in AH)
    for row, value in zip(first_rows, domain['actual_first_images']):
        assert image(L, bs, op['original_C_source'], row) == value
    assert first_rows == [sum(((a >> i) & 1) << h for h, a in enumerate(AH)) for i in range(8)]
    return AH, first_rows
