#!/usr/bin/env python3
"""Verify saved actual contraction minors and the three-mask obstruction."""
from pathlib import Path
import hashlib
import json

directory = Path(__file__).resolve().parent
raw = (directory / 'certificate.json').read_bytes()
certificate = json.loads(raw)
witness_raw = (directory.parent / 'output_profile_witness/witness.json').read_bytes()
assert certificate['profile_witness_sha256'] == hashlib.sha256(witness_raw).hexdigest()
assert certificate['field'] == 2 and certificate['input_dimension'] == 6
assert certificate['output_dimension'] == 11 and certificate['profile_dimension'] == 8
rows = certificate['profile_rows']
assert rows == json.loads(witness_raw)['rows'] and len(rows) == 13
assert all(0 < row < 256 for row in rows)
covectors = certificate['covectors']
assert [record['coordinate_word'] for record in covectors] == [48, 88, 104]
assert 48 ^ 88 == 104
inverse_entries = 0
adjusted_cases = 0
for record in covectors:
    q = record['coordinate_word']
    weight = sum((q & row).bit_count() % 2 for row in rows)
    assert record['actual_profile_weight'] == weight
    assert record['required_minor_size'] == weight + 1
    assert record['forced_first_prefix_evaluation'] == 1
    assert len(record['zero_first_prefix_evaluation_minors']) == 2
    for c, minor in enumerate(record['zero_first_prefix_evaluation_minors']):
        assert minor['third_prefix_evaluation'] == c
        input_rows = minor['input_rows']
        input_columns = minor['input_columns']
        size = record['required_minor_size']
        assert len(input_rows) == len(input_columns) == size
        assert input_rows == sorted(set(input_rows))
        assert input_columns == sorted(set(input_columns))
        assert all(0 <= i < 6 for i in input_rows + input_columns)
        assert all(i + j < 10 for i in input_rows for j in input_columns)
        assert minor['actual_covector_words'] == [(q << 1) ^ (b << 10) ^ (c * 2047) for b in range(2)]
        actual_minor = minor['minor_row_words']
        inverse = minor['inverse_row_words']
        assert len(actual_minor) == len(inverse) == size
        assert all(0 <= row < (1 << size) for row in actual_minor + inverse)
        for actual_word in minor['actual_covector_words']:
            reconstructed = [sum(((actual_word >> (i + j)) & 1) << column
                                 for column, j in enumerate(input_columns))
                             for i in input_rows]
            assert reconstructed == actual_minor
            adjusted_cases += 1
        for left, right in [(actual_minor, inverse), (inverse, actual_minor)]:
            for i in range(size):
                for j in range(size):
                    product = sum(((left[i] >> k) & 1) * ((right[k] >> j) & 1)
                                  for k in range(size)) % 2
                    assert product == int(i == j)
                    inverse_entries += 1
assert adjusted_cases == 12 and inverse_entries == 228
print(json.dumps({
    'status': 'PASSED_NATIVE_ACTUAL_THREE_COVECTOR_TENSOR_OBSTRUCTION_DATA',
    'certificate_sha256': hashlib.sha256(raw).hexdigest(),
    'profile_witness_sha256': hashlib.sha256(witness_raw).hexdigest(),
    'actual_covector_support_counts': {str(r['coordinate_word']): r['actual_profile_weight'] for r in covectors},
    'adjusted_covector_cases': adjusted_cases,
    'distinct_actual_minors': 6,
    'two_order_inverse_field_entries': inverse_entries,
    'scope': 'Finite actual minors and support counts; generic tensor implication is separately proved/formalized.'
}, indent=2))
