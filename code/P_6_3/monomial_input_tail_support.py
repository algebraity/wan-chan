#!/usr/bin/env python3
"""Unapproved necessary monomial contractions; zero indicators count F3 activity."""
from itertools import combinations
import sys
sys.dont_write_bytecode = True
from constraints import inputs, packet


def monomial_input_tail_support_packet(starting_variables, artifacts=(), *, approved=False):
    extra, (first, second, _) = inputs(starting_variables)
    for family in (first, second):
        for coordinate in range(6):
            # Include the selected positions in the actual clauses. Every
            # resulting nine-slot clause is necessary for any exact formula;
            # the known zero units simplify it after four-evaluation shape.
            selected = (1,) if coordinate == 0 else (0,) if coordinate == 5 else (0, 1)
            for tail in combinations(range(4, 14), 9 - len(selected)):
                slots = selected + tail
                assert len(slots) == len(set(slots)) == 9
                extra.add(*(-family[s][coordinate][0] for s in slots))
    assert extra.variables == starting_variables
    assert len(extra.clauses) == 1140
    return packet("monomial_input_tail_support", extra,
                  starting_variables, artifacts, approved)
