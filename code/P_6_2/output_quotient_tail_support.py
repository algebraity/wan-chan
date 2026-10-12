#!/usr/bin/env python3
"""All certified output-quotient tail weights; unapproved by default."""
from collections import Counter
from itertools import combinations
import json
import sys
sys.dont_write_bytecode = True
from constraints import ROOT, inputs, packet

CERTIFICATE = 'proofs/P_6_2/output_quotient_tail_support/certificate.json'


def bounds():
    data = json.loads((ROOT/CERTIFICATE).read_text())
    if data['field'] != 2 or data['tensor_format'] != [6,6,11]:
        raise ValueError('output certificate targets another field or tensor')
    records = data['all_nonzero_quotient_words']
    if [r['coordinate_word'] for r in records] != list(range(1,256)):
        raise ValueError('incomplete output quotient scope')
    if any(r['representative_output_word'] != 2*r['coordinate_word'] or
           type(r['lower']) is not int or not 2<=r['lower']<=6 for r in records):
        raise ValueError('invalid representative or lower bound')
    result = {r['coordinate_word']:r['lower'] for r in records}
    if Counter(result.values()) != {2:6,3:20,4:81,5:147,6:1}:
        raise ValueError('unexpected authenticated bound profile')
    return result


def append_profile(cnf, rows, lower):
    """Eight primary coordinates per row, in actual output degrees1..8."""
    evaluations = []
    for row in rows:
        flags = {}
        for mask in range(1,256):
            low = mask&-mask
            i = low.bit_length()-1
            flags[mask] = row[i] if mask==low else cnf.xor(flags[mask^low],row[i])
        evaluations.append(flags)
    for mask in range(1,256):
        for subset in combinations(range(13),14-lower[mask]):
            cnf.add(*(evaluations[s][mask] for s in subset))
    return evaluations


def output_quotient_tail_support_packet(starting_variables, artifacts=(), *, approved=False):
    extra, (_, _, output) = inputs(starting_variables)
    rows = [output[s][1:9] for s in range(3,16)]
    append_profile(extra,rows,bounds())
    assert extra.variables == starting_variables+3211
    assert len(extra.clauses)==144040
    return packet('all_output_quotient_thirteen_tail_support',extra,
                  starting_variables,artifacts,approved)
