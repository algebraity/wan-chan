"""Pinned positive arithmetic only, copied before H11 calibration.

No H10 count argument, negative conclusion or producer is imported/executed.
The complete source/frame proof is supplied by this package's own README.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import hashlib
import json

X=64
WB=[1,4,64,128]
NB=[2,8,16,32]
UNITS=[1<<i for i in range(8)]
BM=[2,4,8,32,64,128,17,272]

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def read(p):
    return json.loads(p.read_text())

def dot(a, b):
    return (a & b).bit_count() & 1

def lin(bs, word):
    out = 0
    for i, b in enumerate(bs):
        if word >> i & 1:
            out ^= b
    return out

def basis(vs):
    pivots = {}
    for v in sorted(vs):
        while v:
            j = v.bit_length()-1
            if j in pivots:
                v ^= pivots[j]
            else:
                pivots[j] = v
                break
    return [pivots[j] for j in sorted(pivots, reverse=True)]

def rank(vs):
    return len(basis(vs))

def span(bs):
    return [lin(bs, word) for word in range(1 << len(bs))]

def ann(bs):
    return [v for v in range(256) if all(not dot(v, b) for b in bs)]

def mul(a, b):
    out = 0
    for i, j, k in product(range(3), repeat=3):
        out ^= ((a >> (3*i+k) & 1) & (b >> (3*k+j) & 1)) << (3*i+j)
    return out

def trace(a):
    return (a ^ (a >> 4) ^ (a >> 8)) & 1

def encode(a):
    assert trace(a) == 0
    return (sum(((a >> j) & 1) << i for i, j in enumerate([1, 2, 3, 5, 6, 7]))
            + ((a & 1) << 6) + (((a >> 8) & 1) << 7))

def actual():
    matrices = [lin(BM, a) for a in range(256)]
    assert all(encode(matrices[a]) == a for a in range(256))
    primitive = [[sum(trace(mul(mul(a, b) ^ mul(b, a), c)) << i
                      for i, c in enumerate(BM)) for b in BM] for a in BM]
    table = [[lin([lin(row, b) for row in primitive], a) for b in range(256)]
             for a in range(256)]
    assert all(table[a][a] == 0 and table[a][b] == table[b][a]
               for a in range(256) for b in range(256))
    gram = [sum(trace(mul(a, b)) << j for j, b in enumerate(BM)) for a in BM]
    assert rank(gram) == 8
    return matrices, primitive, table, gram

def outer8(b, c):
    return sum(c << (8*i) for i in range(8) if b >> i & 1)

def positive_minor(rows, d, width=8):
    inds, chosen = [], []
    for i, row in enumerate(rows):
        if rank(chosen+[row]) > len(chosen):
            inds.append(i)
            chosen.append(row)
        if len(chosen) == d:
            break
    assert len(chosen) == d
    for cs in combinations(range(width), d):
        square = [sum(((r >> c) & 1) << j for j, c in enumerate(cs)) for r in chosen]
        if rank(square) == d:
            return dict(row_indices=inds, column_indices=list(cs),
                        literal_square_rows=square, determinant_F2=1)
    raise AssertionError('missing positive minor')

def inverse_form(T, x):
    N = basis(T[x][u] for u in UNITS)
    W = basis(ann(N))
    assert len(N) == len(W) == 4
    lifts = {}
    for d in range(256):
        lifts.setdefault(T[x][d], d)
    assert set(lifts) == set(span(N))
    assert all(T[x][lifts[c]] == c for c in span(N))
    form = [[dot(b, lifts[c]) for c in span(N)] for b in span(N)]
    assert all(form[i][i] == 0 and form[i][j] == form[j][i]
               for i in range(16) for j in range(16))
    assert rank([sum(dot(b, lifts[c]) << j for j, c in enumerate(N)) for b in N]) == 4
    return N, W, lifts, form
