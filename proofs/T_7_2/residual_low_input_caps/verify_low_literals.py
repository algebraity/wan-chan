#!/usr/bin/env python3
"""Read-only independent checks of the three low input tail caps.

Rebuilds actual source-edge equations, both canonical-prefix subtractions,
the signed primary-variable clauses and all equality-set patterns. It does
not import an emitter, execute Lean or a solver, or authorize insertion.
Universal child support and the full joint endpoint are separate gates.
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
CANDIDATE = '.work/agent1/T_7_2/packet_candidates/0008_residual_low_input_caps.json'
CANDIDATE_SHA = 'c685afd9d4a87fd8f4942c0a596603a97704fc1bb03d9e25575adf3d2bfdd048'
MATH_SHA = '03faaa281e44aab1dada7d2f941f0f51aa241aa1b6403b2952bf123ac78fca84'
CERTIFICATE = 'proofs/T_7_2/residual_low_input_caps/packet_literal_certificate.json'
CERTIFICATE_SHA = '9e085a1e356848e1363813822a439c29a13c7eed229f65796ee107c1992a5e82'
CORE = 'lean/T_7_2/residual_low_input_caps/Core.lean'
PINS = {
    'code/T_7_2/low_input_caps.py': 'd2e9be93ec11abb22f7b78edddf02f21c2da58f134d0bf1a3eea2c2924c8acb7',
    'proofs/T_7_2/residual_low_input_caps/proof.md': '6edf36839f1b8be2922b74c8bec8b9ff7ae49ec4298c48ab8407c7296f9a0098',
    'proofs/T_7_2/residual_low_input_caps/cover_table.json': '8e22592e734f9c451aa9606e696658c08896b6d295a859967e0e1002e11ef458',
    'proofs/T_7_2/rank_16_lower_bound/certificate.json': '33399dadc722527f849035a63260bec8576414089e7127905fdf3813a582a19c',
    'proofs/T_7_2/rank_16_lower_bound/edge_coordinates.json': '62a2aa062bf6b81850e717df524e514df027ce0b0e918c8fc6c1a3faf10a90cb',
    'proofs/T_7_2/rank_16_lower_bound/agent4_formal_binding.json': '99b77aafb861cac7640c8b349c4db38f82d03eaa63395637e7cd415477770463',
    CORE: '7210beda0dcbb2b0e957b03f7b444a0dd68b975ace5e68fdc830353a0c23eea2'
}


def path(value):
    p = Path(value)
    return p if p.is_absolute() else ROOT / p


def sha(value):
    p = path(value)
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def linear(columns, word):
    result = 0
    for i, column in enumerate(columns):
        if word & (1 << i):
            result ^= column
    return result


def product(a, b):
    result = 0
    for i in range(7):
        for j in range(7 - i):
            if a & (1 << i) and b & (1 << j):
                result ^= 1 << (i + j)
    return result


def subsets():
    return [(a, b, c, d) for a in range(12) for b in range(a + 1, 13)
            for c in range(b + 1, 14) for d in range(c + 1, 15)]


def verify(certificate=CERTIFICATE, candidate=None):
    for name, expected in PINS.items():
        assert sha(name) == expected, name
    assert sha(certificate) == CERTIFICATE_SHA
    packet = json.loads(path(certificate).read_text())
    assert set(packet) == set(FIELDS)
    assert {k: packet[k] for k in FIELDS if k != 'clauses'} == {
        'name': 'residual_low_input_caps', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': 12352, 'variables': 12352}
    canonical = hashlib.sha256(json.dumps(packet, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
    assert canonical == MATH_SHA
    if candidate:
        assert sha(candidate) == CANDIDATE_SHA
        original = json.loads(path(candidate).read_text())
        assert original['lean_verified'] is False
        assert {k: original[k] for k in FIELDS} == packet
    source = json.loads(path('proofs/T_7_2/rank_16_lower_bound/certificate.json').read_text())
    coordinates = json.loads(path('proofs/T_7_2/rank_16_lower_bound/edge_coordinates.json').read_text())
    table = json.loads((BASE / 'cover_table.json').read_text())
    assert table['format'] == 'T72_RESIDUAL_LOW_INPUT_CAPS_V1'
    for key, name in [('source_certificate', 'certificate.json'),
                      ('source_edge_coordinates', 'edge_coordinates.json')]:
        rel = 'proofs/T_7_2/rank_16_lower_bound/' + name
        assert table[key] == {'path': rel, 'sha256': PINS[rel]}
    assert table['formula_length'] == 17 and table['tail_positions'] == list(range(2, 17))
    prefixes = ([64, 1], [1, 64])
    assert table['prefix_first_masks'] == prefixes[0] and table['prefix_second_masks'] == prefixes[1]
    parent = source['nodes'][199]
    assert parent['index'] == 199 and parent['dimension'] == 7
    assert parent['basis'] == table['parent_basis'] == [1, 2, 4, 8, 16, 32, 64]
    assert [r['covector'] for r in table['rows']] == [1, 2, 3]
    tensor_vectors = coordinate_vectors = inverse_vectors = annihilator_cases = prefix_cases = 0
    cover_addresses = []
    for q, row in enumerate(table['rows'], 1):
        child_index, map_index, lower = (198, 0, 13) if q == 1 else (197, 3 if q == 3 else 0, 14)
        edge = parent['children'][q - 1]
        assert edge == {'covector': q, 'node': child_index, 'map': map_index}
        assert (row['parent'], row['position'], row['child'], row['map']) == (199, q - 1, child_index, map_index)
        child = source['nodes'][child_index]
        assert child['dimension'] == row['child_dimension'] == 6
        assert child['bound'] == row['support_lower'] == lower
        assert row['child_basis'] == child['basis']
        matrix = source['maps'][map_index]
        assert row['actual_map'] == matrix
        for key in ('P', 'Q', 'H', 'P_inverse', 'Q_inverse', 'H_inverse'):
            assert len(matrix[key]) == 7 and all(type(v) is int and 0 <= v < 128 for v in matrix[key])
        for i in range(7):
            for j in range(7):
                assert linear(matrix['H'], product(matrix['P'][i], matrix['Q'][j])) == product(1 << i, 1 << j)
                tensor_vectors += 1
        for key in ('P', 'Q', 'H'):
            for word in range(128):
                assert linear(matrix[key], linear(matrix[key + '_inverse'], word)) == word
                assert linear(matrix[key + '_inverse'], linear(matrix[key], word)) == word
                inverse_vectors += 2
        witness = coordinates['parents'][199]['edges'][q - 1]
        assert (witness['position'], witness['covector'], witness['child'], witness['map']) == (q - 1, q, child_index, map_index)
        assert row['kernel_coordinates'] == witness['coordinates'] and len(witness['coordinates']) == 6
        for word, z in zip(child['basis'], witness['coordinates']):
            assert type(z) is int and 0 <= z < 128 and (q & z).bit_count() % 2 == 0
            assert linear(matrix['P'], word) == linear(parent['basis'], z)
            coordinate_vectors += 1
        kernel = [word for word in range(128) if (q & word).bit_count() % 2 == 0]
        assert len(kernel) == 64
        for word in range(128):
            assert all((word & z).bit_count() % 2 == 0 for z in kernel) == (word == 0 or word == q)
            annihilator_cases += 1
        for family, prefix in zip(('first', 'second'), prefixes):
            equal = sum(word == q for word in prefix)
            active = sum(word != 0 and word != q for word in prefix)
            assert equal == row['prefix_equal_occurrences'][family] == (1 if q == 1 else 0)
            assert active == row['prefix_active_occurrences'][family] == (1 if q == 1 else 2)
            assert row['full_inactive_cap'] == 17 - lower
            assert row['full_inactive_cap'] - equal == row['tail_cap'] == 3
            assert lower - active == 12
            for matches in range(16):
                assert (equal + matches <= 17 - lower) == (matches <= 3)
                assert (active + 15 - matches >= lower) == (matches <= 3)
                prefix_cases += 1
        cover_addresses.append((str(199), f'{child_index:03}', f'{map_index:03}', str(q - 1),
                                str(199), f'{q - 1:03}', str(map_index), str(199), f'{q - 1:03}'))
    core = path(CORE).read_text()
    actual_covers = re.findall(r'coverOfEquations \(decodedNode node(\d+)\) \(decodedNode node(\d+)\) map(\d+)\s+⟨(\d+), by decide⟩ edgeCoordinates(\d+)_(\d+)\s+\(actual_maps_preserved ⟨(\d+), by decide⟩\) edge(\d+)_(\d+)_valid', core)
    assert actual_covers == cover_addresses
    assert 'def fullBound : Fin 3 → Nat := ![13,14,14]' in core
    assert 'def prefixCount : Fin 3 → Nat := ![1,2,2]' in core
    assert table['clause_scope'] == {
        'families': ['first', 'second'], 'queries': [1, 2, 3], 'tail_count': 15,
        'subset_size': 4, 'word_coordinates': list(range(6)),
        'negative_literal_condition': 'the corresponding covector bit equals one',
        'clauses': 8190, 'literals': 196560, 'literals_per_clause': 24, 'new_variables': 0}
    four = subsets()
    assert len(four) == 1365
    number = positive = negative = word_cases = bridge_cases = 0
    used = set()
    for family in range(2):
        for q in (1, 2, 3):
            for tail in range(15):
                ids = [119 * family + 15 + 7 * tail + bit for bit in range(6)]
                signed = [-var if q & (1 << bit) else var for bit, var in enumerate(ids)]
                for word in range(64):
                    values = {var: bool(word & (1 << bit)) for bit, var in enumerate(ids)}
                    different = any(values[abs(lit)] == (lit > 0) for lit in signed)
                    assert different == (word != q)
                    word_cases += 1
                    if word:
                        assert different == (word != 0 and word != q)
                        bridge_cases += 1
            for subset in four:
                expected = []
                for tail in subset:
                    for bit in range(6):
                        var = 119 * family + 15 + 7 * tail + bit
                        lit = -var if q & (1 << bit) else var
                        expected.append(lit)
                        used.add(var)
                        positive += lit > 0
                        negative += lit < 0
                assert len(set(map(abs, expected))) == 24
                assert packet['clauses'][number] == expected, number
                number += 1
    assert number == len(packet['clauses']) == 8190
    assert (positive, negative) == (152880, 43680)
    assert used == {119 * family + 15 + 7 * tail + bit
                    for family in range(2) for tail in range(15) for bit in range(6)}
    assert len(used) == 180 and min(used) == 15 and max(used) == 237
    masks = [sum(1 << tail for tail in subset) for subset in four]
    satisfying = 0
    for equal in range(1 << 15):
        holds = not any(equal & mask == mask for mask in masks)
        assert holds == (equal.bit_count() <= 3)
        satisfying += holds
    assert satisfying == 576
    return {
        'status': 'INDEPENDENT_T7_LOW_INPUT_CAP_NATIVE_AND_LITERAL_CHECKS_PASSED',
        'actual_root_covers': 3, 'actual_core_cover_addresses_checked': True,
        'actual_tensor_vector_equations': tensor_vectors, 'actual_tensor_scalar_equations': 7 * tensor_vectors,
        'two_order_actual_map_inverse_vectors': inverse_vectors,
        'actual_kernel_coordinate_vectors': coordinate_vectors, 'actual_kernel_coordinate_scalar_equations': 7 * coordinate_vectors,
        'actual_kernel_annihilator_words': annihilator_cases,
        'both_family_prefix_subtraction_cases': prefix_cases,
        'mask_one_full_cap_four_minus_one_actual_prefix_equals_tail_cap_three': True,
        'mask_two_three_full_cap_three_no_prefix_match': True,
        'actual_signed_word_truth_cases': word_cases,
        'normalized_nonzero_word_support_bridge_cases': bridge_cases,
        'all_15_tail_equality_patterns': 32768, 'cap_three_satisfying_patterns': satisfying,
        'all_four_tail_subsets_per_family_and_mask': 1365,
        'input_families': 2, 'production_masks': [1, 2, 3],
        'clauses': number, 'literals': positive + negative, 'positive_literals': positive,
        'negative_literals': negative, 'actual_primary_input_variables': 180,
        'new_variables': 0, 'input_variables': 12352, 'output_variables': 12352,
        'normalized_tail_nonzero_below64_premise_required_for_support_bridge': True,
        'public_certificate_sha256': CERTIFICATE_SHA, 'mathematical_nine_field_sha256': canonical,
        'original_candidate_bytes_physically_compared': bool(candidate),
        'original_candidate_sha256': CANDIDATE_SHA if candidate else None,
        'universal_child_support_or_joint_kernel_endpoint_authenticated_by_this_program': False,
        'new_lean_or_solver_execution': False,
        'artifact_sha256': PINS | {CERTIFICATE: CERTIFICATE_SHA,
            str(Path(__file__).resolve().relative_to(ROOT)): sha(Path(__file__).resolve())}}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--certificate', default=CERTIFICATE)
    parser.add_argument('--candidate', nargs='?', const=CANDIDATE)
    args = parser.parse_args()
    print(json.dumps(verify(args.certificate, args.candidate), indent=2))
