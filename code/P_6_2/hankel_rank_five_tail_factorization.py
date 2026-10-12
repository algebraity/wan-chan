#!/usr/bin/env python3
"""Necessary rank-five factorization of the 25-row Hankel quotient."""
import sys

sys.dont_write_bytecode = True
from constraints import inputs, packet


def quotient_rows():
    return [(i, j) for i in range(1, 5) for j in range(6)] + [(5, 0)]


def degree_base(k):
    if not 0 <= k <= 10:
        raise ValueError('degree outside full P6 output')
    return (0, k) if k <= 5 else (5, k - 5)


def pair_atom(slot, i, j):
    if not (0 <= slot < 16 and 0 <= i < 6 and 0 <= j < 6):
        raise ValueError('invalid original pair atom')
    return 369 + 36 * slot + 6 * i + j


def hankel_rank_five_tail_factorization_packet(starting_variables, artifacts=(), *, approved=False):
    extra, _ = inputs(starting_variables)
    left = [[extra.new() for _ in range(5)] for _ in range(25)]
    right = [[extra.new() for _ in range(13)] for _ in range(5)]
    for q, (i, j) in enumerate(quotient_rows()):
        a, b = degree_base(i + j)
        for tail in range(13):
            terms = [extra.conjunction(left[q][d], right[d][tail]) for d in range(5)]
            extra.parity([pair_atom(tail + 3, i, j), pair_atom(tail + 3, a, b), *terms], 0)
    assert extra.variables == starting_variables + 3440
    assert len(extra.clauses) == 12025 and sum(map(len, extra.clauses)) == 32175
    return packet('hankel_quotient_tail_rank_five_factorization', extra,
                  starting_variables, artifacts, approved)
