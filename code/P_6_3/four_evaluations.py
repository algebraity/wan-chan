#!/usr/bin/env python3
"""Unapproved-by-default four-evaluation shape; independent of frozen packet1."""
import sys
sys.dont_write_bytecode = True
from constraints import inputs, packet

SELECTED_WORDS = (1, 243, 364, 455)
MIDDLE_TARGETS = ((2, 0), (2, 0), (2, 2), (2, 1))
EVEN_MIDDLE = (2, 4, 6, 8)
ODD_MIDDLE = (1, 3, 5, 7, 9)


def digits(word):
    return [(word // (3 ** i)) % 3 for i in range(6)]


def four_evaluation_packet(starting_variables, artifacts=(), *, approved=False):
    extra, (first, second, output) = inputs(starting_variables)
    for s, word in enumerate(SELECTED_WORDS):
        for family in (first, second):
            for trit, value in zip(family[s], digits(word)):
                extra.add(trit[value])
    for s in range(14):
        extra.add(output[s][0][int(s == 0)])
        extra.add(output[s][10][int(s == 1)])
        targets = MIDDLE_TARGETS[s] if s < 4 else (0, 0)
        for coordinates, target in zip((EVEN_MIDDLE, ODD_MIDDLE), targets):
            total = output[s][coordinates[0]]
            for coordinate in coordinates[1:]:
                total = extra.operation(total, output[s][coordinate], "add")
            extra.add(total[target])
    for family in (first, second):
        for word in family:
            extra.add(*(-trit[0] for trit in word))
    assert extra.variables == starting_variables + 294
    assert len(extra.clauses) == 1406
    return packet("four_evaluation_product_shape", extra,
                  starting_variables, artifacts, approved)
