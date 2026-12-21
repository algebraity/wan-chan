"""Independent pure ten-to-nine audit. No producer or geometry imports.

Literal scalar matrices, high-pivot arithmetic, complete coefficient kernels,
direct coefficient elimination, and dense bilinear coefficient arrays.
"""
from pathlib import Path
from collections import Counter
from itertools import combinations, product
import ast
import hashlib
import json
import re
import time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
NINE = H.parent/'semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_nine_relation_map_obstruction18'
ANCHORS = {
    'README.md': '9584e5f5701c50479f5e302babe50955c66cca7626b099463009f3b13cd62c27',
    'INDEPENDENT_MATHEMATICAL_REVIEW.md': '901c4fa4c43b07059f528108fc6aa1683bd60ed8f30c8c3ac57b3c1ad8329111',
    'SECOND_MATHEMATICAL_REVIEW.md': 'b8240a9f1f951b6f04ccc20d4bc535185fc5780bdb41655425cc85b63fe73f74',
    'SECOND_SOURCE_MATHEMATICAL_REVIEW.md': '5aa18facc473d60cd24b4239911b786af377d91dd43fbaf37168b0ab2c6719f1',
    'PRE_FREEZE_SOURCE_REVIEW.json': '4ef0f67bbb41e729ad43cef17332374159d00d86264dda4abddabe285c013da5',
    'verify.py': 'e3c9404fb5696846284085b5ba7c794cf9c498a40858e1d20c5d18d239dcce06',
    'data.json': '68be8fb33f1b32d439709731149cc00a6b17f0e37b89f347a874a8c67fe46f68',
    'verification.json': '3c8cbe5f8515bb9f628adeeb372ee786893deb6cad687d5aed2028e96a7b8cd5',
    'ORDINARY_REPLAY.md': 'd761b2427faf8614a0009eac7518f944fe9a6cf8874bb9efff30c9108adca563',
}
ORDINARY_SHA = '953c8759c8adba8ee9e7c7aa5d3d4bed30bc04ccdb3d369cd4acdd864328271e'


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def bits(values):
    return sum(int(v) << i for i, v in enumerate(values))


def select(rows, word):
    result = 0
    for i, row in enumerate(rows):
        if word & (1 << i):
            result ^= row
    return result


def rank(rows):
    pivots = {}
    for original in rows:
        value = original
        while value:
            pivot = value.bit_length()-1
            if pivot not in pivots:
                pivots[pivot] = value
                break
            value ^= pivots[pivot]
    return len(pivots)


def solve(rows, target):
    original_target = target
    pivots = {}
    for index, value in enumerate(rows):
        mask = 1 << index
        while value:
            pivot = value.bit_length()-1
            if pivot not in pivots:
                pivots[pivot] = value, mask
                break
            earlier, word = pivots[pivot]
            value ^= earlier
            mask ^= word
    answer = 0
    while target:
        pivot = target.bit_length()-1
        assert pivot in pivots
        value, word = pivots[pivot]
        target ^= value
        answer ^= word
    assert select(rows, answer) == original_target
    return answer


def span(rows):
    return {select(rows, word) for word in range(1 << len(rows))}


def kernel_set(columns):
    images = [0]*(1 << len(columns))
    for word in range(1, len(images)):
        unit = word & -word
        images[word] = images[word ^ unit] ^ columns[unit.bit_length()-1]
    return {word for word, image in enumerate(images) if image == 0}


def descending_basis(values):
    result = []
    for value in sorted(set(values), reverse=True):
        if rank(result+[value]) != len(result):
            result.append(value)
    return result


def scalar_matrix(word):
    a, b, c, d, e = [(word >> i) & 1 for i in range(5)]
    return [[b, c ^ e, 0, 0], [a, 0, d, e], [0, d, c, 0], [0, a, c, b]]


def forget(word, deleted):
    return (word & ((1 << deleted)-1)) | ((word >> (deleted+1)) << deleted)


