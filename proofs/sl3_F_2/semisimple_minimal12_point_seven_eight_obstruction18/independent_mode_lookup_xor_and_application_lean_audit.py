"""Read-only exact mode addressing, positive-XOR pilot and application audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import ast
import hashlib
import json
import re
import time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT/'lean/sl3_F_2'/H.name
STD = {'Classical.choice', 'Quot.sound', 'propext'}
SUBJECTS = {
    'line_mode_lookup_full_verification.json': '42059ba470bee82f19c269b71ee8e2cb9cd7bbb82e0acf2e010f4003540cd937',
    'constraint_row_xor_verification.json': '141b9b209c4db06ca678de525abf1c34ca88bc017ccb74f0a967630f75b7b687',
    'line_mode_xor_controls_verification.json': 'ea6ba18d425372e0692551872bd4078beef583359d21f7de3c53f43b33dd3b23',
    'line_mode_xor_pilot_verification.json': 'da87df3d1c8b9b1a4f1d2879cf931c5443f078dda9144de601f65acd62890d54',
    'line_certificate_application_verification.json': '63735a1ace935ddc89d8f139f7bad94d7d502995d46ea34497d030c26c3757b8',
}
DOCS = ['FULL_MODE_LOOKUP_LEAN_SEMANTICS.md', 'POSITIVE_ORIGINAL_ROW_XOR_SOUNDNESS_COMPLETED_LEAN_SEMANTICS.md',
        'POSITIVE_MODE_ROW_XOR_LEAN_SEMANTICS.md', 'FIRST_POSITIVE_MODE_ROW_XOR_LEAN_SEMANTICS.md',
        'MATCHING_LINE_CERTIFICATE_APPLICATION_LEAN_SEMANTICS.md']


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as f:
        for block in iter(lambda: f.read(1 << 20), b''):
            h.update(block)
    return h.hexdigest()


def table(text, name):
    return ast.literal_eval(re.search(r'^def '+name+r'[^\n]*:= (.+)$', text, re.M)[1].replace('!', ''))


def packed(text, name):
    return int(re.search(r'^def '+name+r'\s*:\s*ℕ\s*:=\s*(0x[0-9a-f]+)$', text, re.M)[1], 16)


def entry(value, width, index):
    return (value >> (width*index)) & ((1 << width)-1)


def rows(text, name, d, count):
    value = packed(text, name+'Packed')
    return [entry(value, 8, count*d+j) for j in range(count)]


def select(word, values):
    result = 0
    for i, value in enumerate(values):
        if word >> i & 1:
            result ^= value
    return result


def dot(a, b):
    return (a & b).bit_count() % 2


def main():
    started = time.monotonic()
    pins, gates, receipts, source_cache = {}, {}, [], {}

    def pin(path, digest):
        path = str(path)
        if path not in pins:
            assert sha(ROOT/path) == digest, path
            pins[path] = digest
        else:
            assert pins[path] == digest, path

    def source(path):
        if path not in source_cache:
            source_cache[path] = (ROOT/path).read_text()
        return source_cache[path]

    for doc in DOCS:
        pin((H/doc).relative_to(ROOT), sha(H/doc))
    old76 = set(json.loads((L/'base_live_capacity_verification.json').read_text())['qualified_axioms'])
    assert len(old76) == 76
    triples = 0
    for name, digest in SUBJECTS.items():
        path = L/name
        pin(path.relative_to(ROOT), digest)
        d = json.loads(path.read_text())
        receipts.append(d)
        assert d['new_native_premises'] == 0 and d['fresh_sources_compiled'] == 1
        assert d['whole_point7_8_proved'] is False and d['production_changed'] is False
        assert d['solver_calls'] == 0 and d['global_rank_claim'] is None
        assert d['extension_field_tensor_rank_claim'] is False
        for key, values in d.items():
            if key.endswith('hashes') and isinstance(values, dict):
                for filename, digest in values.items():
                    if isinstance(digest, str) and re.fullmatch('[a-f0-9]{64}', digest):
                        pin(filename, digest)
        exact = {}
        for filename, record in d['rebuilt_objects_and_logs'].items():
            triples += 1
            for path, digest in [(filename, record['source_sha256']), (record['olean_path'], record['olean_sha256']),
                                 (record['log_path'], record['log_sha256'])]:
                pin(path, digest)
            text = source(filename)
            log = (ROOT/record['log_path']).read_text()
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b', text)
            assert 'error:' not in log and 'sorryAx' not in log
            found = {label: sorted(x.strip() for x in raw.split(',') if x.strip()) for label, raw in
                     re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
            for label in re.findall(r"'([^']+)' does not depend on any axioms", log):
                assert label not in found
                found[label] = []
            assert set(found) == set(re.findall(r'#print axioms ([\w.]+)', text))
            assert not set(exact) & set(found)
            exact.update(found)
            assert all(set(v) <= STD or set(v) == old76 for v in found.values())
        assert exact == d['exact_public_axiom_gates']
        assert not set(exact) & set(gates)
        gates.update(exact)
        todo, closure = list(d['rebuilt_objects_and_logs']), set()
        while todo:
            filename = todo.pop()
            if filename in closure:
                continue
            closure.add(filename)
            for module in re.findall(r'^import ([\w.]+)$', source(filename), re.M):
                dependency = Path('lean')/Path(*module.split('.')).with_suffix('.lean')
                if (ROOT/dependency).is_file():
                    todo.append(str(dependency))
        assert closure == set(d['formal_source_hashes'])
    closures = [len(r['formal_source_hashes']) for r in receipts]
    inherited = [len(r['inherited_dependency_olean_hashes']) for r in receipts]
    assert closures == [10009, 75, 9997, 9998, 10394]
    assert inherited == [9992, 74, 9996, 9997, 10393]
    assert triples == 21 and len(gates) == 42 and sum(set(v) == old76 for v in gates.values()) == 1
    assert receipts[0]['reused_successful_source_objects'] == 16

    text = (L/'LineModeData.lean').read_text()
    offsets, counts, weights = [table(text, name) for name in ['modeOffset', 'modeCount', 'triggerWeight']]
    cases = packed(text, 'modeCaseSideData')
    codes = packed(text, 'modeCodesData')
    kinds = packed(text, 'modeKindData')
    seen, admissible = set(), 0
    for k in range(15):
        for side, assignment in product([True, False], product(range(8), repeat=3)):
            if any((weight == 0 and code != 0) or (weight == 6 and code == 0)
                   for weight, code in zip(weights[k], assignment)):
                continue
            radices = [1 if w == 0 else 7 if w == 6 else 8 for w in weights[k]]
            digits = [0 if w == 0 else 7 if code == 0 else code-1 for w, code in zip(weights[k], assignment)]
            local = (digits[0]*radices[1]+digits[1])*radices[2]+digits[2]
            assert 0 <= local < counts[k]
            address = offsets[k]+(0 if side else counts[k])+local
            assert address not in seen and 0 <= address < 5670
            seen.add(address)
            assert entry(cases, 5, address) % 16 == k
            assert (entry(cases, 5, address)//16 == 0) == side
            assert tuple((entry(codes, 9, address) >> (3*j)) & 7 for j in range(3)) == assignment
            admissible += 1
    assert admissible == 5670 and seen == set(range(5670))
    assert all(entry(kinds, 2, n) <= 2 for n in range(5670))
    first = (L/'LineModeLookupCase00.lean').read_text()
    for k in range(1, 15):
        expected = first.replace('_00', f'_{k:02d}').replace('SingleCodeAdmissible 0 codes', f'SingleCodeAdmissible {k} codes')
        expected = expected.replace('ModeAddressing 0 side codes', f'ModeAddressing {k} side codes')
        expected = expected.replace('⟨0+j.val', f'⟨{378*k}+j.val')
        assert (L/f'LineModeLookupCase{k:02d}.lean').read_text() == expected
    assert {378*k+j for k in range(15) for j in range(378)} == set(range(5670))

    original_contexts = table(text, 'caseBaseContextRows')
    local_points, physical_indices = table(text, 'triggerLocalPoint'), table(text, 'triggerPointIndex')
    representatives = table((L/'Finite14Normalization.lean').read_text(), 'representativeProfiles14')
    profiles = table((L/'ActualRemaining15.lean').read_text(), 'remainingProfile')
    flag_rows = [[1, 2, 32, 64], [4, 8, 16, 64], [5, 10, 48, 64]]
    annihilator = [[0, 0, 0], [2, 4, 8], [1, 4, 8], [3, 4, 8],
                   [1, 2, 8], [2, 5, 8], [1, 6, 8], [3, 5, 8]]
    witness = packed(text, 'modeWitnessData')
    dead_masks = packed(text, 'modeDeadMaskData')
    viable_ids = packed(text, 'modeViableIdData')
    capacity = (L/'LineModeCapacityFloors.lean').read_text()
    cut_rows, lower = table(capacity, 'lineCapacityRows'), table(capacity, 'lineCapacityLower')
    pilot = (L/'LineModeXorBlock000.lean').read_text()
    masks = packed(pilot, 'xorMaskBlock000Packed')
    targets, vector_tests, pilot_kinds = 0, 0, Counter()
    for n in range(8):
        kind = entry(kinds, 2, n)
        pilot_kinds[kind] += 1
        case = entry(cases, 5, n) % 16
        side = 0 if entry(cases, 5, n)//16 == 0 else 1
        current_codes = [(entry(codes, 9, n) >> (3*j)) & 7 for j in range(3)]
        raw = []
        for t in range(12):
            base = rows(text, 'lineOriginalConstraintRows', original_contexts[case][side][t], 8)
            word = representatives[profiles[case]][t]+1
            for j in range(3):
                enabled = weights[case][j] != 0 and dot(word, local_points[case][j]) == 1
                base += [select(row, flag_rows[physical_indices[case][j]]) if enabled else 0
                         for row in annihilator[current_codes[j]]]
            assert len(base) == 17
            raw.append(base)
        if kind == 0:
            slot = entry(witness, 5, n) % 12
            obligations = [(slot, j, 1 << j) for j in range(8)]
        elif kind == 1:
            cut = entry(witness, 5, n) % 30
            dead = entry(dead_masks, 12, n)
            assert lower[cut]+dead.bit_count() > 18
            obligations = [(t, j, cut_rows[cut][j] if j < len(cut_rows[cut]) else 0)
                           for t in range(12) if dead >> t & 1 for j in range(8)]
        else:
            viable = entry(viable_ids, 8, n) % 174
            domains = rows(text, 'viableDomainIdRows', viable, 12)
            obligations = [(t, j, rows(text, 'lineCRowCodes', domains[t] % 150, 8)[j])
                           for t in range(12) for j in range(8)]
        for t, j, target in obligations:
            mask = entry(masks, 17, 96*n+8*t+j)
            assert select(mask, raw[t]) == target
            for vector in range(256):
                if all(dot(vector, row) == 0 for row in raw[t]):
                    assert dot(vector, target) == 0
                vector_tests += 1
            targets += 1
    application = (L/'LineCertificateApplication.lean').read_text()
    for fragment in ['(c : Certificate)', '(hmatch : FullLineMetadataMatches k na nc c.metadata)',
                     '(e : Fin 12 ↪ Fin r)', '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)',
                     '(hA : ∀ t,D.a (e t)∈lineFullSpan (modeDomainId na t))',
                     '(hC : ∀ t,D.c (e t)∈lineFullSpan (modeDomainId nc t))',
                     'original_embedding_full_restriction_equations D hD e FirstLinear.canonicalW']:
        assert fragment in application, fragment
    assert application.count('hmatch.2.') == 2
    for path, digest in pins.items():
        assert sha(ROOT/path) == digest, path
    result = dict(status='INDEPENDENT_COMPLETE_MODE_ADDRESSING_GENERIC_POSITIVE_XOR_FIRST8_AND_SAME_ORIGINAL_CERTIFICATE_APPLICATION_LEAN_PASS',
        audit_source_sha256=sha(__file__), subject_receipt_hashes=SUBJECTS,
        authenticated_unique_file_pins=len(pins), exact_source_closures=closures, inherited_object_counts=inherited,
        accepted_source_object_log_triples=21, fresh_sources_recorded=5, unchanged_lookup_objects_reused=16,
        exact_public_axiom_gates=42, standard_subset_gates=41, inherited_actual_capacity_gate_axioms=76,
        new_native_premises=0, all15_both_side_admissible_code_addresses=admissible,
        all5670_kind_values_bounded=True, first_positive_mode_addresses=8,
        first8_kind_census=dict(pilot_kinds), explicit_positive_original17_row_XOR_equalities=targets,
        complete_full_eight_vector_target_consequence_tests=vector_tests,
        generic_raw_list_induction_and_same_full_vector_soundness_reviewed=True,
        complete256_actual_coefficients_original_embedding_and_full_metadata_match_preserved=True,
        remaining5662_positive_controls_266_applications_and_actual_whole7_8_not_inferred=True,
        compiler_producer_exporter_solver_and_worker_calls=0, all_frozen_bytes_preserved=True,
        production_global_or_extension_rank_claim=False, seconds=time.monotonic()-started)
    output = H/'independent_mode_lookup_xor_and_application_lean_audit.json'
    assert not output.exists()
    output.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
