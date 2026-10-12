#!/usr/bin/env python3
"""Deterministically construct explicit lower-rank certificates.

The mathematical verification uses saved two-order inverse identities rather
than this program's rank-selection routine. Existing artifacts are untouched.
"""
from itertools import combinations
from pathlib import Path
import hashlib
import json

DIRECTORY = Path(__file__).resolve().parent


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


def matrix_rows(word, input_rows, input_columns):
    return [sum(((word >> (i + j)) & 1) << column
                for column, j in enumerate(input_columns))
            for i in input_rows]


def first_minor(word, size):
    for input_rows in combinations(range(6), size):
        for input_columns in combinations(range(6), size):
            rows = matrix_rows(word, input_rows, input_columns)
            inverse_rows = inverse(rows)
            if inverse_rows is not None:
                return dict(input_rows=list(input_rows), input_columns=list(input_columns),
                            minor_row_words=rows, inverse_row_words=inverse_rows)
    return None


def adjusted_word(q, t):
    return (q << 1) ^ (t & 1) ^ (((t >> 1) & 1) << 10) ^ (((t >> 2) & 1) * 2047)


def main():
    source_raw = (DIRECTORY.parent / 'output_quotient_tail_support/certificate.json').read_bytes()
    source = json.loads(source_raw)
    lower = {record['coordinate_word']: record['lower']
             for record in source['all_nonzero_quotient_words']}
    assert sorted(lower) == list(range(1, 256))
    records = []
    for prefix in range(3):
        for value in range(2):
            for q in range(1, 256):
                size = lower[q] + 1
                if size > 6:
                    continue
                members = []
                for t in range(8):
                    if ((t >> prefix) & 1) != value:
                        continue
                    word = adjusted_word(q, t)
                    minor = first_minor(word, size)
                    if minor is None:
                        break
                    members.append(dict(prefix_evaluation_word=t,
                                        actual_output_covector_word=word, **minor))
                if len(members) == 4:
                    records.append(dict(prefix_slot=prefix, prefix_evaluation=value,
                                        coordinate_word=q, source_lower=lower[q],
                                        conditional_lower=size, members=members))
    assert len(records) == 342
    result = dict(field=2, input_dimension=6, output_dimension=11,
                  coordinate_dimension=8, tail_slots=13,
                  source_certificate_sha256=hashlib.sha256(source_raw).hexdigest(),
                  conditional_bounds=records,
                  scope='Listed one-prefix-bit conditional support bounds from actual inverse minors; no tensor-rank conclusion.')
    raw = (json.dumps(result, indent=2) + '\n').encode()
    (DIRECTORY / 'certificate.json').write_bytes(raw)
    print(json.dumps(dict(status='GENERATED_EXPLICIT_ACTUAL_MINOR_CERTIFICATE',
                         records=len(records), actual_minors=sum(len(r['members']) for r in records),
                         certificate_sha256=hashlib.sha256(raw).hexdigest()), indent=2))


if __name__ == '__main__':
    main()
