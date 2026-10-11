#!/usr/bin/env python3
"""Candidate rank-eleven endpoint contraction; defaults to unapproved."""
from itertools import combinations
import sys
sys.dont_write_bytecode = True
from constraints import inputs, packet


def endpoint_plane_tail_support_packet(starting_variables, artifacts=(), *, approved=False):
    extra, (first, second, _) = inputs(starting_variables)
    for family in (first, second):
        for slots in combinations(range(4, 14), 4):
            extra.add(*(lit for s in slots
                        for lit in (-family[s][0][0], -family[s][5][0])))
    assert extra.variables == starting_variables
    assert len(extra.clauses) == 420
    return packet("endpoint_plane_tail_support", extra, starting_variables,
                  artifacts, approved)
