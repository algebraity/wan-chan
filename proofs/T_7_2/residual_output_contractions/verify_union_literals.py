#!/usr/bin/env python3
"""Read-only independent matrix/flag/literal checks for the output union.

Native corroboration only. Universal contraction support, same-assignment
extension, and complete accepted Lean provenance are separate release gates.
No generator import, clause-file emission, solver or Lean execution occurs.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = Path(__file__).resolve().parent
KEYS = ('name', 'tensor', 'dimension', 'output_dimension', 'field', 'rank',
        'input_variables', 'variables', 'clauses')
CANDIDATE = '.work/agent1/T_7_2/packet_candidates/0007_residual_output_flag_union.json'
CANDIDATE_SHA = '3f13e80409294a7a6f7426b36f31500745a4fe9548f5e5e652725f43824dacf2'
MATH_SHA = '78d92a666eb0ec8711800e33857583d0c970105df39a8f0080d8ab3f8682575c'
CERTIFICATE_SHA = 'c926d385eef859274a436e778f064a9318dc34d4951a005b73f711b1731cf92d'
PINS = {
    'proofs/T_7_2/residual_output_contractions/proof.md': 'c0240838bf84d0075117df9058b532a77948a1b862531a77452f336989caf9d3',
    'proofs/T_7_2/residual_output_contractions/certificate.json': 'ee4865fb1206544f476d741d7cedfae50a619386658aa7044ddd0ccfab0f09e1',
    'code/T_7_2/output_union.py': '145cd05a707794c746ac668c07c6e4cf0e78b0906eaf54bdc1dcaa7f97641b24',
    'proofs/T_7_2/normalized_residual_support/certificate.json': '010942b19bcca92155696f50019203fa159c598d0d65846355b85e1c985888c8',
    'proofs/T_7_2/normalized_residual_support/small_output_literal_certificate.json': 'aa26491c54460844126f663da325f5909a4f6ddb4f023d3f66d4897cfb603943',
    'proofs/T_7_2/normalized_residual_support/agent4_small_output_binding.json': 'b347c5a075d07ea7de952331d8cac32262bac657499153c0c2c5817010e5d4b7'
}


def path(value):
    p = Path(value)
    return p if p.is_absolute() else ROOT / p


def sha(value):
    p = path(value)
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def xor_selected(values, word):
    out = 0
    for i, value in enumerate(values):
        if (word >> i) & 1:
            out ^= value
    return out


def parity(a, b):
    return (a & b).bit_count() % 2


def five_subsets():
    return [(a, b, c, d, e) for a in range(11) for b in range(a + 1, 12)
            for c in range(b + 1, 13) for d in range(c + 1, 14)
            for e in range(d + 1, 15)]


def verify(certificate=None, candidate=CANDIDATE):
    for name, expected in PINS.items():
        assert sha(name) == expected, name
    assert sha(candidate) == CANDIDATE_SHA
    original = json.loads(path(candidate).read_text())
    assert original['lean_verified'] is False
    packet = {key: original[key] for key in KEYS}
    if certificate:
        assert sha(certificate) == CERTIFICATE_SHA
        public = json.loads(path(certificate).read_text())
        assert set(public) == set(KEYS) and public == packet
    assert {key: packet[key] for key in KEYS if key != 'clauses'} == {
        'name': 'residual_output_flag_union', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': 12352, 'variables': 12352}
    canonical = hashlib.sha256(json.dumps(packet, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
    assert canonical == MATH_SHA
    data = json.loads((BASE / 'certificate.json').read_text())
    source = json.loads(path('proofs/T_7_2/normalized_residual_support/certificate.json').read_text())
    assert data['field'] == 2 and data['tensor_dimensions'] == [6, 6, 7]
    assert data['source_certificate']['sha256'] == PINS['proofs/T_7_2/normalized_residual_support/certificate.json']
    assert len(data['rank_profile']) == 127
    inverse_entries = kernel_entries = actual_matrix_entries = 0
    distribution = {}
    for q, row in enumerate(data['rank_profile'], 1):
        assert row['mask'] == q
        matrix = [[((q >> (i + j)) & 1) if i + j <= 6 else 0
                   for j in range(6)] for i in range(6)]
        assert row['matrix_rows'] == [sum(bit << j for j, bit in enumerate(r)) for r in matrix]
        actual_matrix_entries += 36
        minor = row['minor']
        assert minor == source['outputs'][q - 1]
        n = row['rank']
        assert n == minor['bound']
        rows, columns = minor['rows'], minor['columns']
        assert len(rows) == len(columns) == n and len(set(rows)) == len(set(columns)) == n
        inverse = [[(minor['inverse_columns'][j] >> i) & 1 for j in range(n)] for i in range(n)]
        selected = [[matrix[i][j] for j in columns] for i in rows]
        for a, b in ((selected, inverse), (inverse, selected)):
            for i in range(n):
                for j in range(n):
                    assert sum(a[i][k] * b[k][j] for k in range(n)) % 2 == (i == j)
                    inverse_entries += 1
        vectors = row['kernel_basis']
        assert len(vectors) == 6 - n and all(0 < v < 64 for v in vectors)
        span = {xor_selected(vectors, word) for word in range(1 << len(vectors))}
        assert len(span) == 1 << (6 - n)
        for z in vectors:
            for r in row['matrix_rows']:
                assert parity(r, z) == 0
                kernel_entries += 1
        actual_kernel = {z for z in range(64) if all(parity(r, z) == 0 for r in row['matrix_rows'])}
        assert actual_kernel == span
        distribution[str(n)] = distribution.get(str(n), 0) + 1
    assert distribution == data['rank_distribution'] == {'1': 1, '2': 2, '3': 4, '4': 8, '5': 48, '6': 64}
    assert inverse_entries == 7354 and kernel_entries == 534
    queries, low = (65, 72, 80, 96), (0, 3, 4, 5)
    group = data['group']
    assert group['existing_queries'] == list(queries) and group['non_top_output_bits'] == list(low)
    combinations = group['nonzero_combinations']
    assert len(combinations) == 15
    rank_sum = 0
    for h, record in enumerate(combinations, 1):
        q = xor_selected(queries, h)
        assert q != 0 and record == {'coordinate_mask': h, 'actual_mask': q,
                                    'record_index': q - 1, 'rank': data['rank_profile'][q - 1]['rank']}
        rank_sum += record['rank']
    assert rank_sum == group['rank_sum'] == 84
    assert group['active_evaluations_per_nonzero_pattern'] == 8
    assert group['union_support_lower_bound'] == 11 and 8 * 10 < rank_sum <= 8 * 11
    for flag_pattern in range(16):
        assert sum(parity(h, flag_pattern) for h in range(1, 16)) == (8 if flag_pattern else 0)
    fifth = json.loads(path('proofs/T_7_2/normalized_residual_support/small_output_literal_certificate.json').read_text())
    gate_cases = linearity_cases = 0
    for query in range(4):
        for tail in range(15):
            flag = 12293 + 15 * query + tail
            x, y = 239 + 7 * (tail + 2) + low[query], 239 + 7 * (tail + 2) + 6
            gates = fifth['clauses'][3063 * query + 4 * tail:3063 * query + 4 * tail + 4]
            assert gates == [[x, y, -flag], [x, -y, flag], [-x, y, flag], [-x, -y, -flag]]
            for output in range(128):
                for truth in (False, True):
                    values = {x: bool(output & (1 << low[query])), y: bool(output & 64), flag: truth}
                    holds = all(any(values[abs(lit)] == (lit > 0) for lit in clause) for clause in gates)
                    assert holds == (truth == bool(parity(queries[query], output)))
                    gate_cases += 1
    realized = set()
    for output in range(128):
        pattern = sum(parity(q, output) << j for j, q in enumerate(queries))
        realized.add(pattern)
        for h in range(1, 16):
            assert parity(xor_selected(queries, h), output) == parity(h, pattern)
            linearity_cases += 1
    assert realized == set(range(16))
    subsets = five_subsets()
    assert len(subsets) == len(packet['clauses']) == 3003
    used = set()
    for number, subset in enumerate(subsets):
        expected = [12293 + 15 * query + tail for tail in subset for query in range(4)]
        assert packet['clauses'][number] == expected
        assert len(expected) == len(set(expected)) == 20
        used.update(expected)
    assert used == set(range(12293, 12353))
    masks = [sum(1 << tail for tail in subset) for subset in subsets]
    accepted = 0
    for inactive in range(1 << 15):
        holds = not any(inactive & mask == mask for mask in masks)
        assert holds == (15 - inactive.bit_count() >= 11)
        accepted += holds
    assert accepted == 1941
    return {
        'status': 'INDEPENDENT_T7_OUTPUT_UNION_NATIVE_AND_LITERAL_CHECKS_PASSED',
        'actual_residual_tensor_dimensions': [6, 6, 7], 'degree_six_retained': True,
        'actual_matrices': 127, 'actual_matrix_scalar_entries': actual_matrix_entries,
        'two_order_minor_inverse_scalar_entries': inverse_entries,
        'kernel_vector_scalar_equations': kernel_entries,
        'full_64_word_kernel_enumerations': 127,
        'actual_combination_addresses': 15, 'rank_sum': rank_sum,
        'all_sixteen_flag_patterns_checked': True,
        'actual_existing_xor_gate_truth_cases': gate_cases,
        'actual_output_combination_linearity_cases': linearity_cases,
        'clauses': 3003, 'positive_literals': 60060, 'negative_literals': 0,
        'new_variables': 0, 'existing_flags': 60, 'variables_before': 12352, 'variables_after': 12352,
        'all_15_tail_union_patterns': 32768, 'union_eleven_satisfying_patterns': accepted,
        'original_candidate_sha256': CANDIDATE_SHA,
        'mathematical_nine_field_sha256': canonical,
        'public_literal_certificate_physically_compared': bool(certificate),
        'public_literal_certificate_sha256': sha(certificate) if certificate else None,
        'universal_joint_kernel_endpoint_or_production_approval_claimed': False,
        'new_lean_or_solver_execution': False,
        'artifact_sha256': PINS | {str(Path(__file__).resolve().relative_to(ROOT)): sha(Path(__file__).resolve())}
    }


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--certificate')
    parser.add_argument('--candidate', default=CANDIDATE)
    args = parser.parse_args()
    print(json.dumps(verify(args.certificate, args.candidate), indent=2))
