"""Independent H8 physical subspaces and reversed-axis full-N generators."""
from pathlib import Path
from itertools import combinations
import importlib.util

ROOT = Path(__file__).resolve().parents[3]
HELPER = ROOT / 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
spec = importlib.util.spec_from_file_location('H8_explicit_matrix_only', HELPER)
G = importlib.util.module_from_spec(spec)
spec.loader.exec_module(G)
T = G.actual()
X = 64
W = [1, 4, 64, 128]
U = [1 << i for i in range(8)]


def spaces(axes, dimension):
    """High-pivot RREF, unlike the subject's low-pivot enumeration."""
    for ps in combinations(range(len(axes)), dimension):
        free = [(i, j) for i, p in enumerate(ps) for j in range(p) if j not in ps]
        for word in range(1 << len(free)):
            rows = [1 << p for p in ps]
            for k, (i, j) in enumerate(free):
                if word >> k & 1:
                    rows[i] |= 1 << j
            yield [G.linear(axes, v) for v in rows]


def descending(space, start=()):
    rows = list(start)
    for v in sorted(space, reverse=True):
        if G.rank(rows+[v]) > len(rows):
            rows.append(v)
    return rows


def columns(ab, wb=W):
    return [sum(G.parity(T[a][w], 1 << k) << (4*i+j)
                for i, a in enumerate(ab) for j, w in enumerate(wb)) for k in range(8)]


def factor(point):
    lo, hi = point & 15, point >> 4
    b = lo or hi
    assert b and lo in (0, b) and hi in (0, b)
    return bool(lo) | (bool(hi) << 1), b


def fixed(S):
    """Complete all-P allowance in descending middle-N and reversed axes."""
    out = []
    for a in U:
        out.append(sum(1 << (32*(7-i)+8*j+7-k)
                       for i in range(8) if a >> i & 1
                       for j, n in enumerate(G.N) for k in range(8) if T[X][n] >> k & 1))
    for c in U:
        out.append(sum(1 << (32*(7-i)+8*j+7-k)
                       for i, a in enumerate(U) for j, n in enumerate(G.N)
                       if G.parity(T[a][n], X) for k in range(8) if c >> k & 1))
    for a in G.N:
        for c in G.N:
            out.extend(G.ac(a, c))
    for a in S:
        for c in U:
            out.extend(G.ac(a, c))
    L = descending(G.span(S) & G.span(G.N))
    for a in U:
        for c in L:
            out.extend(G.ac(a, c))
    assert len(out) == 80+32*len(S)+32*len(L)
    return out, L


def middle(rb):
    return [sum(G.parity(T[a][w], c) << j for j, w in enumerate(W))
            for a in U for c in rb]


def through_x(K, dimension):
    """Enumerate physical SETS by successive extensions, not quotient RREF."""
    level = {(0, X)}
    for _ in range(1, dimension):
        level = {tuple(sorted(set(V) | {w ^ v for w in V}))
                 for V in level for v in K-set(V)}
    return level


def symbolic_outside():
    """Free-vector tensor atoms; no coordinate Boolean or idempotent rules."""
    counts = []
    for p in range(16):
        total = set()
        atom_uses = 0
        def term(aa, bb, cc):
            nonlocal atom_uses
            for a in aa:
                for b in bb:
                    for c in cc:
                        atom_uses += 1
                        atom = a, b, c
                        if atom in total:
                            total.remove(atom)
                        else:
                            total.add(atom)
        for j in range(4):
            u, b = 'u'+str(j), 'b'+str(j)
            if p >> j & 1:
                d, aj = ['d'+str(j)], ['a', u, 'd'+str(j)]
                term(aj, [b], [u, 'c'])
                term(['a'], [b], ['c'])
            else:
                d, aj = [u], ['z'+str(j)]
                term(aj, [b], [u])
            term(['a'], [b], [u])
            term([u], [b], ['c'])
            term([u], [b], [u])
            term(d, [b], ['c', u])
            if not (p >> j & 1):
                term(aj+['a'], [b], [u])
        assert not total
        counts.append(atom_uses)
    return counts
