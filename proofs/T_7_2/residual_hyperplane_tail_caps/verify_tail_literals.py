#!/usr/bin/env python3
"""Independently bind the q=8..63 full-subset tail-cap packet.

Read-only checks of actual root edges, coordinate witnesses, low input bits,
signed literal ordering and exact nine-field packet bytes. No Lean or solver
execution, search insertion, or closed formal acceptance is performed here.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = Path(__file__).resolve().parent
FIELDS = ('name', 'tensor', 'dimension', 'output_dimension', 'field', 'rank',
          'input_variables', 'variables', 'clauses')
CANDIDATE = '.work/agent1/T_7_2/packet_candidates/0006_residual_hyperplane_tail_caps.json'
CANDIDATE_SHA = '7766fa23dc8f077fede8118452d69e9be7cb8492426e3f3a0a011db45b4bdbc9'
MATH_SHA = 'fab634c32c7a54a52aad613ecc257b539663fbe9c514fc189cde3c9198a35f9b'
CERTIFICATE_SHA = 'f5b32635dff5e419b916b9a20eb4ffc7c4463d85b728cf026e3dbd8926a79828'
PINS = {
    'code/T_7_2/tail_hyperplanes.py': '9a512bca8d6c6489291c3be11f63ceaa31289d1405bbee259191406176421c64',
    'proofs/T_7_2/residual_hyperplane_tail_caps/proof.md': 'e13b8c09a47d5551d89bd702efdb0c13a3efd6dc5274ea6bac1ccf051bb66260',
    'proofs/T_7_2/residual_hyperplane_tail_caps/caps_table.json': 'b11805cb100b363a45e518bf2a788796ba870f1e96bc3e04f94ba1b60c7f1ba8',
    'proofs/T_7_2/residual_hyperplane_tail_caps/full_subset_scope.md': 'fa04639a9a82b2f68766970b4f8980c862b85b89b03db1cc3bc138d09fe5845b',
    'proofs/T_7_2/rank_16_lower_bound/certificate.json': '33399dadc722527f849035a63260bec8576414089e7127905fdf3813a582a19c',
    'proofs/T_7_2/rank_16_lower_bound/edge_coordinates.json': '62a2aa062bf6b81850e717df524e514df027ce0b0e918c8fc6c1a3faf10a90cb',
    'proofs/T_7_2/rank_16_lower_bound/agent4_formal_binding.json': '99b77aafb861cac7640c8b349c4db38f82d03eaa63395637e7cd415477770463'
}


def path(name):
    p = Path(name)
    return p if p.is_absolute() else ROOT / p


def sha(name):
    p = path(name)
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def linear(columns, vector):
    output = 0
    for i, column in enumerate(columns):
        if vector & (1 << i):
            output ^= column
    return output


def product(a, b):
    result = 0
    for i in range(7):
        if a & (1 << i):
            for j in range(7 - i):
                if b & (1 << j):
                    result ^= 1 << (i + j)
    return result


def triples():
    return [(a, b, c) for a in range(13) for b in range(a + 1, 14)
            for c in range(b + 1, 15)]


def verify(certificate, candidate=None):
    for name, expected in PINS.items():
        assert sha(name) == expected, name
    if certificate is None:
        # Prepare against the immutable original candidate without writing a
        # second clause artifact. Final release separately binds a public file.
        assert candidate and sha(candidate) == CANDIDATE_SHA
        saved = json.loads(path(candidate).read_text())
        packet = {k: saved[k] for k in FIELDS}
    else:
        assert sha(certificate) == CERTIFICATE_SHA
        packet = json.loads(path(certificate).read_text())
    assert set(packet) == set(FIELDS)
    assert {k: packet[k] for k in FIELDS if k != 'clauses'} == {
        'name': 'residual_hyperplane_tail_caps', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': 12352, 'variables': 12352}
    mathematical = hashlib.sha256(json.dumps(packet, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
    assert mathematical == MATH_SHA
    if candidate:
        assert sha(candidate) == CANDIDATE_SHA
        saved = json.loads(path(candidate).read_text())
        assert saved['lean_verified'] is False
        assert {k: saved[k] for k in FIELDS} == packet
    cert = json.loads(path('proofs/T_7_2/rank_16_lower_bound/certificate.json').read_text())
    coordinates = json.loads(path('proofs/T_7_2/rank_16_lower_bound/edge_coordinates.json').read_text())
    table = json.loads((BASE / 'caps_table.json').read_text())
    assert table['source_certificate_sha256'] == PINS['proofs/T_7_2/rank_16_lower_bound/certificate.json']
    assert table['source_edge_coordinates_sha256'] == PINS['proofs/T_7_2/rank_16_lower_bound/edge_coordinates.json']
    assert table['formula_length'] == 17 and table['tail_positions'] == list(range(2, 17))
    assert table['prefix_first_masks'] == [64, 1] and table['prefix_second_masks'] == [1, 64]
    assert [r['covector'] for r in table['rows']] == [2, 3] + list(range(8, 64))
    root = cert['nodes'][199]
    assert root['basis'] == [1, 2, 4, 8, 16, 32, 64]
    tensor_vectors = coordinate_vectors = 0
    for row in table['rows']:
        q = row['covector']
        saved = root['children'][q - 1]
        assert (row['parent'], row['position'], row['child'], row['map']) == (199, q - 1, saved['node'], saved['map'])
        assert saved['covector'] == q
        child = cert['nodes'][saved['node']]
        assert child['dimension'] == 6
        assert child['bound'] == row['support_lower'] == (14 if q < 8 else 15)
        assert row['tail_cap'] == 17 - child['bound'] == (3 if q < 8 else 2)
        witness = coordinates['parents'][199]['edges'][q - 1]
        assert (witness['position'], witness['covector'], witness['child'], witness['map']) == (q - 1, q, saved['node'], saved['map'])
        assert len(witness['coordinates']) == row['coordinate_entries'] == 6
        matrix = cert['maps'][saved['map']]
        for word, z in zip(child['basis'], witness['coordinates']):
            assert 0 <= z < 128 and (q & z).bit_count() % 2 == 0
            assert linear(matrix['P'], word) == linear(root['basis'], z)
            coordinate_vectors += 1
        for i in range(7):
            for j in range(7):
                assert linear(matrix['H'], product(matrix['P'][i], matrix['Q'][j])) == product(1 << i, 1 << j)
                tensor_vectors += 1
    core = path('lean/T_7_2/residual_hyperplane_tail_caps/Core.lean').read_text()
    covers = re.findall(r'coverOfEquations \(decodedNode node(\d+)\) \(decodedNode node(\d+)\) map(\d+)\s+⟨(\d+), by decide⟩ edgeCoordinates(\d+)_(\d+)\s+\(actual_maps_preserved ⟨(\d+), by decide⟩\) edge(\d+)_(\d+)_valid', core)
    expected = [(str(199), f'{root["children"][q - 1]["node"]:03}',
                 f'{root["children"][q - 1]["map"]:03}', str(q - 1), str(199), f'{q - 1:03}',
                 str(root['children'][q - 1]['map']), str(199), f'{q - 1:03}') for q in range(8, 64)]
    assert covers == expected
    annihilators = 0
    for q in range(8, 64):
        kernel = [a for a in range(128) if (q & a).bit_count() % 2 == 0]
        for u in range(128):
            assert all((u & a).bit_count() % 2 == 0 for a in kernel) == (u == 0 or u == q)
            annihilators += 1
    subsets = triples()
    assert len(subsets) == 455
    clause_number, positive, negative = 0, 0, 0
    used, word_cases, normalized_bridge = set(), 0, 0
    for family in range(2):
        for q in range(8, 64):
            for tail in range(15):
                ids = [119 * family + 15 + 7 * tail + bit for bit in range(6)]
                for word in range(64):
                    values = {var: bool(word & (1 << bit)) for bit, var in enumerate(ids)}
                    literals = [-var if q & (1 << bit) else var for bit, var in enumerate(ids)]
                    different = any(values[abs(lit)] == (lit > 0) for lit in literals)
                    assert different == (word != q)
                    word_cases += 1
                    if word:
                        assert different == (word != 0 and word != q)
                        normalized_bridge += 1
            for subset in subsets:
                expected_clause = []
                for tail in subset:
                    for bit in range(6):
                        var = 119 * family + 15 + 7 * tail + bit
                        lit = -var if (q >> bit) & 1 else var
                        expected_clause.append(lit)
                        used.add(var)
                        positive += lit > 0
                        negative += lit < 0
                assert packet['clauses'][clause_number] == expected_clause, clause_number
                clause_number += 1
    assert clause_number == len(packet['clauses']) == 50960
    assert positive + negative == 917280
    assert (positive, negative) == (425880, 491400)
    assert used == {119 * family + 15 + 7 * tail + bit
                    for family in range(2) for tail in range(15) for bit in range(6)}
    assert len(used) == 180 and min(used) == 15 and max(used) == 237
    triple_masks = [sum(1 << i for i in subset) for subset in subsets]
    accepted = 0
    for equal_positions in range(1 << 15):
        holds = not any(equal_positions & t == t for t in triple_masks)
        assert holds == (equal_positions.bit_count() <= 2)
        accepted += holds
    assert accepted == 121
    return {
        'status': 'INDEPENDENT_T7_FULL_SUBSET_HIGH_TAIL_CAP_LITERAL_CHECKS_PASSED',
        'production_masks': list(range(8, 64)), 'input_families': 2,
        'global_lexicographic_three_tail_subsets_per_family_and_mask': 455,
        'clauses': clause_number, 'literals': positive + negative,
        'positive_literals': positive, 'negative_literals': negative,
        'new_variables': 0, 'input_variables': 12352, 'output_variables': 12352,
        'actual_primary_input_variables': 180,
        'tail_low_word_truth_cases': word_cases,
        'normalized_nonzero_word_support_bridge_cases': normalized_bridge,
        'all_15_tail_equality_patterns': 32768, 'cap_two_satisfying_patterns': accepted,
        'actual_annihilator_cases': annihilators, 'table_rows_checked': 58,
        'actual_table_tensor_vector_checks': tensor_vectors,
        'actual_table_tensor_scalar_checks': 7 * tensor_vectors,
        'actual_table_coordinate_vectors': coordinate_vectors,
        'actual_56_core_cover_addresses_checked': True,
        'optimized_windows_or_low_masks_two_three_in_production': False,
        'normalized_tail_nonzero_below64_premise_is_required_for_support_bridge': True,
        'same_final_formula_joint_kernel_endpoint_authenticated_by_this_program': False,
        'new_lean_or_solver_execution': False,
        'mathematical_nine_field_sha256': mathematical,
        'certificate_path': str(path(certificate).relative_to(ROOT)) if certificate else None,
        'certificate_sha256': sha(certificate) if certificate else None,
        'public_certificate_bytes_physically_checked': bool(certificate),
        'original_candidate_bytes_compared': bool(candidate),
        'original_candidate_sha256': CANDIDATE_SHA if candidate else None,
        'artifact_sha256': PINS | {
            'lean/T_7_2/residual_hyperplane_tail_caps/Core.lean': sha('lean/T_7_2/residual_hyperplane_tail_caps/Core.lean'),
            str(Path(__file__).resolve().relative_to(ROOT)): sha(Path(__file__).resolve())}
    }


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--certificate', default='proofs/T_7_2/residual_hyperplane_tail_caps/packet_literal_certificate.json')
    parser.add_argument('--candidate', nargs='?', const=CANDIDATE)
    parser.add_argument('--candidate-only', action='store_true',
                        help='Prepare checks from candidate bytes in memory; no public certificate acceptance.')
    args = parser.parse_args()
    print(json.dumps(verify(None if args.candidate_only else args.certificate,
                           args.candidate or (CANDIDATE if args.candidate_only else None)), indent=2))