def embed(word, deleted):
    return (word & ((1 << deleted)-1)) | ((word >> deleted) << (deleted+1))


def quotient(word, delta, deleted):
    return forget(word ^ (delta if word & (1 << deleted) else 0), deleted)


def partition_set(total, maximum=None):
    if total == 0:
        yield ()
        return
    for first in range(min(total, maximum or total), 0, -1):
        for rest in partition_set(total-first, first):
            yield tuple(sorted((first,)+rest))


def authenticate(data):
    for name, digest in ANCHORS.items():
        assert sha(H/name) == digest, name
    tree = ast.parse((H/'verify.py').read_text())
    declared = next(ast.literal_eval(node.value) for node in tree.body
                    if isinstance(node, ast.Assign) and any(isinstance(t, ast.Name) and t.id == 'PINS'
                                                           for t in node.targets))
    assert declared == data['immutable_dependencies']
    for path, digest in declared.items():
        assert sha(ROOT/path) == digest, path
    prefix = str(NINE.relative_to(ROOT))+'/'
    assert declared[prefix+'verify.py'] == '1976dbc5bb3175f6fcf97ca60434a66bfa09fe170e693f547f42f72f796647b6'
    assert declared[prefix+'data.json'] == '3ce72095317a53a632441203245eb2adfaa2896e9c0e6e6a094494678bd5f66f'
    assert declared[prefix+'independent_verification.json'] == '49bd3343e588e08ee8e968347d39ccfd0f64b1bceefc1d2c8b4a25eb7236593d'
    parent_path = Path('results/sl3_F_2')/NINE.name/'parent_audit.json'
    assert declared[str(parent_path)] == '8874775c7841e3e084047830c194163b5e148ff0ce21355fe1281390e7cbf11e'
    parent = json.loads((ROOT/parent_path).read_text())
    assert parent['pure_nine_relation_map_obstruction_complete']
    assert parent['historical_frozen_bytes_and_receipts_preserved']
    assert parent['historical_primary_receipt_restored_before_peer']
    assert all(run['complete_semantic_receipt_match'] for run in parent['runs'])
    assert parent['physical_sl3_application_complete'] is False
    for name, digest in parent['frozen_pins'].items():
        assert declared[prefix+name] == digest
    child = json.loads((NINE/'data.json').read_text())
    child_primary = json.loads((NINE/'verification.json').read_text())
    child_peer = json.loads((NINE/'independent_verification.json').read_text())
    assert child['complete_pure_nine_relation_map_obstruction'] and child['field'] == 'F2'
    assert child_peer['complete_pure_binary_nine_relation_map_only'] and child_peer['all_frozen_bytes_preserved']
    assert child_peer['audit_source_sha256'] == declared[prefix+'independent_audit.py']
    assert child_primary['data_sha256'] == declared[prefix+'data.json']
    for name, digest in child_peer['subject_hashes'].items():
        assert declared[prefix+name] == digest
    assert child['exact_counts'] == child_primary['exact_counts'] == child_peer['exact_counts']
    assert data['completed_pure_nine_interface'] == dict(complete_nine_relation_map_only=True,
        child_exact_counts=child['exact_counts'], child_negative_executed=False)
    primary = json.loads((H/'verification.json').read_text())
    ordinary_path = ROOT/'results/sl3_F_2'/H.name/'ordinary_replay.json'
    assert sha(ordinary_path) == ORDINARY_SHA
    ordinary = json.loads(ordinary_path.read_text())
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['full_receipts_equal_except_seconds']
    assert ordinary['complete_computed_payload_rebuilt_and_compared']
    assert {k: v for k, v in ordinary['full_ordinary_receipt'].items() if k != 'seconds'} == {
        k: v for k, v in primary.items() if k != 'seconds'}
    for name, digest in ordinary['frozen_sha256'].items():
        assert sha(H/name) == digest
    assert primary['source_sha256'] == data['source_sha256'] == ANCHORS['verify.py']
    assert primary['data_sha256'] == ANCHORS['data.json']
    assert primary['proof_sha256'] == data['proof_sha256'] == ANCHORS['README.md']
    return declared, child, primary


