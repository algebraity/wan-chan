#!/usr/bin/env python3
"""Order the thirteen normalized tail first factors; unapproved by default."""
import sys
sys.dont_write_bytecode = True
from constraints import inputs, packet


def ordered(cnf, x, y):
    """Six-bit unsigned x <= y, scanning high bits first."""
    cnf.add(-x[5], y[5])
    prefix = -cnf.xor(x[5], y[5])
    for j in range(4, -1, -1):
        cnf.add(-prefix, -x[j], y[j])
        if j:
            equal_bit = -cnf.xor(x[j], y[j])
            prefix = cnf.conjunction(prefix, equal_bit)


def tail_sorting_packet(starting_variables, artifacts=(), *, approved=False):
    extra, (first, _, _) = inputs(starting_variables)
    for s in range(3, 15):
        ordered(extra, first[s], first[s+1])
    assert extra.variables == starting_variables + 108
    assert len(extra.clauses) == 456
    return packet('thirteen_tail_first_factor_ordering', extra,
                  starting_variables, artifacts, approved)
