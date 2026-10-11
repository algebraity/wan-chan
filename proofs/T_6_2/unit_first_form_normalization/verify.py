#!/usr/bin/env python3
"""Check all unit normalizations in the actual binary truncated algebra."""
import json
from pathlib import Path

def mul(a,b):
    c=0
    for i in range(6):
        if (a>>i)&1:
            c ^= b << i
    return c & 63

def reverse(a):
    return sum(((a>>i)&1)<<(5-i) for i in range(6))

def dot(a,b):
    return (a&b).bit_count()%2

def main():
    rows=json.loads(Path(__file__).with_name('table.json').read_text())['rows']
    assert [r['first_form_mask'] for r in rows]==list(range(32,64))
    for r in rows:
        h,z,u=r['first_form_mask'],r['paired_element'],r['unit_precomposition']
        assert z==reverse(h) and r['output_compensation']==z and z&1 and u&1
        assert mul(z,u)==mul(u,z)==1
        assert all(dot(h,mul(u,a))==((a>>5)&1) for a in range(64))
        assert all(mul(z,mul(mul(u,a),b))==mul(a,b) for a in range(64) for b in range(64))
    print('Verified all 32 unit rows: inverse identities, all 64 covector inputs, and all 4096 compensated input pairs per row.')

if __name__=='__main__':
    main()
