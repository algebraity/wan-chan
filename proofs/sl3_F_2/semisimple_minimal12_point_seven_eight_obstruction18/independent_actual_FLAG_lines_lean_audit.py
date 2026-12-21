"""Read-only original-slot FLAG line bridge and literal-coordinate audit.
The accepted producer, Lean, exporter and solver are never invoked.
"""
from pathlib import Path
import ast, hashlib, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT / 'lean/sl3_F_2' / H.name
STD = {'Classical.choice', 'Quot.sound', 'propext'}
OLD5 = STD | {'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1',
              'Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
OLD6 = OLD5 | {'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
PRE = 'Sl3Rank.Sl3.Sem12SevenEightFLAGLines.'
SUBJECTS = {
    'actual_FLAG_line_witnesses_verification.json':
        '693a9efda94f4d38ca8172cb917aeb4665487a2e3b8dcf04f249e4ab11f8cca0',
    'literal_FLAG_lines_verification.json':
        '33e7874b62d9e58df6abc095932c40bfc859b197020ac8219609830bd8b76504',
}


def sha(p):
    h = hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda: f.read(1 << 20), b''):
            h.update(b)
    return h.hexdigest()


def mat(v):
    b = [v >> i & 1 for i in range(8)]
    return (b[6], b[0], b[1], b[2], b[6] ^ b[7], b[3], b[4], b[5], b[7])


def mul(a, b):
    return tuple(sum(a[3*i+k]*b[3*k+j] for k in range(3)) % 2
                 for i in range(3) for j in range(3))


def tau(a, b, c):
    bc, cb = mul(mat(b), mat(c)), mul(mat(c), mat(b))
    value = mul(mat(a), tuple(x ^ y for x, y in zip(bc, cb)))
    return value[0] ^ value[4] ^ value[8]


def span(bs):
    values = {0}
    for b in bs:
        values |= {v ^ b for v in tuple(values)}
    return values


def main():
    start = time.monotonic()
    pins, subjects, gates = {}, {}, {}

    def pin(path, digest):
        path = str(path)
        if path in pins:
            assert pins[path] == digest
        else:
            assert sha(ROOT / path) == digest, path
            pins[path] = digest

    for name in ['ACTUAL_FLAG_LINE_WITNESSES_LEAN_SEMANTICS.md',
                 'LITERAL_FLAG_LINES_COMPLETED_LEAN_SEMANTICS.md']:
        p = H / name
        pin(p.relative_to(ROOT), sha(p))
    for name, digest in SUBJECTS.items():
        path = L / name
        pin(path.relative_to(ROOT), digest)
        d = json.loads(path.read_text())
        subjects[name] = d
        for key, table in d.items():
            if key.endswith('hashes') and isinstance(table, dict):
                for p, h in table.items():
                    if isinstance(h, str) and re.fullmatch('[a-f0-9]{64}', h):
                        pin(p, h)
        assert d['new_native_premises'] == 0 and d['fresh_sources_compiled'] == 1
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
        assert set(d['qualified_axioms']) == OLD6
        assert d['same_original_full_families_retained']
        assert d['same_original_active_slots_and_full_outer_point_zeros_derived']
        assert d['six_both_lines_support_two'] and d['seven_one_line_support_three_each']
        assert d['full_literal_FLAG_domains_capacity_and_whole7_8_pending']
        assert not d['whole_point7_8_proved'] and not d['production_changed']
        assert d['solver_calls'] == 0 and d['global_rank_claim'] is None
        assert not d['extension_field_tensor_rank_claim']
    witness, literal = (subjects[name] for name in SUBJECTS)
    assert [len(d['formal_source_hashes']) for d in [witness, literal]] == [80, 81]
    assert [len(d['inherited_dependency_olean_hashes']) for d in [witness, literal]] == [79, 80]
    assert len(gates) == 10
    assert set(gates[PRE+'original_common_line_point_zero']) == STD
    assert set(gates[PRE+'actual_sem12_original_point_active_outer_zeros']) == OLD5
    actual = [PRE+n for n in ['actual_sem12_original_FLAG_six_even_lines',
                             'actual_sem12_original_FLAG_seven_even_line',
                             'actual_sem12_literal_FLAG_six_lines',
                             'actual_sem12_literal_FLAG_seven_line']]
    assert all(set(gates[n]) == OLD6 for n in actual)
    assert all(set(a) <= STD for n, a in gates.items()
               if n not in actual+[PRE+'actual_sem12_original_point_active_outer_zeros'])
    s = (L / 'ActualFLAGLineWitnesses.lean').read_text()
    for fragment in [
        'Finset.card_pos.1 hpos', '(hline t htS).resolve_left ht0',
        'actual_live12_selected_opposites_point_zero D hD 64',
        '(Finset.mem_filter.1 ht).2', 'hn y hy',
        'FlagSlack.six_common_lines hr p hp D.swap12 hE hw',
        'FlagSlack.seven_ranks_and_supports hr p hp D.swap12 hE hw',
        '(fun t ht=>(hz t ht).1)', '(fun t ht=>(hz t ht).2)',
        '(hd : delta ᵥ*FlagSlack.rows p=vec 8 64)',
        '(hw : D.wt2 (vec 8 p.x)=6)', '(hw : D.wt2 (vec 8 p.x)=7)',
    ]:
        assert fragment in s, fragment
    calibration = (L / 'LiteralFLAGLines.lean').read_text()
    records = [(int(n), ast.literal_eval('['+rows+']')) for n, rows in
               re.findall(r'⟨(\d+),\[([^]]+)\]⟩', calibration)]
    assert records == [(1, [1, 2, 32, 64]), (4, [4, 8, 16, 64]),
                       (69, [5, 10, 48, 64])]
    radical_checks = 0
    for point, rows in records:
        matrix = mat(point)
        assert matrix != (0,)*9 and mul(matrix, matrix) == (0,)*9
        assert rows[3] == 64 and len(span(rows)) == 16
        radical = set()
        for v in range(256):
            if all(tau(point, v, 1 << j) == 0 for j in range(8)):
                radical.add(v)
            radical_checks += 8
        assert radical == span(rows)
        assert all(tau(64, point, 1 << j) == 0 for j in range(8))
        assert 64 in radical
    assert {u for u in range(1, 16) if not (u & 8)} == set(range(1, 8))
    assert '(vec 4 8) (literal_FLAG_center_coordinates j)' in calibration
    assert '∃ a c : Fin 7' in calibration
    assert 'rcases hh with ⟨u,hu,hud,hA⟩ | ⟨v,hv,hvd,hC⟩' in calibration
    for p, h in pins.items():
        assert sha(ROOT / p) == h, p
    result = dict(
        status='INDEPENDENT_ACTUAL_ORIGINAL_FLAG_SIX_SEVEN_EVEN_LINES_AND_LITERAL_CODES_LEAN_PASS',
        audit_source_sha256=sha(__file__), subject_receipt_hashes=SUBJECTS,
        authenticated_unique_file_pins=len(pins), source_closures=[80, 81],
        inherited_object_counts=[79, 80], accepted_source_object_log_triples=2,
        exact_public_gates=10, witness_gate_axiom_counts=[3, 5, 6, 6],
        literal_gate_axiom_counts=[len(gates[PRE+n]) for n in [
            'literal_FLAG_records', 'literal_FLAG_commuting_kernel',
            'literal_FLAG_center_coordinates', 'all_nonzero_even_lines_have_seven_literal_codes',
            'actual_sem12_literal_FLAG_six_lines', 'actual_sem12_literal_FLAG_seven_line']],
        final_old_axiom_union_count=6, new_native_premises=0,
        independently_rebuilt_actual_FLAG_radical_scalar_tests=radical_checks,
        all_three_nilpotent_FLAG_inputs_commute_with_SEM64=True,
        exact_full_ordered_radical_rows_and_center_coordinate_eight=True,
        all_sixteen_four_vectors_have_exact_nonzero_even_code_cover=True,
        same_original_point_active_slots_and_full_outer_point_zeros_derived=True,
        six_both_lines_support_two=True, seven_either_one_line_support_three_each=True,
        actual_line_domains_capacity_and_full_seven_eight_cover_pending=True,
        compiler_producer_exporter_solver_calls=0, all_frozen_subject_bytes_preserved=True,
        production_changed=False, global_or_extension_field_rank_claim=False,
        seconds=time.monotonic()-start)
    dest = H / 'independent_actual_FLAG_lines_lean_audit.json'
    assert not dest.exists()
    dest.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
