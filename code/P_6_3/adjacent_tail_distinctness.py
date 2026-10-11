#!/usr/bin/env python3
"""Candidate distinct adjacent first-input tail rows; defaults unapproved.

Actual compact hyperplane support bounds, exact evaluation-prefix links and
the joint old-model extension must close before this packet enters CaDiCaL.
"""
from itertools import product
import sys

sys.dont_write_bytecode = True
from constraints import inputs, packet


def projective_words():
    return sorted(sum(digit * 3 ** i for i, digit in enumerate(row))
                  for high in range(6)
                  for lower in product(range(3), repeat=high)
                  for row in [lower + (1,) + (0,) * (5 - high)])


def adjacent_tail_distinctness_packet(starting_variables, artifacts=(), *, approved=False):
    extra, (first, _, _) = inputs(starting_variables)
    for word in projective_words():
        digits = [(word // 3 ** i) % 3 for i in range(6)]
        for offset in range(9):
            extra.add(*(-first[s][i][digits[i]]
                        for s in (4 + offset, 5 + offset) for i in range(6)))
    assert extra.variables == starting_variables
    assert len(extra.clauses) == 3276
    return packet("adjacent_tail_distinctness", extra, starting_variables,
                  artifacts, approved)
