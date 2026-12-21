"""Independent literal geometry and complete small count-case replay."""
from pathlib import Path
from itertools import product, combinations
from functools import lru_cache
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
P = HERE.parent
DATA = '16b4a134a713f2e940ef9fa3ee5b550e827adacb4365fe0ac459fdf192891f55'
SOURCE = '13cee6756e79253200d1496c92b012f6758085d763453c68525393fa6be646e3'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def span(bs):
    out = {0}
    for b in bs:
        out |= {v ^ b for v in tuple(out)}
    return out


def matrix(x):
    a = [0]*9
    for b, i in enumerate([1, 2, 3, 5, 6, 7]):
        a[i] = (x >> b) & 1
    a[0], a[8] = (x >> 6) & 1, (x >> 7) & 1
    a[4] = a[0] ^ a[8]
    return a


def multiply(a, b):
    r = [0]*9
    for i, j, h in product(range(3), repeat=3):
        r[3*i+j] ^= a[3*i+h] & b[3*h+j]
    return r


def direct_tau(x, y, z):
    a, b, c = map(matrix, (x, y, z))
    ab, ba = multiply(a, b), multiply(b, a)
    m = multiply([u ^ v for u, v in zip(ab, ba)], c)
    return m[0] ^ m[4] ^ m[8]


@lru_cache(None)
def radical(x):
    rows = [sum(direct_tau(x, 1 << i, 1 << j) << j for j in range(8))
            for i in range(8)]
    return frozenset(v for v in range(256)
                     if all(not ((v & r).bit_count() & 1) for r in rows))


def main():
    start = time.monotonic()
    assert sha(HERE / 'data.json') == DATA
    assert sha(HERE / 'verify.py') == SOURCE
    d = json.loads((HERE / 'data.json').read_text())
    original = json.loads((P / 'minimal_restriction_live18/data.json').read_text())['directions']
    rank4 = [r['x'] for r in original if r['slice_rank'] == 4]
    sem = [r['x'] for r in original if r['type'] == 'semisimple_rank_four']
    expected = {(x, v) for x in sem for v in rank4
                if v not in radical(x) and len(radical(x) & radical(v)) == 4}
    records = d['all336_reciprocal_pencil_records']
    assert {(r['sem_input'], r['rank7_kernel_input']) for r in records} == expected
    assert len(records) == len(expected) == 336
    lookup = {tuple(r['points']): r for r in
              json.loads((P / 'pencil_capacity18/data.json').read_text())['pencils']}
    checks = 0
    for r in records:
        x, v = r['sem_input'], r['rank7_kernel_input']
        U, PP = radical(x) & radical(v), span([x, v])
        assert len(U) == len(PP) == 4 and U & PP == {0}
        assert span(r['U_basis']) == U and span(r['P_basis']) == PP
        assert r['U_points'] == sorted(U-{0}) and r['P_points'] == sorted(PP-{0})
        assert radical(r['U_basis'][0]) & radical(r['U_basis'][1]) == PP
        assert r['joint_radical_of_U'] == sorted(PP)
        pr = lookup[tuple(sorted(U-{0}))]
        assert pr['rank'] == r['U_pencil_rank_lower'] == 8
        assert pr['witness'] == r['U_pencil_witness']
        for u, p, i in product(U-{0}, PP-{0}, range(8)):
            assert direct_tau(u, p, 1 << i) == 0
            checks += 1
    codes = []
    for a, b, c in product(range(9), repeat=3):
        if a+b+c != 8:
            continue
        w = [a+c, b+c, a+b]
        if min(w) >= 5:
            codes.append({'nonzero_U_covector_counts': [a, b, c], 'point_weights': w})
    assert codes == d['all_three_eight_live_codes_minpoint5'] and len(codes) == 3
    valid = 0
    for r in d['all36_A_C_code_and_extra_B_support_cases']:
        a = codes[r['A_code']]['point_weights']
        c = codes[r['C_code']]['point_weights']
        delta = r['extra_B_covector2']
        five = {u for u in (1, 2, 3) if a[u-1] == 5 or c[u-1] == 5}
        active = {u for u in (1, 2, 3) if ((delta & u).bit_count() & 1)}
        assert r['all_five_points_covered'] == (five <= active)
        if five <= active:
            assert a == c and len(five) == 2 and five == active
            valid += 1
    assert valid == 3
    # All size-five supports meet every support of size at least five
    # in the eight-slot remainder: the other near orientation is impossible.
    support_checks = 0
    sets = [set(c) for n in range(5, 9) for c in combinations(range(8), n)]
    for S in [s for s in sets if len(s) == 5]:
        for C in sets:
            assert len(S & C) >= 2
            support_checks += 1
    for r in d['last_two_numeric_contradictions']:
        L = r['R_B_live_U']
        assert L in (7, 8)
        assert r['forced_third_R_B_weight'] == 2*L-6 > L
    result = {'status': 'ANALYTIC_INDEPENDENT_TIGHT_SEM4_FULLSPAN_PASS',
              'data_sha256': DATA, 'primary_verifier_sha256': SOURCE,
              'audit_sha256': sha(Path(__file__)), 'literal_pairs': len(records),
              'actual_U_P_cross_cells': checks, 'two_space_codes': len(codes),
              'profile_support_cases': 36, 'compatible_profile_support_cases': valid,
              'near5_support_intersection_cases': support_checks,
              'no_FLAG5_assumption': False, 'global_rank19_claim': False,
              'seconds': time.monotonic()-start}
    (HERE / 'analytic_independent_audit.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
