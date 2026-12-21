"""Complete binary rank-one extension census for an alternating 2x3x3 tensor."""
from pathlib import Path
from itertools import combinations, product
import argparse
import hashlib
import json
import time

H = Path(__file__).resolve().parent


def span(vectors):
    result = {0}
    for vector in vectors:
        result |= {vector ^ old for old in tuple(result)}
    return result


def rank(vectors):
    return len(span(vectors)).bit_length() - 1


def dot(a, b):
    return (a & b).bit_count() & 1


def outer(a, c):
    return (c if a & 1 else 0) ^ ((c if a & 2 else 0) << 3)


def lin(columns, word):
    value = 0
    for i, column in enumerate(columns):
        if word >> i & 1:
            value ^= column
    return value


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def compute():
    K_basis = [32, 4, 10]
    K = span(K_basis)
    assert len(K) == 8
    products = {outer(a, c): (a, c) for a, c in product(range(1, 4), range(1, 8))}
    assert len(products) == 21
    # Check tensor coefficients directly from the permutation definition of det.
    def determinant(a, b, c):
        return sum(((a >> i) & (b >> j) & (c >> k) & 1)
                   for i, j, k in product(range(3), repeat=3)
                   if len({i, j, k}) == 3) % 2
    for a, b, c in product(range(4), range(8), range(8)):
        pair_image = lin(K_basis, b)
        value = sum(((a >> i) & (c >> j) & (pair_image >> (3*i+j)) & 1)
                    for i, j in product(range(2), range(3))) % 2
        assert value == determinant(a, b, c)
    k_rankone = sorted(K & products.keys())
    assert k_rankone == [4, 32, 36] and rank(k_rankone) == 2
    four_terms = [(1, 2, 4), (1, 4, 2), (2, 1, 4), (2, 4, 1)]
    for a, b, c in product(range(4), range(8), range(8)):
        assert determinant(a, b, c) == sum(dot(a, u)*dot(b, v)*dot(c, w)
                                          for u, v, w in four_terms) % 2
    seen = set()
    extensions = []
    for q in range(64):
        if q in K:
            continue
        S = frozenset(span(K_basis + [q]))
        if S in seen:
            continue
        seen.add(S)
        ps = sorted(S & products.keys())
        bases = [list(bs) for bs in combinations(ps, 4) if rank(bs) == 4]
        functionals = [f for f in range(1, 64)
                       if all(not dot(f, k) for k in K) and any(dot(f, s) for s in S)]
        f = min(functionals)
        assert {s for s in S if not dot(f, s)} == K
        reconstructions = []
        for bs in bases:
            coords = [{word for word in range(16) if lin(bs, word) == k} for k in K_basis]
            assert all(len(x) == 1 for x in coords)
            words = [next(iter(x)) for x in coords]
            middle = [sum(((w >> j) & 1) << i for i, w in enumerate(words)) for j in range(4)]
            assert all(middle)
            assert [lin(bs, sum(((b >> i) & 1) << j for j, b in enumerate(middle)))
                    for i in range(3)] == K_basis
            kernel_word = sum(dot(f, p) << i for i, p in enumerate(bs))
            assert kernel_word and lin(middle, kernel_word) == 0
            assert [w for w in range(16) if lin(middle, w) == 0] == [0, kernel_word]
            reconstructions.append(dict(pair_basis=bs, middle_columns=middle,
                                        actual_middle_kernel_word=kernel_word))
        extensions.append(dict(representative_extra_matrix=q, full_space=sorted(S),
                               nonzero_rankone_matrices=ps,
                               rankone_factors={str(p): list(products[p]) for p in ps},
                               rankone_span_dimension=rank(ps), rankone_basis_count=len(bases),
                               complete_minimum_tensor_reconstructions=reconstructions,
                               quotient_functional=f))
    assert len(extensions) == 7
    assert [r['representative_extra_matrix'] for r in extensions] == [1, 2, 3, 16, 17, 18, 19]
    assert [r['rankone_span_dimension'] for r in extensions] == [3, 4, 4, 3, 3, 4, 2]
    assert [r['rankone_basis_count'] for r in extensions] == [0, 21, 21, 0, 0, 21, 0]
    return dict(source_sha256=sha(H/'verify.py'), field='F2',
                pair_coordinate_convention='two A rows; three C columns; row0 in low three bits',
                actual_middle_image_basis=K_basis, actual_middle_image=sorted(K),
                actual_middle_image_rankone_matrices=k_rankone,
                actual_middle_image_rankone_span_dimension=2,
                explicit_ordinary_rank_four_terms=[list(t) for t in four_terms],
                complete_four_dimensional_extensions=extensions,
                admissible_rankone_spanned_extensions=3,
                complete_minimum_tensor_reconstructions=63,
                original_eight_slot_seven_rank_equality_argument_in_README=True,
                zero_pair_products_and_repetitions_not_excluded=True,
                physical_SEM13_application_not_claimed=True,
                solver_calls=0, formal_pending=True, production_admitted=False,
                global_rank_claim=None, extension_field_claim=None)


def main():
    start = time.monotonic()
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    data = compute()
    if args.freeze:
        assert not (H/'data.json').exists(), 'Preserve frozen data'
        (H/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    else:
        assert data == json.loads((H/'data.json').read_text())
    result = dict(status='BINARY_ALTERNATING_2X3X3_ALL_SEVEN_RANKONE_EXTENSIONS_PASS',
                  source_sha256=sha(H/'verify.py'), data_sha256=sha(H/'data.json'),
                  extensions=7, admissible_extensions=3, minimum_reconstructions=63,
                  seconds=time.monotonic()-start, solver_calls=0, formal_pending=True,
                  production_admitted=False, global_rank_claim=None)
    if args.freeze:
        (H/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
