#!/usr/bin/env python3
"""Compact complete support refinement, retaining all earlier unary scopes."""
import hashlib
from itertools import combinations
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from constraints import inputs, packet
from encode import CNF
from output_profile_parity_lines import atom
from complete_prefix_conditional_output_support import (
    prefix_flag, MAIN_PREFIX_DAG_START, PROFILE_PREFIX_DAG_START)

ROOT = Path(__file__).resolve().parents[2]
CERTIFICATE = ROOT / 'proofs/P_6_2/compact_complete_prefix_conditional_output_support/certificate.json'
CERTIFICATE_SHA256 = '1f290254f4f75a35833e1bee9a4fe6e4dc63a1fbecfe1ef0d1c1471885c2fe38'


def additional_scopes():
    raw = CERTIFICATE.read_bytes()
    if hashlib.sha256(raw).hexdigest() != CERTIFICATE_SHA256:
        raise ValueError('the compact scope certificate has changed')
    records = json.loads(raw)['scopes']
    extra = [r for r in records if r['prefix_condition_mask'].bit_count() > 1]
    if len(records) != 977 or len(extra) != 635:
        raise ValueError('the exact retained/new compact scope counts differ')
    return extra


def append_compact_cardinality(extra, prefix_rows, dag_start, tail_atom):
    if extra.variables < dag_start + 741:
        raise ValueError('all old prefix parity DAG states must already exist')
    start = len(extra.clauses)
    for r in additional_scopes():
        q, mask, value, lower = (r[k] for k in
            ('coordinate_word', 'prefix_condition_mask', 'prefix_condition_word', 'lower'))
        guards = [prefix_flag(prefix_rows, dag_start, p, q) *
                  (-1 if (value >> p) & 1 else 1)
                  for p in range(3) if (mask >> p) & 1]
        for subset in combinations(range(13), 14 - lower):
            extra.add(*guards, *(tail_atom(q, row) for row in subset))
    added = extra.clauses[start:]
    assert len(added) == 776061 and sum(map(len, added)) == 7970820


def compact_complete_prefix_conditional_output_support_packet(starting_variables, artifacts=(), *, approved=False):
    extra, (_, _, output) = inputs(starting_variables)
    append_compact_cardinality(extra, [output[p][1:9] for p in range(3)], MAIN_PREFIX_DAG_START,
                               lambda q, row: atom(q, row, full=True))
    return packet('compact_complete_actual_prefix_conditioned_output_support', extra,
                  starting_variables, artifacts, approved)


def compact_complete_prefix_profile_packet(starting_variables, artifacts=(), *, approved=False):
    if approved and (not artifacts or not all((ROOT / p).is_file() for p in artifacts)):
        raise ValueError('approval requires completed compact/projection formal artifacts')
    extra = CNF()
    extra.variables = starting_variables
    prefixes = [[1 + 8 * p + bit for bit in range(8)] for p in range(3)]
    append_compact_cardinality(extra, prefixes, PROFILE_PREFIX_DAG_START,
                               lambda q, row: atom(q, row, full=False) + 24)
    return {'name': 'compact_complete_actual_prefix_conditioned_output_profile', 'field': 2,
            'dimension': 8, 'column_count': 13, 'tensor': 'output_weight_profile',
            'prefix_column_count': 3, 'input_variables': starting_variables,
            'variables': extra.variables, 'clauses': extra.clauses,
            'lean_verified': approved, 'lean_artifacts': list(artifacts),
            'lean_artifact_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in artifacts}}
