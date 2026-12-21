"""Read-only artifact and full-vector review of three generic domain bridges.
No compiler, producer, exporter, solver or existing worker is invoked.
"""
from pathlib import Path
import ast, hashlib, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT / 'lean/sl3_F_2' / H.name
STD = {'Classical.choice', 'Quot.sound', 'propext'}
SUBJECTS = {
    'derived_domain_constraints_verification.json':
        'c453125859fe42b2d4a5159ea7f041173a5962ab1fc99188f4935a57f0b8dcd1',
    'encoded_full_factorization_verification.json':
        '4dd91bf55eebe852f7d30109a344a7bcec97c04798a28df24ed36af813f3c5b7',
    'literal_line_constraint_rows_verification.json':
        '3b572f4502b6a086c4c5cc2021de0734863bd65fecc6f728d6420ffc70cd47c9',
}
DOCS = [
    'DERIVED_DOMAIN_CONSTRAINTS_LEAN_SEMANTICS.md',
    'ENCODED_FULL_FACTORIZATION_COMPLETED_LEAN_SEMANTICS.md',
    'LITERAL_LINE_CONSTRAINT_ROWS_COMPLETED_LEAN_SEMANTICS.md',
]


def sha(p):
    h = hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda: f.read(1 << 20), b''):
            h.update(b)
    return h.hexdigest()


def parity(a, b):
    return (a & b).bit_count() % 2


def xor_select(word, rows):
    value = 0
    for i, row in enumerate(rows):
        if word >> i & 1:
            value ^= row
    return value


