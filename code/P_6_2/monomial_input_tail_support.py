#!/usr/bin/env python3
"""Point contraction lower bounds in both thirteen-term tails."""
from itertools import combinations
import sys
sys.dont_write_bytecode = True
from constraints import inputs, packet


def monomial_input_tail_support_packet(starting_variables, artifacts=(), *, approved=False):
    extra, (first, second, _) = inputs(starting_variables)
    for family in (first, second):
        for i in range(6):
            lower = 4 if i in (0,5) else 5
            # At least lower true among thirteen variables, equivalently
            # every (14-lower)-subset includes a true variable.
            for subset in combinations(range(3,16),14-lower):
                extra.add(*(family[s][i] for s in subset))
    assert extra.variables == starting_variables
    assert len(extra.clauses) == 6864
    return packet('monomial_input_thirteen_tail_support', extra,
                  starting_variables, artifacts, approved)
