"""Positive binary linear algebra for the proof-first rank-one-free cover.

Only finite vector operations occur here. No theorem output is imported.
"""
from itertools import combinations


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(rows, word):
    v = 0
    for i, row in enumerate(rows):
        if word >> i & 1:
            v ^= row
    return v


def pivots(rows):
    p = {}
    for row in rows:
        while row:
            k = (row & -row).bit_length()-1
            if k in p:
                row ^= p[k]
            else:
                p[k] = row
                break
    return p


def rank(rows):
    return len(pivots(rows))


def basis(rows):
    return list(pivots(rows).values())


def span(rows):
    rows = basis(rows)
    return [lin(rows, word) for word in range(1 << len(rows))]


def reduce(v, p):
    for k in sorted(p):
        if v >> k & 1:
            v ^= p[k]
    return v


def kernel(rows, width):
    rows = list(rows)
    assert all(0 <= v < 1 << width for v in rows)
    p = pivots(rows)
    out = []
    for free in range(width):
        if free in p:
            continue
        v = 1 << free
        for k in sorted(p, reverse=True):
            if dot(v, p[k]):
                v ^= 1 << k
        assert all(not dot(v, r) for r in rows)
        out.append(v)
    assert rank(out) == len(out) == width-len(p)
    return out


def row_solver(rows):
    """Return original-row XOR masks, preserving each original index."""
    p = {}
    for i, v in enumerate(rows):
        word = 1 << i
        while v:
            k = (v & -v).bit_length()-1
            if k in p:
                v ^= p[k][0]
                word ^= p[k][1]
            else:
                p[k] = (v, word)
                break

    def solve(v):
        target = v
        word = 0
        for k in sorted(p):
            if v >> k & 1:
                v ^= p[k][0]
                word ^= p[k][1]
        assert not v
        assert lin(rows, word) == target
        return word
    return solve


def positive_minor(rows, width):
    rows = list(rows)
    chosen, indices = [], []
    for i, row in enumerate(rows):
        if rank(chosen+[row]) > len(chosen):
            chosen.append(row)
            indices.append(i)
    columns = sorted(pivots(chosen))
    square = [sum(((row >> j) & 1) << k for k, j in enumerate(columns))
              for row in chosen]
    assert all(0 <= row < 1 << width for row in rows)
    assert rank(square) == len(indices) == len(columns)
    return dict(rows=indices, columns=columns, square=square, determinant_F2=1)


def check_minor(rows, width, certificate):
    rr, cc = certificate['rows'], certificate['columns']
    assert len(rr) == len(cc) and len(set(rr)) == len(rr) and len(set(cc)) == len(cc)
    assert all(0 <= i < len(rows) for i in rr) and all(0 <= j < width for j in cc)
    square = [sum(((rows[i] >> j) & 1) << k for k, j in enumerate(cc)) for i in rr]
    assert square == certificate['square'] and rank(square) == len(rr)
    assert certificate['determinant_F2'] == 1
    return len(rr)


def outer(a, b, width):
    return sum(b << (width*i) for i in range(a.bit_length()) if a >> i & 1)


def subspaces4():
    lines = sorted({tuple(sorted([0, a, b, a ^ b]))
                    for a, b in combinations(range(1, 16), 2)})
    planes = sorted({tuple(v for v in range(16) if not dot(v, f)) for f in range(1, 16)})
    result = []
    for U in lines+planes:
        ub = basis(U)
        quotient = kernel(ub, 4)
        assert len(ub) in (2, 3) and len(quotient) == 4-len(ub)
        assert {v for v in range(16) if all(not dot(v, f) for f in quotient)} == set(U)
        result.append(dict(points=list(U), basis=ub, quotient_rows=quotient,
                           support_mask=sum(1 << (v-1) for v in U if v)))
    assert len(lines) == 35 and len(planes) == 15 and len(result) == 50
    return result


def projected(matrix, quotient, third_width):
    rows = [(matrix >> (third_width*i)) & ((1 << third_width)-1) for i in range(4)]
    return sum(lin(rows, f) << (third_width*j) for j, f in enumerate(quotient))
