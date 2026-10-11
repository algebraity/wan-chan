#!/usr/bin/env python3
"""Check every support label from actual F3 product minors and finite incidence.

This is native audit code, not a substitute for the required Lean closure.
Optional --export writes the full ordinary algebraic tables, never CDCL proofs.
"""
import argparse,collections,itertools,json,time
from pathlib import Path

def projective(n):
    return [tuple(a)+(1,)+(0,)*(n-d-1) for d in range(n)
            for a in itertools.product(range(3),repeat=d)]

def kernel(h):
    p=max(i for i,x in enumerate(h) if x)
    return tuple(tuple(((1 if k==j else 0)-(h[j]*h[p] if k==p else 0))%3
                       for k in range(len(h))) for j in range(len(h)) if j!=p)

def reduction(rows):
    a=[list(v) for v in rows];r=0;piv=[]
    for c in range(len(a[0])):
        p=next((i for i in range(r,len(a)) if a[i][c]),None)
        if p is None:continue
        a[r],a[p]=a[p],a[r];z=a[r][c];a[r]=[(x*z)%3 for x in a[r]]
        for i in range(len(a)):
            if i!=r:
                z=a[i][c];a[i]=[(x-z*y)%3 for x,y in zip(a[i],a[r])]
        piv.append(c);r+=1
        if r==len(a):break
    return tuple(tuple(v) for v in a[:r]),piv

def rref(a):return reduction(a)[0]

def spaces(n,k):
    for piv in itertools.combinations(range(n),k):
        free=[(i,j) for i,p in enumerate(piv) for j in range(p+1,n) if j not in piv]
        for vals in itertools.product(range(3),repeat=len(free)):
            a=[[int(j==p) for j in range(n)] for p in piv]
            for (i,j),x in zip(free,vals):a[i][j]=x
            yield tuple(tuple(v) for v in a)

def combine(t,b):return tuple(sum(x*y for x,y in zip(t,c))%3 for c in zip(*b))

def products(a,b):
    return tuple(tuple(a[k-j] if 0<=k-j<6 else 0 for j in range(6))+
                 tuple(b[k-j] if 0<=k-j<6 else 0 for j in range(6)) for k in range(11))

def inverse(a):
    n=len(a)
    r,p=reduction([list(v)+[int(i==j) for j in range(n)] for i,v in enumerate(a)])
    assert p[:n]==list(range(n))
    return tuple(v[n:] for v in r)

def mm(a,b):return [[sum(x*y for x,y in zip(row,col))%3 for col in zip(*b)] for row in a]

def identity(n):return [[int(i==j) for j in range(n)] for i in range(n)]

ap=argparse.ArgumentParser();ap.add_argument('--export',type=Path);args=ap.parse_args()
start=time.monotonic();plane=[];pidx={};pdist=collections.Counter()
for a in spaces(6,2):
    assert a not in pidx
    m=products(*a);_,cols=reduction(m);q=len(cols)
    rows=reduction(tuple(zip(*[[v[j] for j in cols] for v in m])))[1]
    z=[[m[i][j] for j in cols] for i in rows];zi=inverse(z)
    assert mm(z,zi)==identity(q)
    pidx[a]=len(plane);lb=max(8,q);pdist[lb]+=1
    plane.append({'basis':a,'rank':q,'lower':lb,'minor_rows':rows,
                  'minor_columns':cols,'minor_inverse':zi})
assert len(plane)==11011 and pdist=={8:481,9:1053,10:2916,11:6561}
print('All11011 actual product minors PASS.',flush=True)

K3=[kernel(h) for h in projective(3)];K4=[kernel(h) for h in projective(4)]
three=[];tidx={};tdist=collections.Counter()
for a in spaces(6,3):
    assert a not in tidx
    ids=[pidx[rref(tuple(combine(v,a) for v in t))] for t in K3]
    assert len(set(ids))==13
    total=sum(plane[i]['lower'] for i in ids);lb=(total+11)//12
    tidx[a]=len(three);tdist[lb]+=1
    three.append({'basis':a,'plane_indices':ids,'sum':total,'lower':lb})
assert len(three)==33880 and tdist=={9:40,10:472,11:4364,12:29004}

four=[];fdist=collections.Counter();exception={}
for a in spaces(6,4):
    ids=[tidx[rref(tuple(combine(v,a) for v in t))] for t in K4]
    assert len(set(ids))==40
    total=sum(three[i]['lower'] for i in ids);lb=(total+38)//39;fdist[lb]+=1
    four.append({'basis':a,'three_indices':ids,'sum':total,'lower':lb})
    if lb<=12:exception[a]=(lb,total)
assert len(four)==11011 and fdist=={11:13,12:492,13:10506}

graph=json.loads((Path(__file__).parent/'graph_certificate.json').read_text())
declared={tuple(map(tuple,l['kernel_basis'])):(l['support_lower'],l['three_sum'])
          for l in graph['allowed_lines']}
assert exception==declared
for n,ks,c in [(3,K3,12),(4,K4,39)]:
    for h in itertools.product(range(3),repeat=n):
        assert sum(any(sum(x*y for x,y in zip(h,v))%3 for v in k) for k in ks)==(c if any(h) else 0)
if args.export:
    data={'status':'NATIVE_FULL_SUPPORT_PENDING_LEAN','planes':plane,'three_spaces':three,'four_spaces':four}
    args.export.write_text(json.dumps(data,separators=(',',':'))+'\n')
    print('Exported algebraic tables to',args.export,'bytes',args.export.stat().st_size,flush=True)
print('PASS: all11011 planes,33880 three-spaces,11011 four-spaces; exactly505 exceptions match graph.')
print('Seconds',time.monotonic()-start,'; Lean field/support closure still required.',flush=True)
