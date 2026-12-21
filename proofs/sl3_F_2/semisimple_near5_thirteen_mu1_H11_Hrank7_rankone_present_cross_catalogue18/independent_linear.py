"""Separate generic greatest-pivot binary arithmetic and positive minors.
No primary helper, exploratory output, solver or negative module is imported.
"""
from itertools import combinations, product
from collections import Counter
import hashlib, json

def dot(a,b): return (a&b).bit_count()%2
def xor(rows,mask):
    out=0
    while mask:
        low=mask&-mask;out^=rows[low.bit_length()-1];mask^=low
    return out
def pivots(rows):
    p={}
    for v in rows:
        while v:
            k=v.bit_length()-1
            if k in p:v^=p[k]
            else:p[k]=v;break
    return p
def rank(rows):return len(pivots(rows))
def reduce(v,p):
    for k in sorted(p,reverse=True):
        if v>>k&1:v^=p[k]
    return v
def basis(rows):
    p=pivots(rows)
    return [p[k] for k in sorted(p,reverse=True)]
def kernel(rows,width):
    rows=list(rows);assert all(0<=v<1<<width for v in rows)
    p=pivots(rows);out=[]
    for free in range(width-1,-1,-1):
        if free in p:continue
        v=1<<free
        for k in sorted(p):
            if dot(v,p[k]):v^=1<<k
        assert all(not dot(v,r) for r in rows);out.append(v)
    assert len(out)==rank(out)==width-len(p)
    return out
def span(rows):
    out={0}
    for v in basis(rows):out|={w^v for w in tuple(out)}
    return out
def solver(rows):
    p={}
    for i,v in enumerate(rows):
        m=1<<i
        while v:
            k=v.bit_length()-1
            if k in p:v^=p[k][0];m^=p[k][1]
            else:p[k]=(v,m);break
    def solve(v):
        target=v;m=0
        for k in sorted(p,reverse=True):
            if v>>k&1:v^=p[k][0];m^=p[k][1]
        assert not v and xor(rows,m)==target
        return m
    return solve
def outer(a,b,width):return sum(b<<(width*i) for i in range(a.bit_length()) if a>>i&1)
def reverse4(v):return sum((v>>i&1)<<(3-i) for i in range(4))
def minor(rows,width,cert):
    rr,cc=cert['rows'],cert['columns']
    assert len(rr)==len(cc)==len(set(rr))==len(set(cc))
    assert all(0<=i<len(rows) for i in rr) and all(0<=j<width for j in cc)
    square=[sum((rows[i]>>j&1)<<k for k,j in enumerate(cc)) for i in rr]
    assert square==cert['square'] and rank(square)==len(rr) and cert['determinant_F2']==1
    return len(rr)
def digest(value):return hashlib.sha256(json.dumps(value,sort_keys=True,separators=(',',':')).encode()).hexdigest()
