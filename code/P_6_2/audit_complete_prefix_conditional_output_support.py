#!/usr/bin/env python3
"""Bind every complete conditional guard to actual old prefix/tail DAG atoms."""
from itertools import combinations, product
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import encode
from output_quotient_tail_support import output_quotient_tail_support_packet
from all_prefix_conditional_output_support import all_prefix_conditional_output_support_packet
from prefix_refined_output_profile import encode_prefix_profile
from complete_prefix_conditional_output_support import (
    complete_prefix_conditional_output_support_packet, complete_prefix_profile_packet)

ROOT = Path(__file__).resolve().parents[2]


def dag_flags(rows, clauses):
    flags, gate = [], 0
    for row in rows:
        known = {}
        for mask in range(1, 256):
            low = mask & -mask
            if mask == low:
                known[mask] = row[low.bit_length() - 1]
            else:
                x, y, z = known[mask ^ low], row[low.bit_length() - 1], -clauses[gate][2]
                assert clauses[gate:gate + 4] == [[x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]]
                known[mask], gate = z, gate + 4
        flags.append(known)
    assert gate == 988 * len(rows)
    return flags


def check_literals(prefix_flags, tail_flags, actual, records):
    index, literals = 0, 0
    for r in records:
        q, t, lower = (r[k] for k in ('coordinate_word', 'prefix_evaluation_word', 'lower'))
        guards = [(-prefix_flags[p][q] if (t >> p) & 1 else prefix_flags[p][q])
                  for p in range(3)]
        for subset in combinations(range(13), 14 - lower):
            expected = guards + [tail_flags[row][q] for row in subset]
            assert actual['clauses'][index] == expected
            index += 1
            literals += len(expected)
    assert index == len(actual['clauses']) == 1925703 and literals == 21853143
    assert actual['lean_verified'] is False
    return index


def audit():
    cert_name = 'proofs/P_6_2/complete_prefix_conditional_output_support/certificate.json'
    records = json.loads((ROOT / cert_name).read_text())['adjusted_covectors']
    assert [(r['coordinate_word'], r['prefix_evaluation_word']) for r in records] == [
        (q, t) for q in range(1, 256) for t in range(8)]
    _, (_, _, outputs) = encode(6, 16)
    old = output_quotient_tail_support_packet(14552)
    tail_flags = dag_flags([outputs[row + 3][1:9] for row in range(13)], old['clauses'])
    del old
    wide = all_prefix_conditional_output_support_packet(22232)
    prefix_flags = dag_flags([outputs[p][1:9] for p in range(3)], wide['clauses'])
    del wide
    actual = complete_prefix_conditional_output_support_packet(22973)
    assert actual['variables'] == actual['input_variables'] == 22973
    check_literals(prefix_flags, tail_flags, actual, records)
    del actual
    cnf, prefixes, tails = encode_prefix_profile()
    profile_tail_flags = dag_flags(tails, cnf.clauses)
    profile_prefix_flags = dag_flags(prefixes, cnf.clauses[183584:])
    del cnf
    actual = complete_prefix_profile_packet(4236)
    assert actual['variables'] == actual['input_variables'] == 4236
    check_literals(profile_prefix_flags, profile_tail_flags, actual, records)
    del actual
    guard_truth_cases = 0
    for t, actual_values in product(range(8), repeat=2):
        disabled = any(((actual_values >> p) & 1) != ((t >> p) & 1) for p in range(3))
        signed_guard_values = [bool((actual_values >> p) & 1) != bool((t >> p) & 1)
                               for p in range(3)]
        assert any(signed_guard_values) == disabled == (t != actual_values)
        guard_truth_cases += 1
    cardinal_cases = 0
    for lower in range(2, 7):
        subsets = [sum(1 << i for i in subset)
                   for subset in combinations(range(13), 14 - lower)]
        for word in range(8192):
            assert all(word & subset for subset in subsets) == (word.bit_count() >= lower)
            cardinal_cases += 1
    sources = [
        'code/P_6_2/audit_complete_prefix_conditional_output_support.py',
        'code/P_6_2/complete_prefix_conditional_output_support.py',
        'code/P_6_2/all_prefix_conditional_output_support.py',
        'code/P_6_2/prefix_refined_output_profile.py',
        'code/P_6_2/output_quotient_tail_support.py', 'code/P_6_2/output_profile_parity_lines.py',
        'code/P_6_2/constraints.py', 'code/P_6_2/encode.py', cert_name]
    return {'status': 'COMPLETE_PREFIX_CONDITIONAL_LITERAL_MAPPING_PASS',
            'fresh_variables': 0, 'clauses': 1925703, 'signed_literals': 21853143,
            'actual_covector_scopes': 2040, 'allocations_checked': ['ordinary_tensor', 'shifted_prefix_profile'],
            'old_tail_atoms_checked_per_allocation': 3315,
            'old_prefix_atoms_checked_per_allocation': 765,
            'three_guard_truth_cases': guard_truth_cases, 'tail_cardinality_cases': cardinal_cases,
            'all_ordered_literals_match': True, 'all_old_states_retained': True,
            'sources_sha256': {name: hashlib.sha256((ROOT / name).read_bytes()).hexdigest() for name in sources},
            'scope': 'Exact unapproved full conditional cardinality allocation; complete actual-minor Lean and joint/projection endpoints remain required'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