def matrix_and_readouts(data, child):
    census, fibers = Counter(), {}
    for word, stored in enumerate(data['all32_direct_positive_scalar_matrices']):
        matrix = scalar_matrix(word)
        packed = bits(cell for row in matrix for cell in row)
        columns = [bits(matrix[i][j] for i in range(4)) for j in range(4)]
        dimension = rank(columns)
        assert stored == dict(parameters=word, packed_matrix=packed, middle_columns=columns, rank=dimension)
        assert child['all32_positive_scalar_matrices'][word]['packed_matrix'] == packed
        census[dimension] += 1
        if dimension == 2:
            fibers.setdefault(tuple(sorted(span(columns)-{0})), []).append(packed)
    assert len(data['all32_direct_positive_scalar_matrices']) == 32
    assert census == {0: 1, 2: 15, 3: 8, 4: 8}
    assert data['all13_actual_middle_ranktwo_column_fibers'] == [
        dict(middle_line=list(line), matrices=matrices) for line, matrices in sorted(fibers.items())]
    readout = data['positive_zero_image_same_C_readouts']
    own_masks, coefficients = [], 0
    for arity, field in [(2, 'all15_pair_same_C_readouts'), (3, 'all210_ordered_collinear_triple_same_C_readouts')]:
        controls = readout[field]
        expected = {(b, b) for b in range(1, 16)} if arity == 2 else {
            (u, v, u ^ v) for u in range(1, 16) for v in range(1, 16) if u != v}
        assert len(controls) == len(expected)
        assert {tuple(record['nonzero_middle_columns']) for record in controls} == expected
        for record in controls:
            B = record['nonzero_middle_columns']
            E = [bits(((b >> middle) & 1) * int(third == j)
                      for b in B for third in range(4))
                 for middle in range(4) for j in range(4)]
            Z = [bits(int((slot == i or slot == arity-1) and third == j)
                      for slot in range(arity) for third in range(4))
                 for i in range(arity-1) for j in range(4)]
            assert E == record['all16_zero_image_equation_rows'] and Z == record['same_original_C_difference_rows']
            assert rank(E) == record['equation_rank'] == 4*(arity-1)
            assert len(record['positive16_row_XOR_masks']) == len(Z)
            independent = []
            for target, mask in zip(Z, record['positive16_row_XOR_masks']):
                assert 0 <= mask < 65536 and select(E, mask) == target
                independent.append(solve(E, target))
                coefficients += 4*arity
            own_masks.append(dict(B=B, independent_C_difference_masks=independent))
    assert coefficients == 20640
    return set(fibers), own_masks


