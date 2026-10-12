#!/usr/bin/env python3
"""Necessary nonzero quotient and selected factor columns; unapproved by default."""
import sys

sys.dont_write_bytecode = True
from constraints import inputs, packet


def nonzero_hankel_factor_columns_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < 21268:
        raise ValueError('the complete selected-column allocation must be present')
    extra, _ = inputs(starting_variables)
    for tail in range(13):
        extra.add(*(17959 + 10 * (13 * row + tail) for row in range(25)))
    for factor in range(5):
        extra.add(*(17764 + 5 * row + factor for row in range(25)))
    assert extra.variables == starting_variables
    assert len(extra.clauses) == 18 and sum(map(len, extra.clauses)) == 450
    return packet('nonzero_hankel_quotient_and_selected_factor_columns', extra,
                  starting_variables, artifacts, approved)
