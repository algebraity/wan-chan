#!/usr/bin/env python3
"""Six active tail outputs at quotient word84; unapproved by default."""
from itertools import combinations
import sys
sys.dont_write_bytecode = True
from constraints import inputs, packet


def six_rank_output_tail_support_packet(starting_variables, artifacts=(), *, approved=False):
    extra, (_, _, output) = inputs(starting_variables)
    flags = []
    for s in range(3,16):
        first = extra.xor(output[s][3],output[s][5])
        flags.append(extra.xor(first,output[s][7]))
    for subset in combinations(range(13),8):
        extra.add(*(flags[s] for s in subset))
    assert extra.variables == starting_variables+26
    assert len(extra.clauses)==1391
    return packet('six_rank_output_thirteen_tail_support',extra,
                  starting_variables,artifacts,approved)
