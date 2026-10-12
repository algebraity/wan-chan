#!/usr/bin/env python3
"""Unapproved clause consequences of thirteen distinct nonzero profile rows."""
import hashlib
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import CNF
from constraints import inputs, packet

ROOT = Path(__file__).resolve().parents[2]


def sorted_profile_thirteen_distinct_rows_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < 3471:
        raise ValueError('the sorted profile must already be present')
    if approved and (not artifacts or not all((ROOT / p).is_file() for p in artifacts)):
        raise ValueError('approval requires complete reviewed formal artifacts')
    extra = CNF()
    extra.variables = starting_variables
    for row in range(13):
        extra.add(*(1 + 8 * row + bit for bit in range(8)))
    for row in range(12):
        high_equal = 3328 + 13 * row
        extra.add(-high_equal, -(1 + 8 * row))
        extra.add(-high_equal, 1 + 8 * (row + 1))
    assert extra.variables == starting_variables
    assert len(extra.clauses) == 37 and sum(map(len, extra.clauses)) == 152
    return {'name': 'sorted_output_profile_thirteen_distinct_nonzero_rows',
            'field': 2, 'dimension': 8, 'column_count': 13, 'tensor': 'output_weight_profile',
            'input_variables': starting_variables, 'variables': extra.variables,
            'clauses': extra.clauses, 'lean_verified': approved, 'lean_artifacts': list(artifacts),
            'lean_artifact_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in artifacts}}


def full_output_nonzero_rows_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < 17763:
        raise ValueError('the complete output quotient packet must be present')
    extra, (_, _, output) = inputs(starting_variables)
    for slot in range(3, 16):
        extra.add(*output[slot][1:9])
    assert extra.variables == starting_variables
    assert len(extra.clauses) == 13 and sum(map(len, extra.clauses)) == 104
    return packet('full_output_thirteen_nonzero_quotient_rows', extra,
                  starting_variables, artifacts, approved)
