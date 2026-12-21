#!/usr/bin/env python3
"""Read-only verification of explicit binary isotopies for all 64 residual cases.

The displayed maps prove same-length ordinary formula transport. They do not
exclude fourteen-term formulas or classify all linear isotopies.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
SOURCE = ROOT / 'proofs/T_7_2/residual_constant_slice_extraction/certificate.json'
SOURCE_SHA = 'c55e94f5d739515c91a95767c5133000a4b3eac82114e4e6773cdea7399b550d'
REPRESENTATIVES = [0, 1, 3, 4, 6, 8, 12, 16, 24, 30]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def mul(a, b):
    out = 0
    for i in range(7):
        if b >> i & 1:
            out ^= a << i
    return out & 127


def apply(columns, word):
    out = 0
    for i, column in enumerate(columns):
        if word >> i & 1:
            out ^= column
    return out


def inverse(columns):
    # Enumerating the finite inverse checks actual bijectivity, without trusting
    # a claimed rank, a determinant, or the construction of the original map.
    images = [apply(columns, word) for word in range(1 << len(columns))]
    assert sorted(images) == list(range(1 << len(columns)))
    inv = [images.index(1 << i) for i in range(len(columns))]
    for word in range(1 << len(columns)):
        assert apply(inv, apply(columns, word)) == word
        assert apply(columns, apply(inv, word)) == word
    return inv


def scalar(a, b):
    return (a & b).bit_count() & 1


def third_basis(c):
    return [(1 << (5-k)) ^ (((c >> (k+1)) & 1) << 6) for k in range(6)]


def output(z, a, b):
    # Closed natural-degree tensor definition; no matrix table is assumed.
    return (mul(a, b) >> 1) ^ (z if a & b & 1 else 0)


def automorphism(p):
    g = 2 + 4*p
    columns = [1]
    for _ in range(6):
        columns.append(mul(columns[-1], g))
    inverse(columns)
    d = sum(((columns[i] >> 6) & 1) << (6-i) for i in range(7))
    assert d & 1
    unit_inverse = next(t for t in range(1, 128, 2) if mul(d, t) == 1)
    assert mul(unit_inverse, d) == 1
    for word in range(128):
        assert (apply(columns, word) >> 6) == (mul(d, word) >> 6)
    return g, columns, d, unit_inverse


def construct_map(z, p):
    g, tau, d, dinv = automorphism(p)
    c = 1 + 2*z
    target_c = apply(tau, mul(c, mul(dinv, dinv)))
    assert target_c & 1
    target = target_c >> 1
    first = [apply(tau, mul(dinv, 1 << i)) for i in range(6)]
    assert all(word < 64 for word in first)
    third = []
    for h in third_basis(c):
        transformed = apply(tau, mul(d, h))
        coordinates = sum(((transformed >> (5-k)) & 1) << k for k in range(6))
        assert apply(third_basis(target_c), coordinates) == transformed
        third.append(coordinates)
    return dict(parameter=z, representative=target, automorphism=p,
                substitution_word=g, frobenius_unit_word=d,
                frobenius_unit_inverse_word=dinv,
                first_columns=first, first_inverse_columns=inverse(first),
                third_columns=third, third_inverse_columns=inverse(third))


def expected_certificate():
    assert sha(SOURCE) == SOURCE_SHA
    all_maps = [[construct_map(z, p) for p in range(32)] for z in range(64)]
    groups = []
    maps = []
    for representative in REPRESENTATIVES:
        group = [z for z in range(64)
                 if min(row['representative'] for row in all_maps[z]) == representative]
        assert group and representative in group
        groups.append(dict(representative=representative, parameters=group))
    assert sorted(z for group in groups for z in group['parameters']) == list(range(64))
    for z in range(64):
        target = min(row['representative'] for row in all_maps[z])
        maps.append(next(row for row in all_maps[z] if row['representative'] == target))
    return dict(format='T72_RESIDUAL_CONSTANT_SLICE_EXPLICIT_ISOTOPIES_V1',
                field='F2', dimension=6,
                source_certificate='proofs/T_7_2/residual_constant_slice_extraction/certificate.json',
                source_certificate_sha256=SOURCE_SHA,
                tensor_definition='[i+j=k+1] XOR bit(parameter,k)*[i=0]*[j=0]',
                matrix_encoding='Six packed binary columns; bit i is row i.',
                transport_identity='D_z(a,b) = transpose(C) D_rep(Aa,Ab)',
                representatives=REPRESENTATIVES, groups=groups, maps=maps)


def verify(certificate):
    expected = expected_certificate()
    assert certificate == expected
    source = json.loads(SOURCE.read_text())
    assert [case['parameter'] for case in source['cases']] == list(range(64))
    for case in source['cases']:
        z = case['parameter']
        assert case['constant_output_word'] == 1+2*z
        for i in range(6):
            for j in range(6):
                word = output(z, 1 << i, 1 << j)
                for k in range(6):
                    assert (case['output_slice_rows'][k][i] >> j & 1) == (word >> k & 1)
                    assert (mul(mul(1 << i, 1 << j), third_basis(1+2*z)[k]) >> 6) == (word >> k & 1)
    for p in range(32):
        _, tau, _, _ = automorphism(p)
        # Actual quotient multiplication, including all terms killed at degree7.
        images = [apply(tau, a) for a in range(128)]
        for a in range(128):
            for b in range(128):
                assert apply(tau, mul(a, b)) == mul(images[a], images[b])
    for c in range(1,128,2):
        c2 = mul(c,c)
        c4 = mul(c2,c2)
        assert mul(c4,c4) == 1
        v = mul(c2,c)
        assert mul(mul(v,v),v) == c
        assert mul(mul(v,v),c2) == 1
        assert mul(c,c2) == v
        # Maps FROM H(v)^3 TO H(1),H(1),H(c); the last multiplier
        # c² equals v^(-2). This tests their actual hyperplane directions.
        for h in range(128):
            assert (mul(v,h) >> 6) == (mul(1,mul(v,h)) >> 6)
            assert (mul(v,h) >> 6) == (mul(c,mul(c2,h)) >> 6)
        for i in range(7):
            for j in range(7):
                for k in range(7):
                    transformed = mul(mul(mul(v,1 << i),mul(v,1 << j)),mul(c2,1 << k))
                    assert transformed == mul(mul(1 << i,1 << j),1 << k)
    coefficient_checks = input_checks = 0
    for row in certificate['maps']:
        z, target = row['parameter'], row['representative']
        A, C = row['first_columns'], row['third_columns']
        for a in range(64):
            for b in range(64):
                transformed = output(target, apply(A, a), apply(A, b))
                pulled = sum(scalar(column, transformed) << k for k, column in enumerate(C))
                assert pulled == output(z, a, b)
                input_checks += 1
        for i in range(6):
            for j in range(6):
                for k in range(6):
                    transformed = output(target, A[i], A[j])
                    assert scalar(C[k], transformed) == (output(z, 1 << i, 1 << j) >> k & 1)
                    coefficient_checks += 1
    # Check every member of the displayed finite automorphism family, without
    # treating this family as the full GL(6)^3 isotopy group.
    for z in range(64):
        for p in range(32):
            row = construct_map(z, p)
            A, C = row['first_columns'], row['third_columns']
            for i in range(6):
                for j in range(6):
                    word = output(row['representative'], A[i], A[j])
                    for k in range(6):
                        assert scalar(C[k], word) == (output(z, 1 << i, 1 << j) >> k & 1)
    return dict(status='EXPLICIT_SIXTY_FOUR_TO_TEN_ISOTOPY_NATIVE_CHECKS_PASSED',
                source_certificate_sha256=SOURCE_SHA,
                certificate_sha256=hashlib.sha256(json.dumps(certificate,indent=2).encode()+b'\n').hexdigest(),
                representatives=REPRESENTATIVES, explicit_maps=64,
                actual_source_tensor_coefficients=13824,
                explicit_map_coefficient_identities=coefficient_checks,
                explicit_map_all_input_pair_identities=input_checks,
                quotient_automorphism_all_word_product_identities=32*128*128,
                complete_displayed_family_maps=2048,
                complete_displayed_family_coefficient_identities=2048*216,
                exact_unit_cube_root_and_symmetric_hyperplane_maps=64,
                symmetric_balanced_map_actual_product_coefficients=64*343,
                actual_both_order_inverse_word_identities_per_map=4*64,
                all_ordinary_formula_lengths_transport=True,
                full_linear_isotopy_classification_claim=False,
                fourteen_term_exclusion_claim=False, new_T7_rank_claim=False,
                Lean_verification_claim=False, solver_or_replay_started=False)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--certificate', type=Path, default=HERE/'certificate.json')
    args = parser.parse_args()
    result = verify(json.loads(args.certificate.read_text()))
    assert result['certificate_sha256'] == sha(args.certificate)
    print(json.dumps(result, indent=2))
