#!/usr/bin/env python3
"""Necessary joint prefix/output profile; no tensor-formula assertion.

The encoding is a review candidate until the complete projection and
literal binding have passed. This module starts no solver.
"""
import sys

sys.dont_write_bytecode = True
from encode import CNF
from output_profile import encode_profile
from profile_row_sorting import profile_row_sorting_packet
from output_profile_parity_lines import atom, profile_parity_lines_packet
from output_quotient_tail_support import bounds
from all_prefix_conditional_output_support import append_conditional_support, conditional_bounds


def shifted(clause):
    return [v + 24 if v > 0 else v - 24 for v in clause]


def encode_prefix_profile():
    old, old_rows = encode_profile()
    cnf = CNF()
    # All free bits precede auxiliaries, as required by the native interface.
    prefixes = [[1 + 8 * p + bit for bit in range(8)] for p in range(3)]
    rows = [[v + 24 for v in row] for row in old_rows]
    cnf.primary_variables = 128
    cnf.variables = old.variables + 24
    cnf.clauses = [shifted(c) for c in old.clauses]
    sorting = profile_row_sorting_packet(old.variables)
    cnf.variables = sorting['variables'] + 24
    cnf.clauses.extend(shifted(c) for c in sorting['clauses'])
    parity = profile_parity_lines_packet(sorting['variables'])
    cnf.clauses.extend(shifted(c) for c in parity['clauses'])
    append_conditional_support(cnf, prefixes,
                               lambda mask, row: atom(mask, row, full=False) + 24)
    assert cnf.variables == 4236 and len(cnf.clauses) == 430961
    return cnf, prefixes, rows


def check_prefix_profile(cnf, prefixes, rows, model):
    values = {}
    for literal in model:
        if (type(literal) is not int or not 0 < abs(literal) <= cnf.variables or
                abs(literal) in values):
            raise ValueError('invalid or duplicate model literal')
        values[abs(literal)] = literal > 0
    if len(values) != cnf.variables:
        raise ValueError('incomplete prefix-profile model')
    if any(not any(values[abs(v)] == (v > 0) for v in clause) for clause in cnf.clauses):
        raise ValueError('model falsifies an original clause')
    def words(family):
        return [sum(int(values[v]) << bit for bit, v in enumerate(row)) for row in family]
    prefix_words, output_words = words(prefixes), words(rows)
    weights = {q: sum((q & word).bit_count() % 2 for word in output_words)
               for q in range(1, 256)}
    if output_words != sorted(output_words):
        raise ValueError('actual output rows are not sorted')
    if any(weights[q] < lower for q, lower in bounds().items()):
        raise ValueError('actual output words violate an unconditional bound')
    for r in conditional_bounds():
        p, q, c = (r[k] for k in ('prefix_slot', 'coordinate_word', 'prefix_evaluation'))
        if ((prefix_words[p] & q).bit_count() % 2 == c and
                weights[q] < r['conditional_lower']):
            raise ValueError('actual words violate a saved prefix-conditioned bound')
    return {'status': 'PREFIX_REFINED_PROFILE_SAT_VERIFIED',
            'source_algebra': 'P_6_2', 'prefix_words': prefix_words,
            'output_words': output_words, 'weights': weights,
            'variables': cnf.variables, 'clauses_checked': len(cnf.clauses),
            'conditional_bounds_checked': 342,
            'scope': 'Necessary prefix/output data only; no tensor decomposition or rank result'}
