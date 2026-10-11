#!/usr/bin/env python3
"""Unapproved numeric first-input ordering for only the ten unselected triples."""
import sys
sys.dont_write_bytecode = True
from constraints import inputs, packet


def relation(left, right):
    """States0,1,2 mean less, equal, greater in the integer digit order."""
    return 0 if left < right else 1 if left == right else 2


def tail_sorting_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < 34848:
        raise ValueError("tail sorting follows the reviewed four-evaluation shape")
    extra, (first, _, _) = inputs(starting_variables)
    for s in range(4, 13):
        comparison = None
        for coordinate in reversed(range(6)):
            left, right = first[s][coordinate], first[s + 1][coordinate]
            result = extra.trit()
            if comparison is None:
                for a in range(3):
                    for b in range(3):
                        extra.add(-left[a], -right[b], result[relation(a, b)])
            else:
                for old in range(3):
                    for a in range(3):
                        for b in range(3):
                            state = relation(a, b) if old == 1 else old
                            extra.add(-comparison[old], -left[a], -right[b], result[state])
            comparison = result
        extra.add(-comparison[2])
    assert extra.variables == starting_variables + 162
    assert len(extra.clauses) == 1521
    return packet("ten_tail_first_input_numeric_order", extra,
                  starting_variables, artifacts, approved)
