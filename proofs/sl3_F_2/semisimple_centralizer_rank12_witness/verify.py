"""Direct 3x3 verification of exact twelve-term restricted algorithms over F2."""
from pathlib import Path
from itertools import product
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
# Row-major matrix entries. Inputs are ordered E12,E13,E21,E23,E31,E32,
# E11+E22,E22+E33. Every factor below is a covector in these coordinates.
MATRICES = [2, 4, 8, 32, 64, 128, 17, 272]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def multiply(a, b):
    out = 0
    for i, j in product(range(3), repeat=2):
        bit = 0
        for h in range(3):
            bit ^= ((a >> (3*i+h)) & 1) & ((b >> (3*h+j)) & 1)
        out |= bit << (3*i+j)
    return out


def trace(a):
    return ((a >> 0) ^ (a >> 4) ^ (a >> 8)) & 1


def actual(v):
    out = 0
    for i, m in enumerate(MATRICES):
        if (v >> i) & 1:
            out ^= m
    return out


def dot(a, b):
    return (a & b).bit_count() & 1


def tau(a, b, c):
    a, b, c = actual(a), actual(b), actual(c)
    return trace(multiply(multiply(a, b) ^ multiply(b, a), c))


def span(basis):
    out = {0}
    for b in basis:
        out |= {v ^ b for v in tuple(out)}
    return out


def main():
    started = time.monotonic()
    data = json.loads((HERE / 'data.json').read_text())
    assert data['verifier_sha256'] == sha(HERE / 'verify.py')
    assert data['matrix_basis_row_major'] == MATRICES
    W = data['restriction_basis8']
    assert W == [1, 4, 64, 128]
    assert len(span(W)) == 16
    x = data['semisimple_direction8']
    assert x == 64 and multiply(actual(x), actual(x)) == actual(x)
    radical = {v for v in range(256)
               if all(not tau(x, v, 1 << i) for i in range(8))}
    assert radical == span(W)
    target = [tau(w, 1 << i, 1 << j)
              for w in W for i, j in product(range(8), repeat=2)]
    assert target == data['target256']
    assert sum(target) == data['target_nonzero_cells']
    first = data['first_covectors4']
    assert len(first) == 12 and all(0 < q < 16 for q in first)
    algorithms = data['algorithms']
    assert len(algorithms) == 36
    cells = 0
    for algorithm in algorithms:
        pairs = algorithm['opposite_covectors8']
        assert len(pairs) == 12
        assert all(0 < a < 256 and 0 < c < 256 for a, c in pairs)
        assert all(not dot(a, x) and not dot(c, x) for a, c in pairs)
        for h, i, j in product(range(4), range(8), range(8)):
            value = 0
            for q, (a, c) in zip(first, pairs):
                value ^= ((q >> h) & 1) & ((a >> i) & 1) & ((c >> j) & 1)
            assert value == target[64*h + 8*i + j]
            cells += 1
    assert len({tuple(map(tuple, a['opposite_covectors8'])) for a in algorithms}) == 36
    lower_path = ROOT / data['lower_bound_record']['path']
    assert sha(lower_path) == data['lower_bound_record']['sha256']
    lower = next(r for r in json.loads(lower_path.read_text())['directions']
                 if r['x'] == x)
    assert lower == data['lower_bound_record']['record']
    assert lower['restriction_rank_lower'] == 12
    result = {
        'status': 'SEMISIMPLE_RESTRICTION_TWELVE_TERM_ALGORITHMS_PASS',
        'scope': 'Only tau restricted to W times V times V; no eighteen-term full tensor algorithm',
        'data_sha256': sha(HERE / 'data.json'),
        'verifier_sha256': sha(HERE / 'verify.py'),
        'distinct_algorithms': len(algorithms),
        'actual_cells_per_algorithm': 256,
        'actual_coefficient_identities': cells,
        'existing_lower_bound': 12,
        'new_lower_bound_proved_here': False,
        'solver_calls': 0,
        'formal_pending': True,
        'seconds': time.monotonic() - started,
    }
    (HERE / 'verification.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
