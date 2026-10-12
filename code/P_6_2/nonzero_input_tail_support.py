#!/usr/bin/env python3
"""All nonzero input weights after the three fixed products; unapproved."""
from itertools import combinations
import sys
sys.dont_write_bytecode = True
from constraints import inputs, packet


def prefix_activity(mask):
    return int(bool(mask&1)) + int(bool(mask&32)) + mask.bit_count()%2


def tail_evaluations(extra, family):
    evaluations = []
    for s in range(3,16):
        row = {}
        for mask in range(1,64):
            low = mask & -mask
            i = low.bit_length()-1
            row[mask] = family[s][i] if mask==low else extra.xor(row[mask^low],family[s][i])
        evaluations.append(row)
    return evaluations


def nonzero_input_tail_support_packet(starting_variables, artifacts=(), *, approved=False):
    extra, (first, second, _) = inputs(starting_variables)
    families = [tail_evaluations(extra,family) for family in (first,second)]
    assert extra.variables == starting_variables+1482
    assert len(extra.clauses) == 5928
    for evaluations in families:
        for mask in range(1,64):
            lower = 6-prefix_activity(mask)
            for subset in combinations(range(13),14-lower):
                extra.add(*(evaluations[s][mask] for s in subset))
    assert len(extra.clauses) == 73242
    return packet('all_nonzero_input_thirteen_tail_support',extra,
                  starting_variables,artifacts,approved)
