#!/usr/bin/env python3
"""Read-only actual contraction, parity and input-union literal review.

Reconstructs all new clauses without importing their producer. Universal
support and the full same-assignment kernel endpoint are separate gates.
No Lean, solver, original-clause file or proof-trace emission is performed.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = Path(__file__).resolve().parent
FIELDS = ('name', 'tensor', 'dimension', 'output_dimension', 'field', 'rank',
          'input_variables', 'variables', 'clauses')
CANDIDATE = '.work/agent1/T_7_2/packet_candidates/0009_residual_input_flag_unions.json'
CANDIDATE_SHA = '750cc2b3efa2a54049e0b476a707973f495ee49ad7459eb4d4c0b1258493f18b'
MATH_SHA = '936bad54d7a1a2e6c5909aafedf052a84a83e3b14c348b7334bbc3e1027a37c3'
CERTIFICATE_SHA = '0da15c21637bbdabaf80a6efef4c93d57213da51c54b456db1ed82812a5671e2'
PINS = {
    'proofs/T_7_2/residual_input_flag_unions/proof.md': '924d37fb83904e19f6d1622af4684939e0aeabf1bfad04f68d2cdd0ff1b120d4',
    'proofs/T_7_2/residual_input_flag_unions/certificate.json': '87bc5cb40c83d561031f28e46f1684e6b2034a888316c7f30a3aa2bafdec3e96',
    'code/T_7_2/input_flag_unions.py': '4c27bc80546eba7e702625dfc6e0bc1a573475dcddb08791456aa3b20413be68',
    'proofs/T_7_2/normalized_residual_support/certificate.json': '010942b19bcca92155696f50019203fa159c598d0d65846355b85e1c985888c8',
    'proofs/T_7_2/residual_low_input_caps/agent4_packet_binding.json': '1758cc5baa26076ffb0db4f35b9dfc12d8009032c810ea5e28809c54d3bf1e74'
}


def path(value):
    p = Path(value)
    return p if p.is_absolute() else ROOT / p


def sha(value):
    p = path(value)
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def subsets(size, start=0, prefix=()):
    if size == 0:
        return [prefix]
    result = []
    for tail in range(start, 16 - size):
        result.extend(subsets(size - 1, tail + 1, prefix + (tail,)))
    return result


def verify(certificate=None, candidate=None):
    for source, expected in PINS.items():
        assert sha(source) == expected, source
    if certificate is None:
        candidate = candidate or CANDIDATE
        assert sha(candidate) == CANDIDATE_SHA
        original = json.loads(path(candidate).read_text())
        assert original['lean_verified'] is False
        packet = {k: original[k] for k in FIELDS}
    else:
        assert sha(certificate) == CERTIFICATE_SHA
        packet = json.loads(path(certificate).read_text())
    assert set(packet) == set(FIELDS)
    assert {k: packet[k] for k in FIELDS if k != 'clauses'} == {
        'name': 'residual_input_flag_unions', 'tensor': 'truncated', 'dimension': 7,
        'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': 12352, 'variables': 12352}
    canonical = hashlib.sha256(json.dumps(packet, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
    assert canonical == MATH_SHA
    if candidate:
        assert sha(candidate) == CANDIDATE_SHA
        original = json.loads(path(candidate).read_text())
        assert original['lean_verified'] is False
        assert {k: original[k] for k in FIELDS} == packet
    data = json.loads((BASE / 'certificate.json').read_text())
    source = json.loads(path('proofs/T_7_2/normalized_residual_support/certificate.json').read_text())
    assert data['format'] == 'T72_RESIDUAL_INPUT_FLAG_UNIONS_V1'
    assert data['field'] == 2 and data['tensor_dimensions'] == source['tensor_dimensions'] == [6, 6, 7]
    rel = 'proofs/T_7_2/normalized_residual_support/certificate.json'
    assert data['source_certificate'] == {'path': rel, 'sha256': PINS[rel]}
    assert len(data['input_minor_records']) == 7
    actual_entries = inverse_entries = second_family_entries = 0
    bounds = []
    for q, record in enumerate(data['input_minor_records'], 1):
        assert record['mask'] == q and record['source_record_index'] == q - 1
        matrix = [[sum(((q >> i) & 1) * (i + j == k) for i in range(6)) % 2
                   for j in range(6)] for k in range(7)]
        second = [[sum(((q >> j) & 1) * (i + j == k) for j in range(6)) % 2
                   for i in range(6)] for k in range(7)]
        assert matrix == second
        actual_entries += 42
        second_family_entries += 42
        assert record['matrix_rows'] == [sum(bit << j for j, bit in enumerate(row)) for row in matrix]
        minor = record['minor']
        assert minor == source['inputs'][q - 1]
        n = minor['bound']
        assert minor['mask'] == q and len(minor['rows']) == len(minor['columns']) == n
        assert len(set(minor['rows'])) == len(set(minor['columns'])) == n
        assert all(0 <= row < 7 for row in minor['rows']) and all(0 <= col < 6 for col in minor['columns'])
        assert len(minor['inverse_columns']) == n
        assert all(type(col) is int and 0 <= col < 1 << n for col in minor['inverse_columns'])
        actual = [[matrix[row][col] for col in minor['columns']] for row in minor['rows']]
        inverse = [[(minor['inverse_columns'][j] >> i) & 1 for j in range(n)] for i in range(n)]
        for a, b in ((actual, inverse), (inverse, actual)):
            for i in range(n):
                for j in range(n):
                    assert sum(a[i][k] * b[k][j] for k in range(n)) % 2 == (i == j)
                    inverse_entries += 1
        if q in (2, 4, 6):
            assert 6 in minor['rows']
        bounds.append(n)
    assert bounds == [6, 6, 6, 5, 6, 6, 6]
    groups = [([0, 1], 3, 18, 2, 9, 7, 6435, 14),
              ([0, 1, 2], 7, 41, 4, 11, 5, 3003, 15)]
    assert len(data['groups']) == 2 and len(data['word_identities']) == 64
    dot_cases = word_cases = literal_word_cases = 0
    for word in range(64):
        row = data['word_identities'][word]
        evaluations = [sum(((q >> i) & 1) * ((word >> i) & 1) for i in range(6)) % 2
                       for q in range(1, 8)]
        assert evaluations == [(word & q).bit_count() % 2 for q in range(1, 8)]
        dot_cases += 7
        assert row == {'word': word, 'two_bit_evaluations': evaluations[:3],
                       'three_bit_evaluations': evaluations,
                       'two_bit_union': int(bool(word & 3)), 'three_bit_union': int(bool(word & 7))}
        assert sum(evaluations[:3]) == 2 * bool(word & 3)
        assert sum(evaluations) == 4 * bool(word & 7)
        word_cases += 2
    number = literals = 0
    used = set()
    pattern_results = []
    for group, (bits, query_count, total, multiple, lower, subset_size, clause_count, width) in zip(data['groups'], groups):
        assert group == {'bits': bits, 'queries': list(range(1, query_count + 1)),
                         'lower_bounds': bounds[:query_count], 'bound_sum': total,
                         'multiplicity': multiple, 'union_support_lower_bound': lower,
                         'subset_size': subset_size, 'clauses_per_family': clause_count,
                         'literals_per_clause': width}
        assert sum(bounds[:query_count]) == total
        for count in range(16):
            assert (total <= multiple * count) == (lower <= count)
        chosen = subsets(subset_size)
        assert len(chosen) == clause_count
        masks = [sum(1 << tail for tail in subset) for subset in chosen]
        accepted = 0
        for inactive in range(1 << 15):
            holds = not any(inactive & mask == mask for mask in masks)
            assert holds == (15 - inactive.bit_count() >= lower)
            accepted += holds
        assert accepted == (9949 if lower == 9 else 1941)
        pattern_results.append({'bits': bits, 'all_tail_patterns': 32768,
                                'union_support_lower_bound': lower, 'satisfying_patterns': accepted})
    for family in range(2):
        for bits, _, _, _, _, size, count, width in groups:
            for tail in range(15):
                ids = [119 * family + 15 + 7 * tail + bit for bit in bits]
                for word in range(64):
                    values = {var: bool(word & (1 << bit)) for bit, var in zip(bits, ids)}
                    assert any(values[var] for var in ids) == any(word & (1 << bit) for bit in bits)
                    literal_word_cases += 1
            for subset in subsets(size):
                expected = [119 * family + 15 + 7 * tail + bit for tail in subset for bit in bits]
                assert len(expected) == len(set(expected)) == width
                assert packet['clauses'][number] == expected, number
                used.update(expected)
                literals += len(expected)
                number += 1
    assert number == len(packet['clauses']) == 18876 and literals == 270270
    assert used == {119 * family + 15 + 7 * tail + bit
                    for family in range(2) for tail in range(15) for bit in range(3)}
    assert len(used) == 90 and min(used) == 15 and max(used) == 234
    assert data['clause_scope'] == {
        'family_order': ['u', 'v'], 'family_offsets': [1, 120], 'term_stride': 7,
        'tail_positions': list(range(2, 17)), 'tail_count': 15,
        'group_order': ['two-bit', 'three-bit'], 'subset_order': 'lexicographic increasing tail subsets',
        'literal_order': 'tail-major then bit-major', 'literal_sign': 'positive',
        'clauses': 18876, 'literals': 270270, 'variables_before': 12352,
        'variables_after': 12352, 'new_variables': 0, 'new_gates': 0, 'new_flags': 0,
        'emitter_path': 'code/T_7_2/input_flag_unions.py',
        'emitter_sha256': PINS['code/T_7_2/input_flag_unions.py'],
        'canonical_mathematical_packet_sha256': MATH_SHA}
    artifacts = PINS | {str(Path(__file__).resolve().relative_to(ROOT)): sha(Path(__file__).resolve())}
    if certificate:
        artifacts[str(path(certificate).relative_to(ROOT))] = sha(certificate)
    return {
        'status': 'INDEPENDENT_T7_INPUT_UNION_NATIVE_AND_LITERAL_CHECKS_PASSED',
        'actual_residual_tensor_dimensions': [6, 6, 7], 'degree_six_retained': True,
        'actual_input_contraction_matrices': 7, 'actual_matrix_scalar_entries': actual_entries,
        'actual_second_family_commuted_matrix_entries': second_family_entries,
        'two_order_actual_minor_inverse_scalar_entries': inverse_entries,
        'all_actual_word_query_scalar_cases': dot_cases, 'actual_word_union_count_identities': word_cases,
        'actual_positive_primary_or_word_cases': literal_word_cases,
        'source_input_bounds': bounds, 'two_coordinate_bound_sum': 18, 'three_coordinate_bound_sum': 41,
        'separate_input_families_union_lower_bounds': [9, 11],
        'all_15_tail_union_pattern_checks': pattern_results,
        'clauses': number, 'positive_literals': literals, 'negative_literals': 0,
        'existing_primary_variables_used': 90, 'input_variables': 12352, 'output_variables': 12352,
        'new_variables': 0, 'new_gates': 0, 'new_flags': 0,
        'normalized_tail_nonzero_premise_needed_for_pointwise_union_identity': False,
        'mathematical_nine_field_sha256': canonical,
        'public_certificate_bytes_compared': bool(certificate),
        'public_certificate_sha256': sha(certificate) if certificate else None,
        'original_candidate_bytes_compared': bool(candidate),
        'original_candidate_sha256': CANDIDATE_SHA if candidate else None,
        'universal_support_joint_kernel_endpoint_or_production_approval_claimed': False,
        'new_Lean_or_solver_execution': False, 'artifact_sha256': artifacts}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--certificate')
    parser.add_argument('--candidate', nargs='?', const=CANDIDATE)
    args = parser.parse_args()
    print(json.dumps(verify(args.certificate, args.candidate), indent=2))
