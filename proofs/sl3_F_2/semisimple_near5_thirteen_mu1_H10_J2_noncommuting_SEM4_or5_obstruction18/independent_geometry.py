"""Separate cross geometry; pure arithmetic copied from own accepted 6c694868 primitive.
No earlier theorem, model or negative output is imported.
"""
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

def kernel(rows,width):
    p={}
    for v in rows:
        while v:
            k=(v&-v).bit_length()-1
            if k in p:v^=p[k]
            else:p[k]=v;break
    for k in sorted(p,reverse=True):
        for j in p:
            if j<k and p[j]>>k&1:p[j]^=p[k]
    result=[]
    for j in range(width):
        if j in p:continue
        v=1<<j
        for k,row in p.items():
            if row>>j&1:v|=1<<k
        assert all(not dot(v,row) for row in p.values())
        result.append(v)
    return result

def tensor_product(a,b):
    return sum(((a>>i&1)*(b>>j&1))<<(4*i+j) for i in range(4) for j in range(4))

def cross_geometry():
    T=actual();R={a:[T[a][u] for u in U] for a in range(256)}
    sem={a for a in range(1,256) if mm(mat(a),mat(a))==mat(a)}
    out={}
    for y in range(1,256):
        if y==X or rank(R[y])!=4 or rank(R[X^y])!=6:continue
        wx=span(W);wy=ann(R[y]);j=rank(T[y][w] for w in wx)
        if j!=3:continue
        wb=greedy(wx);yb=greedy(wy)
        slices=[sum(dot(T[a][w],c)<<(4*i+k) for i,w in enumerate(wb) for k,c in enumerate(yb)) for a in U]
        lb=greedy(slices);ls=span(lb);assert len(lb)==6 and len(ls)==64
        assert X not in wy and len(wx&wy)==2
        k,=wx&wy-{0};assert rank(R[k])==4
        fibers={b:{c for c in range(16) if tensor_product(b,c) in ls} for b in range(1,16)}
        r1={tensor_product(b,c) for b in range(1,16) for c in fibers[b]-{0}}
        rr=rank(r1);caps={b:rank(fibers[b])+1 for b in fibers}
        assert (len(r1),rr) in [(0,0),(5,3)]
        if r1:
            b0,=[b for b in fibers if rank(fibers[b])==2]
            others=[b for b in fibers if rank(fibers[b])==1]
            assert len(others)==2 and span([b0]+others)=={0,b0,*others}
            c0,=(fibers[others[0]]&fibers[others[1]])-{0}
            assert c0 in fibers[b0]
            assert r1=={tensor_product(b0,c) for c in fibers[b0]-{0}}|{tensor_product(b,c0) for b in {b0,*others}}
        out[y]=dict(Wx_basis=wb,Wy_basis=yb,slices=slices,L_basis=lb,L=ls,R1=r1,R_basis=greedy(r1),fibers=fibers,caps=caps,common_k=k,type_y='SEM' if y in sem else 'FLAG',type_k='SEM' if k in sem else 'FLAG')
    assert len(out)==27 and sum(len(r['R1'])==0 for r in out.values())==9
    return T,R,sem,out

def multisets(caps,total=10):
    directions=sorted(caps);suffix=[0]*(len(directions)+1)
    for i in range(len(directions)-1,-1,-1):suffix[i]=suffix[i+1]+caps[directions[i]]
    def go(i,left,slots):
        if not left:yield tuple(slots);return
        if i==len(directions) or left>suffix[i]:return
        b=directions[i]
        for m in range(min(left,caps[b])+1):yield from go(i+1,left-m,slots+[b]*m)
    yield from go(0,total,[])

def equation_rows(columns,domain,quotient_functionals):
    # Each row acts directly on all40 original third-coordinate variables.
    rows=[]
    for q in domain:
        for eta in quotient_functionals:
            rows.append(sum(sum(dot(eta,tensor_product(b,1<<j))<<j for j in range(4))<<(4*t) for t,b in enumerate(columns) if q>>t&1))
    return rows

def physical_automorphisms(T):
    out=[]
    def transpose(m):return tuple(m[3*j+i] for i in range(3) for j in range(3))
    for g,gi in gl3():
        if mm(mm(g,mat(X)),gi)!=mat(X):continue
        for use_transpose in [True,False]:
            images=[]
            for u in U:
                m=mm(mm(g,mat(u)),gi)
                images.append(coord(transpose(m) if use_transpose else m))
            reverse={combo(images,v):v for v in range(256)}
            assert len(reverse)==256 and combo(images,X)==X
            back=[reverse[u] for u in U]
            dual=[sum(dot(a,b)<<j for j,b in enumerate(back)) for a in U]
            assert all(combo(back,combo(images,v))==v for v in range(256))
            for a,b,c in product(U,repeat=3):assert dot(T[combo(images,a)][combo(images,b)],combo(images,c))==dot(T[a][b],c)
            for c,u in product(range(256),U):assert dot(combo(dual,c),combo(images,u))==dot(c,u)
            out.append(dict(images=images,back=back,dual=dual,transpose=use_transpose))
    assert len(out)==len({tuple(r['images']) for r in out})==12
    return out

def transport_cross(record,child,images,back):
    oldw={combo(record['Wx_basis'],j):j for j in range(16)}
    oldc={combo(record['Wy_basis'],j):j for j in range(16)}
    wa=[oldw[combo(back,w)] for w in child['Wx_basis']]
    ca=[oldc[combo(back,c)] for c in child['Wy_basis']]
    def move(m):return sum(dot(m,tensor_product(a,b))<<(4*i+j) for i,a in enumerate(wa) for j,b in enumerate(ca))
    assert {move(m) for m in record['L']}==child['L']
    bm={b:sum(dot(b,w)<<i for i,w in enumerate(wa)) for b in range(1,16)}
    cm={c:sum(dot(c,w)<<i for i,w in enumerate(ca)) for c in range(16)}
    assert set(bm.values())==set(range(1,16)) and set(cm.values())==set(range(16))
    for b in range(1,16):
        assert {cm[c] for c in record['fibers'][b]}==child['fibers'][bm[b]]
        assert record['caps'][b]==child['caps'][bm[b]]
    return bm,cm
