#!/usr/bin/env python3
"""Read-only independent binding of the unconditional ordinary rank release.

This checker starts only once the actual public proof, exact-type guards and
complete successful dependency audit exist. It never launches Lean or a solver.
"""
from datetime import datetime
import hashlib
import json
from pathlib import Path
import re
import runpy
import sys
sys.dont_write_bytecode = True
ROOT = next(p for p in Path(__file__).resolve().parents if (p/'PROCESS.md').is_file())
HERE = Path(__file__).resolve().parent
PUBLICATION = ROOT/'proofs/P_6_2/rank_17_certification'
RESULTS = ROOT/'results/P_6_2/rank_17_certification'
PREP = ROOT/'.work/agent3/P_6_2/rank17_release'
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}
TOOLCHAIN = ('Lean (version 4.34.1, x86_64-unknown-linux-gnu, commit 5045d0056413266e57c625dcd7c365b10e377c52, Release)',
             'd13f23b723b8a846827a245b89c10fc7d3f11612')
PINNED = {
 'proofs/P_6_2/saved_graph_case_dispatch/agent4_complete_graph_binding.json': 'c7f63b4f08b93978dfbbd10f67563f5c1467a2e10414759c3bca048638ca02be',
 'proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_complete_raw_binding.json': '87aa6a9a499b627e4859a22da514a24a50699aa20480e508ce6ebf5a283a9f70',
 'results/P_6_2/saved_graph_case_dispatch/complete_actual_graphs_selected_closure_verification.json': 'f49b4010112ac83dd552524659a0d13b2f1c43bcd663bdf65310a52776bda88b',
 'results/P_6_2/output_graph_raw_syndrome_cover_verification/complete_raw_getter_formal_verification.json': '1dc8f95fb68d52b2ac0b2679ce4beb46969e394092203d997dcc4920ac1c9fce',
 'code/P_6_2/verify_rank17_release.py': 'd3afa0e3a6125f2cf8d5d5805d2f893e5aef9aefaec3a0ca9f06a22678b03b76',
 'lean/P_6_2/rank_17_certification/Complete.lean': '6e2734aa933078dc09991c2750187390ec0bf2a1241621354be81bc45459b486',
 'lean/P_6_2/rank_17_certification/EndpointTypes.lean': '2d36319e27cd4f6533f526c5fe6cd41aa956e75b3a90bc65dfbc6f3b93d348cf',
 'results/P_6_2/rank_17_certification/complete_scoped_verification.json': '269617e386ac7a40879b85abe3e65b9966b2b45e49a2c2bdf48640c4f2907097',
 'results/P_6_2/rank_17_certification/endpoint_types_verification.json': '14ca2947bf7fcdf864f5c8c0cdb87f58e9b3962d633c316390df8e4d42326348',
 'results/P_6_2/rank_17_certification/complete_formal_verification.json': 'a732e12e4d7c869be524b70a022bc761ef529aab07de02b1f76d492ac30dbd94',
}
CACHE = {}
AUDITS = {}
ARTIFACTS = set()
AXIOMS = set()

def sha(path):
    stat = path.stat()
    key = (stat.st_dev, stat.st_ino, stat.st_size, stat.st_mtime_ns, stat.st_ctime_ns)
    if key not in CACHE:
        with path.open('rb') as stream:
            CACHE[key] = hashlib.file_digest(stream, 'sha256').hexdigest()
    return CACHE[key]

def read(path, digest=None):
    path = ROOT/path if not Path(path).is_absolute() else Path(path)
    if digest is not None:
        assert sha(path) == digest, str(path)
    if not str(path.relative_to(ROOT)).startswith('.work/'):
        ARTIFACTS.add(path)
    if path not in AUDITS:
        AUDITS[path] = json.loads(path.read_text())
    return AUDITS[path]

def accepted(row, require_unchanged=True):
    assert row['exitcode'] == 0 and row['olean_sha256']
    if require_unchanged:
        assert row.get('source_unchanged_during_check', row.get('source_unchanged')) is True
    output = row.get('stdout','') + row.get('stderr','')
    axes = {x.strip() for group in re.findall(r'depends on axioms:\s*\[([^]]*)\]', output)
            for x in group.split(',') if x.strip()}
    assert axes <= STANDARD
    assert not re.search(r'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler', output)
    assert "declaration uses 'sorry'" not in output
    AXIOMS.update(axes)

