#!/usr/bin/env python3
import json
from pathlib import Path

def field_mul(a,b):
    p=0
    for i in range(2):
        if a>>i&1:p^=b<<i
    if p&4:p^=7
    return p

def local_mul(a,b):
    return field_mul(a&3,b&3) | ((field_mul(a&3,b>>2)^field_mul(a>>2,b&3))<<2)

def truncated_mul(a,b):
    return xor_shifts(a,b)&63

def xor_shifts(a,b):
    p=0
    for i in range(6):
        if a>>i&1:p^=b<<i
    return p

def main():
    d=json.loads(Path(__file__).with_name('certificate.json').read_text())
    def project(a):return sum(((a&r).bit_count()%2)<<i for i,r in enumerate(d['output_projection_rows']))
    cols=[project(1<<i) for i in range(4)]
    assert cols==d['input_change_columns']==[1,6,3,13]
    def ev(a):return xor_selected(cols,a)
    assert len({ev(a) for a in range(16)})==16
    assert [next(a for a in range(16) if ev(a)==1<<i) for i in range(4)]==d['input_inverse_columns']
    for i in range(4):
        for j in range(4):
            assert [project(truncated_mul(1<<i,1<<j))>>k&1 for k in range(4)]==d['projected_tensor_coefficients'][i][j]
    assert all(local_mul(ev(a),ev(b))==project(truncated_mul(a,b))^((a>>3&1)*(b>>3&1)) for a in range(16) for b in range(16))
    print('Verified invertible input map, all 64 coefficients, and all 256 corrected input pairs.')

def xor_selected(cols,a):
    out=0
    for i,c in enumerate(cols):
        if a>>i&1:out^=c
    return out

if __name__=='__main__':main()