def universal_maps(data):
    records = data['all450_universal_same_original_coefficient_quotient_maps']
    expected = {(sum(1 << i for i in support), k) for arity in [2, 3]
                for support in combinations(range(10), arity) for k in support}
    assert len(records) == 450 and {(r['original_kernel_word'], r['deleted_original_slot']) for r in records} == expected
    dense_coefficients = 0
    for record in records:
        delta, k = record['original_kernel_word'], record['deleted_original_slot']
        support = {i for i in range(10) if delta >> i & 1}
        retained = [i for i in range(10) if i != k]
        columns = [quotient(1 << i, delta, k) for i in range(10)]
        rows = [bits((column >> i) & 1 for column in columns) for i in range(9)]
        assert retained == record['retained_original_slots']
        assert rows == record['full_coefficient_elimination_rows'] and rank(rows) == record['exact_elimination_rank'] == 9
        assert columns == record['symbolic_free_middle_coordinate_columns']
        assert [embed(1 << i, k) for i in range(9)] == record['zero_coordinate_embedding_columns']
        assert record['full_coefficient_kernel_basis'] == [delta]
        zeros = []
        for word in range(1024):
            image = quotient(word, delta, k)
            assert embed(image, k) == (word ^ (delta if word >> k & 1 else 0))
            assert image == bits((row & word).bit_count() % 2 for row in rows)
            if image == 0:
                zeros.append(word)
        assert zeros == [0, delta]
        groups = record['common_C_group_for_each_original_slot']
        count = record['free_C_groups']
        assert count == 11-len(support) and set(groups) == set(range(count))
        for i, j in product(range(10), repeat=2):
            assert (groups[i] == groups[j]) == (i == j or i in support and j in support)
        original_polynomials = []
        for original in range(10):
            left = [[0]*count for _ in range(9)]
            right = [[0]*count for _ in range(9)]
            for middle in range(9):
                left[middle][groups[original]] = (columns[original] >> middle) & 1
            for retained_index, old in enumerate(retained):
                right[retained_index][groups[old]] ^= (columns[original] >> retained_index) & 1
            assert left == right
            original_polynomials.append(bits(v for row in left for v in row))
            dense_coefficients += 9*count
            for middle_coordinate, third_coordinate in product(range(4), repeat=2):
                left_embedding = sum(v << ((4*middle+middle_coordinate)*(4*count)+4*c+third_coordinate)
                                     for middle, row in enumerate(left) for c, v in enumerate(row))
                right_embedding = sum(v << ((4*middle+middle_coordinate)*(4*count)+4*c+third_coordinate)
                                      for middle, row in enumerate(right) for c, v in enumerate(row))
                assert left_embedding == right_embedding
        assert original_polynomials == record['all10_generic_bilinear_Psi_coefficient_images']
    assert dense_coefficients == 332100
    return dense_coefficients


def multiplicities_and_supports(data, allowed):
    partitions = data['all42_original_middle_multiplicity_partitions']
    assert len(partitions) == 42
    assert {tuple(record['multiplicity_partition']) for record in partitions} == set(partition_set(10))
    for record in partitions:
        part = record['multiplicity_partition']
        relations, offset = [], 0
        for size in part:
            relations.extend((1 << offset) ^ (1 << (offset+j)) for j in range(1, size))
            offset += size
        assert offset == 10 and relations == record['independent_supported_even_pair_words']
        assert rank(relations) == record['relation_rank'] == 10-len(part)
        assert record['compatible_with_one_dimensional_kernel'] == (len(relations) <= 1)
    assert sum(r['compatible_with_one_dimensional_kernel'] for r in partitions) == 2
    controls = data['all3003_positive_distinct_ten_support_and_quotient_controls']
    indexed = {tuple(record['all10_distinct_original_middle_B']): record for record in controls}
    assert len(controls) == len(indexed) == 3003
    actual_quotients = complete_words = changed_bases = 0
    for descending in combinations(range(15, 0, -1), 10):
        B = tuple(sorted(descending))
        record = indexed[B]
        line = tuple(record['positive_forbidden_line'])
        assert len(set(line)) == 3 and set(line) <= set(B) and select(line, 7) == 0 and line not in allowed
        delta = sum(1 << B.index(b) for b in line)
        assert delta == record['same_original_zero_triple_word']
        D = kernel_set(B)
        assert rank(B) == 4 and len(D) == 64 and delta in D
        own_basis = descending_basis(D)
        primary_basis = record['full_old_D6_basis']
        assert len(primary_basis) == rank(primary_basis) == len(own_basis) == 6
        assert span(primary_basis) == D
        changed_bases += own_basis != primary_basis
        branches = record['all3_restricted_quotient_checks']
        assert len(branches) == 3 and {b['deleted_original_slot'] for b in branches} == {
            i for i in range(10) if delta >> i & 1}
        for branch in branches:
            k = branch['deleted_original_slot']
            retained = tuple(b for i, b in enumerate(B) if i != k)
            assert branch['retained_original_middle_B'] == list(retained)
            assert len(set(retained)) == 9 and rank(retained) == 4
            new_D = kernel_set(retained)
            assert len(new_D) == 32
            assert len(branch['new_full_D5_basis']) == rank(branch['new_full_D5_basis']) == 5
            assert span(branch['new_full_D5_basis']) == new_D
            assert branch['images_of_old_D6_basis'] == [quotient(d, delta, k) for d in primary_basis]
            images = set()
            for d in D:
                image = quotient(d, delta, k)
                assert image in new_D and (image == 0) == (d in {0, delta})
                assert select(B, d) == select(retained, image) == 0
                images.add(image)
                complete_words += 1
            assert images == new_D and branch['quotient_rank'] == 5 and branch['coefficient_kernel'] == [delta]
            actual_quotients += 1
    assert actual_quotients == 9009 and complete_words == 576576
    assert changed_bases == 3003
    return actual_quotients, complete_words, changed_bases


