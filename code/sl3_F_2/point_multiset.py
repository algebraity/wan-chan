"""Encode a multiset of nonzero annihilator covectors with given cover floors.

No distinctness clause is present: each of c slots is an arbitrary nonzero
vector in the six-dimensional annihilator, and slots may repeat. Clauses use
only Boolean AND/XOR definitions, lexicographic sorting and counting floors.
Conditional UNSAT of this system is not a global tensor lower bound.
"""
import importlib.util
from pathlib import Path
import sys
REPO=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(REPO/'code/verification'))
sys.path.insert(0,str(REPO/'code/sat'))
from sl3 import dot, nullspace2,span2
from check_centralizer import CNF,evaluation


def encode(points, count, constraints):
    points=set(points)
    assert len(points)==63
    assert len(span2(points))==64
    basis=[]
    for p in sorted(points):
        if p not in span2(basis):basis.append(p)
    assert len(basis)==6 and span2(basis)==points|{0}
    enc=CNF()
    factors=[[enc.var() for _ in range(6)] for _ in range(count)]
    for f in factors:enc.clauses.append(f)
    for x,y in zip(factors,factors[1:]):enc.lex_le(x,y)
    for covering,floor in constraints:
        covering=set(covering)
        mask=sum(int(b in covering)<<j for j,b in enumerate(basis))
        assert mask
        for coord in range(64):
            p=0
            for j,b in enumerate(basis):
                if coord>>j&1:p^=b
            assert (p in covering)==bool(dot(coord,mask)), 'cover must be a linear evaluation'
        active=[evaluation(enc,f,mask) for f in factors]
        if floor>count:enc.clauses.append([])
        elif floor>0:enc.clauses.append([enc.at_least(active,floor)])
    return enc,factors,basis


def decode_verify(model,factors,basis,points,constraints):
    values=[]
    for f in factors:
        p=0
        for v,b in zip(f,basis):
            if model[v]:p^=b
        values.append(p)
    return all(p in points for p in values) and all(sum(p in cover for p in values)>=floor for cover,floor in constraints),values
