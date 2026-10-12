#!/usr/bin/env python3
"""Strict normalized first-tail order using existing equality-prefix states."""
import sys
sys.dont_write_bytecode = True
from constraints import inputs, packet

SORTING_START = 12936
SORTING_END = 13044


def adjacent_tail_strictness_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < SORTING_END:
        raise ValueError('strict packet requires the complete epoch-two comparator interval')
    extra, (first, _, _) = inputs(starting_variables)
    for q in range(12):
        p0 = SORTING_START+9*q+9
        extra.add(-p0, -first[q+3][0])
        extra.add(-p0, first[q+4][0])
    assert extra.variables == starting_variables and len(extra.clauses)==24
    result = packet('adjacent_thirteen_tail_strictness', extra,
                    starting_variables, artifacts, approved)
    result['required_sorting_auxiliary_interval'] = [SORTING_START+1,SORTING_END]
    return result
