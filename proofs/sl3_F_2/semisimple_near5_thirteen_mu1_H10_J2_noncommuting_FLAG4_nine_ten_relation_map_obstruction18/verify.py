"""Positive FLAG-cross geometry, coefficient rows and arbitrary-kernel quotients.

No child module, negative verifier, solver or original C assignment is evaluated.
"""
from pathlib import Path
from itertools import combinations
from collections import Counter
import argparse
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
PINS = {
    'README.md': 'f1e7a26e8254c2e7b9dad575207b62fcad56423e7e2082e7599272650259d16d',
    'CALIBRATION_PLAN.md': '1f004bca8e4c1691b5f44319fedee43dfd49620bc7d20e9de3e64d68ef5851cf',
    'SECOND_MATHEMATICAL_REVIEW.md': '0c86e413a20aba05416b30bb3c1ac8e442cb2f508d55a8f12b45d8ff14d82596',
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def xor(rows, word):
    result = 0
    for i, row in enumerate(rows):
        if word >> i & 1:
            result ^= row
    return result


def pivots(rows):
    result = {}
    for row in rows:
        while row:
            bit = (row & -row).bit_length()-1
            if bit in result:
                row ^= result[bit]
            else:
                result[bit] = row
                break
    return result


def rank(rows):
    return len(pivots(rows))


def kernel(rows, width):
    p = pivots(rows)
    result = []
    for free in range(width):
        if free in p:
            continue
        word = 1 << free
        for bit in sorted(p, reverse=True):
            if (p[bit] & word).bit_count() & 1:
                word ^= 1 << bit
        assert all((row & word).bit_count() % 2 == 0 for row in rows)
        result.append(word)
    assert len(result) + len(p) == width and rank(result) == len(result)
    return result


def row_mask(rows, target):
    p = {}
    for i, row in enumerate(rows):
        mask = 1 << i
        while row:
            bit = (row & -row).bit_length()-1
            if bit in p:
                earlier, word = p[bit]
                row ^= earlier
                mask ^= word
            else:
                p[bit] = row, mask
                break
    answer = 0
    while target:
        bit = (target & -target).bit_length()-1
        if bit not in p:
            return None
        row, mask = p[bit]
        target ^= row
        answer ^= mask
    return answer


def outer(b, c):
    return sum(c << (4*i) for i in range(4) if b >> i & 1)


def matrix(word):
    a, b, c, d, e = [word >> i & 1 for i in range(5)]
    rows = [b | (c << 1), a | (d << 2) | (e << 3),
            (d << 1) | (c << 2), (c << 2) | (b << 3)]
    return sum(row << (4*i) for i, row in enumerate(rows))


def scalar_geometry():
    records, ranktwo, rankone = [], set(), []
    census = Counter()
    for word in range(32):
        M = matrix(word)
        columns = [sum((M >> (4*i+j) & 1) << i for i in range(4)) for j in range(4)]
        space = sorted({xor(columns, z) for z in range(16)} - {0})
        dimension = rank(columns)
        census[dimension] += 1
        if dimension == 2:
            ranktwo.add(tuple(space))
        if dimension == 1:
            rankone.append(dict(parameters=word, middle=space[0],
                third=next(c for c in range(1, 16) if outer(space[0], c) == M)))
        records.append(dict(parameters=word, packed_matrix=M, columns=columns,
            nonzero_column_span=space, rank=dimension))
    assert census == {0: 1, 1: 3, 2: 10, 3: 10, 4: 8}
    assert {(r['middle'], r['third']) for r in rankone} == {(2, 1), (2, 8), (2, 9)}
    assert ranktwo == {(1, 8, 9), (3, 8, 11), (1, 12, 13), (2, 4, 6),
        (5, 11, 14), (1, 10, 11), (3, 9, 10)}
    lines = sorted({tuple(sorted((u, v, u ^ v))) for u in range(1, 16) for v in range(u+1, 16)})
    allowed = ranktwo | {line for line in lines if 2 in line}
    assert len(lines) == 35 and len(allowed) == 13
    L = [matrix(1 << i) for i in range(5)]
    ann = kernel(L, 16)
    assert len(ann) == 11 and rank(L) == 5
    return records, rankone, ranktwo, lines, allowed, ann


def functional_rows(B, D, f):
    return [sum(((f & outer(b, 1 << k)).bit_count() & 1) << (4*i+k)
        for i, b in enumerate(B) if d >> i & 1 for k in range(4)) for d in D]


def support_cover(ranktwo, lines, allowed, ann):
    rejected, admitted = [], []
    counts, preferred = Counter(), Counter()
    for multiplicity in (1, 2, 3):
        supports = (combinations(range(1, 16), 9) if multiplicity == 1 else
            (tuple(sorted((2,) + others)) for others in combinations(
                [v for v in range(1, 16) if v != 2], 9-multiplicity)))
        permitted = ranktwo if multiplicity == 3 else allowed
        for support in supports:
            B = sorted(list(support) + [2]*(multiplicity-1))
            assert len(B) == 9 and len(set(support)) == 10-multiplicity
            counts[(multiplicity, 'tested')] += 1
            bad = next((line for line in lines if line not in permitted and set(line) <= set(support)), None)
            if bad is not None:
                delta = sum(1 << B.index(v) for v in bad)
                assert delta.bit_count() == 3 and xor(B, delta) == 0
                saturated = multiplicity == 3 and 2 in bad
                rejected.append(dict(multiplicity=multiplicity, distinct_support=list(support),
                    original_B=B, contained_forbidden_line=list(bad), original_relation_word=delta,
                    use_saturated_repeat_space_instead_of_zero_image=saturated))
                counts[(multiplicity, 'rejected')] += 1
                continue
            assert rank(B) == 4
            D = kernel([sum((b >> j & 1) << i for i, b in enumerate(B)) for j in range(4)], 9)
            assert len(D) == 5 and all(xor(B, d) == 0 for d in D)
            E = [row for d in D for f in ann for row in functional_rows(B, [d], f)]
            assert len(E) == 55
            for lam in (2, 4, 8, 12):
                f = sum((lam >> i & 1) << cell for i, cell in enumerate([4, 0, 1, 6, 7]))
                Z = functional_rows(B, D, f)
                masks = [row_mask(E, z) for z in Z]
                if all(mask is not None for mask in masks):
                    break
            assert all(mask is not None for mask in masks)
            assert len(Z) == 5 and lam in (2, 4, 8, 12)
            assert any((f & matrix(1 << i)).bit_count() & 1 for i in range(5))
            for z, mask in zip(Z, masks):
                assert 0 <= mask < (1 << 55)
                rebuilt = xor(E, mask)
                for cell in range(36):
                    assert rebuilt >> cell & 1 == z >> cell & 1
            preferred[(multiplicity, lam)] += 1
            counts[(multiplicity, 'admitted')] += 1
            admitted.append(dict(multiplicity=multiplicity, distinct_support=list(support), original_B=B,
                original_D5_basis=D, homogeneous_C_rows=E, nonzero_L_parameter_functional=lam,
                actual_matrix_functional=f, image_functional_target_rows=Z, positive55_row_XOR_masks=masks))
    assert [counts[(m, 'tested')] for m in (1, 2, 3)] == [5005, 3432, 3003]
    assert [counts[(m, 'admitted')] for m in (1, 2, 3)] == [17, 155, 64]
    assert [counts[(m, 'rejected')] for m in (1, 2, 3)] == [4988, 3277, 2939]
    assert preferred == Counter({(1, 4): 15, (1, 8): 1, (1, 12): 1,
        (2, 2): 17, (2, 4): 126, (2, 8): 6, (2, 12): 6, (3, 2): 64})
    return rejected, admitted, {str(k): v for k, v in sorted(preferred.items())}


def universal_quotients():
    records = []
    words = coordinate_identities = 0
    for delta in range(1, 1024):
        for k in range(10):
            if not delta >> k & 1:
                continue
            kept = [i for i in range(10) if i != k]
            rows = [(1 << i) ^ ((1 << k) if delta >> i & 1 else 0) for i in kept]
            assert rank(rows) == 9 and kernel(rows, 10) == [delta]
            images, zeros = set(), []
            for d in range(1024):
                corrected = d ^ (delta if d >> k & 1 else 0)
                result = (corrected & ((1 << k)-1)) | ((corrected >> (k+1)) << k)
                embedded = (result & ((1 << k)-1)) | ((result >> k) << (k+1))
                assert embedded == corrected and not embedded >> k & 1
                images.add(result)
                if result == 0:
                    zeros.append(d)
                words += 1
            assert zeros == [0, delta] and images == set(range(512))
            # B_i and all sixteen B_i*C_i coordinate monomials remain arbitrary.
            # The discrepancy is d_k times exactly the original delta relation.
            for i in range(10):
                retained_row = 0 if i == k else rows[kept.index(i)]
                discrepancy = (1 << i) ^ retained_row
                expected = (1 << k) if delta >> i & 1 else 0
                for matrix_cell in range(16):
                    assert discrepancy << (10*matrix_cell) == expected << (10*matrix_cell)
                    coordinate_identities += 1
            records.append(dict(original_kernel_word=delta, removed_original_slot=k,
                retained_original_slots=kept, coefficient_map_rows=rows, full_kernel_basis=[delta],
                exact_rank=9, original_tensor_relation_discrepancy_row=1 << k))
    assert len(records) == 5120 and words == 5242880 and coordinate_identities == 819200
    return records


def compute():
    for name, digest in PINS.items():
        assert sha(HERE/name) == digest, name
    matrices, rankone, ranktwo, lines, allowed, ann = scalar_geometry()
    rejected, admitted, preferred = support_cover(ranktwo, lines, allowed, ann)
    quotients = universal_quotients()
    return dict(field='F2', source_sha256=sha(Path(__file__)), proof_sha256=sha(HERE/'README.md'),
        immutable_local_dependencies=PINS, all32_actual_scalar_matrices=matrices,
        all3_actual_rankone_matrices=rankone, all7_actual_ranktwo_column_lines=[list(line) for line in sorted(ranktwo)],
        all35_projective_middle_lines=[list(line) for line in lines], all13_possible_nonzero_triple_lines=[list(line) for line in sorted(allowed)],
        actual_L_annihilator_basis=ann, all11204_positive_forbidden_support_witnesses=rejected,
        all236_positive_image_hyperplane_certificates=admitted,
        preferred_parameter_functional_census=preferred, all5120_general_kernel_quotients=quotients,
        exact_counts=dict(scalar_matrices=32, rankone_matrices=3, ranktwo_column_lines=7,
            possible_nonzero_triple_lines=13, original_point_supports=11440,
            positive_forbidden_support_witnesses=11204, admitted_original_B_multisets=236,
            distinct_cases=17, exceptional_double_cases=155, exceptional_triple_cases=64,
            membership_rows_per_case=55, arbitrary_C_coordinates=36,
            positive55_row_XOR_masks=1180, scalar_image_coefficient_equalities=42480,
            general_kernel_quotients=5120, full_original_coefficient_words=5242880,
            full_original_BC_coordinate_discrepancy_identities=819200),
        complete_pure_FLAG_nine_and_ten_relation_map_obstruction=True,
        zero_and_repeated_C_and_all_full_invisible_lifts_retained=True,
        original_C_assignment_enumeration=False, even_kernel_or_equal_C_hypothesis=False,
        prior_negative_or_producer_or_solver_executed=False,
        full_original_tensor_summand_deleted_or_merged=False,
        actual_physical_sl3_application_complete=False,
        intrinsic_or_whole_J2_H10_global_extension_or_Lean_admission_claim=False)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--preflight', action='store_true')
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    assert not (args.preflight and args.freeze)
    start = time.monotonic()
    data = compute()
    assert data == json.loads(json.dumps(data))
    dp, vp = HERE/'data.json', HERE/'verification.json'
    if args.preflight:
        assert not dp.exists() and not vp.exists()
        print(json.dumps(dict(status='PURE_FLAG_NINE_TEN_FULL_POSITIVE_PREFLIGHT_PASS',
            source_sha256=sha(Path(__file__)), exact_counts=data['exact_counts'],
            seconds=time.monotonic()-start), indent=2))
        return
    if args.freeze:
        assert not dp.exists() and not vp.exists()
        dp.write_text(json.dumps(data, indent=2)+'\n')
    assert json.loads(dp.read_text()) == data
    result = dict(status='PURE_BINARY_FLAG_NINE_TEN_POSITIVE_RELATION_MAP_OBSTRUCTION_PASS',
        source_sha256=sha(Path(__file__)), data_sha256=sha(dp), proof_sha256=sha(HERE/'README.md'),
        exact_counts=data['exact_counts'], physical_sl3_or_global_Lean_or_admission_claim=False,
        seconds=time.monotonic()-start)
    if args.freeze:
        vp.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
