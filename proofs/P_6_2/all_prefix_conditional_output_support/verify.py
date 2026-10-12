#!/usr/bin/env python3
"""Verify only saved actual minors; import no generator or rank routine."""
from pathlib import Path
from collections import Counter
import hashlib
import json
import math

directory = Path(__file__).resolve().parent
raw = (directory / 'certificate.json').read_bytes()
certificate = json.loads(raw)
source_raw = (directory.parent / 'output_quotient_tail_support/certificate.json').read_bytes()
assert certificate['source_certificate_sha256'] == hashlib.sha256(source_raw).hexdigest()
assert certificate['field'] == 2 and certificate['input_dimension'] == 6
assert certificate['output_dimension'] == 11 and certificate['coordinate_dimension'] == 8
assert certificate['tail_slots'] == 13
lower = {r['coordinate_word']: r['lower']
         for r in json.loads(source_raw)['all_nonzero_quotient_words']}
assert sorted(lower) == list(range(1, 256))
records = certificate['conditional_bounds']
assert len(records) == 342
keys = [(r['prefix_slot'], r['prefix_evaluation'], r['coordinate_word']) for r in records]
assert keys == sorted(set(keys))
inverse_entries = 0
actual_coordinate_entries = 0
members_count = 0
clause_counts = Counter()
literal_counts = Counter()
distribution = Counter()
for record in records:
    prefix = record['prefix_slot']
    value = record['prefix_evaluation']
    q = record['coordinate_word']
    size = record['conditional_lower']
    assert prefix in range(3) and value in range(2) and q in range(1, 256)
    assert record['source_lower'] == lower[q]
    assert size == lower[q] + 1 and 3 <= size <= 6
    members = record['members']
    required_words = [t for t in range(8) if ((t >> prefix) & 1) == value]
    assert [m['prefix_evaluation_word'] for m in members] == required_words
    for member in members:
        t = member['prefix_evaluation_word']
        word = (q << 1) ^ (t & 1) ^ (((t >> 1) & 1) << 10) ^ (((t >> 2) & 1) * 2047)
        assert member['actual_output_covector_word'] == word
        input_rows = member['input_rows']
        input_columns = member['input_columns']
        assert len(input_rows) == len(input_columns) == size
        assert input_rows == sorted(set(input_rows)) and input_columns == sorted(set(input_columns))
        assert all(0 <= i < 6 for i in input_rows + input_columns)
        matrix = member['minor_row_words']
        inverse = member['inverse_row_words']
        assert len(matrix) == len(inverse) == size
        assert all(0 <= row < (1 << size) for row in matrix + inverse)
        reconstructed = [sum(((word >> (i + j)) & 1) << column
                             for column, j in enumerate(input_columns))
                         for i in input_rows]
        assert reconstructed == matrix
        actual_coordinate_entries += size * size
        for left, right in [(matrix, inverse), (inverse, matrix)]:
            for i in range(size):
                for j in range(size):
                    entry = sum(((left[i] >> k) & 1) * ((right[k] >> j) & 1)
                                for k in range(size)) % 2
                    assert entry == int(i == j)
                    inverse_entries += 1
        members_count += 1
    clauses = math.comb(13, 14 - size)
    clause_counts[prefix] += clauses
    literal_counts[prefix] += clauses * (15 - size)
    distribution[(prefix, size)] += 1
assert members_count == 1368
assert dict(clause_counts) == {0: 81471, 1: 81471, 2: 81471}
assert dict(literal_counts) == {0: 796185, 1: 796185, 2: 796185}
assert all(distribution[(prefix, size)] == count
           for prefix in range(3) for size, count in [(3, 5), (4, 18), (5, 72), (6, 19)])
assert inverse_entries == 2 * actual_coordinate_entries
print(json.dumps(dict(
    status='PASSED_NATIVE_SAVED_ACTUAL_PREFIX_CONDITIONAL_MINORS',
    certificate_sha256=hashlib.sha256(raw).hexdigest(),
    source_certificate_sha256=hashlib.sha256(source_raw).hexdigest(),
    conditional_bounds=342, actual_minors=members_count,
    actual_coordinate_minor_entries=actual_coordinate_entries,
    two_order_inverse_field_entries=inverse_entries,
    guarded_cardinality_clauses=sum(clause_counts.values()),
    guarded_cardinality_literals=sum(literal_counts.values()),
    fresh_prefix_DAG_variables=741, total_new_clauses=247377,
    total_new_literals=2397447,
    scope='Listed finite actual lower-minor certificates and scopes; generic exact-formula implication is separate.'
), indent=2))
