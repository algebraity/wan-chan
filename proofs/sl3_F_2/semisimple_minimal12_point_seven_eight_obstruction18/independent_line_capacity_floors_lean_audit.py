"""Read-only all30 original-family capacity-floor source/artifact audit."""
from pathlib import Path
import ast
import hashlib
import json
import re
import time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT/'lean/sl3_F_2'/H.name
SUBJECT = '4273d112acf7872972c0f643042898f13d0d8907ec9beed7482dfb7b80eb6978'


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as f:
        for block in iter(lambda: f.read(1 << 20), b''):
            h.update(block)
    return h.hexdigest()


def table(text, name):
    value = re.search(r'^def '+name+r'[^\n]*:= (.+)$', text, re.M)[1]
    return ast.literal_eval(value.replace('!', ''))


def matrix(value):
    b = [(value >> i) & 1 for i in range(8)]
    return [[b[6], b[0], b[1]], [b[2], b[6] ^ b[7], b[3]], [b[4], b[5], b[7]]]


def trace_comm(a, b, c):
    x, y, z = matrix(a), matrix(b), matrix(c)
    return sum((x[i][k]*y[k][j] ^ y[i][k]*x[k][j])*z[j][i]
               for i in range(3) for j in range(3) for k in range(3)) % 2


def span(rows):
    values = {0}
    for row in rows:
        values |= {v ^ row for v in tuple(values)}
    return values


