#!/usr/bin/env python3
"""Complete actual-prefix cardinality refinement; full review is required."""
import hashlib
from itertools import combinations
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from constraints import inputs, packet
from encode import CNF
from output_profile_parity_lines import atom

ROOT = Path(__file__).resolve().parents[2]
CERTIFICATE = ROOT / 'proofs/P_6_2/complete_prefix_conditional_output_support/certificate.json'
CERTIFICATE_SHA256 = '531710b1614b88fd49826fc062cf9f1f70186950d1c12bd37499eb78ae9b6f67'
MAIN_PREFIX_DAG_START = 22232
PROFILE_PREFIX_DAG_START = 3495


def complete_bounds():
    raw = CERTIFICATE.read_bytes()
    if hashlib.sha256(raw).hexdigest() != CERTIFICATE_SHA256:
        raise ValueError('the complete actual-prefix minor certificate has changed')
    records = json.loads(raw)['adjusted_covectors']
    if [(r['coordinate_word'], r['prefix_evaluation_word']) for r in records] != [
            (q, t) for q in range(1, 256) for t in range(8)]:
        raise ValueError('the actual nonzero quotient/prefix domain is incomplete')
    return records


def prefix_flag(rows, dag_start, prefix, mask):
    if mask & (mask - 1) == 0:
        return rows[prefix][mask.bit_length() - 1]
    return dag_start + 1 + 247 * prefix + mask - 1 - mask.bit_length()


def append_complete_cardinality(extra, prefix_rows, dag_start, tail_atom):
    if extra.variables < dag_start + 741:
        raise ValueError('all three old prefix parity DAGs must already be allocated')
    start = len(extra.clauses)
    for r in complete_bounds():
        q, t, lower = (r[k] for k in ('coordinate_word', 'prefix_evaluation_word', 'lower'))
        guards = [prefix_flag(prefix_rows, dag_start, p, q) * (1 if (t >> p) & 1 == 0 else -1)
                  for p in range(3)]
        for subset in combinations(range(13), 14 - lower):
            extra.add(*guards, *(tail_atom(q, row) for row in subset))
    added = extra.clauses[start:]
    assert len(added) == 1925703 and sum(map(len, added)) == 21853143


def complete_prefix_conditional_output_support_packet(starting_variables, artifacts=(), *, approved=False):
    extra, (_, _, output) = inputs(starting_variables)
    append_complete_cardinality(extra, [output[p][1:9] for p in range(3)], MAIN_PREFIX_DAG_START,
                                lambda q, row: atom(q, row, full=True))
    return packet('complete_actual_prefix_conditioned_output_support', extra,
                  starting_variables, artifacts, approved)


def complete_prefix_profile_packet(starting_variables, artifacts=(), *, approved=False):
    if approved and (not artifacts or not all((ROOT / p).is_file() for p in artifacts)):
        raise ValueError('approval requires the complete checked projection and packet artifacts')
    extra = CNF()
    extra.variables = starting_variables
    prefixes = [[1 + 8 * p + bit for bit in range(8)] for p in range(3)]
    append_complete_cardinality(extra, prefixes, PROFILE_PREFIX_DAG_START,
                                lambda q, row: atom(q, row, full=False) + 24)
    return {'name': 'complete_actual_prefix_conditioned_output_profile', 'field': 2,
            'dimension': 8, 'column_count': 13, 'tensor': 'output_weight_profile',
            'prefix_column_count': 3, 'input_variables': starting_variables,
            'variables': extra.variables, 'clauses': extra.clauses,
            'lean_verified': approved, 'lean_artifacts': list(artifacts),
            'lean_artifact_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in artifacts}}
