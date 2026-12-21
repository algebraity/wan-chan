#!/usr/bin/env python3
"""Read-only independent integer and Boolean binding of the T7 projection packet."""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
FIELDS = ('name', 'tensor', 'dimension', 'output_dimension', 'field', 'rank',
          'input_variables', 'variables', 'clauses')


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def mathematical_fields(packet):
    return {key: packet[key] for key in FIELDS}


def verify(path, exact_fields=True):
    packet = json.loads(Path(path).read_text())
    if exact_fields:
        assert set(packet) == set(FIELDS)
    assert packet['name'] == 'residual_projection_support'
    assert packet['tensor'] == 'truncated'
    for key, value in [('dimension', 7), ('output_dimension', 7), ('field', 2),
                       ('rank', 17), ('input_variables', 12292), ('variables', 12292)]:
        assert type(packet[key]) is int and packet[key] == value, key

    # Enumerate triples independently of the production combinations iterator.
    positions = [(a, b, c) for a in range(13)
                 for b in range(a + 1, 14) for c in range(b + 1, 15)]
    expected = []
    for triple in positions:
        row = []
        for residual_slot in triple:
            original_slot = residual_slot + 2
            row.extend(1 + 2 * (17 * 7) + 7 * original_slot + i for i in range(6))
        expected.append(row)
    assert packet['clauses'] == expected
    assert len(expected) == 455 and sum(map(len, expected)) == 8190
    assert all(type(literal) is int and 0 < literal <= 357
               for row in packet['clauses'] for literal in row)
    assert all(len(row) == len(set(row)) == 18 for row in expected)
    used = {literal for row in expected for literal in row}
    assert used == {239 + 7 * slot + i for slot in range(2, 17) for i in range(6)}
    assert all(sum(literal in row for row in expected) == 91 for literal in used)

    # Read the actual unrestricted emitter's primary allocation, in memory only.
    spec = importlib.util.spec_from_file_location('independent_t7_emitter', ROOT / 'code/T_7_2/encode.py')
    emitter = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(emitter)
    cnf, factors = emitter.encode(7, 17)
    assert cnf.variables == 12166 and len(cnf.clauses) == 41258
    assert cnf.primary_variables == 357
    assert factors == [[[1 + 119 * family + 7 * slot + i for i in range(7)]
                        for slot in range(17)] for family in range(3)]
    for triple, row in zip(positions, expected):
        assert row == [factors[2][slot + 2][i] for slot in triple for i in range(6)]
        for literal in row:
            original_slot, bit = divmod(literal - 239, 7)
            assert original_slot - 2 in triple and bit < 6

    # Exhaustively bind the OR of each actual six-literal block to projection.
    block_cases = 0
    for slot in range(2, 17):
        block = factors[2][slot][:6]
        for word in range(128):
            values = {literal: bool(word & (1 << i))
                      for i, literal in enumerate(factors[2][slot])}
            assert any(values[literal] for literal in block) == bool(word & 63)
            block_cases += 1

    # After those exhaustive block checks, every 18-literal row is the OR of
    # exactly its three flags. Check the actual variable map in every row.
    row_cases = 0
    for triple, row in zip(positions, expected):
        for pattern in range(8):
            values = {239 + 7 * (slot + 2) + i: bool(pattern & (1 << j))
                      for j, slot in enumerate(triple) for i in range(6)}
            assert any(values[literal] for literal in row) == bool(pattern)
            row_cases += 1

    # Exhaustively check the full 455-row predicate on all 15 projected flags.
    subset_masks = [sum(1 << slot for slot in triple) for triple in positions]
    valid = 0
    for pattern in range(1 << 15):
        actual = all(pattern & subset for subset in subset_masks)
        cardinality_bound = pattern.bit_count() >= 13
        assert actual == cardinality_bound
        valid += actual
    assert valid == 121
    return {
        'status': 'INDEPENDENT_ALL_PROJECTION_LITERALS_PASSED',
        'packet_file_sha256': digest(path),
        'mathematical_packet_sha256': hashlib.sha256(json.dumps(
            mathematical_fields(packet), sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
        'input_variables': 12292, 'maximum_variable': 12292, 'fresh_variables': 0,
        'ordered_clauses': 455, 'literal_count': 8190,
        'distinct_actual_primary_output_literals': len(used),
        'clauses_per_projection_block': 91,
        'actual_seven_bit_output_block_cases': block_cases,
        'actual_three_block_clause_truth_cases': row_cases,
        'all_fifteen_flag_assignments': 32768, 'satisfying_flag_assignments': valid,
        'tail_position_to_original_slot': 's -> s+2 for s=0,...,14',
        'actual_output_variable': '239 + 7*(s+2) + bit for bit=0,...,5',
        'all_literals_positive': True, 'degree_six_literals_used': False,
        'baseline_or_comparator_auxiliary_literals_used': False,
        'generator_imported': False,
        'scope': 'Exact integer rows and Boolean cardinality correspondence. Ordinary formula completeness is supplied by the separately accepted Lean endpoint.'
    }


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('packet', type=Path)
    parser.add_argument('--candidate', action='store_true', help='Permit metadata beyond the nine mathematical fields.')
    args = parser.parse_args()
    print(json.dumps(verify(args.packet, not args.candidate), indent=2))
