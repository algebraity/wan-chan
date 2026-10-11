#!/usr/bin/env python3
"""Verify the conservative graph/color data; full field support needs its own check."""
import itertools,json
from pathlib import Path

def word(v):return sum(x*3**i for i,x in enumerate(v))
def projective(n):
    return [tuple(a)+(1,)+(0,)*(n-d-1) for d in range(n)
            for a in itertools.product(range(3),repeat=d)]
def rref(rows):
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
    return a[:r],piv
def annihilator(a):
    r,p=rref(a);out=[]
    for j in range(6):
        if j in p:continue
        h=[0]*6;h[j]=1
        for row,k in zip(r,p):h[k]=-row[j]%3
        out.append(h)
    return out
def normalize(h):
    z=next(x for x in reversed(h) if x)
    return [x*z%3 for x in h]

base=Path(__file__).parent
graph=json.loads((base/'graph_certificate.json').read_text())
color=json.loads((base/'color_certificate.json').read_text())
EV={1,243,364,455}
vs=graph['vertices'];assert vs==sorted(word(h) for h in projective(6) if word(h) not in EV)
assert len(vs)==360
adj={w:set() for w in vs};seen=set()
assert len(graph['allowed_lines'])==505
for l in graph['allowed_lines']:
    a,p=rref(l['kernel_basis']);assert len(a)==4
    key=tuple(map(tuple,a));assert key not in seen;seen.add(key)
    ob=annihilator(a)
    points=sorted(word(normalize([sum(x*y for x,y in zip(t,c))%3 for c in zip(*ob)])) for t in projective(2))
    assert points==l['points'] and len(set(points))==4
    assert l['support_lower']==(l['three_sum']+38)//39<=12
    for x in points:
        if x not in adj:continue
        adj[x].update(y for y in points if y!=x and y in adj)
edges=sum(map(len,adj.values()))//2;assert edges==graph['edges']==1584
assert color['status']=='FOUR_COLORING_FOUND'
table={int(k):v for k,v in color['color_table'].items()};assert set(table)==set(vs)
assert all(c in range(4) for c in table.values())
assert all(table[x]!=table[y] for x,a in adj.items() for y in a)
print('PASS: complete 505 declared exceptional dual lines, 360 vertices,1584 edges, proper four-coloring.')
print('Full four-space support classification and Lean composition remain required.')
