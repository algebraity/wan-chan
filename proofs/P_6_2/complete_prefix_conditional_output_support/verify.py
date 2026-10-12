#!/usr/bin/env python3
"""Check every saved actual minor and complete (q,t) scope; no rank routine."""
from pathlib import Path
from collections import Counter
import hashlib
import json
import math

directory = Path(__file__).resolve().parent
raw = (directory / 'certificate.json').read_bytes()
certificate = json.loads(raw)
assert certificate['field'] == 2 and certificate['input_dimension'] == 6
assert certificate['output_dimension'] == 11 and certificate['coordinate_dimension'] == 8
assert certificate['tail_slots'] == 13
records = certificate['adjusted_covectors']
assert [(r['coordinate_word'], r['prefix_evaluation_word']) for r in records] == [
    (q, t) for q in range(1, 256) for t in range(8)]
coordinate_entries = 0
inverse_entries = 0
cardinality_clauses = 0
cardinality_literals = 0
actual_words = []
distribution = Counter()
for record in records:
    q = record['coordinate_word']
    t = record['prefix_evaluation_word']
    word = (q << 1) ^ (t & 1) ^ (((t >> 1) & 1) << 10) ^ (((t >> 2) & 1) * 2047)
    assert record['actual_output_covector_word'] == word
    actual_words.append(word)
    assert 0 < word < 2048
    assert (((word >> 1) & 255) ^ (((word >> 9) & 1) * 255)) == q
    size = record['lower']
    assert 2 <= size <= 6
    input_rows = record['input_rows']
    input_columns = record['input_columns']
    matrix = record['minor_row_words']
    inverse = record['inverse_row_words']
    assert len(input_rows) == len(input_columns) == len(matrix) == len(inverse) == size
    assert input_rows == sorted(set(input_rows)) and input_columns == sorted(set(input_columns))
    assert all(0 <= i < 6 for i in input_rows + input_columns)
    assert all(0 <= row < (1 << size) for row in matrix + inverse)
    reconstructed = [sum(((word >> (i + j)) & 1) << column
                         for column, j in enumerate(input_columns)) for i in input_rows]
    assert reconstructed == matrix
    coordinate_entries += size * size
    for left, right in [(matrix, inverse), (inverse, matrix)]:
        for i in range(size):
            for j in range(size):
                entry = sum(((left[i] >> k) & 1) * ((right[k] >> j) & 1)
                            for k in range(size)) % 2
                assert entry == int(i == j)
                inverse_entries += 1
    distribution[size] += 1
    clauses = math.comb(13, 14 - size)
    cardinality_clauses += clauses
    cardinality_literals += clauses * (17 - size)
assert len(set(actual_words)) == 2040
evaluation_space = {(a ^ (b << 10) ^ (c * 2047))
                    for a in range(2) for b in range(2) for c in range(2)}
assert set(actual_words) == set(range(2048)) - evaluation_space
assert dict(distribution) == {2: 9, 3: 47, 4: 192, 5: 768, 6: 1024}
assert coordinate_entries == 59595 and inverse_entries == 119190
assert cardinality_clauses == 1925703
print(json.dumps(dict(
    status='PASSED_NATIVE_COMPLETE_ACTUAL_ADJUSTED_COVECTOR_MINORS',
    certificate_sha256=hashlib.sha256(raw).hexdigest(),
    actual_covectors=2040, actual_coordinate_minor_entries=coordinate_entries,
    two_order_inverse_field_entries=inverse_entries,
    lower_distribution=dict(sorted(distribution.items())),
    guarded_cardinality_clauses=cardinality_clauses,
    guarded_cardinality_literals=cardinality_literals,
    prefix_DAG_variables=741, total_new_clauses=cardinality_clauses + 2964,
    total_new_literals=cardinality_literals + 8892,
    scope='Complete saved lower-minor scopes, with no native rank or tensor-rank premise.'
), indent=2))