def main():
    started = time.monotonic()
    data = json.loads((H/'data.json').read_text())
    dependencies, child, primary = authenticate(data)
    allowed, own_masks = matrix_and_readouts(data, child)
    dense = universal_maps(data)
    actual, words, changed = multiplicities_and_supports(data, allowed)
    expected = dict(scalar_matrices=32, ranktwo_middle_lines=13, multiplicity_partitions=42,
        zero_pair_readouts=15, zero_triple_readouts=210, positive_C_difference_XOR_masks=1740,
        full_C_difference_coefficients=20640, pair_slot_quotients=90, triple_slot_quotients=360,
        generic_full_bilinear_coefficient_identities=72000, ten_distinct_supports=3003,
        positive_forbidden_line_witnesses=3003, actual_distinct_triple_quotients=9009,
        complete_original_D6_word_checks=576576)
    assert data['exact_counts'] == primary['exact_counts'] == expected
    assert data['field'] == 'F2' and data['complete_pure_ten_relation_map_obstruction']
    for name in ['even_kernel_hypothesis_used', 'arbitrary_original_C_assignment_enumeration',
                 'child_negative_executed', 'full_global_tensor_factor_merge_or_deletion',
                 'actual_physical_sl3_application_complete', 'intrinsic_rank_or_whole_J2_H10_global_or_extension_claim',
                 'actual_Lean_or_production_admission']:
        assert data[name] is False
    for name, digest in ANCHORS.items():
        assert sha(H/name) == digest, name
    for path, digest in dependencies.items():
        assert sha(ROOT/path) == digest, path
    result = dict(status='INDEPENDENT_PURE_BINARY_TEN_TO_NINE_COMPLETE_ORIGINAL_COEFFICIENT_QUOTIENT_PASS',
        audit_source_sha256=sha(__file__), subject_hashes=ANCHORS,
        ordinary_complete_payload_receipt_sha256=ORDINARY_SHA,
        completed_child_parent_sha256='8874775c7841e3e084047830c194163b5e148ff0ce21355fe1281390e7cbf11e',
        exact_counts=expected, independent_dense_bilinear_scalar_coefficients=dense,
        full_universal_coefficient_word_checks=450*1024,
        independently_rebuilt_actual_D6_bases_changed=changed,
        independently_constructed_positive_C_difference_masks=own_masks,
        no_even_coefficient_kernel_premise=True, all_original_zero_and_repeated_third_columns_retained=True,
        child_or_subject_code_import_execution_or_C_assignment_search=False,
        full_original_tensor_factor_merge_or_deletion=False,
        physical_sl3_J2_H10_intrinsic_rank_Lean_admission_global_or_extension_claim=False,
        all_frozen_bytes_preserved=True, compiler_solver_or_protected_runtime_calls=0,
        seconds=time.monotonic()-started)
    destination = H/'independent_verification.json'
    assert not destination.exists()
    destination.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
