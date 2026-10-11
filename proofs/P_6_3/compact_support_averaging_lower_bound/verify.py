#!/usr/bin/env python3
"""Reproduce actual finite field certificates. Lean closure is still required."""
import itertools,json
from pathlib import Path

def projective(n):
    return [tuple(a)+(1,)+(0,)*(n-d-1) for d in range(n)
            for a in itertools.product(range(3),repeat=d)]

def kernel(h):
    p=max(i for i,x in enumerate(h) if x)
    return [[((1 if k==j else 0)-(h[j]*h[p] if k==p else 0))%3
             for k in range(len(h))] for j in range(len(h)) if j!=p]

def combine(t,b):
    return [sum(x*y for x,y in zip(t,c))%3 for c in zip(*b)]

def rank(a):
    a=[list(v) for v in a];r=0
    for c in range(len(a[0])):
        p=next((i for i in range(r,len(a)) if a[i][c]),None)
        if p is None:continue
        a[r],a[p]=a[p],a[r];z=a[r][c];a[r]=[(x*z)%3 for x in a[r]]
        for i in range(len(a)):
            if i!=r:
                z=a[i][c];a[i]=[(x-z*y)%3 for x,y in zip(a[i],a[r])]
        r+=1
        if r==len(a):break
    return r

def mm(a,b):
    return [[sum(x*y for x,y in zip(row,col))%3 for col in zip(*b)] for row in a]

def identity(n):return [[int(i==j) for j in range(n)] for i in range(n)]

def products(a,b):
    return [[a[k-j] if 0<=k-j<6 else 0 for j in range(6)]+
            [b[k-j] if 0<=k-j<6 else 0 for j in range(6)] for k in range(11)]

data=json.loads((Path(__file__).parent/'certificate.json').read_text())
assert data['status']=='NATIVE_FINITE_CERTIFICATE_PENDING_LEAN'
for p in data['planes']:
    assert rank(p['basis'])==2
    m=products(*p['basis']);q=p['rank'];rows=p['minor_rows'];cols=p['minor_columns']
    assert len(set(rows))==len(set(cols))==q
    assert all(0<=i<11 for i in rows) and all(0<=j<12 for j in cols)
    z=[[m[i][j] for j in cols] for i in rows]
    assert mm(z,p['minor_inverse'])==identity(q)
    assert rank(m)==q and p['support_lower']==max(8,q)

P3,P4=projective(3),projective(4)
K3,K4=[kernel(h) for h in P3],[kernel(h) for h in P4]
for s in data['seeds']:
    assert rank(s['basis'])==4 and len(s['three_spaces'])==40
    lbs=[]
    for h,c,t in zip(P4,K4,s['three_spaces']):
        assert list(h)==t['defining_row'] and len(t['plane_indices'])==13
        a3=[combine(v,s['basis']) for v in c];pls=[]
        for d,idx in zip(K3,t['plane_indices']):
            pair=[combine(v,a3) for v in d]
            assert pair==data['planes'][idx]['basis']
            pls.append(data['planes'][idx]['support_lower'])
        assert sum(pls)==t['plane_sum']
        assert t['support_lower']==(sum(pls)+11)//12
        lbs.append(t['support_lower'])
    assert sum(lbs)==s['three_sum'] and s['support_lower']==(sum(lbs)+38)//39
assert [s['support_lower'] for s in data['seeds']]==[13]*8+[12]

for n,ps,ks,c in [(3,P3,K3,12),(4,P4,K4,39),
                  (6,projective(6),[kernel(h) for h in projective(6)],363)]:
    assert len(ps)==c+1 and len(set(ps))==len(ps)
    for h,k in zip(ps,ks):
        assert rank(k)==n-1
        assert all(sum(x*y for x,y in zip(h,v))%3==0 for v in k)
    for a in itertools.product(range(3),repeat=n):
        active=sum(any(sum(x*y for x,y in zip(a,v))%3 for v in k) for k in ks)
        assert active==(c if any(a) else 0)

gs=data['group_matrices']
assert set(map(tuple,gs))=={g for g in itertools.product(range(3),repeat=4)
                          if (g[0]*g[3]-g[1]*g[2])%3}
assert len(gs)==48
for P,Pi,Q,Qi in zip(data['input_matrices'],data['input_inverses'],
                     data['output_matrices'],data['output_inverses']):
    assert mm(P,Pi)==identity(6) and mm(Pi,P)==identity(6)
    assert mm(Q,Qi)==identity(11) and mm(Qi,Q)==identity(11)
    for i,j,k in itertools.product(range(6),range(6),range(11)):
        assert sum(P[l][i]*P[k-l][j] for l in range(6) if 0<=k-l<6)%3==Q[k][i+j]

cover=data['hyperplane_cover'];evals={1,243,364,455}
words=sorted(sum(x*3**i for i,x in enumerate(h)) for h in projective(6))
assert [z['word'] for z in cover]==words
for z in cover:
    h=[z['word']//3**i%3 for i in range(6)]
    s=data['seeds'][z['base_index']];P=data['input_matrices'][z['group_index']]
    for v in s['basis']:
        y=[sum(P[i][j]*v[j] for j in range(6))%3 for i in range(6)]
        assert sum(x*y for x,y in zip(h,y))%3==0
    assert z['support_lower']==s['support_lower']==(12 if z['word'] in evals else 13)
assert sum(z['support_lower'] for z in cover)==4728>13*363
print('PASS:',len(data['seeds']),'seeds,',len(data['planes']),
      'actual plane pairs, all minor/count/transport/cover checks. Pending Lean closure.')
