"""Literal arithmetic and quotient-first geometry; no subject imports."""
from itertools import product
U=[1<<i for i in range(8)];X=64;W=[128,64,4,1];N=[32,16,8,2]
def dot(a,b):return (a&b).bit_count()%2
def combo(b,w):
    z=0
    for i,x in enumerate(b):
        if w>>i&1:z^=x
    return z
def span(b):
    z={0}
    for x in b:z|={v^x for v in tuple(z)}
    return z
def rank(rows):
    p={}
    for v in rows:
        while v:
            k=(v&-v).bit_length()-1
            if k in p:v^=p[k]
            else:p[k]=v;break
    return len(p)
def ann(b):
    b=tuple(b)
    return {v for v in range(256) if all(not dot(v,r) for r in b)}
def greedy(b):
    out=[]
    for v in sorted(set(b),reverse=True):
        if rank(out+[v])>len(out):out.append(v)
    return out
def mat(v):
    b=[v>>i&1 for i in range(8)]
    return (b[6],b[0],b[1],b[2],b[6]^b[7],b[3],b[4],b[5],b[7])
def mm(a,b):return tuple(sum(a[3*i+k]*b[3*k+j] for k in range(3))%2 for i in range(3) for j in range(3))
def tr(a):return a[0]^a[4]^a[8]
def coord(a):
    assert not tr(a)
    return sum(a[k]<<i for i,k in enumerate([1,2,3,5,6,7,0,8]))
def bracket(a,b):
    ab=mm(mat(a),mat(b));ba=mm(mat(b),mat(a))
    return coord(tuple(x^y for x,y in zip(ab,ba)))
def actual():
    gram=[sum(tr(mm(mat(a),mat(b)))<<j for j,b in enumerate(U)) for a in U]
    assert rank(gram)==8
    base=[[combo(gram,bracket(a,b)) for b in U] for a in U]
    table=[[combo([combo(row,b) for row in base],a) for b in range(256)] for a in range(256)]
    assert all(table[a][b]==table[b][a] for a,b in product(range(256),repeat=2))
    return table
def positive(rows,p):
    rr=p['actual_row_indices'];cc=p['actual_column_indices']
    assert len(rr)==len(cc)==len(set(rr))==len(set(cc))
    small=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(cc)) for i in rr]
    assert small==p['literal_square_rows'] and rank(small)==len(rr) and p['determinant_F2']==1
def all_spaces():
    # E/<x> is a line in V/<x>; its unique representative has x-coordinate zero.
    out={}
    for v in range(1,256):
        if v&X:continue
        e=frozenset([0,X,v,v^X]);s=frozenset(ann(e))
        assert len(s)==64 and len(e)==4 and ann(s)==set(e)
        assert s not in out;out[s]=(e,v)
    assert len(out)==127
    return out
def map_system(source,target):
    from itertools import combinations
    pairs=list(combinations(range(4),2));cols=[]
    for i in range(4):
        for y in target:
            image=[0]*4;image[i]=y;z=0
            for k in range(4):z|=bracket(source[k],image[k])<<(8*k)
            for k,(a,b) in enumerate(pairs):
                z|=(bracket(source[a],image[b])^bracket(source[b],image[a]))<<(8*(k+4))
            cols.append(z)
    rows=[sum(((v>>k)&1)<<j for j,v in enumerate(cols)) for k in range(80)]
    return cols,rows
def split(word,positions):return sum(((word>>i)&1)<<j for j,i in enumerate(positions))
def gl3():
    out=[];identity=(1,0,0,0,1,0,0,0,1)
    for columns in product(range(7,0,-1),repeat=3):
        if rank(columns)!=3:continue
        g=tuple(columns[j]>>i&1 for i in range(3) for j in range(3))
        invcols=[next(z for z in range(1,8) if combo(columns,z)==1<<j) for j in range(3)]
        gi=tuple(invcols[j]>>i&1 for i in range(3) for j in range(3))
        assert mm(g,gi)==mm(gi,g)==identity;out.append((g,gi))
    assert len(out)==168
    return out
