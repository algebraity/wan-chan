#!/usr/bin/env python3
"""Reproduce one explicit invertible minor for each actual adjusted covector.

The verifier checks saved field identities independently of these discovery
computations. This script does not alter any earlier certificate.
"""
from itertools import combinations
from pathlib import Path
from collections import Counter
import hashlib
import json

DIRECTORY = Path(__file__).resolve().parent


def actual_matrix(word):
    return [sum(((word >> (i + j)) & 1) << j for j in range(6)) for i in range(6)]


def rank(rows):
    pivots = {}
    for row in rows:
        while row:
            column = row.bit_length() - 1
            if column in pivots:
                row ^= pivots[column]
            else:
                pivots[column] = row
                break
    return len(pivots)


def inverse(rows):
    size = len(rows)
    augmented = [row | (1 << (size + i)) for i, row in enumerate(rows)]
    for column in range(size):
        pivot = next((i for i in range(column, size)
                      if (augmented[i] >> column) & 1), None)
        if pivot is None:
            return None
        augmented[column], augmented[pivot] = augmented[pivot], augmented[column]
        for i in range(size):
            if i != column and (augmented[i] >> column) & 1:
                augmented[i] ^= augmented[column]
    assert [row & ((1 << size) - 1) for row in augmented] == [1 << i for i in range(size)]
    return [row >> size for row in augmented]


def first_minor(word, size):
    for input_rows in combinations(range(6), size):
        for input_columns in combinations(range(6), size):
            rows = [sum(((word >> (i + j)) & 1) << column
                        for column, j in enumerate(input_columns)) for i in input_rows]
            inverse_rows = inverse(rows)
            if inverse_rows is not None:
                return dict(input_rows=list(input_rows), input_columns=list(input_columns),
                            minor_row_words=rows, inverse_row_words=inverse_rows)
    raise AssertionError('No requested invertible minor found')


def main():
    records = []
    for q in range(1, 256):
        for t in range(8):
            actual_word = (q << 1) ^ (t & 1) ^ (((t >> 1) & 1) << 10) ^ (((t >> 2) & 1) * 2047)
            size = rank(actual_matrix(actual_word))
            assert 2 <= size <= 6
            records.append(dict(coordinate_word=q, prefix_evaluation_word=t,
                                actual_output_covector_word=actual_word, lower=size,
                                **first_minor(actual_word, size)))
    certificate = dict(field=2, input_dimension=6, output_dimension=11,
                       coordinate_dimension=8, tail_slots=13,
                       adjusted_covectors=records,
                       scope='Complete actual adjusted-covector domain with explicit lower-rank minors; no rank upper certificate or tensor-rank conclusion.')
    raw = (json.dumps(certificate, indent=2) + '\n').encode()
    (DIRECTORY / 'certificate.json').write_bytes(raw)
    print(json.dumps(dict(status='GENERATED_COMPLETE_ACTUAL_ADJUSTED_COVECTOR_MINORS',
                         certificate_sha256=hashlib.sha256(raw).hexdigest(),
                         cases=len(records),
                         lower_distribution=dict(sorted(Counter(r['lower'] for r in records).items()))), indent=2))


if __name__ == '__main__':
    main()
