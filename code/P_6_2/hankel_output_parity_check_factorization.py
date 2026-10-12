#!/usr/bin/env python3
"""Unapproved full output-kernel equations and distinct selected indices."""
import sys

sys.dont_write_bytecode = True
from constraints import inputs, packet


def hankel_output_parity_check_factorization_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < 21268:
        raise ValueError('the complete selected-coordinate packet must already be present')
    extra, (_, _, output) = inputs(starting_variables)
    for coordinate in range(5):
        for bit in range(8):
            products = [extra.conjunction(17889 + 13 * coordinate + row,
                                          output[row + 3][bit + 1]) for row in range(13)]
            parity = products[0]
            for product in products[1:12]:
                parity = extra.xor(parity, product)
            extra.add(-parity, products[12])
            extra.add(parity, -products[12])
    for coordinate in range(1, 5):
        for row in range(13):
            extra.add(-(21204 + 13 * (coordinate - 1) + row),
                      -(21204 + 13 * coordinate + row))
    assert extra.variables == starting_variables + 960
    assert len(extra.clauses) == 3452 and sum(map(len, extra.clauses)) == 9184
    return packet('hankel_full_output_parity_check_and_distinct_selected_indices',
                  extra, starting_variables, artifacts, approved)
