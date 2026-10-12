#!/usr/bin/env python3
"""Bind each compact guard and subset to actual existing parity DAG literals."""
from itertools import combinations
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from audit_complete_prefix_conditional_output_support import dag_flags
from encode import encode
from output_quotient_tail_support import output_quotient_tail_support_packet
from all_prefix_conditional_output_support import all_prefix_conditional_output_support_packet
from prefix_refined_output_profile import encode_prefix_profile
from compact_complete_prefix_conditional_output_support import (
    compact_complete_prefix_conditional_output_support_packet, compact_complete_prefix_profile_packet)

ROOT = Path(__file__).resolve().parents[2]


def check_literals(prefixes, tails, packet, records):
    index, literals = 0, 0
    for r in records:
        q, mask, value, lower = (r[k] for k in
            ('coordinate_word', 'prefix_condition_mask', 'prefix_condition_word', 'lower'))
        if mask.bit_count() == 1:
            continue
        guards = []
        for p in range(3):
            if (mask >> p) & 1:
                guards.append(-prefixes[p][q] if (value >> p) & 1 else prefixes[p][q])
        for subset in combinations(range(13), 14 - lower):
            expected = guards + [tails[row][q] for row in subset]
            assert packet['clauses'][index] == expected
            index += 1
            literals += len(expected)
    assert index == len(packet['clauses']) == 776061 and literals == 7970820
    assert packet['variables'] == packet['input_variables'] and packet['lean_verified'] is False


def audit():
    cert_name = 'proofs/P_6_2/compact_complete_prefix_conditional_output_support/certificate.json'
    cert = json.loads((ROOT / cert_name).read_text())
    records = cert['scopes']
    assert len(records) == 977 and sum(r['prefix_condition_mask'].bit_count() > 1 for r in records) == 635
    old_cert_name = 'proofs/P_6_2/all_prefix_conditional_output_support/certificate.json'
    old_records = json.loads((ROOT / old_cert_name).read_text())['conditional_bounds']
    unchanged = set()
    for r in records:
        m = r['prefix_condition_mask']
        if m.bit_count() == 1:
            p = m.bit_length() - 1
            unchanged.add((p, (r['prefix_condition_word'] >> p) & 1, r['coordinate_word'], r['lower']))
    assert unchanged == {(r['prefix_slot'], r['prefix_evaluation'], r['coordinate_word'], r['conditional_lower'])
                         for r in old_records}
    _, (_, _, output) = encode(6, 16)
    old = output_quotient_tail_support_packet(14552)
    tails = dag_flags([output[row + 3][1:9] for row in range(13)], old['clauses'])
    del old
    wide = all_prefix_conditional_output_support_packet(22232)
    prefixes = dag_flags([output[p][1:9] for p in range(3)], wide['clauses'])
    del wide
    packet = compact_complete_prefix_conditional_output_support_packet(22973)
    check_literals(prefixes, tails, packet, records)
    del packet
    cnf, prefix_rows, tail_rows = encode_prefix_profile()
    profile_prefixes = dag_flags(prefix_rows, cnf.clauses[183584:])
    profile_tails = dag_flags(tail_rows, cnf.clauses)
    del cnf
    packet = compact_complete_prefix_profile_packet(4236)
    check_literals(profile_prefixes, profile_tails, packet, records)
    del packet
    truth_cases = 0
    for r in records:
        mask, value = r['prefix_condition_mask'], r['prefix_condition_word']
        assert value & ~mask == 0
        for actual in range(8):
            guards = [bool((actual >> p) & 1) != bool((value >> p) & 1)
                      for p in range(3) if (mask >> p) & 1]
            assert any(guards) == (actual & mask != value)
            truth_cases += 1
    cardinal_cases = 0
    for lower in (4, 5, 6):
        subsets = [sum(1 << i for i in subset) for subset in combinations(range(13), 14 - lower)]
        for word in range(8192):
            assert all(word & subset for subset in subsets) == (word.bit_count() >= lower)
            cardinal_cases += 1
    sources = [
        'code/P_6_2/audit_compact_complete_prefix_conditional_output_support.py',
        'code/P_6_2/compact_complete_prefix_conditional_output_support.py',
        'code/P_6_2/audit_complete_prefix_conditional_output_support.py',
        'code/P_6_2/complete_prefix_conditional_output_support.py',
        'code/P_6_2/all_prefix_conditional_output_support.py',
        'code/P_6_2/prefix_refined_output_profile.py',
        'code/P_6_2/output_quotient_tail_support.py', 'code/P_6_2/output_profile_parity_lines.py',
        'code/P_6_2/encode.py', 'code/P_6_2/constraints.py', cert_name, old_cert_name]
    return {'status': 'COMPACT_COMPLETE_PREFIX_LITERAL_MAPPING_PASS',
            'fresh_variables': 0, 'clauses': 776061, 'signed_literals': 7970820,
            'unchanged_unary_scopes': 342, 'additional_scopes': 635,
            'allocations_checked': ['ordinary_tensor', 'shifted_prefix_profile'],
            'old_prefix_atoms_checked_per_allocation': 765, 'old_tail_atoms_checked_per_allocation': 3315,
            'partial_guard_truth_cases': truth_cases, 'tail_cardinality_cases': cardinal_cases,
            'all_ordered_literals_match': True, 'all_old_states_retained': True,
            'sources_sha256': {name: hashlib.sha256((ROOT / name).read_bytes()).hexdigest() for name in sources},
            'scope': 'Exact unapproved compact literal allocation; finite coverage and complete joint/projection Lean endpoints are required separately'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
