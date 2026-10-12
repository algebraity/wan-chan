#!/usr/bin/env python3
"""Read-only native check of the literal ordinary P6/F2 witness."""
import json
from pathlib import Path

d=json.loads(Path(__file__).with_name('witness.json').read_text())
terms=d['terms']
assert len(terms)==17 and d['field']==2 and d['tensor_format']==[6,6,11]
for t in terms:
    assert len(t)==3
    for v,n in zip(t,(6,6,11)):
        assert len(v)==n and all(type(x) is int and x in (0,1) for x in v)
for i in range(6):
    for j in range(6):
        for k in range(11):
            assert sum(a[i]*b[j]*c[k] for a,b,c in terms)%2==int(i+j==k)
masks=[[sum(x<<i for i,x in enumerate(v)) for v in t] for t in terms]
assert masks==d['masks']
for a in range(64):
    for b in range(64):
        expected=0
        for i in range(6):
            if a>>i&1:expected^=b<<i
        actual=0
        for alpha,beta,gamma in masks:
            if (alpha&a).bit_count()%2 and (beta&b).bit_count()%2:actual^=gamma
        assert actual==expected
print('PASS actual396coefficients and4096fullproducts;17ordinaryterms. Native corroboration only; public Lean proof provides formal correctness.')
