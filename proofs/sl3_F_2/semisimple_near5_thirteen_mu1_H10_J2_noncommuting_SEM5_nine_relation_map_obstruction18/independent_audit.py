"""Separate positive audit of the pure binary nine-column relation interface.

No producer/helper imports. Bases come from exhaustive orthogonal/kernel sets
and descending greedy selection using least-significant pivots. Matrix entries
and every coefficient equation are reconstructed as literal scalar arrays.
"""
from collections import Counter
from itertools import combinations, product
from pathlib import Path
import hashlib
import json
import re
import time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
ANCHORS = {
    'README.md': 'a84296a0ce8b3eb3bfaef2f86ceb43bf700e5ee950878febe4ae9854f033493f',
    'SECOND_MATHEMATICAL_REVIEW.md': '8ed4328630f67899c16eec40f2dd33bef9e23c3d0a0a1f6d848260f74e41e7ba',
    'SECOND_SOURCE_MATHEMATICAL_REVIEW.md': '4bee193513aeebd08c213f5c50dda5da1bd450278346469f17f46f78abf28dc7',
    'PRE_FREEZE_SOURCE_REVIEW.json': '0f7f0c12423cf17ab9ba382e86c68dace1b6c51e8df31931781a3599ed8aab19',
    'verify.py': '1976dbc5bb3175f6fcf97ca60434a66bfa09fe170e693f547f42f72f796647b6',
    'data.json': '3ce72095317a53a632441203245eb2adfaa2896e9c0e6e6a094494678bd5f66f',
    'verification.json': '37b362f4698ff6305fab60fb9d291f1c96ddba77000d0d5417f8071f714c7582',
    'ORDINARY_REPLAY.md': 'ae72a780867dc979a9618d2874231a7080c4ac07d2e26f5ecbd4269a33437f65',
}
ORDINARY_SHA = '633ae10ece2061e4de2f64b207c40347f380ff657c4ebbd186ecf88122892297'


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def parity(value):
    return value.bit_count() % 2


def pack(bits):
    return sum(int(value) << i for i, value in enumerate(bits))


def xor_selected(rows, word):
    value = 0
    for i, row in enumerate(rows):
        if word & (1 << i):
            value ^= row
    return value


def low_pivots(rows):
    pivots = {}
    for value in rows:
        while value:
            low = value & -value
            if low not in pivots:
                pivots[low] = value
                break
            value ^= pivots[low]
    return pivots


def rank(rows):
    return len(low_pivots(rows))


def basis_descending(values):
    basis, pivots = [], {}
    for original in sorted(set(values), reverse=True):
        value = original
        while value:
            low = value & -value
            if low not in pivots:
                pivots[low] = value
                basis.append(original)
                break
            value ^= pivots[low]
    return basis


def coordinates(rows, target):
    original_target = target
    pivots = {}
    for i, original in enumerate(rows):
        value, word = original, 1 << i
        while value:
            low = value & -value
            if low not in pivots:
                pivots[low] = (value, word)
                break
            row, earlier = pivots[low]
            value ^= row
            word ^= earlier
    answer = 0
    while target:
        low = target & -target
        assert low in pivots
        row, word = pivots[low]
        target ^= row
        answer ^= word
    assert xor_selected(rows, answer) == original_target
    return answer


def span(rows):
    return {xor_selected(rows, word) for word in range(1 << len(rows))}


def scalar_matrix(word):
    a, b, c, d, e = [(word >> i) & 1 for i in range(5)]
    return [[b, c ^ e, 0, 0], [a, 0, d, e],
            [0, d, c, 0], [0, a, c, b]]


def matrix_columns(matrix):
    return [pack(matrix[i][j] for i in range(4)) for j in range(4)]


def coefficient_rows(B, D, annihilator):
    rows = []
    for word in D:
        for functional in annihilator:
            coefficients = []
            for slot, middle in enumerate(B):
                for third in range(4):
                    coefficients.append(((word >> slot) & 1) * parity(pack(
                        ((middle >> i) & 1) if j == third else 0
                        for i in range(4) for j in range(4)) & functional))
            rows.append(pack(coefficients))
    return rows


def output_rows(B, delta):
    return [pack(((delta >> slot) & 1) * ((middle >> i) & 1) * int(k == j)
                 for slot, middle in enumerate(B) for k in range(4))
            for i in range(4) for j in range(4)]


