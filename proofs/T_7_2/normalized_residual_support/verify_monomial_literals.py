#!/usr/bin/env python3
"""Independent read-only binding of residual monomial clauses and actual minors."""
import argparse
import hashlib
import importlib.util
import json
from math import comb
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
FIELDS = ('name', 'tensor', 'dimension', 'output_dimension', 'field', 'rank',
          'input_variables', 'variables', 'clauses')


def digest(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def matrix(kind, mask):
    if kind == 'input':
        return [sum(((mask >> (k-j)) & 1) << j for j in range(6) if 0 <= k-j < 6)
                for k in range(7)]
    return [sum(((mask >> (i+j)) & 1) << j for j in range(6) if i+j < 7)
            for i in range(6)]


def rank(rows):
    pivots = {}
    for original in rows:
        row = original
        while row:
            pivot = row.bit_length() - 1
            if pivot not in pivots:
                pivots[pivot] = row
                break
            row ^= pivots[pivot]
    return len(pivots)


def multiply(left, right):
    result = []
    for row in left:
        product = 0
        for index, other in enumerate(right):
            if row & (1 << index):
                product ^= other
        result.append(product)
    return result


def parse_getter(body):
    tokens = re.findall(r'if|then|else|default|input\d+|output\d+|m|<|=|\d+', body)
    assert ''.join(tokens) == re.sub(r'\s+', '', body)
    cursor = 0
    def expression():
        nonlocal cursor
        token = tokens[cursor]
        cursor += 1
        if token != 'if':
            assert token == 'default' or re.fullmatch(r'(input|output)\d+', token)
            return token
        assert tokens[cursor] == 'm'
        operation, value = tokens[cursor+1], int(tokens[cursor+2])
        assert operation in ['<', '='] and tokens[cursor+3] == 'then'
        cursor += 4
        yes = expression()
        assert tokens[cursor] == 'else'
        cursor += 1
        return operation, value, yes, expression()
    tree = expression()
    assert cursor == len(tokens)
    def evaluate(m, node=tree):
        if isinstance(node, str):
            return node
        operation, value, yes, no = node
        return evaluate(m, yes if (m < value if operation == '<' else m == value) else no)
    return evaluate


def minor_data():
    base = ROOT / 'proofs/T_7_2/normalized_residual_support'
    certificate = json.loads((base / 'certificate.json').read_text())
    assert certificate['schema'] == 'T72_actual_contraction_minors_v1'
    assert certificate['tensor_dimensions'] == [6, 6, 7]
    data_source = ROOT / 'lean/T_7_2/normalized_residual_support/Data.lean'
    text = data_source.read_text()
    definitions = re.findall(r'^def ((?:input|output)\d+) : RawMinorWitness := ⟨(\d+),(\d+),#\[([\d,]*)\],#\[([\d,]*)\],#\[([\d,]*)\]⟩$', text, re.M)
    actual = {name: (int(mask), int(bound), *([int(x) for x in values.split(',') if x]
              for values in [rows, columns, inverse]))
              for name, mask, bound, rows, columns, inverse in definitions}
    assert len(actual) == len(definitions) == 190
    scalar_checks = getter_checks = 0
    for plural, kind, total in [('inputs', 'input', 63), ('outputs', 'output', 127)]:
        records = certificate[plural]
        assert [row['mask'] for row in records] == list(range(1, total+1))
        body = re.search(r'def get' + kind.capitalize() + r' \(m : Nat\) : RawMinorWitness :=\n(.*?)(?=\ndef |\nend)', text, re.S).group(1)
        getter = parse_getter(body)
        for m in range(total+2):
            assert getter(m) == (f'{kind}{m:03d}' if 1 <= m <= total else 'default')
            getter_checks += 1
        for record in records:
            m, n = record['mask'], record['bound']
            rows, columns, packed_columns = record['rows'], record['columns'], record['inverse_columns']
            assert len(rows) == len(columns) == len(packed_columns) == n
            assert len(set(rows)) == len(set(columns)) == n
            assert all(0 <= x < (7 if kind == 'input' else 6) for x in rows)
            assert all(0 <= x < 6 for x in columns)
            assert all(0 <= x < 1 << n for x in packed_columns)
            inverse_rows = [sum(((packed_columns[j] >> i) & 1) << j for j in range(n)) for i in range(n)]
            assert actual[f'{kind}{m:03d}'] == (m, n, rows, columns, inverse_rows)
            full = matrix(kind, m)
            minor = [sum(((full[i] >> j) & 1) << position for position, j in enumerate(columns)) for i in rows]
            identity = [1 << i for i in range(n)]
            assert multiply(minor, inverse_rows) == identity
            assert multiply(inverse_rows, minor) == identity
            assert rank(full) == n
            scalar_checks += 2*n*n
    assert scalar_checks == 11382 and getter_checks == 194
    return {'status': 'INDEPENDENT_ACTUAL_RESIDUAL_MINORS_AND_TYPED_DATA_PASSED',
            'certificate_sha256': digest(base / 'certificate.json'),
            'typed_lean_data_sha256': digest(data_source),
            'actual_matrix_dimensions': {'input': [7, 6], 'output': [6, 6]},
            'actual_input_masks': 63, 'actual_output_masks': 127,
            'literal_inverse_records': 190, 'both_inverse_orders_scalar_entries': scalar_checks,
            'actual_full_matrix_rank_checks': 190, 'balanced_getter_cases': getter_checks,
            'packed_inverse_columns_transposed_to_exact_lean_rows': True}


def subsets(size):
    def extend(prefix, start, remaining):
        if remaining == 0:
            yield prefix
        else:
            for value in range(start, 16-remaining):
                yield from extend(prefix+(value,), value+1, remaining-1)
    return list(extend((), 0, size))


def lean_vector(text, name):
    return [int(x) for x in re.search(r'^def ' + name + r' : [^\n]+ := !\[([\d, ]+)\]$', text, re.M).group(1).split(',')]


def verify(packet_path, exact_fields=True):
    packet = json.loads(Path(packet_path).read_text())
    if exact_fields:
        assert set(packet) == set(FIELDS)
    assert packet['name'] == 'residual_monomial_support' and packet['tensor'] == 'truncated'
    for key, value in [('dimension', 7), ('output_dimension', 7), ('field', 2),
                       ('rank', 17), ('input_variables', 12292), ('variables', 12292)]:
        assert type(packet[key]) is int and packet[key] == value
    input_bounds = [rank(matrix('input', 1 << i)) for i in range(6)]
    output_bounds = [rank(matrix('output', 1 << i)) for i in range(7)]
    assert input_bounds == [6, 6, 5, 4, 3, 2]
    assert output_bounds == [1, 2, 3, 4, 5, 6, 5]
    selections = (ROOT / 'lean/T_7_2/normalized_residual_support/Selections.lean').read_text()
    assert lean_vector(selections, 'inputMonomialLower') == input_bounds
    assert lean_vector(selections, 'outputMonomialLower') == output_bounds
    assert lean_vector(selections, 'inputMonomial') == [(1 << i)-1 for i in range(6)]
    assert lean_vector(selections, 'outputMonomial') == [(1 << i)-1 for i in range(7)]
    groups, expected = [], []
    tables = {size: subsets(size) for size in range(10, 16)}
    for family, bounds in enumerate([input_bounds, input_bounds, output_bounds]):
        for bit, lower in enumerate(bounds):
            positions = tables[16-lower]
            assert len(positions) == comb(15, 16-lower)
            start = len(expected)
            for chosen in positions:
                expected.append([1 + 119*family + 7*(slot+2) + bit for slot in chosen])
            groups.append({'family': family, 'bit': bit, 'actual_mask': 1 << bit,
                           'support_lower_bound': lower, 'subset_size': 16-lower,
                           'first_clause_offset_zero_based': start, 'clauses': len(positions)})
    assert packet['clauses'] == expected
    assert len(groups) == 19 and len(expected) == 22201
    assert sum(map(len, expected)) == 231330
    assert all(type(lit) is int and 0 < lit <= 357 for row in packet['clauses'] for lit in row)
    assert all(len(row) == len(set(row)) for row in expected)
    assert len({lit for row in expected for lit in row}) == 285

    spec = importlib.util.spec_from_file_location('independent_monomial_emitter', ROOT / 'code/T_7_2/encode.py')
    emitter = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(emitter)
    cnf, factors = emitter.encode(7, 17)
    assert (cnf.variables, len(cnf.clauses), cnf.primary_variables) == (12166, 41258, 357)
    assert factors == [[[1 + 119*family + 7*slot + i for i in range(7)] for slot in range(17)] for family in range(3)]
    word_cases = 0
    for group in groups:
        family, bit = group['family'], group['bit']
        for chosen, row in zip(tables[group['subset_size']], expected[group['first_clause_offset_zero_based']:]):
            assert row == [factors[family][slot+2][bit] for slot in chosen]
        for slot in range(2, 17):
            literal = factors[family][slot][bit]
            for word in range(128):
                values = {variable: bool(word & (1 << i)) for i, variable in enumerate(factors[family][slot])}
                assert values[literal] == bool((word & group['actual_mask']).bit_count() % 2)
                word_cases += 1
    assert word_cases == 36480

    # Boolean upward closure of actual clause-subset masks checks all 2^15
    # patterns without repeatedly testing thousands of rows per pattern.
    # A false clause is exactly a subset contained in the zero positions.
    cardinality_cases = 0
    valid_counts = {}
    for lower in range(1, 7):
        failure = bytearray(1 << 15)
        for chosen in tables[16-lower]:
            failure[sum(1 << slot for slot in chosen)] = 1
        for bit in range(15):
            step = 1 << bit
            for zero_positions in range(1 << 15):
                if zero_positions & step:
                    failure[zero_positions] |= failure[zero_positions ^ step]
        valid = 0
        for flags in range(1 << 15):
            actual = not failure[((1 << 15)-1) ^ flags]
            assert actual == (flags.bit_count() >= lower)
            cardinality_cases += 1
            valid += actual
        assert valid == sum(comb(15, weight) for weight in range(lower, 16))
        valid_counts[str(lower)] = valid
    return {'status': 'INDEPENDENT_ALL_RESIDUAL_MONOMIAL_LITERALS_PASSED',
            'packet_file_sha256': digest(packet_path),
            'mathematical_packet_sha256': hashlib.sha256(json.dumps({k: packet[k] for k in FIELDS}, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
            'input_variables': 12292, 'maximum_variable': 12292, 'fresh_variables': 0,
            'ordered_clauses': 22201, 'literal_count': 231330,
            'distinct_actual_tail_primary_literals': 285, 'exact_family_groups': groups,
            'actual_singleton_mask_word_cases': word_cases,
            'complete_boolean_cardinality_cases': cardinality_cases,
            'satisfying_flag_patterns_by_threshold': valid_counts,
            'actual_output_coordinate_six_included': True, 'input_coordinate_six_used': False,
            'prefix_or_baseline_or_comparator_auxiliary_literals_used': False,
            'all_literals_positive': True, 'production_generator_imported': False,
            'actual_residual_minor_and_lean_data_review': minor_data(),
            'scope': 'Exact primary-bit rows, actual residual matrices, typed inverse-minor data and exhaustive cardinality correspondence. Ordinary completeness requires the separately accepted joint Lean endpoint.'}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('packet', type=Path)
    parser.add_argument('--candidate', action='store_true')
    args = parser.parse_args()
    print(json.dumps(verify(args.packet, not args.candidate), indent=2))
