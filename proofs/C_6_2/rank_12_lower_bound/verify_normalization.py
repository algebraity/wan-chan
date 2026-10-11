#!/usr/bin/env python3
"""Exact local unit-input transformations used in the rank12 lower-bound proof."""
NORMALIZATIONS = {4:1, 5:5, 6:9, 7:13, 8:3, 9:11, 10:15, 11:7,
                  12:2, 13:14, 14:6, 15:10}


def field_product(a, b):
    p = 0
    for i in range(2):
        for j in range(2):
            if (a >> i) & (b >> j) & 1:
                p ^= 1 << (i+j)
    if p & 4:
        p ^= 7
    return p


def product(a, b):
    return field_product(a & 3,b & 3) | (
        (field_product(a & 3,b >> 2) ^ field_product(a >> 2,b & 3)) << 2)


def evaluate(mask, x):
    return (mask & x).bit_count() % 2


for h, u in NORMALIZATIONS.items():
    assert u & 3
    inv = next(v for v in range(16) if product(u,v) == 1)
    for x in range(16):
        assert evaluate(h,product(u,x)) == evaluate(4,x)
        assert product(inv,product(u,x)) == x
        for y in range(16):
            assert product(inv,product(product(u,x),y)) == product(x,y)
print('Verified12radical-activeformnormalizations,192evaluationidentities,and3072input/outputisotopyidentities.')
