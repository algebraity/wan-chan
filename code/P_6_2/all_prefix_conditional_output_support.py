#!/usr/bin/env python3
"""Saved prefix-conditioned support constraints; approval requires full review."""
from itertools import combinations
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from constraints import inputs, packet
from output_profile_parity_lines import atom

ROOT = Path(__file__).resolve().parents[2]
CERTIFICATE = ROOT / 'proofs/P_6_2/all_prefix_conditional_output_support/certificate.json'
CERTIFICATE_SHA256 = 'b92a47f27ab2ea7e996c334157d5dd020032e7dde13ff9d30f3434ecb8a774a6'


def conditional_bounds():
    raw = CERTIFICATE.read_bytes()
    if hashlib.sha256(raw).hexdigest() != CERTIFICATE_SHA256:
        raise ValueError('the reviewed conditional-minor certificate has changed')
    records = json.loads(raw)['conditional_bounds']
    if len(records) != 342:
        raise ValueError('expected the complete saved 342-record certificate')
    return records


def append_conditional_support(extra, prefix_rows, tail_atom):
    """Append exact prefix DAGs and guarded subsets to caller-supplied old atoms."""
    if len(prefix_rows) != 3 or any(len(row) != 8 for row in prefix_rows):
        raise ValueError('three actual eight-coordinate prefix rows are required')
    starting_variables, starting_clauses = extra.variables, len(extra.clauses)
    flags = []
    for row in prefix_rows:
        known = {}
        for mask in range(1, 256):
            low = mask & -mask
            known[mask] = (row[low.bit_length() - 1] if mask == low else
                           extra.xor(known[mask ^ low], row[low.bit_length() - 1]))
        flags.append(known)
    for record in conditional_bounds():
        slot, mask = record['prefix_slot'], record['coordinate_word']
        lower = record['conditional_lower']
        # This literal is false exactly when the saved conditional bound applies.
        guard = flags[slot][mask] * (1 if record['prefix_evaluation'] == 0 else -1)
        for subset in combinations(range(13), 14 - lower):
            extra.add(guard, *(tail_atom(mask, row) for row in subset))
    new_clauses = extra.clauses[starting_clauses:]
    assert extra.variables == starting_variables + 741
    assert len(new_clauses) == 247377
    assert sum(map(len, new_clauses)) == 2397447
    return flags


def all_prefix_conditional_output_support_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables < 17763:
        raise ValueError('the complete quotient-output flags must be present')
    extra, (_, _, output) = inputs(starting_variables)
    append_conditional_support(extra, [output[p][1:9] for p in range(3)],
                               lambda mask, row: atom(mask, row, full=True))
    return packet('all_saved_prefix_conditioned_output_support', extra,
                  starting_variables, artifacts, approved)