def main():
    started = time.monotonic()
    pins = {}

    def pin(path, digest):
        path = str(path)
        if path not in pins:
            assert sha(ROOT/path) == digest, path
            pins[path] = digest
        else:
            assert pins[path] == digest, path

    subject = L/'line_mode_capacity_floors_verification.json'
    pin(subject.relative_to(ROOT), SUBJECT)
    receipt = json.loads(subject.read_text())
    doc = H/'LINE_MODE_CAPACITY_FLOORS_COMPLETED_LEAN_SEMANTICS.md'
    pin(doc.relative_to(ROOT), sha(doc))
    for key, values in receipt.items():
        if key.endswith('hashes') and isinstance(values, dict):
            for path, digest in values.items():
                if isinstance(digest, str) and re.fullmatch('[a-f0-9]{64}', digest):
                    pin(path, digest)
    assert receipt['new_native_premises'] == 0 and receipt['fresh_sources_compiled'] == 1
    assert len(receipt['formal_source_hashes']) == 9919
    assert len(receipt['inherited_dependency_olean_hashes']) == 9918
    assert len(receipt['rebuilt_objects_and_logs']) == 1
    source, item = next(iter(receipt['rebuilt_objects_and_logs'].items()))
    for path, digest in [(source, item['source_sha256']), (item['olean_path'], item['olean_sha256']),
                         (item['log_path'], item['log_sha256'])]:
        pin(path, digest)
    text = (ROOT/source).read_text()
    log = (ROOT/item['log_path']).read_text()
    assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b', text)
    assert 'error:' not in log and 'sorryAx' not in log
    gates = {name: sorted(v.strip() for v in raw.split(',') if v.strip()) for name, raw in
             re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
    assert gates == receipt['exact_public_axiom_gates']
    assert set(gates) == set(re.findall(r'#print axioms ([\w.]+)', text))
    old = json.loads((L/'base_live_capacity_verification.json').read_text())
    assert len(gates) == 1 and all(set(v) == set(old['qualified_axioms']) for v in gates.values())
    assert len(next(iter(gates.values()))) == 76
    todo, closure = [source], set()
    while todo:
        path = todo.pop()
        if path in closure:
            continue
        closure.add(path)
        for module in re.findall(r'^import ([\w.]+)$', (ROOT/path).read_text(), re.M):
            dependency = Path('lean')/Path(*module.split('.')).with_suffix('.lean')
            if (ROOT/dependency).is_file():
                todo.append(str(dependency))
    assert closure == set(receipt['formal_source_hashes'])
    cuts, lower, ids = [table(text, name) for name in ['lineCapacityRows', 'lineCapacityLower', 'lineCapacitySourceId']]
    assert len(cuts) == len(lower) == len(ids) == 30
    data_path = H/'data.json'
    pin(data_path.relative_to(ROOT), '148d846a802b7c785e683ab09d4653ff95b34b6b1bcf02d49ca4c015696f321c')
    data = json.loads(data_path.read_text())
    for source_id, rows, floor in zip(ids, cuts, lower):
        assert data['cut_sources'][source_id]['basis'] == rows
        assert data['cut_sources'][source_id]['lower'] == floor
    old_text = (L/'ActualCapacityFloors.lean').read_text()
    old_cuts, old_lower = table(old_text, 'capacityRows'), table(old_text, 'capacityLower')
    reused = [int(v) for v in re.findall(r'exact all11_capacity_cut_outer_lives hr D hD hl (\d+)', text)]
    assert reused == [0, 1, 2, 5, 6, 7, 8]
    reused_addresses = {3: 0, 9: 1, 11: 2, 26: 5, 27: 6, 28: 7, 29: 8}
    for new, previous in reused_addresses.items():
        assert cuts[new] == old_cuts[previous] and lower[new] == old_lower[previous]
    uses = [tuple(map(int, values)) for values in re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩ : PencilRec', text)]
    fresh_pencils = [j for j in range(22) if j not in reused_addresses]
    assert len(uses) == len(fresh_pencils) == 19
    for index, (u, v, w, floor, certificate) in zip(fresh_pencils, uses):
        assert cuts[index] == [u, v] and u ^ v == w and lower[index] == floor
        assert certificate >= 0 and floor in [8, 10]
    assert all(len(span(rows)) == 4 for rows in cuts[:22])
    physical_centers = [1, 4, 10, 48, 64, 69, 129, 132]
    kernel_checks = 0
    for center, rows in zip(physical_centers, cuts[22:]):
        kernel = set()
        for value in range(256):
            all_zero = True
            for j in range(8):
                cell = trace_comm(center, value, 1 << j)
                all_zero = all_zero and cell == 0
                kernel_checks += 1
            if all_zero:
                kernel.add(value)
        assert kernel == span(rows) and len(kernel) == 16
    assert kernel_checks == 16384
    assert lower[22:] == [14, 14, 14, 14, 13, 14, 12, 12]
    for key in ['same_full_original_vector_retained', 'all30_line_mode_full_family_cut_floors_checked',
                'selected_SEM_floor13_is_completion_level', 'FLAG14_is_completion_level',
                'actual_line_context_constraints_and_full_finite_cover_pending']:
        assert receipt[key]
    assert receipt['whole_point7_8_proved'] is False and receipt['production_changed'] is False
    assert receipt['solver_calls'] == 0 and receipt['global_rank_claim'] is None
    assert receipt['extension_field_tensor_rank_claim'] is False
    for path, digest in pins.items():
        assert sha(ROOT/path) == digest, path
    result = dict(status='INDEPENDENT_ACTUAL_ALL30_ORIGINAL_FULL_FAMILY_LINE_CAPACITY_FLOORS_LEAN_PASS',
        audit_source_sha256=sha(__file__), subject_receipt_sha256=SUBJECT,
        authenticated_unique_file_pins=len(pins), exact_source_closure=9919,
        inherited_objects=9918, accepted_source_object_log_triples=1,
        exact_public_gates=1, inherited_axioms=76, new_native_premises=0,
        all30_exact_original_cut_source_interfaces=True, actual_pencils=22,
        new_literal_pencil_certificate_interfaces=19, reused_completed_eleven_cut_entries=7,
        full_physical_radical_kernel_scalar_checks=kernel_checks, actual_full_radicals=8,
        FLAG_radical_completion14_cases=5, selected_SEM_completion13_cases=1,
        other_SEM_intrinsic12_cases=2, same_original_full_outer_families_and_middle_live12_retained=True,
        intrinsic_SEM13_or_mode_rejections_266_leaf_or_whole7_8_claim=False,
        compiler_producer_exporter_solver_or_worker_calls=0, all_frozen_bytes_preserved=True,
        global_extension_or_production_claim=False, seconds=time.monotonic()-started)
    output = H/'independent_line_capacity_floors_lean_audit.json'
    assert not output.exists()
    output.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
