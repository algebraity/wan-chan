#!/usr/bin/env python3
"""Verify the exact low-four restriction/projection to native F4[eps]/eps²."""
from pathlib import Path
import hashlib,json

def f4(a,b):
    c=0
    for i in range(2):
        for j in range(2):
            if ((a>>i)&1) and ((b>>j)&1):c^=1<<(i+j)
    if c&4:c^=7
    return c

def native(a,b):
    return f4(a&3,b&3) | ((f4(a&3,b>>2)^f4(a>>2,b&3))<<2)

def apply(columns,x):
    y=0
    for i,c in enumerate(columns):
        if (x>>i)&1:y^=c
    return y

def quotient(a,b):
    c=0
    for i in range(7):
        for j in range(7-i):
            if ((a>>i)&1) and ((b>>j)&1):c^=1<<(i+j)
    return c

if __name__=='__main__':
    path=Path(__file__).with_name('certificate.json');d=json.loads(path.read_text())
    assert d['schema']=='T72_low_four_native_projection_v1'
    P=d['output_projection_rows'];E=d['input_change_columns'];D=d['input_inverse_columns']
    assert P==[109,54,10,40] and E==[1,6,3,13] and D==[1,5,7,14]
    project=lambda x:sum(((row&x).bit_count()%2)<<i for i,row in enumerate(P))
    assert [project(1<<i) for i in range(7)]==d['actual_seven_monomial_images']
    t=6;power=1
    for i in range(7):
        assert power==project(1<<i)
        power=native(power,t)
    inverse_entries=0
    for left,right in [(E,D),(D,E)]:
        for j in range(4):
            col=apply(left,right[j])
            for i in range(4):
                assert ((col>>i)&1)==(i==j)
                inverse_entries+=1
    products=0
    for a in range(16):
        for b in range(16):
            assert native(apply(E,a),apply(E,b))==project(quotient(a,b))
            products+=1
    print(json.dumps(dict(status='PASSED_ACTUAL_NATIVE_PROJECTION_IDENTITIES',
                         certificate_sha256=hashlib.sha256(path.read_bytes()).hexdigest(),
                         inverse_entries=inverse_entries,ordered_low_four_products=products,
                         scope='Actual field projection and inverse identities; the native rank-nine theorem, ordinary support transfer and exact Boolean extension are separate proofs.'),indent=2))
