"""Exact finite line-choice data for the generic minimal-SEM12 argument."""
from pathlib import Path
from itertools import product
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
MATRICES = [2, 4, 8, 32, 64, 128, 17, 272]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def dot(a, b):
    return (a & b).bit_count() & 1


def span(bs):
    out = {0}
    for b in bs:
        out |= {v ^ b for v in tuple(out)}
    return out


def app(bs, v):
    out = 0
    for i, b in enumerate(bs):
        if (v >> i) & 1:
            out ^= b
    return out


def actual(v):
    return app(MATRICES, v)


def mul(a, b):
    return sum((sum(((a >> (3*i+h)) & 1) * ((b >> (3*h+j)) & 1)
                    for h in range(3)) % 2) << (3*i+j)
               for i, j in product(range(3), repeat=2))


def tr(a):
    return ((a >> 0) ^ (a >> 4) ^ (a >> 8)) & 1


def tau(a, b, c):
    a, b, c = actual(a), actual(b), actual(c)
    return tr(mul(mul(a, b) ^ mul(b, a), c))


def records():
    src = ROOT / 'proofs/sl3_F_2/minimal_restriction_live18/data.json'
    rows = []
    for r in json.loads(src.read_text())['directions']:
        if r['type'] != 'semisimple_rank_four':
            continue
        x, W = r['x'], r['radical_basis']
        x_local = next(v for v in range(1, 16) if app(W, v) == x)
        rows.append({'x': x, 'radical_basis': W, 'x_local': x_local,
                     'nonzero_line_values': [u for u in range(1, 16)
                                             if not dot(u, x_local)]})
    return rows


def dependencies():
    names = ['minimal_restriction_live18/data.json',
             'radical_live_pairs19/data.json',
             'semisimple_six_minimal_live18/data.json']
    return {str((ROOT / 'proofs/sl3_F_2' / n).relative_to(ROOT)):
            sha(ROOT / 'proofs/sl3_F_2' / n) for n in names}


def main():
    start = time.monotonic()
    d = json.loads((HERE / 'data.json').read_text())
    assert d['verifier_sha256'] == sha(HERE / 'verify.py')
    assert d['dependencies'] == dependencies()
    rr = records()
    assert rr == d['all28_semisimple_records'] and len(rr) == 28
    actual_sem = []
    cells = 0
    for x in range(1, 256):
        rows = [sum(tau(x, 1 << i, 1 << j) << j for j in range(8))
                for i in range(8)]
        if len(span(rows)) == 16 and mul(actual(x), actual(x)) == actual(x):
            actual_sem.append(x)
    assert [r['x'] for r in rr] == actual_sem
    for r in rr:
        x, W = r['x'], r['radical_basis']
        assert len(span(W)) == 16 and app(W, r['x_local']) == x
        radical = {v for v in range(256)
                   if all(not tau(x, v, 1 << i) for i in range(8))}
        assert radical == span(W)
        assert len(r['nonzero_line_values']) == 7
        for u in r['nonzero_line_values']:
            assert not dot(u, r['x_local'])
            assert sum(dot(u, v) for v in range(16)) == 8
        cells += 2048
    pairs = {str(k): [[p, q] for p in range(1, 4) for q in range(1, 4)
                     if p+q <= k-4] for k in (6, 7)}
    assert pairs == d['possible_active_rank_pairs']
    markers = [[p, q] for p, q in product(range(64), repeat=2)
               if p.bit_count() >= 2 and q.bit_count() >= 2 and not dot(p, q)]
    assert markers == d['six_slot_marker_pairs']
    assert all(p and q and p+q <= 3 for p, q in pairs['7'])
    out = {'status': 'SEM_MINIMAL12_ACTIVE_LINES_DATA_PASS',
           'data_sha256': sha(HERE / 'data.json'),
           'verifier_sha256': sha(HERE / 'verify.py'),
           'semisimple_directions': len(rr), 'line_values': 196,
           'actual_radical_scalar_checks': cells,
           'six_marker_pairs': len(markers),
           'no_FLAG5_premise': False, 'original_near5_premise': False,
           'solver_calls': 0, 'formal_pending': True,
           'seconds': time.monotonic() - start}
    (HERE / 'verification.json').write_text(json.dumps(out, indent=2) + '\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