def regular_object(path, digest):
    path = Path(path)
    if not path.is_absolute():
        path = ROOT/path
    assert path.is_file() and not path.is_symlink(), str(path)
    assert sha(path) == digest, str(path)
    return path

def producer(audit_path, digest, source, source_digest, object_digest, active=()):
    key = (str(audit_path), source, source_digest, object_digest)
    assert key not in active
    audit = read(audit_path, digest)
    assert audit['status'] == 'CHECKED'
    assert (audit['lean_version'], audit['mathlib_revision']) == TOOLCHAIN
    for index, row in enumerate(audit.get('checks', [])):
        if (row['source'], row['source_sha256'], row['olean_sha256']) == (source, source_digest, object_digest):
            accepted(row)
            return row, {'audit':str(audit_path), 'audit_sha256':digest,
                         'exact_record_location':['checks',index]}
    for index, row in enumerate(audit.get('reused_compilations', [])):
        if (row['source'], row['source_sha256'], row['olean_sha256']) == (source, source_digest, object_digest):
            original, ref = producer(row['audit'], row['audit_sha256'], source, source_digest,
                                     object_digest, active+(key,))
            return original, {'audit':str(audit_path), 'audit_sha256':digest,
                'exact_record_location':['reused_compilations',index,ref]}
    raise AssertionError(('No successful exact producer', audit_path, source, object_digest))

def exact_record(document, location):
    assert len(location) in [2, 3]
    row = document[location[0]][location[1]]
    if len(location) == 2:
        return row
    ref = location[2]
    assert row['audit'] == ref['audit'] and row['audit_sha256'] == ref['audit_sha256']
    return exact_record(read(ref['audit'], ref['audit_sha256']), ref['location'])

def imports(source):
    return [word for line in re.findall(r'^import\s+([^\n]+)', source.read_text(), re.M)
            for word in line.split() if word.startswith('P_6_2.')]

def module(source):
    return '.'.join(Path(source).relative_to('lean').with_suffix('').parts)

def artifact_name(path):
    # A successful private run is published by byte-identical copies. Give the
    # checker and semantic review their permanent mathematical artifact paths.
    if path in {Path(__file__), HERE/'agent4_final_rank_review.md'}:
        return str((PUBLICATION/path.name).relative_to(ROOT))
    return str(path.relative_to(ROOT))

