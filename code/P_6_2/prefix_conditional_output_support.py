#!/usr/bin/env python3
"""Three prefix-conditioned output support bounds; unapproved by default."""
from itertools import combinations
import sys

sys.dont_write_bytecode = True
from constraints import inputs, packet
from output_profile_parity_lines import atom


def prefix_conditional_output_support_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < 17763:
        raise ValueError('the complete quotient output flags must be present')
    extra, (_, _, output) = inputs(starting_variables)
    first = output[0]
    guard48 = extra.xor(first[5], first[6])
    shared = extra.xor(first[4], first[7])
    guard88 = extra.xor(shared, first[5])
    guard104 = extra.xor(shared, first[6])
    for mask, lower, guard in ((48, 5, guard48), (88, 4, guard88), (104, 4, guard104)):
        for subset in combinations(range(13), 14 - lower):
            extra.add(guard, *(atom(mask, row, full=True) for row in subset))
    assert extra.variables == starting_variables + 4
    assert len(extra.clauses) == 1303 and sum(map(len, extra.clauses)) == 13490
    return packet('prefix_conditioned_output_support_at_three_masks', extra,
                  starting_variables, artifacts, approved)
