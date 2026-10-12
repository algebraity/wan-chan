#!/usr/bin/env python3
"""Choose each of five factor columns from the thirteen actual D columns."""
from itertools import combinations
import sys

sys.dont_write_bytecode = True
from constraints import inputs, packet

HANKEL_START = 17763
HANKEL_END = 21203


def hankel_column_basis_selection_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < HANKEL_END:
        raise ValueError('the complete Hankel factorization must already be present')
    extra, _ = inputs(starting_variables)
    selectors = [[extra.new() for _ in range(13)] for _ in range(5)]
    for row in selectors:
        extra.add(*row)
        for a, b in combinations(row, 2):
            extra.add(-a, -b)
    for d in range(5):
        for q in range(25):
            factor_bit = HANKEL_START + 1 + 5 * q + d
            for s in range(13):
                difference_bit = HANKEL_START + 196 + 10 * (13 * q + s)
                selected = selectors[d][s]
                extra.add(-selected, -factor_bit, difference_bit)
                extra.add(-selected, factor_bit, -difference_bit)
    for d in range(4):
        for s in range(13):
            for t in range(s):
                extra.add(-selectors[d][s], -selectors[d + 1][t])
    assert extra.variables == starting_variables + 65
    assert len(extra.clauses) == 3957 and sum(map(len, extra.clauses)) == 11219
    return packet('hankel_factor_columns_selected_in_nondecreasing_tail_order',
                  extra, starting_variables, artifacts, approved)