def main():
    for relative, digest in PINNED.items():
        path = ROOT/relative
        assert path.is_file() and sha(path) == digest, relative
        ARTIFACTS.add(path)
    scope_path = RESULTS/'complete_scoped_verification.json'
    type_path = RESULTS/'endpoint_types_verification.json'
    closure_path = RESULTS/'complete_formal_verification.json'
    for p in [scope_path, type_path, closure_path]:
        assert p.is_file(), ('Final public evidence absent; review is gated', str(p))
    scope, types, closure = (read(p) for p in [scope_path, type_path, closure_path])
    assert closure['status'] == 'CHECKED'
    assert (closure['lean_version'], closure['mathlib_revision']) == TOOLCHAIN
    assert (closure['source_record_count'], closure['fresh_compilation_count'],
            closure['authenticated_reuse_count']) == (13985, 2, 13983)
    assert (closure['complete_actual_graphs_count'], closure['complete_raw_record_count']) == (2431, 2731613)
    final_rows = {}
    for data in [scope, types]:
        assert data['status'] == 'CHECKED'
        assert (data['lean_version'], data['mathlib_revision']) == TOOLCHAIN
        for row in data['checks']:
            assert module(row['source']) not in final_rows
            final_rows[module(row['source'])] = row
    assert set(final_rows) == {'P_6_2.rank_17_certification.Complete',
                              'P_6_2.rank_17_certification.EndpointTypes'}
    generator = runpy.run_path(str(ROOT/'code/P_6_2/verify_rank17_release.py'), run_name='independent_type_generator')
    expected_types = generator['ENDPOINT_TYPES']
    assert len(expected_types) == 5
    guards = ROOT/'lean/P_6_2/rank_17_certification/EndpointTypes.lean'
    assert guards.read_text() == generator['type_binding_source']()
    pin_path = PREP/'target_sources_pinned_before_commands.json'
    assert sha(pin_path) == '2346ceb12b3872f68667a81606729e4a625915e99459a9e89c9a26c7a86a52c6'
    pin = read(pin_path)
    assert pin['status'] == 'TARGET_SOURCES_PINNED_BEFORE_EITHER_COMPILER_COMMAND'
    for data in [scope, types]:
        assert data['target_source_pin_ledger'] == pin
        assert data['target_source_pin_ledger_sha256'] == sha(pin_path)
        assert data['expected_unconditional_endpoint_types'] == expected_types
        guard_binding = read(PREP/'guard_generator_binding.json', data['frozen_guard_generator_binding_sha256'])
        assert guard_binding == data['frozen_guard_generator_binding']
        assert guard_binding['generator_sha256'] == PINNED['code/P_6_2/verify_rank17_release.py']
        assert guard_binding['actual_guard_source_sha256'] == sha(guards)
        assert guard_binding['expected_endpoint_types'] == expected_types
        assert guard_binding['exact_generated_source_match'] is True
    actual_inputs = {}
    manifests = {}
    for name, row in final_rows.items():
        short = name.rsplit('.', 1)[-1]
        source_pin = pin['sources'][short]
        public = ROOT/row['source']
        assert source_pin['source_sha256'] == row['source_sha256'] == sha(public)
        assert sha(ROOT/source_pin['source']) == row['source_sha256']
        assert datetime.fromisoformat(pin['created_utc']) < datetime.fromisoformat(row['started_utc'])
        evidence = row['source_unchanged_evidence']
        assert (evidence['before_source_sha256'], evidence['pinned_before_utc'],
                evidence['original_receipt_sha256']) == (row['source_sha256'], pin['created_utc'], sha(pin_path))
        original_command = read(row['original_private_compiler_record'], row['original_private_compiler_record_sha256'])
        # Check all successful compiler fields while superseding the private
        # source-unchanged placeholder using the genuine earlier ledger.
        for field in ['command', 'exitcode', 'started_utc', 'checked_utc', 'olean_sha256',
                      'stdout', 'stderr', 'inputs_before_compilation',
                      'inputs_before_compilation_sha256', 'inputs_unchanged_after_compilation']:
            assert row[field] == original_command[field]
        # The actual pin above supplies unchanged-source evidence independently
        # of the superseded private driver's self-comparison placeholder.
        accepted(row)
        obj = Path(row['command'][row['command'].index('-o')+1])
        regular_object(obj, row['olean_sha256'])
        manifest = read(row['inputs_before_compilation'], row['inputs_before_compilation_sha256'])
        assert manifest == row['actual_before_project_import_manifest']
        assert manifest['status'] == 'PINNED_BEFORE_COMPILATION'
        assert datetime.fromisoformat(manifest['created_utc']) <= datetime.fromisoformat(row['started_utc'])
        assert (manifest['lean_version'], manifest['mathlib_revision']) == TOOLCHAIN
        assert row['inputs_unchanged_after_compilation'] is True
        manifests[name] = manifest
        for imported, value in manifest['imports'].items():
            source = ROOT/value['source']
            assert sha(source) == value['source_sha256']
            regular_object(value['object'], value['object_sha256'])
            normalized = {'source':'lean/'+imported.replace('.','/')+'.lean',
                          'source_sha256':value['source_sha256'], 'olean_sha256':value['object_sha256']}
            assert sha(ROOT/normalized['source']) == normalized['source_sha256']
            if imported in actual_inputs:
                assert actual_inputs[imported] == normalized
            actual_inputs[imported] = normalized
        prefix = generator['NAMESPACE'] if short == 'Complete' else 'Rank17ReleaseTypes.type_'
        for endpoint in expected_types:
            assert "'"+prefix+endpoint+"' depends on axioms:" in row['stdout']
    assert len(actual_inputs) == 13984
    seed = read(PREP/'seed_binding.json')
    assert sha(PREP/'seed_binding.json') == closure['seed_binding_sha256']
    assert seed['bindings'] == closure['exact_seed_bindings']
    assert seed['alternative_accepted_versions'] == closure['alternative_accepted_object_versions']
    assert seed['status'] == 'CHECKED_EXACT_ACCEPTED_DEPENDENCIES_SEEDED'
    assert len(seed['bindings']) == 13983
    seed_versions = {}
    for value in seed['bindings']:
        m = value['module']
        assert m not in seed_versions
        seed_versions[m] = {'source':value['source'], 'source_sha256':value['source_sha256'],
                            'olean_sha256':value['object_sha256']}
        assert actual_inputs[m] == seed_versions[m]
        original, _ = producer(value['producer_audit'], value['producer_audit_sha256'],
                              value['source'], value['source_sha256'], value['object_sha256'])
        located = exact_record(read(value['producer_audit'], value['producer_audit_sha256']), value['exact_record_location'])
        assert located == original
        regular_object(value['original_accepted_object'], value['object_sha256'])
    target = 'P_6_2.rank_17_certification.EndpointTypes'
    proof = 'P_6_2.rank_17_certification.Complete'
    assert actual_inputs[proof]['olean_sha256'] == final_rows[proof]['olean_sha256']
    selected = {}
    by_seed = {value['module']: value for value in seed['bindings']}
    for row in closure.get('checks', []):
        accepted(row)
        m = module(row['source'])
        assert m not in selected
        selected[m] = {'source':row['source'], 'source_sha256':row['source_sha256'], 'olean_sha256':row['olean_sha256']}
        assert sha(ROOT/row['source']) == row['source_sha256']
        ARTIFACTS.add(ROOT/row['source'])
        if m in final_rows:
            assert row == final_rows[m]
            assert row['compilation_performed_by_this_audit'] is True
        else:
            value = by_seed[m]
            assert row['compilation_performed_by_this_audit'] is False
            ref = row['reuse_authentication']
            assert (ref['audit'], ref['audit_sha256'], ref['exact_record_location']) == (
                value['producer_audit'], value['producer_audit_sha256'], value['exact_record_location'])
            original = exact_record(read(ref['audit'], ref['audit_sha256']), ref['exact_record_location'])
            accepted(original)
            for field in ['source', 'source_sha256', 'olean_sha256', 'command', 'exitcode',
                          'stdout', 'stderr', 'started_utc', 'checked_utc']:
                assert row.get(field) == original.get(field)
        if row.get('authenticated_copy_object'):
            regular_object(row['authenticated_copy_object'], row['olean_sha256'])
        else:
            regular_object(row['command'][row['command'].index('-o')+1], row['olean_sha256'])
    for row in closure.get('reused_compilations', []):
        m = module(row['source'])
        assert m not in selected
        original, _ = producer(row['audit'], row['audit_sha256'], row['source'], row['source_sha256'], row['olean_sha256'])
        selected[m] = {'source':row['source'], 'source_sha256':row['source_sha256'], 'olean_sha256':row['olean_sha256']}
        assert sha(ROOT/row['source']) == row['source_sha256']
        obj = original.get('authenticated_copy_object') or original['command'][original['command'].index('-o')+1]
        regular_object(obj, row['olean_sha256'])
    assert len(selected) == 13985
    assert not closure.get('reused_compilations', [])
    visited, active = set(), set()
    def visit(m):
        assert m not in active
        if m in visited:
            return
        assert m in selected
        active.add(m)
        for child in imports(ROOT/selected[m]['source']):
            visit(child)
        active.remove(m)
        visited.add(m)
    visit(target)
    assert visited == set(selected) == set(actual_inputs)|{target}
    final_vs_closure = {}
    for m, value in actual_inputs.items():
        assert value['source_sha256'] == selected[m]['source_sha256']
        if value['olean_sha256'] != selected[m]['olean_sha256']:
            final_vs_closure[m] = {'actual_consumed':value, 'closure_selected':selected[m]}
    assert selected[target]['olean_sha256'] == final_rows[target]['olean_sha256']
    component_differences = {}
    for label, relative in [('raw','results/P_6_2/output_graph_raw_syndrome_cover_verification/complete_raw_getter_formal_verification.json'),
                            ('graphs','results/P_6_2/saved_graph_case_dispatch/complete_actual_graphs_selected_closure_verification.json')]:
        component = read(relative, PINNED[relative])
        changes = {}
        for row in component['checks']:
            m = module(row['source'])
            assert m in selected and row['source_sha256'] == selected[m]['source_sha256']
            if row['olean_sha256'] != actual_inputs[m]['olean_sha256']:
                changes[m] = {'component_object_sha256':row['olean_sha256'],
                              'final_consumed_object_sha256':actual_inputs[m]['olean_sha256'],
                              'source_sha256':row['source_sha256']}
        component_differences[label] = changes
    for relative in ['lean/P_6_2/encoding_semantics/Polynomial.lean',
                     'lean/P_6_2/encoding_semantics/LinearForms.lean',
                     'lean/P_6_2/encoding_semantics/ZeroPadding.lean',
                     'lean/P_6_2/final_code_cover_composition/ConcreteFiniteFields.lean',
                     'lean/P_6_2/rank_17_certification/Conditional.lean',
                     'lean/P_6_2/rank_17_upper_bound/Witness.lean']:
        ARTIFACTS.add(ROOT/relative)
    for name in ['complete_semantics.md', 'endpoint_types_semantics.md', 'reproduce.md']:
        ARTIFACTS.add(RESULTS/name)
    ARTIFACTS.add(ROOT/'proofs/P_6_2/rank_17_certification/rank_endpoint_corollary.md')
    ARTIFACTS.add(Path(__file__))
    review = HERE/'agent4_final_rank_review.md'
    assert review.is_file()
    ARTIFACTS.add(review)
    record = {'status':'INDEPENDENT_UNCONDITIONAL_ORDINARY_RANK_SEVENTEEN_BINDING_PASSED',
        'artifact_sha256':{artifact_name(p):sha(p) for p in sorted(ARTIFACTS)},
        'lean_version':TOOLCHAIN[0], 'mathlib_revision':TOOLCHAIN[1],
        'actual_final_dependency_pairs':13983, 'actual_final_import_union_pairs':13984,
        'complete_recursive_project_pairs':13985, 'advertised_endpoint_types':expected_types,
        'all_five_exact_direct_unconditional_types_kernel_checked':True,
        'source_stability_derived_from_genuine_precommand_pin':True,
        'precommand_source_pin_sha256':sha(pin_path),
        'both_actual_before_import_manifests_independently_rehashed':True,
        'all_successful_dependency_source_object_versions_authenticated':True,
        'final_consumed_vs_complete_closure_selected_object_differences':final_vs_closure,
        'final_consumed_vs_component_selected_object_differences':component_differences,
        'independent_input_factors':True, 'arbitrary_eleven_output_coefficients':True,
        'all_natural_lengths_including_zero':True, 'zero_padding_kernel_proved':True,
        'full_polynomial_coefficient_equivalence_kernel_proved':True,
        'remaining_certificate_raw_or_graph_premises':False,
        'all_fourteen_raw_frames_and_all2431_graph_cases_closed':True,
        'standard_reported_axioms':sorted(AXIOMS),
        'new_lean_compilations_by_this_review':False,
        'fresh_all_source_reproduction_run_claimed':False,
        'ordinary_tensor_rank_of_P_6_2':17}
    destination = HERE/'agent4_final_rank_binding.json'
    encoded = json.dumps(record, indent=2)+'\n'
    if destination.exists():
        assert destination.read_text() == encoded, 'Refusing to modify frozen receipt.'
    else:
        tmp = destination.with_suffix('.json.tmp')
        tmp.write_text(encoded)
        tmp.replace(destination)
    print(json.dumps({k:v for k,v in record.items() if k not in ['artifact_sha256',
        'final_consumed_vs_complete_closure_selected_object_differences',
        'final_consumed_vs_component_selected_object_differences']}, indent=2))

if __name__ == '__main__':
    main()
