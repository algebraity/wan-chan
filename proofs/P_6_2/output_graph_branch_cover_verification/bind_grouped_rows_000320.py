#!/usr/bin/env python3
"""Authenticate the fixed 320-case original-predicate graph checkpoint."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
HELPER = HERE / 'bind_fiber_masks.py'
spec = importlib.util.spec_from_file_location('helper', HELPER)
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)
original_sha = helper.sha
digest_cache = {}


def sha(path):
    path = Path(path)
    st = path.stat()
    key = (path.resolve(), st.st_ino, st.st_size, st.st_mtime_ns)
    if key not in digest_cache:
        digest_cache[key] = original_sha(path)
    return digest_cache[key]


helper.sha = sha


def main():
    results = ROOT / 'results/P_6_2/output_graph_branch_cover_verification'
    full_path = results / 'grouped_rows_formal_000320.json'
    scoped_path = results / 'grouped_rows_kernel_000320.json'
    assert helper.sha(full_path) == 'b1ba83a49d6bb9a1f66b1f4464e58f72cd9aefcb339ba5bea0ea00dc0fad0d02'
    assert helper.sha(scoped_path) == '9a0ade4dbbaf98c82e15cd5b3fbc188b00e3a6c2e1899bd1346e359d7c43ac16'
    audits, rows, resolved, axioms = {}, {}, {}, set()

    def load(path):
        if path not in audits:
            a = json.loads(path.read_text())
            assert a['status'] == 'CHECKED'
            audits[path] = a
        return audits[path]

    def resolve(path, source, wanted, stack=()):
        assert path not in stack
        key = (path, source, wanted)
        if key in resolved:
            return resolved[key]
        a = load(path)
        direct = [r for r in a.get('checks', []) if r['source'] == source]
        assert len(direct) <= 1
        if direct:
            row = direct[0]
            if source not in rows:
                axioms.update(helper.checked_record(row))
                if row.get('checked_source'):
                    assert helper.sha(ROOT / row['checked_source']) == row['source_sha256']
                    if 'public_source_byte_identical_to_checked_source' in row:
                        assert row['public_source_byte_identical_to_checked_source'] is True
        else:
            links = [r for r in a.get('reused_compilations', []) if r['source'] == source]
            assert len(links) == 1
            link = links[0]
            previous = ROOT / link['audit']
            assert helper.sha(previous) == link['audit_sha256']
            row = resolve(previous, source,
                          (link['source_sha256'], link['olean_sha256']), stack + (path,))
        assert (row['source_sha256'], row['olean_sha256']) == wanted
        if source in rows:
            assert (rows[source]['source_sha256'], rows[source]['olean_sha256']) == wanted
        rows[source] = row
        resolved[key] = row
        return row

    full, scoped = load(full_path), load(scoped_path)
    assert full['checks'] == [] and len(full['reused_compilations']) == 2643
    scope = set()
    for link in full['reused_compilations']:
        assert link['source'] not in scope
        scope.add(link['source'])
        resolve(full_path, link['source'], (link['source_sha256'], link['olean_sha256']))
    assert len(scope) == 2643
    for source in scope:
        for module in re.findall(r'^import (P_6_2\.\S+)', (ROOT / source).read_text(), re.M):
            assert 'lean/' + module.replace('.', '/') + '.lean' in scope
        copied = ROOT / '.work/agent1/P_6_2/grouped_rows_closure_000320_olean' / (
            source.removeprefix('lean/').removesuffix('.lean') + '.olean')
        assert copied.is_file() and not copied.is_symlink()
        assert helper.sha(copied) == rows[source]['olean_sha256']

    assert len(scoped['checks']) == len({r['source'] for r in scoped['checks']}) == 536
    for row in scoped['checks']:
        assert row['source'] in scope
        assert (row['source_sha256'], row['olean_sha256']) == (
            rows[row['source']]['source_sha256'], rows[row['source']]['olean_sha256'])
        axioms.update(helper.checked_record(row))
        if row.get('checked_source'):
            assert helper.sha(ROOT / row['checked_source']) == row['source_sha256']
            if 'public_source_byte_identical_to_checked_source' in row:
                assert row['public_source_byte_identical_to_checked_source'] is True

    loaded_path = results / 'grouped_rows_loaded_versions_000320.json'
    assert sha(loaded_path) == '4b1bcb618716b927dd250a71b607635f2d1edd68ba20e53f8cbb33ccefe1e9ce'
    loaded_audit = load(loaded_path)
    assert len(loaded_audit['checks']) == 4 and len(loaded_audit['reused_compilations']) == 2634
    loaded_rows = dict(rows)
    old_sources, original_producers = set(), []
    for row in loaded_audit['checks']:
        source = row['source']
        assert source in scope and source not in old_sources
        old_sources.add(source)
        assert row['source_sha256'] == rows[source]['source_sha256']
        assert row['olean_sha256'] != rows[source]['olean_sha256']
        assert row['exitcode'] == 0 and row['source_unchanged_during_check'] is True
        assert sha(ROOT / source) == sha(ROOT / row['checked_source']) == row['source_sha256']
        assert row['public_source_byte_identical_to_checked_source'] is True
        assert not row['stderr']
        assert not re.search(r'\bsorry\b|Lean\.ofReduceBool|Lean\.trustCompiler', row['stdout'])
        for raw in re.findall(r'depends on axioms: \[([^\]]*)\]', row['stdout']):
            values = {x.strip() for x in raw.split(',') if x.strip()}
            assert values <= helper.STANDARD
            axioms.update(values)
        if 'command' in row:
            assert row['command'].count('-o') == 1
            object_path = Path(row['command'][row['command'].index('-o') + 1])
        else:
            # The preserved legacy pilot records its actual object explicitly.
            object_path = ROOT / row['olean']
        assert sha(object_path) == row['olean_sha256']
        producer_path = ROOT / row.get('original_public_compilation_record',
            '.work/agent3/P_6_2/six_symmetry/representative_full_acceptance_audit.json')
        assert sha(producer_path) == row['original_compilation_record_sha256']
        producer = json.loads(producer_path.read_text())
        matches = [r for r in producer['checks'] if
                   r.get('source_sha256') == row['source_sha256'] and
                   r.get('olean_sha256') == row['olean_sha256']]
        assert len(matches) == 1 and matches[0]['exitcode'] == 0
        if 'source_unchanged_during_check' in matches[0]:
            assert matches[0]['source_unchanged_during_check'] is True
        else:
            # Preserve the older pilot's original schema, and authenticate
            # its separately retained during-compilation raw commitment.
            assert source.endswith('/ConcreteNumeric.lean')
            raw_path = ROOT / '.work/agent2/P_6_2/kernel_checks/ConcreteNumeric.audit.json'
            raw = json.loads(raw_path.read_text())
            assert raw['source_unchanged'] is True and raw['exitcode'] == 0
            assert (raw['source_sha256'], raw['olean_sha256']) == (
                row['source_sha256'], row['olean_sha256'])
            assert raw['stdout'] == row['stdout']
            # The historical raw stderr contains only GNU time profiling.
            # Its mathematical stdout and exit status are preserved separately.
            profile_lines = raw['stderr'].splitlines()
            assert profile_lines and profile_lines[0].startswith('\tCommand being timed: ')
            assert profile_lines[-1] == '\tExit status: 0'
            allowed_profile_keys = {'Command being timed', 'User time (seconds)',
                'System time (seconds)', 'Percent of CPU this job got',
                'Elapsed (wall clock) time (h', 'Average shared text size (kbytes)',
                'Average unshared data size (kbytes)', 'Average stack size (kbytes)',
                'Average total size (kbytes)', 'Maximum resident set size (kbytes)',
                'Average resident set size (kbytes)', 'Major (requiring I/O) page faults',
                'Minor (reclaiming a frame) page faults', 'Voluntary context switches',
                'Involuntary context switches', 'Swaps', 'File system inputs',
                'File system outputs', 'Socket messages sent', 'Socket messages received',
                'Signals delivered', 'Page size (bytes)', 'Exit status'}
            assert all(line.startswith('\t') and line[1:].split(':', 1)[0]
                in allowed_profile_keys for line in profile_lines)
            assert raw['command'].count('-o') == 1
            assert sha(Path(raw['command'][raw['command'].index('-o')+1])) == row['olean_sha256']
            assert sha(ROOT / raw['source']) == row['source_sha256']
            original_producers.append(raw_path)
        original_producers.append(producer_path)
        loaded_rows[source] = row
    assert len(old_sources) == 4
    for link in loaded_audit['reused_compilations']:
        assert link['source'] not in old_sources and link['audit'] == str(full_path.relative_to(ROOT))
        assert link['audit_sha256'] == sha(full_path)
        assert (link['source_sha256'], link['olean_sha256']) == (
            rows[link['source']]['source_sha256'], rows[link['source']]['olean_sha256'])

    wanted_groups = [
        dict(group=0, case_start=0, case_stop=64, nodes=48361),
        dict(group=1, case_start=64, case_stop=128, nodes=103563),
        dict(group=2, case_start=128, case_stop=192, nodes=3571),
        dict(group=3, case_start=192, case_stop=256, nodes=44706),
        dict(group=10, case_start=640, case_stop=704, nodes=6408)]
    assert scoped['accepted_groups'] == wanted_groups
    union, input_paths, private_source_addresses = {}, [], 0
    for group in wanted_groups:
        g = group['group']
        proof_root = ROOT / '.work/agent1/P_6_2' / (
            'group002_recheck' if g == 2 else 'grouped_case_rows')
        manifest = proof_root / f'audits/GroupedCaseRows{g:03d}.inputs.json'
        input_paths.append(manifest)
        inputs = json.loads(manifest.read_text())
        for module, item in inputs.items():
            source = 'lean/' + module.replace('.', '/') + '.lean'
            if source != item['source']:
                private_source_addresses += 1
                assert item['source'].startswith('.work/')
                assert sha(ROOT / item['source']) == item['source_sha256']
            assert source in scope
            assert (item['source_sha256'], item['olean_sha256']) == (
                loaded_rows[source]['source_sha256'], loaded_rows[source]['olean_sha256'])
            assert item['imports'] == re.findall(
                r'^import (P_6_2\.\S+)', (ROOT / source).read_text(), re.M)
            original_object = proof_root / 'olean' / (module.replace('.', '/') + '.olean')
            assert original_object.is_file() and not original_object.is_symlink()
            assert helper.sha(original_object) == item['olean_sha256']
            normalized = dict(item, source=source)
            if module in union:
                assert union[module] == normalized
            union[module] = normalized
    assert union == scoped['frozen_imports'] and len(union) == 2638
    assert private_source_addresses == 275
    assert set(item['source'] for item in union.values()) == scope - {
        f'lean/P_6_2/output_graph_branch_cover_verification/GroupedCaseRows{g["group"]:03d}.lean'
        for g in wanted_groups}

    manifest_path = ROOT / scoped['case_manifest']
    assert helper.sha(manifest_path) == scoped['case_manifest_sha256'] == (
        '5d0c4986e6b9de3f564899b5a2f0ab3b5619e825268e61cba6ca2acaf5be1532')
    manifest = json.loads(manifest_path.read_text())
    cases = {c['index']: c for c in manifest['cases']}
    assert set(cases) == set(range(2431))
    classification_path = HERE.parent / 'prefix_refined_output_code_obstruction/classification.json'
    assert helper.sha(classification_path) == (
        '47cb3defc92c56dc5d4b37b2dc8a3f49b0119d028d865b370776c8aa0d26250a')
    reps = json.loads(classification_path.read_text())['representative_codes']
    assert len(reps) == 2431
    selected, total_nodes, total_blocks, whole_reuses = [], 0, 0, 0
    new_blocks, retained_blocks = {}, {}
    prefix = 'lean/P_6_2/output_graph_branch_cover_verification/'
    for group in wanted_groups:
        g = group['group']
        source = prefix + f'GroupedCaseRows{g:03d}.lean'
        text = (ROOT / source).read_text()
        namespaces = re.findall(r'^namespace TanukiP62.OutputGraphBranchCover.GroupedCase(\d{4})$', text, re.M)
        ids = list(range(group['case_start'], group['case_stop']))
        assert list(map(int, namespaces)) == ids
        assert sum(cases[i]['node_count'] for i in ids) == group['nodes']
        stdout = rows[source]['stdout']
        for i in ids:
            selected.append(i)
            c, rep = cases[i], reps[i]
            assert rep['case_index'] == i and c['key'] == rep['case_key']
            assert c['block_count'] == (c['node_count'] + 63) // 64
            total_nodes += c['node_count']
            total_blocks += c['block_count']
            segment = re.search(
                rf'namespace TanukiP62.OutputGraphBranchCover.GroupedCase{i:04d}\n(.*?)'
                rf'end TanukiP62.OutputGraphBranchCover.GroupedCase{i:04d}', text, re.S).group(1)
            assert f'makeCaseLookup Case{i:04d}.nodeCount Case{i:04d}.getRow Case{i:04d}.getWeight' in segment
            assert f'accepted_case_no_embedding Case{i:04d}.nodeCount Case{i:04d}.getRow Case{i:04d}.getWeight' in segment
            assert 'Coeff →ₗ[F2] Packed' in segment
            for theorem in ['root_bound', 'root_depth', 'root_span', 'root_stabilizer',
                            'rows_checked', 'no_embedding', 'no_ordered_weight_graph']:
                assert f'GroupedCase{i:04d}.{theorem}' in stdout
            case_text = (ROOT / (prefix + f'Case{i:04d}.lean')).read_text()
            for field, value in [('nodeCount', c['node_count']), ('rootIndex', c['root']), ('caseKey', c['key'])]:
                assert re.search(rf'def {field} : Nat := {value}\b', case_text)
            for field, expected in [('weights', rep['ordered_weights']),
                                    ('originalPoints', rep['original_points']),
                                    ('profileRows', rep['profile_rows'])]:
                literal = re.search(rf'def {field} : Array Nat := #\[([0-9,]+)\]', case_text)
                assert literal and list(map(int, literal.group(1).split(','))) == expected
            binding = (ROOT / (prefix + f'Case{i:04d}WeightBinding.lean')).read_text()
            assert f'representativeBlock{i // 16:04d}[{i % 16}]!' in binding
            assert f'Case{i:04d}.weights=representative.orderedWeights' in binding
            assert f'AcceptedCase{i:04d}.weight_binding q' in segment
            if f'AcceptedCase{i:04d}.rows_checked i hi' in segment:
                whole_reuses += 1
                assert not re.search(r'theorem block_\d{5}', segment)
            else:
                blocks = re.findall(r'theorem block_(\d{5}) : blockCheck caseLookup (\d+) '
                                    rf'Case{i:04d}\.rowBlock\d{{5}}=true := ([^\n]+)', segment)
                assert [(int(b), int(offset)) for b, offset, _ in blocks] == [
                    (b, 64*b) for b in range(c['block_count'])]
                fresh = sum(proof == 'by decide +kernel' for _, _, proof in blocks)
                reuse = sum(proof == f'TanukiP62.OutputGraphBranchCover.AcceptedCase{i:04d}.block_{b}'
                            for b, _, proof in blocks)
                assert fresh + reuse == len(blocks)
                new_blocks[g] = new_blocks.get(g, 0) + fresh
                retained_blocks[g] = retained_blocks.get(g, 0) + reuse
                assert 'all_rows_of_blocks' in segment and 'parent_binding i hi' in segment
    assert selected == list(range(256)) + list(range(640, 704))
    assert len(selected) == scoped['accepted_case_count'] == 320
    assert total_nodes == scoped['accepted_node_count'] == 206609
    assert total_blocks == 3425 and whole_reuses == 191
    assert new_blocks == {1: 16, 2: 93, 10: 158}
    assert retained_blocks == {1: 288, 2: 0, 10: 0}
    assert scoped['released_ordinary_rank_conclusion'] is False
    assert 'original pilot audit is preserved separately' in scoped['pilot_recheck']

    docs = [HERE / 'agent4_grouped_rows_000320_review.md',
            ROOT / (prefix + 'grouped_row_semantics.md'),
            HERE / 'agent4_accepted_case_semantics_binding.json',
            HERE.parent / 'prefix_refined_output_code_obstruction/agent4_representative_kernel_binding.json']
    artifacts = [Path(__file__), HELPER, *audits, *original_producers, manifest_path, classification_path,
                 *docs, *(ROOT / p for p in sorted(scope))]
    result = dict(
        status='INDEPENDENT_ORIGINAL_GROUPED_ROWS_320_CASE_COMPLETE_IMPORT_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in artifacts},
        authenticated_source_object_records=2643, root_audit_fresh_compilations=0,
        root_audit_authenticated_reuses=2643, scoped_successful_compiler_records=536,
        before_compilation_input_union_commitments=2638,
        normalized_historical_private_source_addresses=275,
        distinct_historical_loaded_object_versions=loaded_audit['distinct_historical_object_versions'],
        exact_loaded_versions_matching_current_closure=2634,
        historical_four_versions_authenticate_original_successes_separately=True,
        actual_group_specific_input_objects_regular_and_digest_matched=True,
        separately_replayed_group_two_input_scope_checked=True,
        current_full_import_copy_objects_regular_and_digest_matched=True,
        original_row_cases=selected, original_row_nodes=total_nodes,
        original_row_blocks=total_blocks, whole_original_case_predicate_reuses=whole_reuses,
        retained_original_blocks_in_case110=288, fresh_original_blocks_in_case110=16,
        fresh_original_blocks_in_group2=93, fresh_original_blocks_in_group10=158,
        original_root_and_all_five_parent_field_semantics_reviewed=True,
        every256_weight_label_and_global_representative_address_preserved=True,
        actual_natural_weight_join_remains_a_separate_wrapper=True,
        all_project_local_imports_and_historical_reuse_bindings_authenticated=True,
        reported_axioms=sorted(axioms), new_compilations_performed_by_binding=False,
        complete_all2431_graph_exclusions_claimed=False, released_ordinary_rank_conclusion=False,
        scope='Exact 320-case original-predicate and saved-weight graph-exclusion checkpoint with complete mathematical imports; remaining cases and final concrete rank certificate are separate.')
    output = HERE / 'agent4_grouped_rows_000320_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items()
                      if k not in ['artifact_sha256', 'original_row_cases']}, indent=2))


if __name__ == '__main__':
    main()
