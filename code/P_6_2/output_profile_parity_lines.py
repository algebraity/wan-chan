#!/usr/bin/env python3
"""Redundant XOR lines between existing quotient-output parity atoms."""
import hashlib
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import CNF
from constraints import inputs, packet

ROOT = Path(__file__).resolve().parents[2]
ANCHORS = (1, 73, 146, 170, 219, 255)


def parity_lines():
    return sorted({tuple(sorted((a, b, a ^ b)))
                   for a in ANCHORS for b in range(1, 256) if b != a})


def atom(mask, row, *, full):
    if not (1 <= mask < 256 and 0 <= row < 13):
        raise ValueError('invalid quotient-output atom')
    if not (mask & (mask - 1)):
        bit = mask.bit_length() - 1
        return 227 + 11 * row + bit if full else 1 + 8 * row + bit
    index = mask - 1 - mask.bit_length()
    return (14553 if full else 105) + 247 * row + index


def append_lines(extra, *, full):
    lines = parity_lines()
    assert len(lines) == 748
    for a, b, c in lines:
        for row in range(13):
            x, y, z = (atom(m, row, full=full) for m in (a, b, c))
            extra.add(x, y, -z)
            extra.add(x, -y, z)
            extra.add(-x, y, z)
            extra.add(-x, -y, -z)
    assert len(extra.clauses) == 38896 and sum(map(len, extra.clauses)) == 116688


def full_output_parity_lines_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < 21203:
        raise ValueError('the complete output and Hankel packets must be present')
    extra, _ = inputs(starting_variables)
    append_lines(extra, full=True)
    return packet('existing_output_parity_line_relations', extra, starting_variables, artifacts, approved)


def profile_parity_lines_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < 3471:
        raise ValueError('the complete sorted output profile must be present')
    if approved and (not artifacts or not all((ROOT / p).is_file() for p in artifacts)):
        raise ValueError('approval requires completed formal artifacts')
    extra = CNF()
    extra.variables = starting_variables
    append_lines(extra, full=False)
    return {'name': 'existing_output_profile_parity_line_relations', 'field': 2,
            'dimension': 8, 'column_count': 13, 'tensor': 'output_weight_profile',
            'input_variables': starting_variables, 'variables': extra.variables,
            'clauses': extra.clauses, 'lean_verified': approved, 'lean_artifacts': list(artifacts),
            'lean_artifact_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in artifacts}}