def main():
    started = time.monotonic()
    for name, digest in ANCHORS.items():
        assert sha(H/name) == digest, name
    data = json.loads((H/'data.json').read_text())
    receipt = json.loads((H/'verification.json').read_text())
    ordinary_path = ROOT/'results/sl3_F_2'/H.name/'ordinary_replay.json'
    assert sha(ordinary_path) == ORDINARY_SHA
    ordinary = json.loads(ordinary_path.read_text())
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['full_receipts_equal_except_seconds']
    assert ordinary['complete_computed_payload_rebuilt_and_compared']
    assert {k: v for k, v in ordinary['full_ordinary_receipt'].items() if k != 'seconds'} == {
        k: v for k, v in receipt.items() if k != 'seconds'}
    assert all(ANCHORS[name] == digest for name, digest in ordinary['frozen_sha256'].items())
    assert data['source_sha256'] == receipt['source_sha256'] == ANCHORS['verify.py']
    assert data['proof_sha256'] == receipt['proof_sha256'] == ANCHORS['README.md']
    assert receipt['data_sha256'] == ANCHORS['data.json']
    assert data['immutable_dependencies'] == {
        str((H/name).relative_to(ROOT)): ANCHORS[name]
        for name in ['README.md', 'SECOND_MATHEMATICAL_REVIEW.md']}

    matrices = [scalar_matrix(word) for word in range(32)]
    packed = [pack(cell for row in matrix for cell in row) for matrix in matrices]
    assert len(set(packed)) == 32 and rank(packed) == 5
    rank_counts, fibers = Counter(), {}
    assert len(data['all32_positive_scalar_matrices']) == 32
    for word, (matrix, stored) in enumerate(zip(matrices, data['all32_positive_scalar_matrices'])):
        columns = matrix_columns(matrix)
        dimension = rank(columns)
        rank_counts[dimension] += 1
        assert stored == dict(parameters=word, packed_matrix=packed[word],
                              full_middle_columns=columns, rank=dimension)
        if dimension == 2:
            fibers.setdefault(tuple(sorted(span(basis_descending(columns)) - {0})), []).append(packed[word])
    assert rank_counts == {0: 1, 2: 15, 3: 8, 4: 8}
    assert data['all13_positive_ranktwo_middle_column_fibers'] == [
        dict(middle_line=list(line), all_ranktwo_matrices=values) for line, values in sorted(fibers.items())]
    allowed = set(fibers)
    lines = {tuple(sorted([u, v, u ^ v])) for u in range(1, 16) for v in range(1, u)}
    Hpoints = {0, 1, 2, 3, 8, 9, 10, 11}
    assert len(lines) == 35 and len(allowed) == 13
    assert allowed == {line for line in lines if 2 in line or set(line) <= Hpoints
                       or line in {(1, 12, 13), (5, 11, 14)}}

    controls = data['all5005_distinct_nine_point_support_controls']
    assert len(controls) == 5005
    indexed = {tuple(control['all9_distinct_middle_points']): control for control in controls}
    assert len(indexed) == 5005
    survivors, h_census, rejected = [], Counter(), 0
    for descending in combinations(range(15, 0, -1), 9):
        S = tuple(sorted(descending))
        contained = {tuple(sorted((u, v, u ^ v))) for u, v in combinations(S, 2) if u ^ v in S}
        bad = contained - allowed
        witness = indexed[S]['positive_forbidden_line']
        if bad:
            assert witness is not None and tuple(witness) in bad
            rejected += 1
        else:
            assert witness is None and rank(S) == 4
            survivors.append(S)
            h_census[len(set(S) & Hpoints)] += 1
    survivors.sort()
    assert rejected == 4988 and len(survivors) == 17 and h_census == {1: 1, 5: 6, 6: 4, 7: 6}
    paper = [(tuple(map(int, S.split(','))), int(delta), int(dimension))
             for S, delta, dimension in re.findall(r'^\| ([0-9,]+) \| (\d+) \| (\d+) \|$',
                                                   (H/'README.md').read_text(), re.M)]
    assert len(paper) == 17 and [S for S, _, _ in paper] == survivors

    Lbasis = basis_descending(packed)
    ann_set = {value for value in range(1 << 16) if all(parity(value & matrix) == 0 for matrix in Lbasis)}
    own_ann = basis_descending(ann_set)
    primary_ann = data['full11_dimensional_matrix_annihilator_basis']
    assert len(own_ann) == len(primary_ann) == rank(primary_ann) == 11
    assert span(own_ann) == span(primary_ann) == ann_set
    assert own_ann != primary_ann
    all_own_witnesses, comparisons, changed_D = [], 0, 0
    assert len(data['all17_arbitrary_C_coefficient_identity_cases']) == 17
    for (B, delta, expected_rank), case in zip(paper, data['all17_arbitrary_C_coefficient_identity_cases']):
        assert case['same_original_sorted_middle_B'] == list(B)
        assert case['nonzero_original_relation_delta'] == delta and 0 < delta < 512
        Dset = {word for word in range(512) if xor_selected(B, word) == 0}
        own_D = basis_descending(Dset)
        primary_D = case['exact_D_basis']
        assert delta in Dset and len(own_D) == len(primary_D) == rank(primary_D) == 5
        assert span(own_D) == span(primary_D) == Dset and len(Dset) == 32
        changed_D += int(own_D != primary_D)
        own_E = coefficient_rows(B, own_D, own_ann)
        primary_E = coefficient_rows(B, primary_D, primary_ann)
        Z = output_rows(B, delta)
        assert primary_E == case['all55_homogeneous_C_coefficient_rows']
        assert Z == case['all16_same_original_relation_output_rows']
        assert rank(own_E) == rank(primary_E) == expected_rank == case['rank_of_E_and_augmented_EZ']
        assert rank(own_E + primary_E + Z) == expected_rank
        for u, word in enumerate(primary_D):
            d_coordinates = coordinates(own_D, word)
            assert xor_selected(own_D, d_coordinates) == word
            for v, functional in enumerate(primary_ann):
                f_coordinates = coordinates(own_ann, functional)
                assert xor_selected(own_ann, f_coordinates) == functional
                generator_mask = pack(((d_coordinates >> i) & 1) * ((f_coordinates >> j) & 1)
                                      for i in range(5) for j in range(11))
                assert xor_selected(own_E, generator_mask) == primary_E[11*u+v]
                comparisons += 1
        own_witnesses = []
        assert len(case['all16_positive_55_row_XOR_witnesses']) == 16
        for target, stored_witness in zip(Z, case['all16_positive_55_row_XOR_witnesses']):
            assert 0 <= stored_witness < 1 << 55
            value = xor_selected(primary_E, stored_witness)
            assert all(((value >> j) & 1) == ((target >> j) & 1) for j in range(36))
            independent_witness = coordinates(own_E, target)
            assert xor_selected(own_E, independent_witness) == target
            own_witnesses.append(independent_witness)
        assert case['all36_scalar_C_coordinates_unrestricted'] is True
        all_own_witnesses.append(dict(B=list(B), delta=delta, own_D_basis=own_D,
                                      E_rank=expected_rank, own_55_row_masks=own_witnesses))
    assert comparisons == 935 and changed_D == 17
    expected_counts = dict(scalar_matrices=32, ranktwo_matrices=15, rankthree_matrices=8,
        rankfour_matrices=8, distinct_ranktwo_middle_lines=13, nine_point_supports=5005,
        forbidden_line_support_witnesses=4988, admissible_geometric_supports=17,
        homogeneous_C_rows_per_case=55, arbitrary_C_coordinates=36,
        positive_XOR_row_witnesses=272, exact_binary_coefficient_equalities=9792)
    assert data['exact_counts'] == receipt['exact_counts'] == ordinary['exact_counts'] == expected_counts
    assert data['field'] == 'F2' and data['complete_pure_nine_relation_map_obstruction']
    for key in ['unrestricted_C_assignment_enumeration', 'subject_or_prior_negative_import_or_execution',
                'physical_L5_F3_full_transport_gate_complete', 'whole_noncommuting_J2_H10_or_global_claim',
                'actual_Lean_or_production_admission', 'extension_field_claim']:
        assert data[key] is False
    for name, digest in ANCHORS.items():
        assert sha(H/name) == digest, name
    assert sha(ordinary_path) == ORDINARY_SHA
    result = dict(status='INDEPENDENT_PURE_BINARY_NINE_RELATION_MAP_POSITIVE_COEFFICIENT_PASS',
        audit_source_sha256=sha(__file__), subject_hashes=ANCHORS,
        ordinary_complete_payload_receipt_sha256=ORDINARY_SHA,
        exact_counts=expected_counts, survivor_H_point_counts=dict(h_census),
        independent_exhaustive_matrix_annihilator_elements=len(ann_set),
        independent_descending_annihilator_basis=own_ann,
        changed_original_D_bases=changed_D, explicit_E_basis_change_identities=comparisons,
        independently_constructed_row_witnesses=all_own_witnesses,
        original_scalar_C_assignments_enumerated=0, producer_or_helper_imports=0,
        compiler_solver_or_protected_runtime_calls=0, all_frozen_bytes_preserved=True,
        complete_pure_binary_nine_relation_map_only=True,
        physical_sl3_J2_H10_intrinsic_rank_Lean_production_global_or_extension_claim=False,
        seconds=time.monotonic()-started)
    destination = H/'independent_verification.json'
    assert not destination.exists()
    destination.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
