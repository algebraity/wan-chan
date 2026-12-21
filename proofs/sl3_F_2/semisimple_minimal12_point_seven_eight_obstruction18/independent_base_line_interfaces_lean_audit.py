"""Read-only source/artifact and literal full-coordinate interface audit.

No compiler, generator, producer, solver or existing worker is invoked.
The original 150 base domains and refined 150 line domains remain distinct.
"""
from pathlib import Path
import ast
import hashlib
import json
import re
import time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT/'lean/sl3_F_2'/H.name
SUBJECTS = {
    'base_constraint_zero_rows_encoded_verification.json': '0ea848745604326dd2a73460a589e4699de04dfd1e979e9b63dd25ce10f1899e',
    'line_mode_factorizations_verification.json': '4c79d507ecd975b5e80f5abca507bbe72a4c16222a50751bd3f0be9abaf3cffc',
    'actual_line_mode_choices_verification.json': '996c417f502cd743d7880a69dcd51ef86ab4c7764b57fc65bfc4dc0cb0d62611',
}
DOCS = ['ENCODED_BASE_CONSTRAINT_ZERO_ROWS_COMPLETED_LEAN_SEMANTICS.md',
        'LINE_MODE_FULL_FACTORIZATIONS_COMPLETED_LEAN_SEMANTICS.md',
        'ACTUAL_LINE_MODE_CHOICES_COMPLETED_LEAN_SEMANTICS.md']
