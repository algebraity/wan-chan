"""Independent formal-monomial and flat-matrix checks; no primary imports."""
from pathlib import Path
from itertools import product
from collections import defaultdict
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
DATA = '85ad5396b4434e4ba87387be1649667f2186c780270654b20d6375a502ac9b61'
SOURCE = '8fefae15dbc1a00c77a769a32d6f4397b479d209753f1c95cc6bf79d37e5f41b'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def span(vs):
    out = {0}
    for v in vs:
        out |= {a ^ v for a in tuple(out)}
    return out


def rank(vs):
    return len(span(vs)).bit_length()-1


def matrix(x):
    out = [0]*9
    for bit, i in enumerate([1, 2, 3, 5, 6, 7]):
        out[i] = (x >> bit) & 1
    out[0] = (x >> 6) & 1
    out[4] = ((x >> 6) ^ (x >> 7)) & 1
    out[8] = (x >> 7) & 1
    return out


def mul(a, b):
    out = [0]*9
    for i, j, h in product(range(3), repeat=3):
        out[3*i+j] ^= a[3*i+h] & b[3*h+j]
    return out


def tau(x, y, z):
    a, b, c = map(matrix, (x, y, z))
    ab, ba = mul(a, b), mul(b, a)
    m = mul([u ^ v for u, v in zip(ab, ba)], c)
    return m[0] ^ m[4] ^ m[8]


def main():
    start = time.monotonic()
    assert sha(HERE / 'data.json') == DATA
    assert sha(HERE / 'verify.py') == SOURCE
    d = json.loads((HERE / 'data.json').read_text())
    mon = [tuple(m) for m in d['quadratic_monomial_order']]
    assert mon == [(0, 0), (0, 1), (0, 2), (1, 1), (1, 2), (2, 2)]
    fibres = defaultdict(list)
    for row in d['all49_formal_linear_products']:
        a, b = row['first_linear_form'], row['second_linear_form']
        polynomial = set()
        for i, j in product(range(3), repeat=2):
            if (a & (1 << i)) and (b & (1 << j)):
                term = tuple(sorted([i, j]))
                polynomial.symmetric_difference_update({term})
        encoded = sum(1 << mon.index(t) for t in polynomial)
        assert encoded == row['formal_quadratic6'] and encoded
        fibres[encoded].append([a, b])
    assert {(r['first_linear_form'], r['second_linear_form'])
            for r in d['all49_formal_linear_products']} == set(product(range(1, 8), repeat=2))
    assert [{'quadratic6': h, 'factor_pairs': fibres[h]} for h in sorted(fibres)] == d['all28_quadratic_fibres']
    assert len(fibres) == 28
    for pairs in fibres.values():
        a, b = pairs[0]
        assert sorted(pairs) == sorted([[a, b]] if a == b else [[a, b], [b, a]])
        assert rank([p[1] for p in pairs]) <= 2
    records = d['all28_actual_SEM_quotients']
    assert len(records) == 28 and len({r['sem_input'] for r in records}) == 28
    cells = 0
    for r in records:
        x, W, Q = r['sem_input'], r['radical_basis'], r['quotient_basis']
        mx = [sum(tau(x, 1 << i, 1 << j) << j for j in range(8)) for i in range(8)]
        assert rank(mx) == 4
        assert span(W) == {v for v in range(256)
                           if all(not ((v & row).bit_count() & 1) for row in mx)}
        assert rank([x] + Q) == 4 and span([x] + Q) == span(W)
        t = [tau(a, b, c) for a, b, c in product(Q, repeat=3)]
        assert t == r['quotient_tensor27']
        assert t == [int(len({i, j, k}) == 3) for i, j, k in product(range(3), repeat=3)]
        for mode in range(3):
            rows = []
            for a in range(3):
                packed = 0
                for b, c in product(range(3), repeat=2):
                    ix = [b, c]
                    ix.insert(mode, a)
                    packed |= tau(*(Q[i] for i in ix)) << (3*b+c)
                rows.append(packed)
            assert rank(rows) == 3
        cells += 27
    result = {'status': 'ANALYTIC_INDEPENDENT_TIGHT_SEM4_REMAINDER_PASS',
              'data_sha256': DATA, 'primary_verifier_sha256': SOURCE,
              'audit_sha256': sha(Path(__file__)), 'formal_products': 49,
              'formal_fibres': 28, 'actual_SEM_quotient_cells': cells,
              'Boolean_square_reduction': False, 'global_exclusion_claim': False,
              'seconds': time.monotonic()-start}
    (HERE / 'analytic_independent_audit.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
