#!/usr/bin/env python3
"""Normalize tail products away from the three selected Hankel products."""
import sys

sys.dont_write_bytecode = True
from constraints import inputs, packet


def tail_prefix_product_avoidance_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < 21203:
        raise ValueError('the original Hankel factorization coordinates must be present')
    extra, factors = inputs(starting_variables)
    for s in range(3, 16):
        for mask in (1, 32, 63):
            extra.add(*(var if not (mask >> i & 1) else -var
                        for family in factors[:2] for i, var in enumerate(family[s])))
    for s in range(13):
        extra.add(*(17889 + 13 * d + s for d in range(5)))
    assert extra.variables == starting_variables
    assert len(extra.clauses) == 52 and sum(map(len, extra.clauses)) == 533
    return packet('tail_prefix_product_avoidance_and_nonzero_factor_coordinates',
                  extra, starting_variables, artifacts, approved)