STD = {'Classical.choice', 'Quot.sound', 'propext'}
OLD6 = STD | {'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1',
              'Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1',
              'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}


def sha(path):
    digest = hashlib.sha256()
    with Path(path).open('rb') as source:
        for block in iter(lambda: source.read(1 << 20), b''):
            digest.update(block)
    return digest.hexdigest()


def literal_array(text, name):
    raw = re.search(r'^def '+re.escape(name)+r'\b[^\n]*:=\s*(!\[[^\n]*\])$', text, re.M)[1]
    return ast.literal_eval(raw.replace('!', ''))


def packed_rows(text, name, count, width):
    value = int(re.search(r'^def '+re.escape(name)+r'\s*:\s*ℕ\s*:=\s*(0x[0-9a-f]+)$', text, re.M)[1], 16)
    assert value < 1 << (8*count*width)
    return [[(value >> (8*(width*d+j))) & 255 for j in range(width)] for d in range(count)]


def select(word, rows):
    answer = 0
    for j, row in enumerate(rows):
        if word >> j & 1:
            answer ^= row
    return answer


def dot(left, right):
    return (left & right).bit_count() % 2


def main():
    started = time.monotonic()
    pins, subjects, gates, source_cache = {}, [], {}, {}

    def pin(path, digest):
        key = str(path)
        if key not in pins:
            assert sha(ROOT/path) == digest, key
            pins[key] = digest
        else:
            assert pins[key] == digest, key

    def source(path):
        if path not in source_cache:
            source_cache[path] = (ROOT/path).read_text()
        return source_cache[path]

    for name in DOCS:
        pin((H/name).relative_to(ROOT), sha(H/name))
    triples = 0
    for name, digest in SUBJECTS.items():
        path = L/name
        pin(path.relative_to(ROOT), digest)
        receipt = json.loads(path.read_text())
        subjects.append(receipt)
        assert receipt['new_native_premises'] == 0 and receipt['fresh_sources_compiled'] == 1
        assert receipt['solver_calls'] == 0 and receipt['production_changed'] is False
        assert receipt['whole_point7_8_proved'] is False and receipt['global_rank_claim'] is None
        assert receipt['extension_field_tensor_rank_claim'] is False
        for key, table in receipt.items():
            if key.endswith('hashes') and isinstance(table, dict):
                for filename, digest in table.items():
                    if isinstance(digest, str) and re.fullmatch('[0-9a-f]{64}', digest):
                        pin(Path(filename), digest)
        actual_gates = {}
        for filename, record in receipt['rebuilt_objects_and_logs'].items():
            triples += 1
            pin(Path(filename), record['source_sha256'])
            pin(Path(record['olean_path']), record['olean_sha256'])
            pin(Path(record['log_path']), record['log_sha256'])
            text = source(filename)
            log = (ROOT/record['log_path']).read_text()
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b', text)
            assert 'error:' not in log and 'sorryAx' not in log
            found = {label: sorted(v.strip() for v in raw.split(',') if v.strip()) for label, raw in
                     re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
            for label in re.findall(r"'([^']+)' does not depend on any axioms", log):
                assert label not in found
                found[label] = []
            assert set(found) == set(re.findall(r'#print axioms ([\w.]+)', text))
            assert not set(found) & set(actual_gates)
            actual_gates.update(found)
            for axioms in found.values():
                assert set(axioms) <= STD or set(axioms) == OLD6
        assert actual_gates == receipt['exact_public_axiom_gates']
        assert not set(gates) & set(actual_gates)
        gates.update(actual_gates)
        todo = list(receipt['rebuilt_objects_and_logs'])
        closure = set()
        while todo:
            key = todo.pop()
            if key in closure:
                continue
            closure.add(key)
            for module in re.findall(r'^import ([\w.]+)$', source(key), re.M):
                path = Path('lean')/Path(*module.split('.')).with_suffix('.lean')
                if (ROOT/path).is_file():
                    todo.append(str(path))
        assert closure == set(receipt['formal_source_hashes'])
    base, line, choice = subjects
    assert [len(d['formal_source_hashes']) for d in subjects] == [9437, 9993, 9993]
    assert [len(d['inherited_dependency_olean_hashes']) for d in subjects] == [9436, 9991, 9992]
    assert triples == 4 and line['reused_successful_source_objects'] == 1
    assert len(gates) == 15 and sum(set(v) == OLD6 for v in gates.values()) == 1
    assert base['same_full_original_vector_retained'] and base['all150_basis_constraint_pairings_checked']
    assert line['same_original_full_factor_constraints_retained']
    assert line['all150_full_8_coordinate_I_BL_RC_factorizations_checked']
    assert choice['same_original_selected_slots_and_full_factors_retained']
    assert choice['FLAG6_both_nonzero_codes'] and choice['FLAG7_one_proved_code_opposite_side_unrestricted']

    base_text = (L/'BaseDomainData.lean').read_text()
    old_basis = literal_array(base_text, 'basisRows')
    old_constraints = literal_array(base_text, 'constraintsRows')
    old_contexts = literal_array(base_text, 'contextTable')
    offsets = literal_array(base_text, 'contextOffset')
    zero_text = (L/'BaseConstraintZeroRowsEncoded.lean').read_text()
    old_B = packed_rows(zero_text, 'baseOrthogonalBRowsPacked', 150, 8)
    base_entries = base_pairings = 0
    for d in range(150):
        for a in range(7):
            for i in range(8):
                assert ((old_B[d][i] >> a) & 1) == ((old_basis[d][a] >> i) & 1)
                base_entries += 1
            for j in range(8):
                assert dot(old_basis[d][a], old_constraints[d][j]) == 0
                base_pairings += 1
        for j in range(8):
            assert select(old_constraints[d][j], old_B[d]) == 0
    assert base_entries == base_pairings == 8400

    text = (L/'LineModeData.lean').read_text()
    original_C = packed_rows(text, 'lineOriginalConstraintRowsPacked', 150, 8)
    refined_basis = packed_rows(text, 'lineBasisRowsPacked', 150, 7)
    refined_B = packed_rows(text, 'lineBRowCodesPacked', 150, 8)
    refined_L = packed_rows(text, 'lineLRowCodesPacked', 150, 7)
    refined_R = packed_rows(text, 'lineRRowCodesPacked', 150, 8)
    refined_C = packed_rows(text, 'lineCRowCodesPacked', 150, 8)
    assert original_C == old_constraints
    entries = matrix_entries = full_vectors = 0
    for d in range(150):
        for a in range(7):
            for i in range(8):
                assert ((refined_B[d][i] >> a) & 1) == ((refined_basis[d][a] >> i) & 1)
                entries += 1
        for i in range(8):
            row = select(refined_B[d][i], refined_L[d]) ^ select(refined_R[d][i], refined_C[d])
            for j in range(8):
                assert ((row >> j) & 1) == int(i == j)
                matrix_entries += 1
        span = {select(word, refined_basis[d]) for word in range(128)}
        for vector in range(256):
            assert (vector in span) == all(dot(row, vector) == 0 for row in refined_C[d])
            full_vectors += 1
    assert entries == 8400 and matrix_entries == 9600 and full_vectors == 38400
    different_domains = sum(old_basis[d] != refined_basis[d] for d in range(150))
    assert different_domains > 0

    remaining = (L/'ActualRemaining15.lean').read_text()
    profiles = literal_array(remaining, 'remainingProfile')
    near = literal_array(remaining, 'remainingNearValue')
    context = literal_array(text, 'caseBaseContextRows')
    for k, side, slot in product_range(15, 2, 12):
        assert context[k][side][slot] == old_contexts[offsets[profiles[k]]+near[k]][side][slot]
    assert len(context) == 15
    representatives = literal_array((L/'Finite14Normalization.lean').read_text(), 'representativeProfiles14')
    local_points = literal_array(text, 'triggerLocalPoint')
    point_indices = literal_array(text, 'triggerPointIndex')
    weights = literal_array(text, 'triggerWeight')
    W = [1, 4, 64, 128]
    physical_points = [1, 4, 69]
    active_slots = nonzero_triggers = 0
    for k, j in product_range(15, 3):
        weight = weights[k][j]
        if weight:
            assert weight in [6, 7]
            assert select(local_points[k][j], W) == physical_points[point_indices[k][j]]
            active = [slot for slot, q in enumerate(representatives[profiles[k]]) if dot(q+1, local_points[k][j])]
            assert len(active) == weight
            active_slots += len(active)
            nonzero_triggers += 1
    choices_text = (L/'ActualLineModeChoices.lean').read_text()
    for fragment in ['(triggerWeight k j=0 → a=0 ∧ c=0)',
                     '(triggerWeight k j=6 → a≠0 ∧ c≠0)',
                     '(triggerWeight k j=7 → (a≠0 ∧ c=0) ∨ (a=0 ∧ c≠0))',
                     '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)',
                     '(hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0)',
                     'actual_sem12_literal_FLAG_six_lines hr D hD hl',
                     'actual_sem12_literal_FLAG_seven_line hr D hD hl',
                     'fun _ _=>Or.inl rfl']:
        assert fragment in choices_text, fragment
    for path, digest in pins.items():
        assert sha(ROOT/path) == digest, path
    result = dict(status='INDEPENDENT_ORIGINAL_BASE_ZERO_ROWS_REFINED_FULL_LINE_FACTORIZATIONS_AND_ACTUAL_FLAG_CODES_LEAN_PASS',
        audit_source_sha256=sha(__file__), subject_receipt_hashes=SUBJECTS,
        authenticated_unique_file_pins=len(pins), exact_source_closures=[9437, 9993, 9993],
        inherited_object_counts=[9436, 9991, 9992], accepted_source_object_log_triples=4,
        new_compiled_sources=3, retained_successful_data_objects_reused=1,
        exact_public_gates=15, gates_using_only_standard_axioms=14,
        actual_gate_inherited_exact_old_axioms=sorted(OLD6), new_native_premises=0,
        original_base_B_scalar_entries=base_entries, original_base_constraint_pairings=base_pairings,
        unchanged_original_constraint_rows=1200, refined_full_line_B_scalar_entries=entries,
        refined_full_identity_scalar_entries=matrix_entries, refined_full_eight_vector_span_tests=full_vectors,
        original_base_and_refined_line_basis_tables_differ_at=different_domains,
        exact_same_original_remaining_base_addresses=360,
        all_actual_trigger_positions_checked=45, nonzero_FLAG_triggers=nonzero_triggers,
        original_positive_trigger_slot_evaluations=active_slots,
        FLAG7_exactly_one_proved_code_other_side_unrestricted=True,
        original_embedding_full_factors_profiles_and_outside_vanishing_retained=True,
        finite5670_capacity_rejections_266_literal_applications_and_whole7_8_not_claimed=True,
        compiler_producer_exporter_solver_and_worker_calls=0,
        all_frozen_bytes_preserved=True, global_extension_or_production_claim=False,
        seconds=time.monotonic()-started)
    output = H/'independent_base_line_interfaces_lean_audit.json'
    assert not output.exists()
    output.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


def product_range(*lengths):
    if not lengths:
        yield ()
    else:
        for value in range(lengths[0]):
            for tail in product_range(*lengths[1:]):
                yield (value,)+tail


if __name__ == '__main__':
    main()
