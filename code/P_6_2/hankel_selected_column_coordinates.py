#!/usr/bin/env python3
"""Unit coordinates for first selections; zero rows for repeated selections."""
import sys

sys.dont_write_bytecode = True
from constraints import inputs, packet


def selector(d, s):
    return 21204 + 13 * d + s


def coordinate(j, s):
    return 17889 + 13 * j + s


def hankel_selected_column_coordinates_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < 21268:
        raise ValueError('the actual-column selector packet must already be present')
    extra, _ = inputs(starting_variables)
    for s in range(13):
        for j in range(5):
            z = coordinate(j, s)
            extra.add(-selector(0, s), z if j == 0 else -z)
    for d in range(1, 5):
        for s in range(13):
            for j in range(5):
                z = coordinate(j, s)
                extra.add(-selector(d, s), selector(d - 1, s), z if j == d else -z)
    for d in range(1, 5):
        for s in range(13):
            for t in range(13):
                extra.add(-selector(d - 1, s), -selector(d, s), -coordinate(d, t))
    assert extra.variables == starting_variables
    assert len(extra.clauses) == 1001 and sum(map(len, extra.clauses)) == 2938
    return packet('hankel_selected_column_unit_coordinates_and_zero_duplicate_rows',
                  extra, starting_variables, artifacts, approved)
