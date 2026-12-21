"""Literal positive S5 geometry for the count-independent H10 rank reduction.

No old data, theorem receipt, negative verifier or scratch output is imported.
The complete master must review and freeze this helper with its own gates.
"""
from itertools import combinations, product
from collections import Counter, defaultdict

X = 64
UNITS = [1 << i for i in range(8)]
MATRIX_BASIS = [2, 4, 8, 32, 64, 128, 17, 272]
W = [1, 4, 64, 128]


def xor(rows, word):
    out = 0
    for i, row in enumerate(rows):
        if word >> i & 1:
            out ^= row
    return out


def pivots(rows):
    p = {}
    for row in rows:
        while row:
            bit = (row & -row).bit_length()-1
            if bit in p:
                row ^= p[bit]
            else:
                p[bit] = row
                break
    return p


def rank(rows):
    return len(pivots(rows))


def span(rows):
    basis = list(pivots(rows).values())
    return {xor(basis, word) for word in range(1 << len(basis))}


def annihilator_basis(rows):
    p = pivots(rows)
    basis = []
    for free in range(8):
        if free in p:
            continue
        word = 1 << free
        for bit in sorted(p, reverse=True):
            if (word & p[bit]).bit_count() & 1:
                word ^= 1 << bit
        assert all((word & row).bit_count() % 2 == 0 for row in rows)
        basis.append(word)
    assert len(basis) + len(p) == 8 and rank(basis) == len(basis)
    return basis


def multiply(a, b):
    return sum((sum(((a >> (3*i+k)) & 1) * ((b >> (3*k+j)) & 1)
        for k in range(3)) % 2) << (3*i+j) for i, j in product(range(3), repeat=2))


def trace(a):
    return (a ^ (a >> 4) ^ (a >> 8)) & 1


def actual_tensor():
    primitive = [[sum(trace(multiply(multiply(a, b) ^ multiply(b, a), c)) << i
        for i, c in enumerate(MATRIX_BASIS)) for b in MATRIX_BASIS] for a in MATRIX_BASIS]
    table = [[xor([xor(row, b) for row in primitive], a) for b in range(256)]
        for a in range(256)]
    gram = [sum(trace(multiply(a, b)) << i for i, b in enumerate(MATRIX_BASIS))
        for a in MATRIX_BASIS]
    assert rank(gram) == 8
    assert all(table[a][a] == 0 and table[a][b] == table[b][a]
        for a, b in product(range(256), repeat=2))
    assert all(table[X][w] == 0 for w in span(W))
    return primitive, table, gram


def separator(target_generators, product_points):
    for functional in range(1, 256):
        if all((functional & p).bit_count() % 2 == 0 for p in product_points):
            target = next((v for v in target_generators
                if (functional & v).bit_count() & 1), None)
            if target is not None:
                return dict(functional=functional, actual_nonzero_target=target,
                    zero_on_all_provided_rankone_points=True)
    return None


def compute():
    primitive, table, gram = actual_tensor()
    rankone = {sum(v << (4*i) for i in range(2) if u >> i & 1)
        for u in range(1, 4) for v in range(1, 16)}
    assert len(rankone) == 45
    quotient_points = [v for v in range(1, 256) if v & X == 0]
    quotient_lines = sorted({tuple(sorted((u, v, u ^ v)))
        for u, v in combinations(quotient_points, 2)})
    assert len(quotient_points) == 127 and len(quotient_lines) == 2667
    records = []
    census = Counter()
    for line in quotient_lines:
        E = [X, line[0], line[1]]
        S = annihilator_basis(E)
        assert rank(E) == 3 and len(S) == 5
        columns = [sum((table[u][w] >> k & 1) << (4*i+j)
            for i, u in enumerate(E[1:]) for j, w in enumerate(W)) for k in range(8)]
        p = pivots(columns)
        J = span(columns)
        j = len(p)
        inside = sorted(rankone & J)
        inside_rank = rank(inside)
        groups = defaultdict(list)
        for point in sorted(rankone - J):
            coset = point
            for bit in sorted(p):
                if coset >> bit & 1:
                    coset ^= p[bit]
            assert coset
            groups[coset].append(point)
        actual_classes = []
        generated_extension = False
        for coset, points in sorted(groups.items()):
            extension = columns + [points[0]]
            assert rank(extension) == j+1
            products = inside + points
            r = rank(products)
            assert r <= j+1
            witness = separator(extension, products) if r < j+1 else None
            assert (witness is not None) == (r < j+1)
            generated_extension |= r == j+1
            actual_classes.append(dict(nonzero_coset=coset, all_rankone_points=points,
                actual_extension_rank=j+1, rankone_span_rank=r,
                positive_failure_functional=witness))
        rho = j if inside_rank == j else j+1 if generated_extension else j+2
        assert rho >= 4
        inside_witness = separator(columns, inside) if inside_rank < j else None
        assert (inside_witness is not None) == (inside_rank < j)
        # All low-dimensional images need complete product/quotient tests,
        # rather than an incorrect assertion that their flattening rank is four.
        if j < 4:
            assert inside_witness is not None
            if j == 2:
                assert all(r['positive_failure_functional'] is not None for r in actual_classes)
            else:
                assert j == 3
        census[(j, rho)] += 1
        records.append(dict(quotient_E_line=list(line), full_first_annihilator_E3_basis=E,
            full_S5_covector_basis=S, all8_actual_slice_columns=columns, actual_image_rank=j,
            all_rankone_points_inside_J=inside, inside_rankone_span_rank=inside_rank,
            positive_inside_failure_functional=inside_witness,
            all_nonzero_rankone_quotient_classes=actual_classes,
            necessary_provided_space_dimension_lower=rho))
    assert len(records) == 2667 and sum(census.values()) == 2667
    return dict(literal_matrix_basis=MATRIX_BASIS, all512_actual_trace_coefficients=primitive,
        nondegenerate_trace_Gram_rows=gram, canonical_x=X, actual_middle_radical_basis=W,
        all45_rankone_2_by_4_points=sorted(rankone), all2667_positive_S5_domains=records,
        exact_image_provided_rank_census={str(k): v for k, v in sorted(census.items())},
        unconditional_minimum_provided_space_dimension=4,
        all170688_actual_slice_scalar_coefficients_rebuilt=True,
        count_specific_H9_negative_or_legacy_data_used=False,
        whole_H10_or_global_or_formal_admission_claim=False)


if __name__ == '__main__':
    import hashlib
    import json
    import time
    from pathlib import Path
    start = time.monotonic()
    result = compute()
    assert result == json.loads(json.dumps(result))
    print(json.dumps(dict(status='POSITIVE_S5_PREFIX_RECONSTRUCTION_ONLY_MASTER_GATES_PENDING',
        source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        domains=len(result['all2667_positive_S5_domains']),
        census=result['exact_image_provided_rank_census'],
        minimum_provided_dimension=4, seconds=time.monotonic()-start), indent=2))