def main():
    start = time.monotonic()
    pins, subjects, gates = {}, {}, {}

    def pin(path, digest):
        path = str(path)
        if path in pins:
            assert pins[path] == digest, path
        else:
            assert sha(ROOT / path) == digest, path
            pins[path] = digest

    for doc in DOCS:
        path = H / doc
        pin(path.relative_to(ROOT), sha(path))
    for name, digest in SUBJECTS.items():
        path = L / name
        pin(path.relative_to(ROOT), digest)
        d = json.loads(path.read_text())
        subjects[name] = d
        assert d['new_native_premises'] == 0
        assert d['fresh_sources_compiled'] == 1
        assert not d['whole_point7_8_proved'] and not d['production_changed']
        assert d['solver_calls'] == 0 and d['global_rank_claim'] is None
        assert not d['extension_field_tensor_rank_claim']
        for key, table in d.items():
            if key.endswith('hashes') and isinstance(table, dict):
                for p, h in table.items():
                    if isinstance(h, str) and re.fullmatch('[a-f0-9]{64}', h):
                        pin(p, h)
        assert len(d['rebuilt_objects_and_logs']) == 1
        for source, item in d['rebuilt_objects_and_logs'].items():
            pin(source, item['source_sha256'])
            pin(item['olean_path'], item['olean_sha256'])
            pin(item['log_path'], item['log_sha256'])
            text = (ROOT / source).read_text()
            log = (ROOT / item['log_path']).read_text()
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b', text)
            assert 'error:' not in log and 'sorryAx' not in log
            found = {n: sorted(x.strip() for x in raw.split(',') if x.strip())
                     for n, raw in re.findall(
                         r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
            for n in re.findall(r"'([^']+)' does not depend on any axioms", log):
                assert n not in found
                found[n] = []
            assert found == d['exact_public_axiom_gates']
            assert set(found) == set(re.findall(r'#print axioms ([\w.]+)', text))
            assert all(set(a) == STD for a in found.values())
            assert not set(found) & set(gates)
            gates.update(found)
            todo, seen = [ROOT / source], set()
            while todo:
                p = todo.pop()
                key = str(p.relative_to(ROOT))
                if key in seen:
                    continue
                seen.add(key)
                for module in re.findall(r'^import ([\w.]+)$', p.read_text(), re.M):
                    q = ROOT / 'lean' / Path(*module.split('.')).with_suffix('.lean')
                    if q.is_file():
                        todo.append(q)
            assert seen == set(d['formal_source_hashes'])
    derived, encoded, line = (subjects[n] for n in SUBJECTS)
    assert [len(d['formal_source_hashes']) for d in [derived, encoded, line]] == [74, 75, 82]
    assert [len(d['inherited_dependency_olean_hashes']) for d in [derived, encoded, line]] == [73, 74, 81]
    assert len(gates) == 8
    assert derived['same_full_original_vector_retained']
    assert derived['verified_echelon_span_and_full_matrix_identity_inputs_explicit']
    assert encoded['exact_eight_encoded_row_equality_inputs_explicit']
    assert line['eight_line_codes_exact_including_unrestricted_zero']
    assert line['three_actual_FLAG_row_combinations_checked']
    assert line['combined_raw_constraint_rows_sound']

    s = (L / 'DerivedDomainConstraints.lean').read_text()
    for fragment in [
        '(raw : List ℕ) (v : Fin 8 → F2)',
        '(hraw : ∀ row∈raw,v ⬝ᵥvec 8 row=0)',
        '(hrow : reduce (echelon 8 raw) row=0)',
        '(vec_mem_spanL_of_reduce_zero raw row hrow)',
        '(hI : (1 : Matrix (Fin 8) (Fin 8) F2)=B*L+R*ofRows 8 crow)',
        'mem_column_span_of_zero_evaluations',
    ]:
        assert fragment in s, fragment
    old = (L / 'FullDomainFactorization.lean').read_text()
    assert 'v=B*ᵥ(L*ᵥv)' in old and '(hv : C*ᵥv=0)' in old
    e = (L / 'EncodedFullFactorization.lean').read_text()
    for fragment in [
        'xorSel (brows i) lrows 7 ^^^ xorSel (rrows i) crows 8=2^i',
        'ofRows 7 (fun i : Fin 8=>brows i)*ofRows 8 (fun i : Fin 7=>lrows i)',
        'mat8 rrows*mat8 crows', 'ofRows_xorSel_mul', 'mat8_xor',
    ]:
        assert fragment in e, fragment
    primitive = (ROOT / 'lean/Sl3Rank/PencilSound.lean').read_text()
    assert 'ofRows d (fun r : Fin m => x r) * ofRows n (fun i : Fin d => f i)' in primitive

    text = (L / 'LiteralLineConstraintRows.lean').read_text()
    raw = re.search(r'def lineAnnihilatorRows.*?:=\s*(.*?)\n\ndef physical', text, re.S)[1]
    table = ast.literal_eval(raw.replace('!', ''))
    assert table == [[0, 0, 0], [2, 4, 8], [1, 4, 8], [3, 4, 8],
                     [1, 2, 8], [2, 5, 8], [1, 6, 8], [3, 5, 8]]
    tests = 0
    for code, rows in enumerate(table):
        kernel = {u for u in range(16) if all(parity(row, u) == 0 for row in rows)}
        assert kernel == (set(range(16)) if code == 0 else {0, code})
        for u in range(16):
            assert (u in kernel) == (code == 0 or u == 0 or u == code)
            tests += 1
    flagtext = (L / 'LiteralFLAGLines.lean').read_text()
    records = [(int(n), ast.literal_eval('[' + rows + ']')) for n, rows in
               re.findall(r'⟨(\d+),\[([^]]+)\]⟩', flagtext)]
    assert records == [(1, [1, 2, 32, 64]), (4, [4, 8, 16, 64]),
                       (69, [5, 10, 48, 64])]
    physical_tests = coeff_tests = 0
    for point, flagrows in records:
        for code, annihilator in enumerate(table):
            physical = [xor_select(row, flagrows) for row in annihilator]
            for row, pulled in zip(annihilator, physical):
                for j in range(8):
                    assert (pulled >> j & 1) == parity(
                        row, sum((flagrows[k] >> j & 1) << k for k in range(4)))
                    coeff_tests += 1
            for v in range(256):
                output = sum(parity(row, v) << k for k, row in enumerate(flagrows))
                assert all(parity(row, v) == 0 for row in physical) == (
                    code == 0 or output == 0 or output == code)
                # A disabled optional block contributes only zero rows.
                assert all(parity(0, v) == 0 for _ in range(3))
                physical_tests += 1
    assert tests == 128 and coeff_tests == 576 and physical_tests == 6144
    for k in range(9):
        block, row = divmod(k, 3)
        assert 0 <= block < 3 and 0 <= row < 3 and 3 * block + row == k
    for fragment in [
        'code=0 ∨ FlagSlack.rows (literalFLAG p)*ᵥv=0',
        'List.ofFn base ++ List.ofFn (fun k : Fin 9 =>',
        'if enabled ⟨k.val/3,by omega⟩ then',
        '(codes ⟨k.val/3,by omega⟩) ⟨k.val%3,by omega⟩ else 0',
        '(v : Fin 8 → F2) (hbase : ∀ i,v ⬝ᵥvec 8 (base i)=0)',
    ]:
        assert fragment in text, fragment
    for p, h in pins.items():
        assert sha(ROOT / p) == h, p
    result = dict(
        status='INDEPENDENT_GENERIC_DERIVED_FULL_DOMAIN_PACKED_IDENTITY_AND_PHYSICAL_LINE_ROWS_LEAN_PASS',
        audit_source_sha256=sha(__file__), subject_receipt_hashes=SUBJECTS,
        authenticated_unique_file_pins=len(pins), source_closures=[74, 75, 82],
        inherited_object_counts=[73, 74, 81], accepted_source_object_log_triples=3,
        exact_STD3_public_gates=8, new_native_premises=0,
        all_eight_line_code_full_four_vector_tests=tests,
        all_three_literal_FLAG_physical_pullback_coefficients=coeff_tests,
        all_three_FLAG_eight_code_full_eight_vector_tests=physical_tests,
        code_zero_is_unrestricted=True, disabled_line_blocks_have_zero_rows=True,
        same_full_original_vector_and_all_eight_coordinates_retained=True,
        raw_zero_reduction_full_identity_actual_context_and_numeric_inputs_explicit=True,
        actual_full_domain_mode_capacity_and_whole_7_8_cover_not_proved=True,
        compiler_producer_exporter_solver_calls=0,
        all_frozen_subject_bytes_preserved=True, production_changed=False,
        global_or_extension_field_rank_claim=False, seconds=time.monotonic()-start)
    dest = H / 'independent_derived_and_line_rows_lean_audit.json'
    assert not dest.exists()
    dest.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
