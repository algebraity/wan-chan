#!/usr/bin/env python3
"""Independent signed literal and actual-unit binding of the T7 input caps."""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
FIELDS = ('name', 'tensor', 'dimension', 'output_dimension', 'field', 'rank',
          'input_variables', 'variables', 'clauses')


def digest(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def vector(text, name):
    return [int(x) for x in re.search(r'^def ' + name + r' : [^\n]+ := !\[([\d, ]+)\]$', text, re.M).group(1).split(',')]


def product(a, b):
    return sum((sum(((a >> i) & 1) * ((b >> (k-i)) & 1) for i in range(k+1)) % 2) << k for k in range(6))


def pullback(word, unit):
    return sum(((word & product(unit, 1 << i)).bit_count() % 2) << i for i in range(6))


def unit_review():
    core_path = ROOT / 'lean/T_7_2/residual_hyperplane_multiplicities/Core.lean'
    unit_path = ROOT / 'lean/T_6_2/unit_first_form_normalization/Unit.lean'
    core, units = core_path.read_text(), unit_path.read_text()
    forbidden, normalizers = vector(core, 'inputForbidden'), vector(core, 'inputNormalizer')
    assert forbidden == [4, 5, 6, 7] and normalizers == [0, 10, 22, 31]
    paired, inverse = vector(units, 'pairedMasks'), vector(units, 'inverseMasks')
    assert len(paired) == len(inverse) == 32
    records, active_cases, tensor_scalars = [], 0, 0
    for h, normalizer in zip(forbidden, normalizers):
        precompose, compensate = inverse[normalizer], paired[normalizer]
        assert product(precompose, compensate) == product(compensate, precompose) == 1
        images = [pullback(word, precompose) for word in range(64)]
        assert len(set(images)) == 64 and images[0] == 0 and images[h] == 4
        for word, transformed in enumerate(images):
            active = any(transformed & (1 << i) for i in [0, 1, 3, 4, 5])
            assert active == (word != 0 and word != h)
            active_cases += 1
        for i in range(6):
            for j in range(6):
                lhs = product(compensate, product(product(precompose, 1 << i), 1 << j))
                rhs = product(1 << i, 1 << j)
                for k in range(6):
                    assert ((lhs >> k) & 1) == ((rhs >> k) & 1)
                    tensor_scalars += 1
        records.append({'forbidden_actual_covector': h, 'accepted_normalizer_index': normalizer,
                        'actual_precomposition_unit': precompose,
                        'actual_output_compensation_inverse': compensate,
                        'inactive_original_covectors': [0, h]})
    assert records == [
        {'forbidden_actual_covector': h, 'accepted_normalizer_index': m,
         'actual_precomposition_unit': p, 'actual_output_compensation_inverse': q,
         'inactive_original_covectors': [0, h]}
        for h, m, p, q in [(4,0,1,1), (5,10,5,21), (6,22,7,27), (7,31,3,63)]]
    return {'status': 'INDEPENDENT_ACTUAL_T6_UNIT_AND_ACTIVITY_IDENTITIES_PASSED',
            'records': records, 'all_six_bit_covector_cases': active_cases,
            'actual_isotopy_tensor_scalar_entries': tensor_scalars,
            'both_actual_unit_inverse_orders_checked': True,
            'core_source_sha256': digest(core_path), 'unit_source_sha256': digest(unit_path),
            'closed_T6_support_lower_bound_is_a_separate_accepted_Lean_input': True}


def satisfied(row, values):
    return any(values[abs(literal)] == (literal > 0) for literal in row)


def verify(packet_path, exact_fields=True):
    packet = json.loads(Path(packet_path).read_text())
    if exact_fields:
        assert set(packet) == set(FIELDS)
    assert packet['name'] == 'residual_input_multiplicities' and packet['tensor'] == 'truncated'
    for key, value in [('dimension', 7), ('output_dimension', 7), ('field', 2),
                       ('rank', 17), ('input_variables', 12292), ('variables', 12292)]:
        assert type(packet[key]) is int and packet[key] == value
    triples = [(a,b,c) for a in range(13) for b in range(a+1,14) for c in range(b+1,15)]
    expected, groups = [], []
    for family in range(2):
        for h in range(4, 8):
            start = len(expected)
            for triple in triples:
                row = []
                for slot in triple:
                    for bit in range(6):
                        variable = 1 + 119*family + 7*(slot+2) + bit
                        row.append(-variable if h & (1 << bit) else variable)
                expected.append(row)
            groups.append({'family': family, 'forbidden_word': h,
                           'first_clause_offset_zero_based': start, 'clauses': 455})
    assert packet['clauses'] == expected
    assert len(expected) == 3640 and sum(map(len, expected)) == 65520
    assert all(type(lit) is int and 0 < abs(lit) <= 238 for row in packet['clauses'] for lit in row)
    assert all(len(row) == len({abs(lit) for lit in row}) == 18 for row in expected)
    used = {abs(lit) for row in expected for lit in row}
    assert used == {1+119*family+7*(slot+2)+bit for family in range(2) for slot in range(15) for bit in range(6)}
    negative = sum(literal < 0 for row in expected for literal in row)
    assert negative == 21840
    spec = importlib.util.spec_from_file_location('independent_input_cap_emitter', ROOT / 'code/T_7_2/encode.py')
    emitter = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(emitter)
    cnf, factors = emitter.encode(7,17)
    assert (cnf.variables, len(cnf.clauses), cnf.primary_variables) == (12166,41258,357)
    assert factors == [[[1+119*family+7*slot+bit for bit in range(7)] for slot in range(17)] for family in range(3)]

    word_cases = normalized_cases = row_cases = 0
    for group in groups:
        family, h = group['family'], group['forbidden_word']
        for slot in range(2,17):
            block = [(-var if h & (1 << bit) else var) for bit, var in enumerate(factors[family][slot][:6])]
            for word in range(128):
                values = {var: bool(word & (1 << bit)) for bit, var in enumerate(factors[family][slot])}
                difference = satisfied(block,values)
                assert difference == ((word & 63) != h)
                word_cases += 1
                if 1 <= word < 64:
                    assert difference == (word != 0 and word != h)
                    normalized_cases += 1
                if word == 0:
                    assert difference  # Zero is excluded by shape, not by this signed clause.
        rows = expected[group['first_clause_offset_zero_based']:group['first_clause_offset_zero_based']+455]
        for triple, row in zip(triples, rows):
            assert [abs(lit) for lit in row] == [factors[family][slot+2][bit] for slot in triple for bit in range(6)]
            for pattern in range(8):
                values = {}
                for j, slot in enumerate(triple):
                    word = (h ^ 1) if pattern & (1 << j) else h
                    for bit, variable in enumerate(factors[family][slot+2]):
                        values[variable] = bool(word & (1 << bit))
                assert satisfied(row,values) == bool(pattern)
                row_cases += 1
    assert (word_cases, normalized_cases, row_cases) == (15360,7560,29120)
    masks = [sum(1 << slot for slot in triple) for triple in triples]
    valid = 0
    for difference_flags in range(1 << 15):
        clauses_hold = all(difference_flags & subset for subset in masks)
        assert clauses_hold == (difference_flags.bit_count() >= 13)
        valid += clauses_hold
    assert valid == 121
    return {'status': 'INDEPENDENT_ALL_RESIDUAL_INPUT_CAP_LITERALS_PASSED',
            'packet_file_sha256': digest(packet_path),
            'mathematical_packet_sha256': hashlib.sha256(json.dumps({k:packet[k] for k in FIELDS},sort_keys=True,separators=(',',':')).encode()).hexdigest(),
            'input_variables':12292,'maximum_variable':12292,'fresh_variables':0,
            'ordered_clauses':3640,'literal_count':65520,
            'negative_literals':negative,'positive_literals':65520-negative,
            'distinct_actual_tail_input_variables':len(used),'exact_family_groups':groups,
            'all_actual_signed_block_word_cases':word_cases,
            'actual_normalized_nonzero_word_bridge_cases':normalized_cases,
            'actual_signed_three_block_clause_cases':row_cases,
            'complete_fifteen_difference_flag_patterns':32768,
            'satisfying_difference_flag_patterns':valid,
            'nonzero_input_normalization_required_for_outside_zero_and_h_bridge':True,
            'input_coordinate_six_or_outputs_or_auxiliary_variables_used':False,
            'production_generator_imported':False,'actual_unit_transform_review':unit_review(),
            'scope':'Exact signed integer clauses, actual unit isotopies, normalized difference predicates and complete cardinality correspondence. The joint ordinary Lean endpoint supplies completeness with all preceding packets.'}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('packet',type=Path)
    parser.add_argument('--candidate',action='store_true')
    args = parser.parse_args()
    print(json.dumps(verify(args.packet,not args.candidate),indent=2))
