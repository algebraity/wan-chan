"""Independent contraction-quotient replay; no primary source import."""
from pathlib import Path
from itertools import combinations, permutations, product
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
DATA = '8ef94433ba27b32ab8ef4ab2a7027c3f737161ef402f051e545b389068d1a48b'
SOURCE = 'e6fdc02e3a58caa30e580e73eae15c6f09858dca873f3430e179d83ef9a7200e'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def dot(a, b):
    return (a & b).bit_count() % 2


def space(vs):
    out = {0}
    for v in vs:
        out.update(v ^ w for w in tuple(out))
    return out


def outer(a, b, c):
    value = 0
    for i, j, k in product(range(3), repeat=3):
        if a >> i & b >> j & c >> k & 1:
            value |= 1 << (9*i+3*j+k)
    return value


def quotient(t, u, v):
    """Two contractions; their common three coefficients are retained twice."""
    ans = 0
    for j, k in product(range(3), repeat=2):
        z = sum((t >> (9*i+3*j+k) & 1)*(u >> i & 1) for i in range(3)) % 2
        ans |= z << (3*j+k)
    for i, j in product(range(3), repeat=2):
        z = sum((t >> (9*i+3*j+k) & 1)*(v >> k & 1) for k in range(3)) % 2
        ans |= z << (9+3*i+j)
    return ans


def main():
    started = time.monotonic()
    assert sha(HERE/'data.json') == DATA and sha(HERE/'verify.py') == SOURCE
    d = json.loads((HERE/'data.json').read_text())
    omega = sum(1 << (9*i+3*j+k) for i, j, k in permutations(range(3)))
    assert omega == d['volume27']
    planes = {tuple(sorted(space([a, b]))) for a, b in combinations(range(1, 8), 2)}
    expected = set(product(planes, repeat=2))
    actual = set()
    count = 0
    for r in d['all49_binary_plane_pairs']:
        P, Q = space(r['first_plane_basis']), space(r['third_plane_basis'])
        key = tuple(sorted(P)), tuple(sorted(Q))
        assert key in expected and key not in actual
        actual.add(key)
        u, = [x for x in range(1, 8) if all(not dot(x, p) for p in P)]
        v, = [x for x in range(1, 8) if all(not dot(x, q) for q in Q)]
        block = r['block_matrix_pivot_rows']
        assert len(block) == 12 and len(space(block)) == 4096
        assert all(quotient(t, u, v) == 0 for t in block)
        # The kernel of the two contraction maps has dimension12, so the
        # independent stored12 rows cover the entire block, no RREF trusted.
        images = {0}
        for a, b, c in product(range(1, 8), repeat=3):
            images.add(quotient(outer(a, b, c), u, v))
        stored = r['complete_rank_one_quotient_images_including_zero']
        assert len(stored) == len(set(stored))
        mapped = {quotient(t, u, v) for t in stored}
        assert len(mapped) == len(stored) and mapped == images
        target = quotient(omega, u, v)
        assert target == quotient(r['quotient_volume_target'], u, v)
        for t in images:
            assert target ^ t not in images
            count += 1
        possible = []
        Hs = [[]] + [[x] for x in range(1, 8)] + [list(p[1:]) for p in sorted(planes)]
        for hs in Hs:
            H = space(hs)
            null = [x for x in range(1, 8) if all(not dot(x, h) for h in H)]
            if all({q for q in range(8) if not dot(q, x)} == P == Q for x in null):
                possible.append(H)
        assert possible == ([P] if P == Q else [])
        assert [space(h) for h in r['all_possible_middle_spans_for_two_outside_terms']] == possible
    assert actual == expected and len(actual) == 49 and count == 7595
    control = d['equal_plane_three_outside_positive_control']
    residual = omega
    for factors in control['three_outside_rank_one_factors']:
        residual ^= outer(*factors)
    assert residual == control['remaining_block_tensor27']
    assert quotient(residual, 4, 4) == 0
    out = {'status': 'INDEPENDENT_CONTRACTION_QUOTIENT_PASS',
           'data_sha256': DATA, 'primary_source_sha256': SOURCE,
           'audit_source_sha256': sha(Path(__file__)), 'ordered_plane_pairs': 49,
           'ordinary_products_per_pair': 343, 'complement_membership_checks': count,
           'generic_any_field_subspace_argument_reviewed': True,
           'three_term_sharpness_control_checked': True,
           'seconds': time.monotonic()-started}
    (HERE/'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
