#!/usr/bin/env python3
"""At most two adjacent equalities in the sorted necessary output profile."""
import hashlib
from itertools import combinations
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import CNF

ROOT = Path(__file__).resolve().parents[2]


def output_profile_distinct_rows_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < 3471:
        raise ValueError('the complete sorted profile must already be present')
    if approved and (not artifacts or not all((ROOT / p).is_file() for p in artifacts)):
        raise ValueError('approval requires completed formal artifacts')
    extra = CNF()
    extra.variables = starting_variables
    equal = []
    for s in range(12):
        difference = extra.xor(8 * s + 1, 8 * (s + 1) + 1)
        # The final old comparator state tests equality of bits seven to one.
        high_equal = 3328 + 13 * s
        equal.append(extra.conjunction(high_equal, -difference))
    for subset in combinations(equal, 3):
        extra.add(*(-v for v in subset))
    assert extra.variables == starting_variables + 24
    assert len(extra.clauses) == 304 and sum(map(len, extra.clauses)) == 888
    return {'name': 'sorted_output_profile_at_most_two_adjacent_equalities',
            'field': 2, 'dimension': 8, 'column_count': 13, 'tensor': 'output_weight_profile',
            'input_variables': starting_variables, 'variables': extra.variables,
            'clauses': extra.clauses, 'lean_verified': approved, 'lean_artifacts': list(artifacts),
            'lean_artifact_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in artifacts}}
