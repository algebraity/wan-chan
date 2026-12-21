"""Complete small high-weight cover with literal point/pencil witnesses."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = ROOT / 'proofs/sl3_F_2'
W = [1, 4, 64, 128]
MAT = [2, 4, 8, 32, 64, 128, 17, 272]
SPECIAL = [7, 15, 3, 9, 10]
ODD = [4, 5, 6, 12, 13, 14]
EVEN = [1, 2, 8, 11]
SIX = [[3, 8, 11], [3, 12, 15], [5, 10, 15],
       [5, 11, 14], [6, 9, 15], [6, 11, 13]]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def dot(a, b):
    return (a & b).bit_count() & 1


def app(bs, v):
    out = 0
    for i, b in enumerate(bs):
        if (v >> i) & 1:
            out ^= b
    return out


def span(bs):
    return {app(bs, v) for v in range(1 << len(bs))}


def mul(a, b):
    return sum((sum(((a >> (3*i+h)) & 1) * ((b >> (3*h+j)) & 1)
                    for h in range(3)) % 2) << (3*i+j)
               for i, j in product(range(3), repeat=2))


def tau(a, b, c):
    a, b, c = app(MAT, a), app(MAT, b), app(MAT, c)
    z = mul(mul(a, b) ^ mul(b, a), c)
    return ((z >> 0) ^ (z >> 4) ^ (z >> 8)) & 1


def geometry():
    points = []
    for v in range(1, 16):
        x = app(W, v)
        rows = [sum(tau(x, 1 << i, 1 << j) << j for j in range(8))
                for i in range(8)]
        points.append({'local': v, 'physical': x,
                       'rank': len(span(rows)).bit_length()-1})
    pp = json.loads((P / 'pencil_capacity18/data.json').read_text())
    lookup = {tuple(r['points']): r for r in pp['pencils']}
    planes = []
    for a in range(1, 16):
        for b in range(a+1, 16):
            if a ^ b <= b:
                continue
            local = [a, b, a ^ b]
            r = lookup[tuple(sorted(app(W, x) for x in local))]
            planes.append({'local_points': local, 'floor': r['rank'],
                           'witness': r['witness'],
                           'zero_covectors': [q for q in range(1, 16)
                                              if all(not dot(q, x) for x in local)]})
    return {'points': points, 'pencils': planes}


def cover(g):
    out = []
    for case in range(6):
        fixed = {q: 0 for q in range(1, 16)}
        if case:
            fixed[SPECIAL[case-1]] = 1
        for odd in product(range(3), repeat=6):
            ns = dict(fixed)
            ns.update(zip(ODD, odd))
            k = sum(ns[q] for q in range(1, 16) if dot(q, 4))
            if k < 9:
                continue
            remaining = 12 - sum(ns.values())
            if remaining < 0:
                continue
            for first3 in product(range(remaining+1), repeat=3):
                last = remaining-sum(first3)
                if last < 0:
                    continue
                even = [*first3, last]
                if even[2] > 2:
                    continue
                counts = dict(ns)
                counts.update(zip(EVEN, even))
                assert sum(counts.values()) == 12
                weights = {v: sum(n*dot(q, v) for q, n in counts.items())
                           for v in range(1, 16)}
                row = {'special_case': case, 'odd_counts': list(odd),
                       'even_counts': even, 'point_weight': k}
                bad = next((r for r in g['points']
                            if weights[r['local']] < r['rank']), None)
                if bad:
                    row['kind'] = 'POINT'
                    row['certificate'] = [bad['local'], weights[bad['local']], bad['rank']]
                else:
                    bad = next((r for r in g['pencils']
                                if 12-sum(counts[q] for q in r['zero_covectors']) < r['floor']), None)
                    if bad:
                        row['kind'] = 'PENCIL'
                        row['certificate'] = [bad['local_points'],
                                              12-sum(counts[q] for q in bad['zero_covectors']), bad['floor']]
                    else:
                        flags = [v for v in [1, 2, 7] if weights[v] == 5]
                        row['kind'] = 'FLAG5' if flags else 'THREE_FLAG4_CORE'
                        row['certificate'] = flags if flags else [weights[v] for v in [1, 2, 7]]
                        if not flags:
                            assert row['certificate'] == [4, 4, 4] and k == 12
                out.append(row)
    return out


def dependencies():
    names = ['pencil_capacity18/data.json', 'sem12_three_FLAG4_obstruction18/data.json',
             'sem12_three_FLAG4_obstruction18/verify.py',
             'flag_near5_exclusion18/data.json', 'flag_near5_exclusion18/verify.py']
    return {str((P / n).relative_to(ROOT)): sha(P / n) for n in names}


def main():
    start = time.monotonic()
    d = json.loads((HERE / 'data.json').read_text())
    assert d['dependencies'] == dependencies()
    assert d['verifier_sha256'] == sha(HERE / 'verify.py')
    g = geometry()
    assert g == d['geometry']
    six = [r for r in g['pencils'] if r['local_points'] in SIX]
    assert len(six) == 6 and all(r['floor'] == 10 for r in six)
    coefficients = {q: sum(q in r['zero_covectors'] for r in six)
                    for q in range(1, 16)}
    assert coefficients == {q: dot(q, 4) + 2*(q in SPECIAL) for q in range(1, 16)}
    assert next(r for r in g['pencils'] if r['local_points'] == [3, 5, 6])['zero_covectors'] == [7, 8, 15]
    assert all(any(q in r['zero_covectors'] for r in six) for q in ODD)
    cc = cover(g)
    assert cc == d['all7555_count_tuples'] and len(cc) == 7555
    hist = Counter(r['kind'] for r in cc)
    assert hist == {'POINT': 5603, 'PENCIL': 1880, 'FLAG5': 71, 'THREE_FLAG4_CORE': 1}
    core = json.loads((P / 'sem12_three_FLAG4_obstruction18/data.json').read_text())
    unique = next(r for r in cc if r['kind'] == 'THREE_FLAG4_CORE')
    assert unique['odd_counts'] == [2]*6 and unique['special_case'] == 0 and unique['even_counts'] == [0]*4
    assert core['surviving_linear_obstruction']['first'] == [4, 4, 5, 5, 6, 6, 12, 12, 13, 13, 14, 14]
    maps = core['all28_actual_normalizations']
    assert maps == d['all28_actual_normalizations'] and len(maps) == 28
    for r in maps:
        imgs = r['images']
        assert len(span(imgs)) == 256 and app(imgs, 64) == r['point']
        target_radical = {v for v in range(256)
                          if all(not tau(r['point'], v, 1 << i) for i in range(8))}
        assert {app(imgs, v) for v in span(W)} == target_radical
        assert all(mul(app(MAT, app(imgs, v)), app(MAT, app(imgs, v))) == 0
                   for v in [1, 4, 69])
        for i, j, k in product(range(8), repeat=3):
            assert tau(imgs[i], imgs[j], imgs[k]) == tau(1 << i, 1 << j, 1 << k)
    out = {'status': 'SEM_MINIMAL12_HIGH_WEIGHT_STATIC_COVER_PASS',
           'data_sha256': sha(HERE / 'data.json'),
           'verifier_sha256': sha(HERE / 'verify.py'),
           'complete_count_tuples': len(cc), 'static_witness_counts': dict(hist),
           'actual_automorphism_tensor_cells': 28*512,
           'exploratory1583_code_enumeration_used': False,
           'no_FLAG5_Lean_composition_pending': True,
           'new_global_rank19_claim': False, 'solver_calls': 0,
           'formal_pending': True, 'seconds': time.monotonic()-start}
    (HERE / 'verification.json').write_text(json.dumps(out, indent=2) + '\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
