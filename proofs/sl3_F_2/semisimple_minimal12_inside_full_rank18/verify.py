"""Actual pencil and radical-intersection data for the full inside rank bound."""
from pathlib import Path
from itertools import product
from collections import Counter
from functools import lru_cache
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = ROOT / 'proofs/sl3_F_2'
MAT = [2, 4, 8, 32, 64, 128, 17, 272]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def dot(a, b):
    return (a & b).bit_count() & 1


def span(vs):
    out = {0}
    for v in vs:
        out |= {w ^ v for w in tuple(out)}
    return out


def basis(vs):
    out, S = [], {0}
    for v in sorted(vs):
        if v not in S:
            out.append(v)
            S |= {w ^ v for w in tuple(S)}
    return out


def actual(v):
    out = 0
    for i, m in enumerate(MAT):
        if (v >> i) & 1:
            out ^= m
    return out


def mul(a, b):
    return sum((sum(((a >> (3*i+h)) & 1) * ((b >> (3*h+j)) & 1)
                    for h in range(3)) % 2) << (3*i+j)
               for i, j in product(range(3), repeat=2))


def tau(a, b, c):
    a, b, c = map(actual, (a, b, c))
    z = mul(mul(a, b) ^ mul(b, a), c)
    return ((z >> 0) ^ (z >> 4) ^ (z >> 8)) & 1


@lru_cache(None)
def rows(x):
    return tuple(sum(tau(x, 1 << i, 1 << j) << j for j in range(8))
                 for i in range(8))


@lru_cache(None)
def radical(x):
    return frozenset(v for v in range(256)
                     if all(not dot(row, v) for row in rows(x)))


def plane_records():
    rank4 = [x for x in range(1, 256) if len(span(rows(x))) == 16]
    lookup = {tuple(r['points']): r for r in
              json.loads((P / 'pencil_capacity18/data.json').read_text())['pencils']}
    out = []
    for x in rank4:
        for y in rank4:
            if x >= y or x ^ y <= y or x ^ y not in rank4:
                continue
            points = [x, y, x ^ y]
            old = lookup[tuple(points)]
            abelian = mul(actual(x), actual(y)) == mul(actual(y), actual(x))
            out.append({'points': points, 'pencil_rank_lower': old['rank'],
                        'pencil_witness': old['witness'], 'abelian': abelian,
                        'FLAG_count': sum(mul(actual(v), actual(v)) == 0 for v in points)})
    return out


def direction_records():
    original = json.loads((P / 'minimal_restriction_live18/data.json').read_text())['directions']
    rank4 = [r['x'] for r in original if r['slice_rank'] == 4]
    out = []
    for r in original:
        if r['type'] != 'semisimple_rank_four':
            continue
        x, W = r['x'], radical(r['x'])
        assert span(r['radical_basis']) == W
        outside = []
        for v in rank4:
            if v in W:
                continue
            L = W & radical(v)
            d = len(L).bit_length()-1
            restricted = [sum(tau(x, w, 1 << j) << j for j in range(8))
                          for w in basis(radical(v))]
            rr = len(span(restricted)).bit_length()-1
            assert rr == 4-d
            outside.append({'v': v, 'FLAG': mul(actual(v), actual(v)) == 0,
                            'radical_intersection_dimension': d,
                            'radical_intersection_basis': basis(L),
                            'restricted_Mx_rank': rr})
        out.append({'x': x, 'radical_basis': r['radical_basis'],
                    'all39_outside_rank4_inputs': outside,
                    'possible_rank7_kernel_inputs': [z['v'] for z in outside
                                                    if z['radical_intersection_dimension'] == 2]})
    return out


def dependencies():
    names = ['minimal_restriction_live18/data.json',
             'pencil_capacity18/data.json', 'radical_live_pairs19/data.json']
    return {str((P / n).relative_to(ROOT)): sha(P / n) for n in names}


def main():
    start = time.monotonic()
    d = json.loads((HERE / 'data.json').read_text())
    assert d['verifier_sha256'] == sha(HERE / 'verify.py')
    assert d['dependencies'] == dependencies()
    ranks = Counter(len(span(rows(x))).bit_length()-1 for x in range(1, 256))
    assert ranks == {4: 49, 6: 206}
    assert all(x in radical(x) for x in range(1, 256))
    pp = plane_records()
    assert pp == d['all126_rank4_planes'] and len(pp) == 126
    hist = Counter((r['pencil_rank_lower'], r['FLAG_count'], r['abelian']) for r in pp)
    assert hist == {(8, 3, True): 14, (8, 1, False): 84, (6, 0, True): 28}
    rr = direction_records()
    assert rr == d['all28_semisimple_records'] and len(rr) == 28
    for r in rr:
        assert len(r['all39_outside_rank4_inputs']) == 39
        assert Counter(z['radical_intersection_dimension'] for z in r['all39_outside_rank4_inputs']) == {1: 27, 2: 12}
        assert len(r['possible_rank7_kernel_inputs']) == 12
        assert sum(z['FLAG'] for z in r['all39_outside_rank4_inputs'] if z['v'] in r['possible_rank7_kernel_inputs']) == 6
    canonical = next(r for r in rr if r['x'] == 64)
    assert canonical['possible_rank7_kernel_inputs'] == [2, 8, 10, 16, 32, 48, 66, 72, 74, 80, 96, 112]
    # The binary two-dimensional sum: zero columns contribute zero, every
    # nonzero functional contributes two across the three nonzero inputs.
    assert [sum(dot(c, v) for v in (1, 2, 3)) for c in range(4)] == [0, 2, 2, 2]
    out = {'status': 'SEM_MINIMAL12_FULL_INSIDE_RANK_DATA_PASS',
           'data_sha256': sha(HERE / 'data.json'), 'verifier_sha256': sha(HERE / 'verify.py'),
           'actual_nonzero_contraction_rank_census': dict(ranks),
           'complete_rank4_planes': 126, 'rank8_ruling_planes': 98,
           'rank6_abelian_Cartan_planes': 28,
           'actual_SEM_rank4_intersection_pairs': 28*39,
           'rank7_kernel_candidates': 28*12,
           'selected_full_inside_rank_lower': 7,
           'no_FLAG5_used': False, 'near5_premise_used': False,
           'solver_calls': 0, 'formal_pending': True,
           'new_global_rank19_claim': False, 'seconds': time.monotonic()-start}
    (HERE / 'verification.json').write_text(json.dumps(out, indent=2) + '\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
