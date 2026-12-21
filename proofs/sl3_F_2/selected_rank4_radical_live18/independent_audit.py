"""Read-only replay with independently built 3x3 centralizers.

No analytic verifier is imported, and no solver is invoked.  This audit
checks the finite premises; the accompanying review checks the inequalities.
"""
from pathlib import Path
from itertools import combinations
from collections import Counter
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXPECTED = '75d7739539dbd4cbd78de13144bcd875bcec4303625d2b3d68ecf58c23fea15d'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def matrix(x):
    b = [(x >> i) & 1 for i in range(8)]
    return [[b[6], b[0], b[1]], [b[2], b[6] ^ b[7], b[3]],
            [b[4], b[5], b[7]]]


def multiply(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(3)) % 2
             for j in range(3)] for i in range(3)]


def rank(rows):
    pivots = {}
    for v in rows:
        while v:
            j = v.bit_length() - 1
            if j not in pivots:
                pivots[j] = v
                break
            v ^= pivots[j]
    return len(pivots)


def closure(basis):
    out = {0}
    for v in basis:
        out |= {x ^ v for x in list(out)}
    return out


def sum_free(points):
    return all(a ^ b not in points for a, b in combinations(points, 2))


def affine_quad(points):
    return next((q for q in combinations(sorted(points), 4)
                 if q[0] ^ q[1] ^ q[2] ^ q[3] == 0), None)


def main():
    start = time.monotonic()
    source = HERE / 'data.json'
    assert sha(source) == EXPECTED
    data = json.loads(source.read_text())
    for name, digest in data['dependency_sha256'].items():
        assert sha(ROOT / name) == digest, name

    # Direct commuting-matrix tests produce ker(ad_x).  The trace Gram
    # matrix is independently nonsingular, so this is also ker(M_x).
    mats = [matrix(x) for x in range(256)]
    basis = [mats[1 << i] for i in range(8)]
    gram = []
    for a in basis:
        row = 0
        for j, b in enumerate(basis):
            ab = multiply(a, b)
            row |= (sum(ab[i][i] for i in range(3)) % 2) << j
        gram.append(row)
    assert rank(gram) == 8
    radicals = {}
    slice_rank = {}
    flags = set()
    for x in range(1, 256):
        a = mats[x]
        W = set()
        for y, b in enumerate(mats):
            if multiply(a, b) == multiply(b, a):
                W.add(y)
        assert len(W) in (4, 16) and x in W
        slice_rank[x] = 8 - (len(W).bit_length() - 1)
        if len(W) == 16:
            radicals[x] = W
            rows = [sum(a[i][j] << j for j in range(3)) for i in range(3)]
            if rank(rows) == 1 and multiply(a, a) == [[0]*3 for _ in range(3)]:
                flags.add(x)
    assert len(radicals) == 49 and len(flags) == 21
    checked_quads = 0
    for rec in data['radicals']:
        x = rec['x']
        W = radicals[x]
        regular = sorted(y for y in W if y and slice_rank[y] == 6)
        assert rec['radical_points'] == sorted(W)
        assert closure(rec['radical_basis']) == W
        assert rec['rank_six_points'] == regular
        assert rec['type'] == ('flag' if x in flags else 'semisimple_rank_four')
        assert len(regular) == (6 if x in flags else 5)
        assert affine_quad(regular) is None
        checks = len(list(combinations(regular, 4)))
        assert rec['all_four_subsets_checked'] == checks
        checked_quads += checks
    assert {r['x'] for r in data['radicals']} == set(radicals)
    assert checked_quads == 455

    # Exhaustive generic equality cases are rebuilt independently.
    counts = Counter()
    expected_cases = set()
    for mask in range(1 << 15):
        S = {x for x in range(1, 16) if mask >> (x-1) & 1}
        if not sum_free(S):
            continue
        counts[len(S)] += 1
        assert len(S) <= 8
        if len(S) == 8:
            a = min(S)
            H = {a ^ s for s in S}
            assert H == set(range(16)) - S
            assert all(u ^ v in H for u in H for v in H)
            assert affine_quad(S)
            expected_cases.add((0, tuple(sorted(S))))
    for pi in range(1, 16):
        H = [x for x in range(1, 16) if (pi & x).bit_count() % 2 == 0]
        for q in combinations(H, 4):
            S = set(q)
            if sum_free(S):
                assert affine_quad(S)
                expected_cases.add((pi, q))
    actual_cases = {(r['parity'], tuple(r['six_inputs']))
                    for r in data['generic_equality_cases']}
    assert actual_cases == expected_cases and len(actual_cases) == 120
    for rec in data['generic_equality_cases']:
        q = rec['affine_quad']
        assert len(set(q)) == 4 and set(q) <= set(rec['six_inputs'])
        assert q[0] ^ q[1] ^ q[2] ^ q[3] == 0

    # Exact physical no-six-triple implication, using inherited rank floors.
    pencil_path = ROOT / 'proofs/sl3_F_2/pencil_capacity18/data.json'
    special_path = ROOT / 'proofs/sl3_F_2/plane65_capacity13_18/data.json'
    pencil = json.loads(pencil_path.read_text())
    special = json.loads(special_path.read_text())
    all_planes = {tuple(sorted((x, y, x ^ y)))
                  for x in range(1, 256) for y in range(x+1, 256)}
    rows = {tuple(r['points']): r['rank'] for r in pencil['pencils']}
    assert set(rows) == all_planes and len(rows) == 10795
    rank_six_planes = {p: r for p, r in rows.items()
                       if all(slice_rank[x] == 6 for x in p)}
    assert Counter(rank_six_planes.values()) == Counter({10: 5614, 9: 8})
    exceptions = {p for p, r in rank_six_planes.items() if r == 9}
    assert exceptions == {tuple(p) for p in special['planes']}
    assert special['point_weight_lower_bound'] == 8
    assert {x for p in exceptions for x in p} == set(special['directions'])

    report = {
        'status': 'PASS', 'source_sha256': EXPECTED,
        'independent_verifier_sha256': sha(Path(__file__)),
        'construction': 'direct 3x3 commuting tests, no analytic import',
        'trace_gram_rank': 8, 'actual_radicals': 49, 'actual_flags': 21,
        'actual_four_subsets_checked': checked_quads,
        'rank_six_affine_quads': 0,
        'sum_free_subsets_by_size': dict(sorted(counts.items())),
        'generic_equality_cases': 120,
        'all_physical_planes': 10795,
        'rank_six_only_planes': len(rank_six_planes),
        'rank_ten_planes': 5614, 'rank_nine_special_planes': 8,
        'scope': 'selected rank4 weights >=7, r<=18; inherited floors',
        'selected_radical_live_lower': 14,
        'opposite_flag_weight_five_excluded': True,
        'semisimple_weight_five_not_excluded': True,
        'new_global_rank_claim': False, 'lean_composition_pending': True,
        'seconds': round(time.monotonic() - start, 6),
    }
    (HERE / 'independent_audit.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
