#!/usr/bin/env python3
"""Check the literal ordinary T7 formula against direct truncated convolution."""
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True


def reconstructed(terms, a, b):
    out = 0
    for term in terms:
        if ((term['alpha'] & a).bit_count() % 2
                and (term['beta'] & b).bit_count() % 2):
            out ^= term['gamma']
    return out


def actual_product(a, b):
    out = 0
    for i in range(7):
        if (a >> i) & 1:
            out ^= b << i
    return out & 127


def main():
    witness = json.loads(Path(__file__).with_name('witness.json').read_text())
    assert witness['algebra'] == 'F2[x]/(x^7)' and witness['field'] == 'F2'
    assert witness['ordinary_tensor_rank_upper_bound'] == 18
    terms = witness['terms']
    assert len(terms) == 18
    for term in terms:
        assert set(term) == {'alpha', 'beta', 'gamma'}
        assert all(type(x) is int and 0 < x < 128 for x in term.values())
    for i in range(7):
        for j in range(7):
            for k in range(7):
                coefficient = sum(((t['alpha'] >> i) & 1)
                                  * ((t['beta'] >> j) & 1)
                                  * ((t['gamma'] >> k) & 1) for t in terms) % 2
                assert coefficient == int(i+j == k), ('coefficient', i, j, k)
    for a in range(128):
        for b in range(128):
            assert reconstructed(terms, a, b) == actual_product(a, b), ('product', a, b)
    print('PASS343actualcoefficients and16384truncatedproducts;18ordinaryterms. '
          'Native verification only; Lean formalization is separate.')


if __name__ == '__main__':
    main()
