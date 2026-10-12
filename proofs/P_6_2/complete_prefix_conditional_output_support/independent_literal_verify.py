#!/usr/bin/env python3
"""Check full three-bit guard scopes using independent literal formulas."""
import hashlib
from itertools import combinations
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / 'code/P_6_2'))
from complete_prefix_conditional_output_support import (
    complete_prefix_conditional_output_support_packet, complete_prefix_profile_packet)
from all_prefix_conditional_output_support import all_prefix_conditional_output_support_packet
from prefix_refined_output_profile import encode_prefix_profile


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def prefix(q, p, profile):
    if q & (q - 1) == 0:
        j = q.bit_length() - 1
        return 1 + 8 * p + j if profile else 194 + 11 * p + j
    start = 3495 if profile else 22232
    return start + 1 + 247 * p + q - 1 - q.bit_length()


def tail(q, s, profile):
    if q & (q - 1) == 0:
        j = q.bit_length() - 1
        return 25 + 8 * s + j if profile else 227 + 11 * s + j
    return (129 if profile else 14553) + 247 * s + q - 1 - q.bit_length()


def check_prefix_gates(clauses, profile):
    index = 0
    for p in range(3):
        for q in range(1, 256):
            if q & (q - 1):
                low = q & -q
                x, y, z = prefix(q ^ low, p, profile), prefix(low, p, profile), prefix(q, p, profile)
                assert clauses[index:index+4] == [[x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]]
                index += 4
    assert index == 2964


def main():
    data = json.loads((HERE / 'certificate.json').read_text())
    records = data['adjusted_covectors']
    assert [(r['coordinate_word'], r['prefix_evaluation_word']) for r in records] == [
        (q, t) for q in range(1, 256) for t in range(8)]
    wider = all_prefix_conditional_output_support_packet(22232)
    check_prefix_gates(wider['clauses'], False)
    del wider
    shifted, prefix_rows, tail_rows = encode_prefix_profile()
    assert prefix_rows == [[1 + 8 * p + j for j in range(8)] for p in range(3)]
    assert tail_rows == [[25 + 8 * s + j for j in range(8)] for s in range(13)]
    check_prefix_gates(shifted.clauses[183584:], True)
    # Independently bind every shifted old tail gate to the expected absolute IDs.
    gate = 0
    for s in range(13):
        for q in range(1, 256):
            if q & (q - 1):
                low = q & -q
                x, y, z = tail(q ^ low, s, True), tail(low, s, True), tail(q, s, True)
                assert shifted.clauses[gate:gate+4] == [[x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]]
                gate += 4
    assert gate == 12844
    del shifted
    allocations = []
    for is_profile, start, emit in [(False, 22973, complete_prefix_conditional_output_support_packet),
                                    (True, 4236, complete_prefix_profile_packet)]:
        packet = emit(start)
        assert packet['variables'] == packet['input_variables'] == start
        assert packet['lean_verified'] is False
        index = literals = 0
        for r in records:
            q, t, n = r['coordinate_word'], r['prefix_evaluation_word'], r['lower']
            guards = [prefix(q, p, is_profile) * (1 - 2 * (t >> p & 1)) for p in range(3)]
            for subset in combinations(range(13), 14 - n):
                expected = guards + [tail(q, s, is_profile) for s in subset]
                assert packet['clauses'][index] == expected
                assert all(0 < abs(literal) <= start for literal in expected)
                index += 1
                literals += len(expected)
        assert index == len(packet['clauses']) == 1925703 and literals == 21853143
        allocations.append({'profile': is_profile, 'starting_variables': start,
                            'clauses': index, 'signed_literals': literals})
        del packet
    guard_cases = 0
    for actual in range(8):
        for required in range(8):
            guards = [bool(actual >> p & 1) != bool(required >> p & 1) for p in range(3)]
            assert any(guards) == (actual != required)
            guard_cases += 1
    cardinal_cases = 0
    for n in range(2, 7):
        bad_words = set()
        for subset in combinations(range(13), 14 - n):
            complement = 8191 ^ sum(1 << s for s in subset)
            word = complement
            while True:
                bad_words.add(word)
                if word == 0:
                    break
                word = (word - 1) & complement
        assert bad_words == {word for word in range(8192) if word.bit_count() < n}
        cardinal_cases += 8192
    names = ['proofs/P_6_2/complete_prefix_conditional_output_support/' + name for name in
             ['certificate.json', 'proof.md', 'independent_literal_verify.py', 'agent4_review.json']]
    names += ['code/P_6_2/' + name for name in ['complete_prefix_conditional_output_support.py',
              'audit_complete_prefix_conditional_output_support.py', 'all_prefix_conditional_output_support.py',
              'prefix_refined_output_profile.py', 'output_quotient_tail_support.py',
              'output_profile_parity_lines.py', 'encode.py', 'constraints.py']]
    result = {'status': 'INDEPENDENT_COMPLETE_PREFIX_CONDITIONAL_LITERAL_BINDING_PASSED',
              'artifact_sha256': {name: sha(ROOT / name) for name in names},
              'actual_covector_scopes': 2040, 'ordered_allocations': allocations,
              'fresh_variables': 0, 'clauses': 1925703, 'signed_literals': 21853143,
              'old_prefix_atoms_per_allocation': 765, 'old_tail_atoms_per_allocation': 3315,
              'old_prefix_DAG_gates_bound': 741, 'shifted_old_tail_DAG_gates_bound': 3211,
              'three_guard_truth_cases': guard_cases, 'cardinality_truth_cases': cardinal_cases,
              'every_old_assignment_value_retained': True,
              'scope': 'Every ordered three-guard cardinality literal matches actual old main and shifted-profile prefix/tail atoms. Complete actual minors are independently bound by the referenced saved-data review; full generic joint closure, standalone projection and any refutation remain separate requirements. No rank conclusion.'}
    out = HERE / 'agent4_literal_review.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical review.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
