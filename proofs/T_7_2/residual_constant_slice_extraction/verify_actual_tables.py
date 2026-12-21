#!/usr/bin/env python3
"""Independent read-only actual tensor and Lean literal-constructor comparison.

Universal rank-one extraction and all-natural length equivalences are proved in
Lean. These finite checks authenticate their concrete tensors and lift maps.
"""
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
CERT = HERE/'certificate.json'
DATA = ROOT/'lean/T_7_2/residual_constant_slice_extraction/Data.lean'
CERT_SHA = 'c55e94f5d739515c91a95767c5133000a4b3eac82114e4e6773cdea7399b550d'
DATA_SHA = 'c9bc8b48775b77743b8d4ae5ddd152994708539c75ffa935a62141c55a3e5351'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def mul(a, b):
    result = 0
    for degree in range(7):
        if b >> degree & 1:
            result ^= a << degree
    return result & 127


def dot(a, b):
    return (a & b).bit_count() & 1


def lean_literal(name):
    match = re.search(r'^def '+name+r'\s*:.*:= (.+)$', DATA.read_text(), re.M)
    assert match
    return json.loads(match.group(1).replace('![','['))


def verify():
    assert sha(CERT) == CERT_SHA and sha(DATA) == DATA_SHA
    certificate = json.loads(CERT.read_text())
    assert certificate['format'] == 'T72_RESIDUAL_CONSTANT_SLICE_CASES_V1'
    assert certificate['field'] == 'F2'
    cases = certificate['cases']
    assert len(cases) == 64
    expected_words = list(range(1,128,2))
    assert lean_literal('literalWords') == expected_words
    projections, rows = [], []
    coefficients = projection_values = kernels = pairs = surjective = 0
    for z, case in enumerate(cases):
        c = 1+2*z
        expected_projections = [(1 << (k+1)) ^ (z >> k & 1) for k in range(6)]
        expected_rows = [[sum(((i+j == k+1) ^ (i == j == 0 and bool(z >> k & 1))) << j
                              for j in range(6)) for i in range(6)] for k in range(6)]
        assert case == dict(parameter=z,constant_output_word=c,
                            projection_rows=expected_projections,output_slice_rows=expected_rows)
        projections.append(expected_projections)
        rows.append(expected_rows)
        for i in range(6):
            for j in range(6):
                for k in range(6):
                    actual = dot(expected_projections[k], mul(1 << i,1 << j))
                    assert actual == ((expected_rows[k][i] >> j) & 1)
                    coefficients += 1
        zero_preimages = []
        for word in range(128):
            projected = sum(dot(q,word) << k for k,q in enumerate(expected_projections))
            assert projected == (word >> 1) ^ (z if word & 1 else 0)
            projection_values += 1
            if projected == 0:
                zero_preimages.append(word)
        assert zero_preimages == [0,c]
        kernels += 1
        for output in range(64):
            lifted = output << 1
            assert sum(dot(q,lifted) << k for k,q in enumerate(expected_projections)) == output
            surjective += 1
        for a in range(64):
            combined_rows = []
            for matrix in expected_rows:
                row = 0
                for i in range(6):
                    if a >> i & 1:
                        row ^= matrix[i]
                combined_rows.append(row)
            for b in range(64):
                polynomial = mul(a,b)
                actual = sum(dot(row,b) << k for k,row in enumerate(combined_rows))
                assert actual == (polynomial >> 1) ^ (z if a & b & 1 else 0)
                # This is the converse residual lift, with the constant dyad.
                assert (actual << 1) ^ (c if a & b & 1 else 0) == polynomial
                pairs += 1
    assert lean_literal('literalProjections') == projections
    assert lean_literal('literalRows') == rows
    full_coefficients = full_pairs = 0
    for i in range(7):
        for j in range(7):
            for k in range(7):
                residual = int(i < 6 and j < 6 and i+j == k)
                socle = int(i == 6 and j == 0 and k == 6) ^ int(i == 0 and j == 6 and k == 6)
                assert residual ^ socle == int(i+j == k)
                full_coefficients += 1
    for a in range(128):
        for b in range(128):
            lifted = mul(a & 63,b & 63)
            lifted ^= 64 if (a >> 6 & b & 1) else 0
            lifted ^= 64 if (a & b >> 6 & 1) else 0
            assert lifted == mul(a,b)
            full_pairs += 1
    return dict(status='INDEPENDENT_CONSTANT_SLICE_ACTUAL_TABLES_PASSED',
                certificate_sha256=CERT_SHA, Lean_literal_source_sha256=DATA_SHA,
                exact_parameters=64, exact_literal_output_words=64,
                exact_literal_projection_rows=384, exact_literal_matrix_rows=2304,
                actual_tensor_coefficients=coefficients,
                actual_projection_word_values=projection_values,
                exact_two_point_projection_kernels=kernels,
                explicit_surjective_lifts=surjective,
                all_six_bit_input_pair_projection_and_residual_lifts=pairs,
                actual_full_T7_socle_split_coefficients=full_coefficients,
                all_seven_bit_input_pair_full_T7_lifts=full_pairs,
                universal_replacement_and_length_equivalence_native_claim=False,
                Lean_kernel_receipt_claim=False, new_rank_claim=False,
                solver_or_production_replay_started=False)


if __name__ == '__main__':
    print(json.dumps(verify(),indent=2))
