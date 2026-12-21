"""New explicit matrix trace and independent high-pivot physical S3 cover.

This module imports no primary helper or earlier actual-tensor implementation.
"""
from itertools import combinations

X=64
UNITS=[1<<i for i in range(8)]
W=[128,64,4,1]
N=[32,16,8,2]

def parity(a,b):return (a&b).bit_count()&1
def linear(columns,word):
    v=0
    while word:
        b=word&-word;v^=columns[b.bit_length()-1];word^=b
    return v
def multiply(a,b):
    return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(3))&1 for j in range(3)) for i in range(3))
def actual():
    positions=[(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)]
    basis=[]
    for r,c in positions:basis.append(tuple(tuple(int(i==r and j==c) for j in range(3)) for i in range(3)))
    basis.extend([((1,0,0),(0,1,0),(0,0,0)),((0,0,0),(0,1,0),(0,0,1))])
    unit=[]
    for a in basis:
        row=[]
        for b in basis:
            ab=multiply(a,b);ba=multiply(b,a)
            comm=tuple(tuple(ab[i][j]^ba[i][j] for j in range(3)) for i in range(3))
            row.append(sum((sum(multiply(comm,c)[i][i] for i in range(3))&1)<<k for k,c in enumerate(basis)))
        unit.append(row)
    T=[[0]*256 for _ in range(256)]
    for a in range(1,256):
        low=a&-a;u=unit[low.bit_length()-1]
        for j in range(8):T[a][1<<j]=T[a^low][1<<j]^u[j]
        for b in range(1,256):
            if b&(b-1):T[a][b]=T[a][b&(b-1)]^T[a][b&-b]
    assert all(not T[a][a] for a in range(256))
    assert all(parity(T[a][b],c)==parity(T[b][c],a) for a in UNITS for b in UNITS for c in UNITS)
    return T

def codec(columns):
    piv={};relations=[]
    for i,value in enumerate(columns):
        tag=1<<i
        while value:
            k=(value&-value).bit_length()-1
            if k in piv:value^=piv[k][0];tag^=piv[k][1]
            else:piv[k]=(value,tag);break
        if not value:relations.append(tag)
    def solve(value):
        original=value;tag=0
        while value:
            k=(value&-value).bit_length()-1
            assert k in piv,(original,columns)
            value^=piv[k][0];tag^=piv[k][1]
        assert linear(columns,tag)==original
        return tag
    return len(piv),solve,relations
def basis(vectors):
    piv={}
    for value in vectors:
        while value:
            k=(value&-value).bit_length()-1
            if k in piv:value^=piv[k]
            else:piv[k]=value;break
    for k in sorted(piv,reverse=True):
        for j in list(piv):
            if j<k and piv[j]>>k&1:piv[j]^=piv[k]
    return tuple(piv[k] for k in sorted(piv))
def rank(vectors):return len(basis(vectors))
def remainder(value,rows):
    for row in rows:
        if value&-value==0:break
        k=(row&-row).bit_length()-1
        if value>>k&1:value^=row
    return value
def span(rows):
    result={0}
    for row in rows:result|={v^row for v in result}
    return result
def physical(vectors,start=()):
    rows=list(start);r=rank(rows)
    assert r==len(rows)
    for v in sorted(vectors):
        if rank(rows+[v])>r:rows.append(v);r+=1
    return rows
def ann(rows):return {v for v in range(256) if all(not parity(v,a) for a in rows)}
def planes3():
    axes=[1,2,4,8,16,32,128]
    for ps in combinations(range(7),3):
        free=[(i,j) for i,p in enumerate(ps) for j in range(p) if j not in ps]
        for word in range(1<<len(free)):
            rows=[1<<p for p in ps]
            for k,(i,j) in enumerate(free):
                if word>>k&1:rows[i]|=1<<j
            yield [linear(axes,row) for row in rows]
def factor(point):
    chunks=[point>>(4*i)&15 for i in range(4)]
    b=next(v for v in chunks if v)
    assert all(v in (0,b) for v in chunks)
    return sum(bool(v)<<i for i,v in enumerate(chunks)),b
def pair(a,b):return sum(b<<(4*i) for i in range(4) if a>>i&1)
def coordinate_transform(old_ab,new_ab):
    first={}
    for value in ann([X]):
        a=sum(parity(value,v)<<i for i,v in enumerate(old_ab))
        b=sum(parity(value,v)<<i for i,v in enumerate(new_ab))
        if a in first:assert first[a]==b
        first[a]=b
    assert len(first)==len(set(first.values()))==16
    images=[pair(first[1<<i],1<<(3-j)) for i in range(4) for j in range(4)]
    return lambda word:linear(images,word)
def ac(a,c):
    # Reverse physical first, middle-N and third coordinate orders.
    return [sum(1<<(32*(7-i)+8*j+7-k) for i in range(8) if a>>i&1 for k in range(8) if c>>k&1) for j in range(4)]
def repack(mask):
    value=0
    while mask:
        low=mask&-mask;k=low.bit_length()-1;mask^=low
        i,r=divmod(k,32);j,c=divmod(r,8)
        value|=1<<(32*(7-i)+8*(3-j)+7-c)
    return value
def target(T):
    return sum(1<<(32*(7-i)+8*j+7-k) for i,a in enumerate(UNITS) for j,n in enumerate(N) for k in range(8) if T[a][n]>>k&1)
def fixed(T,S):
    columns=[]
    for a in UNITS:
        columns.append(sum(1<<(32*(7-i)+8*j+7-k) for i in range(8) if a>>i&1 for j,n in enumerate(N) for k in range(8) if T[X][n]>>k&1))
    for c in UNITS:
        columns.append(sum(1<<(32*(7-i)+8*j+7-k) for i,a in enumerate(UNITS) for j,n in enumerate(N) if parity(T[a][n],X) for k in range(8) if c>>k&1))
    for a in N:
        for c in N:columns.extend(ac(a,c))
    for a in S:
        for c in UNITS:columns.extend(ac(a,c))
    L=physical(span(S)&span(N))
    for a in UNITS:
        for c in L:columns.extend(ac(a,c))
    assert len(columns)==176+32*len(L)
    return columns,L
def readout(T,S,ab,points):
    selected=[]
    for point in points:
        if rank(selected+[point])>len(selected):selected.append(point)
    assert len(selected)==8
    r,solve,relations=codec(selected);assert r==8 and not relations
    columns=[sum(parity(T[a][w],1<<k)<<(4*i+j) for i,a in enumerate(ab) for j,w in enumerate(W)) for k in range(8)]
    words=[solve(v) for v in columns]
    codes=[solve(p) for p in points]
    full=physical(range(256),[X]+ab);assert len(full)==8
    inverse={sum(parity(a,v)<<i for i,v in enumerate(full)):a for a in range(256)}
    first=[inverse[factor(p)[0]<<1] for p in points]
    third=[sum(parity(v,ell)<<k for k,v in enumerate(words)) for ell in range(256)]
    canonical=[remainder(a,basis(S)) for a in first]
    return selected,codes,first,third,canonical
