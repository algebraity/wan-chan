"""Separate explicit-matrix H6 geometry; no subject helper imports."""
from pathlib import Path
from itertools import combinations
import importlib.util
ROOT=Path(__file__).resolve().parents[3]
P=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
s=importlib.util.spec_from_file_location('H6_independent_explicit_matrix',P)
G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
T=G.actual()
def descending(space,initial=()):
    rows=list(initial);r=G.rank(rows);assert len(rows)==r
    for v in sorted(space,reverse=True):
        if G.rank(rows+[v])>r:rows.append(v);r+=1
    return rows
def planes4():
    axes=[1,2,4,8,16,32,128]
    for pivots in combinations(range(7),4):
        free=[(i,j)for i,p in enumerate(pivots)for j in range(p)if j not in pivots]
        for word in range(1<<len(free)):
            rows=[1<<p for p in pivots]
            for k,(i,j)in enumerate(free):
                if word>>k&1:rows[i]|=1<<j
            yield [G.linear(axes,r)for r in rows]
def factor(point):
    chunks=[point>>(4*i)&15 for i in range(3)]
    b=next(v for v in chunks if v)
    assert all(v in(0,b)for v in chunks)
    return sum(bool(v)<<i for i,v in enumerate(chunks)),b
def columns(ab,wb):
    return [sum(G.parity(T[a][w],1<<c)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(wb))for c in range(8)]
def broad(S):
    out=[]
    for a in G.UNITS:
        out.append(sum(1<<(32*(7-i)+8*j+7-k)for i in range(8)if a>>i&1 for j,n in enumerate(G.N)for k in range(8)if T[64][n]>>k&1))
    for c in G.UNITS:
        out.append(sum(1<<(32*(7-i)+8*j+7-k)for i,a in enumerate(G.UNITS)for j,n in enumerate(G.N)if G.parity(T[a][n],64)for k in range(8)if c>>k&1))
    for a in G.N:
        for c in G.N:out.extend(G.ac(a,c))
    for a in S:
        for c in G.UNITS:out.extend(G.ac(a,c))
    L=descending(G.span(S)&G.span(G.N))
    for a in G.UNITS:
        for c in L:out.extend(G.ac(a,c))
    assert len(out)==208+32*len(L)
    return out,L
def readout(S,ab,points):
    selected=descending(points);assert len(selected)==7
    rank,solve,relations=G.codec(selected);assert rank==7 and not relations
    codes=[solve(p)for p in points];words=[solve(v)for v in columns(ab,G.W)]
    full=descending(range(256),[64]+ab)
    inverse={sum(G.parity(a,v)<<i for i,v in enumerate(full)):a for a in range(256)}
    assert len(inverse)==256
    first=[inverse[factor(p)[0]<<1]for p in points]
    third=[sum(G.parity(w,e)<<k for k,w in enumerate(words))for e in range(128)]
    return codes,first,third
def basis_third(codes,third,choice):
    rank,solve,relations=G.codec([codes[i]for i in choice]);assert rank==7 and not relations
    dual=[sum((solve(1<<j)>>i&1)<<j for j in range(7))for i in range(7)]
    assert all(G.parity(codes[choice[j]],dual[i])==(i==j)for i in range(7)for j in range(7))
    return [third[e]for e in dual]
def reverse4(v):return sum((v>>i&1)<<(3-i)for i in range(4))
def signature(S,a,b):return G.remainder(a,G.basis(S)),b
