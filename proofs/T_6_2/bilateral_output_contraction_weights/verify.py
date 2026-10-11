#!/usr/bin/env python3
"""Read-only finite checking, not a substitute for field/Lean semantics."""
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
GOOD = [33,35,37,39,41,43,45,47,48,50,53,55,57,59,60,62]


def apply(cols, x):
    out = 0
    for j, c in enumerate(cols):
        if (x >> j) & 1:
            out ^= c
    return out


def inverse(cols):
    n = len(cols)
    rows = [sum(((cols[j] >> i) & 1) << j for j in range(n)) | (1 << (n+i))
            for i in range(n)]
    for j in range(n):
        k = next((k for k in range(j, n) if (rows[k] >> j) & 1), None)
        if k is None:
            return None
        rows[j], rows[k] = rows[k], rows[j]
        for i in range(n):
            if i != j and ((rows[i] >> j) & 1):
                rows[i] ^= rows[j]
    return [sum(((rows[i] >> (n+j)) & 1) << i for i in range(n))
            for j in range(n)]


def hankel(m):
    return [sum(((m >> (i+j)) & 1) << i for i in range(5) if i+j <= 5)
            for j in range(5)]


def main():
    cert = json.loads((HERE / 'certificate.json').read_text())
    assert [r['output_mask'] for r in cert['rows']] == GOOD
    for m in range(32, 64):
        bits = [(m >> i) & 1 for i in range(5)]
        a0,a1,a2,a3,a4 = bits
        determinant = a0 ^ (a4 & (1 ^ a2 ^ a3))
        H = hankel(m)
        assert (inverse(H) is not None) == bool(determinant) == (m in GOOD)
        C = [sum(((H[j+1] >> (i+1)) & 1) << i for i in range(4))
             for j in range(4)]
        Cinv_rows = [[0,0,0,1],[0,0,1,a4],
                     [0,1,a4,a4^a3],[1,a4,a4^a3,a4^a2]]
        Cinv = [sum(Cinv_rows[i][j] << i for i in range(4)) for j in range(4)]
        assert [apply(C, c) for c in Cinv] == [1,2,4,8]
    for row in cert['rows']:
        H = hankel(row['output_mask'])
        assert row['matrix_columns'] == H
        inv = row['inverse_columns']
        assert [apply(H,c) for c in inv] == [1,2,4,8,16]
        assert [apply(inv,c) for c in H] == [1,2,4,8,16]
    print('PASS:32 actual top-active Hankel matrices and block inverses;'
          '16 explicit inverse5×5 minors;normalized weight≥7 scope.')


if __name__ == '__main__':
    main()
