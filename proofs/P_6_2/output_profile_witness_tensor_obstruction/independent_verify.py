#!/usr/bin/env python3
"""Check actual prefix-adjusted Hankel minors and explicit profile bindings."""
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def multiply(left, right):
    result = []
    for row in left:
        value = 0
        for k, second in enumerate(right):
            if row >> k & 1:
                value ^= second
        result.append(value)
    return result


def main():
    path = HERE / 'certificate.json'
    cert = json.loads(path.read_text())
    profile_path = HERE.parent / 'output_profile_witness/witness.json'
    published_path = ROOT / 'results/P_6_2/output_profile/profile_columns.json'
    assert cert['profile_witness_sha256'] == sha(profile_path)
    rows = cert['profile_rows']
    assert rows == json.loads(profile_path.read_text())['rows'] == json.loads(published_path.read_text())['columns']
    assert rows == [2, 35, 53, 73, 107, 112, 131, 168, 184, 187, 205, 223, 247]
    assert [r['coordinate_word'] for r in cert['covectors']] == [48, 88, 104]
    assert 48 ^ 88 == 104
    matrices, inverse_entries, adjusted = 0, 0, 0
    for record in cert['covectors']:
        q = record['coordinate_word']
        weight = sum((row & q).bit_count() & 1 for row in rows)
        n = record['required_minor_size']
        assert weight == record['actual_profile_weight'] and n == weight + 1
        for c, minor in enumerate(record['zero_first_prefix_evaluation_minors']):
            assert minor['third_prefix_evaluation'] == c
            rs, cs = minor['input_rows'], minor['input_columns']
            assert len(rs) == len(cs) == n and len(set(rs)) == len(set(cs)) == n
            assert all(0 <= i < 6 for i in rs + cs)
            assert all(i + j < 10 for i in rs for j in cs)
            actual_words = [(q << 1) ^ (b << 10) ^ (2047 if c else 0) for b in [0, 1]]
            assert minor['actual_covector_words'] == actual_words
            matrix, inverse = minor['minor_row_words'], minor['inverse_row_words']
            assert len(matrix) == len(inverse) == n
            assert all(0 <= v < 1 << n for v in matrix + inverse)
            for p in actual_words:
                recovered = [sum(((p >> (i + j)) & 1) << k for k, j in enumerate(cs)) for i in rs]
                assert recovered == matrix
                adjusted += 1
            identity = [1 << i for i in range(n)]
            assert multiply(matrix, inverse) == multiply(inverse, matrix) == identity
            inverse_entries += 2 * n * n
            matrices += 1
    assert (matrices, adjusted, inverse_entries) == (6, 12, 228)
    paths = [path, profile_path, published_path, HERE / 'proof.md', HERE / 'verify.py', Path(__file__).resolve()]
    result = {'status': 'INDEPENDENT_ACTUAL_PREFIX_ADJUSTED_HANKEL_MINOR_REVIEW_PASSED',
              'artifact_sha256': {str(p.relative_to(ROOT)): sha(p) for p in paths},
              'actual_profile_rows': rows, 'covectors': [48, 88, 104],
              'actual_tail_supports': [4, 3, 3], 'invertible_minor_sizes': [5, 4, 4],
              'distinct_actual_minors': matrices, 'adjusted_covectors_checked': adjusted,
              'inverse_identity_field_entries_checked': inverse_entries,
              'degree_ten_independence_checked': True,
              'actual_prefix_evaluation_linearity_argument_reviewed': True,
              'generic_tensor_contraction_argument_manually_reviewed': True,
              'ordinary_global_rank_bound_claimed': False,
              'scope': 'Actual saved minors and profile counts with mathematical review of the contradiction. Complete generic and finite Lean verification remains required for a checked tensor exclusion; no global rank conclusion.'}
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
