#!/usr/bin/env python3
"""Finite exploratory support averaging, NOT an approved rank certificate."""
import itertools, json, time
from pathlib import Path
N=6
def word(v):return sum(x*3**i for i,x in enumerate(v))
def projective(n):
    for d in range(n):
        for low in itertools.product(range(3),repeat=d):yield tuple(low)+(1,)+(0,)*(n-d-1)
def rref(rows):
    a=[list(v) for v in rows]; k=0
    for c in range(len(a[0])):
        p=next((i for i in range(k,len(a)) if a[i][c]),None)
        if p is None:continue
        a[k],a[p]=a[p],a[k]
        z=a[k][c];a[k]=[(x*z)%3 for x in a[k]]
        for j in range(len(a)):
            if j!=k:
                z=a[j][c];a[j]=[(x-z*y)%3 for x,y in zip(a[j],a[k])]
        k+=1
        if k==len(a):break
    return tuple(tuple(v) for v in a[:k])
def spaces(n,k):
    for piv in itertools.combinations(range(n),k):
        free=[(i,j) for i,p in enumerate(piv) for j in range(p+1,n) if j not in piv]
        for vals in itertools.product(range(3),repeat=len(free)):
            a=[[int(j==p) for j in range(n)] for p in piv]
            for (i,j),x in zip(free,vals):a[i][j]=x
            yield tuple(tuple(v) for v in a)
def trim(p):
    p=list(p)
    while p and not p[-1]:p.pop()
    return p
def gcd_degree(a,b):
    a,b=trim(a),trim(b)
    while b:
        while len(a)>=len(b):
            z=a[-1]*b[-1]%3;d=len(a)-len(b)
            for i,x in enumerate(b):a[d+i]=(a[d+i]-z*x)%3
            a=trim(a)
        a,b=b,a
    return len(a)-1
def plane_bound(a,b):
    m=max(len(trim(a)),len(trim(b)))-1-gcd_degree(a,b)
    return max(8,6+m)
def kernel(h):
    p=max(i for i,x in enumerate(h) if x)
    return tuple(tuple((1 if k==j else 0)-(h[j]*h[p] if k==p else 0) for k in range(len(h))) for j in range(len(h)) if j!=p)
def orthogonal_basis(a):
    piv=[next(i for i,x in enumerate(v) if x) for v in a]
    rows=[]
    for j in range(N):
        if j in piv:continue
        h=[0]*N;h[j]=1
        for v,p in zip(a,piv):h[p]=-v[j]%3
        rows.append(tuple(h))
    return tuple(rows)
def combine(t,b):return tuple(sum(x*y for x,y in zip(t,c))%3 for c in zip(*b))
def normalized(h):
    z=next(x for x in reversed(h) if x)
    return tuple(x*z%3 for x in h)
start=time.monotonic()
planes={r:plane_bound(*r) for r in spaces(6,2)}
print('planes',len(planes),{q:list(planes.values()).count(q) for q in range(8,12)},flush=True)
P3=list(projective(3));planes3=[kernel(h) for h in P3]
hyp={word(h):[0,0] for h in projective(6)}
dist={};best=[]
for a in spaces(6,3):
    total=0
    for t in planes3:
        b=rref(tuple(combine(v,a) for v in t));total+=planes[b]
    bound=(total+11)//12
    dist[bound]=dist.get(bound,0)+1
    if bound==12 and len(best)<20:best.append({'rows':a,'plane_sum':total})
    ob=orthogonal_basis(a)
    for h in P3:
        key=word(normalized(combine(h,ob)));hyp[key][0]+=bound;hyp[key][1]+=1
print('three-spaces',dist,'seconds',time.monotonic()-start,flush=True)
assert all(n==1210 for s,n in hyp.values())
groups={}
for w,(s,n) in hyp.items():groups.setdefault((s+1169)//1170,[]).append(w)
out={'status':'EXPLORATORY_UNAPPROVED','plane_distribution':{q:list(planes.values()).count(q) for q in range(8,12)},'three_space_distribution':dist,'example_three_support12':best,'hyperplanes':[{'word':w,'sum_three_bounds':s,'three_count':n,'support_lower':(s+1169)//1170} for w,(s,n) in sorted(hyp.items())],'seconds':time.monotonic()-start}
expected=json.loads((Path(__file__).parent/'certificate.json').read_text()); assert out['hyperplanes']==expected['hyperplanes']; assert dist=={int(k):v for k,v in expected['three_space_distribution'].items()}; assert set(groups)=={12,13}; assert set(groups[12])=={1,243,364,455}; print('Complete native finite certificate reproduced; not a Lean closure',flush=True)
print('hyperplane_support_groups',{k:len(v) for k,v in groups.items()},flush=True)
print('lower_exceptions',groups.get(12,[]),flush=True)
