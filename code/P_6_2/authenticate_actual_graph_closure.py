#!/usr/bin/env python3
"""Authenticate every exact object consumed by the complete graph theorem.

This verifies retained successful compiler records and their physical outputs.
It performs no new mathematical compilation. Fresh compilation of the complete
public rank proof is provided separately by verify_rank17_release.py.
"""
import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[2]
SCOPE = ROOT / 'results/P_6_2/saved_graph_case_dispatch/complete_actual_graphs_verification.json'
TARGET = 'P_6_2.saved_graph_case_dispatch.Actual'
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}
VERSION = 'Lean (version 4.34.1, x86_64-unknown-linux-gnu, commit 5045d0056413266e57c625dcd7c365b10e377c52, Release)'
MATHLIB = 'd13f23b723b8a846827a245b89c10fc7d3f11612'
CACHE = {}


def sha(path):
    path = Path(path)
    st = path.stat()
    key = (st.st_dev, st.st_ino, st.st_size, st.st_mtime_ns, st.st_ctime_ns)
    if key not in CACHE:
        with path.open('rb') as stream:
            CACHE[key] = hashlib.file_digest(stream, 'sha256').hexdigest()
    return CACHE[key]


def now():
    return datetime.now(timezone.utc).isoformat()


def regular(path):
    assert path.is_file() and not path.is_symlink(), str(path)


def accepted(row):
    assert row['exitcode'] == 0
    assert row.get('source_unchanged_during_check', row.get('source_unchanged')) is True
    assert row['olean_sha256']
    output = row.get('stdout', '') + row.get('stderr', '')
    axioms = {a.strip() for group in re.findall(r'depends on axioms:\s*\[([^\]]*)\]', output)
              for a in group.split(',') if a.strip()}
    assert axioms <= STANDARD
    assert not re.search(r'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler', output)
    assert "declaration uses 'sorry'" not in output
    return axioms


def project_imports(source):
    return [word for line in re.findall(r'^import\s+([^\n]+)', source.read_text(), re.M)
            for word in line.split() if word.startswith('P_6_2.')]


def relative(path):
    return str(path.resolve().relative_to(ROOT))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--producer-bindings', type=Path, required=True)
    parser.add_argument('--pool', type=Path, required=True,
                        help='Exact immutable project object tree used by Actual')
    parser.add_argument('--build', type=Path, required=True,
                        help='New scratch tree retaining authenticated regular objects')
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    bindings_path, pool, build, destination = (p.resolve() for p in
        [args.producer_bindings, args.pool, args.build, args.output])
    assert build.is_relative_to(ROOT / '.work')
    assert not build.exists() and not destination.exists()
    started = now()
    scope_hash = sha(SCOPE)
    scope = json.loads(SCOPE.read_text())
    assert scope['status'] == 'CHECKED' and scope['accepted_case_count'] == 2431
    assert (scope['lean_version'], scope['mathlib_revision']) == (VERSION, MATHLIB)
    assert [i['group'] for i in scope['intervals']] == list(range(38))
    for g, interval in enumerate(scope['intervals']):
        assert (interval['case_start'], interval['case_stop']) == (64*g, min(64*(g+1), 2431))
    binding_hash = sha(bindings_path)
    bindings = json.loads(bindings_path.read_text())
    assert bindings['status'] == 'INDEPENDENT_EXACT_CONSUMED_OBJECT_SUCCESS_BINDINGS_PASSED'
    assert bindings['authenticated_consumed_version_count'] == 12562 and bindings['missing_count'] == 0
    assert not bindings['new_compilations_performed']
    loaded = scope['frozen_imports']
    provenance = bindings['successful_public_producer_bindings']
    assert len(loaded) == 12562 and set(loaded) == set(provenance)
    global_check, = scope['checks']
    global_axes = accepted(global_check)
    assert 'depends on axioms:' in global_check['stdout']
    assert global_check['source'] == 'lean/P_6_2/saved_graph_case_dispatch/Actual.lean'
    originals = {TARGET: global_check}
    references = {TARGET: {'audit': relative(SCOPE), 'audit_sha256': scope_hash,
                           'exact_record_location': ['checks', 0]}}
    audit_cache = {}
    artifacts = {relative(SCOPE): scope_hash, relative(bindings_path): binding_hash,
                 relative(Path(__file__)): sha(Path(__file__))}
    for module, commitment in loaded.items():
        ref = provenance[module]
        assert (ref['source'], ref['source_sha256'], ref['olean_sha256']) == (
            commitment['source'], commitment['source_sha256'], commitment['olean_sha256'])
        producer_path = ROOT / ref['successful_public_producer']
        producer_hash = ref['successful_public_producer_sha256']
        assert sha(producer_path) == producer_hash
        artifacts[relative(producer_path)] = producer_hash
        if producer_path not in audit_cache:
            data = json.loads(producer_path.read_text())
            assert str(data.get('status', '')).startswith('CHECKED')
            if 'lean_version' in data:
                assert data['lean_version'] == VERSION
            if 'mathlib_revision' in data:
                assert data['mathlib_revision'] == MATHLIB
            audit_cache[producer_path] = data
        row = audit_cache[producer_path]
        for key in ref['exact_record_location']:
            row = row[key]
        accepted(row)
        assert (row['source'], row['source_sha256'], row['olean_sha256']) == (
            commitment['source'], commitment['source_sha256'], commitment['olean_sha256'])
        originals[module] = row
        references[module] = {'audit': relative(producer_path), 'audit_sha256': producer_hash,
                              'exact_record_location': ref['exact_record_location']}

    ordered, visited, active = [], set(), set()
    def visit(module):
        assert module in originals
        assert module not in active, ('cyclic project imports', module)
        if module in visited:
            return
        active.add(module)
        source = ROOT / originals[module]['source']
        children = project_imports(source)
        if module != TARGET:
            assert set(children) == set(loaded[module]['imports'])
        for child in children:
            visit(child)
        active.remove(module)
        visited.add(module)
        ordered.append(module)
    visit(TARGET)
    assert visited == set(loaded) | {TARGET}
    build.mkdir(parents=True)
    checks, reused, selected = [], [], {}
    axes = set(global_axes)
    for index, module in enumerate(ordered):
        original = originals[module]
        axes |= accepted(original)
        source = ROOT / original['source']
        assert sha(source) == original['source_sha256']
        object_relative = Path(module.replace('.', '/') + '.olean')
        obj = pool / object_relative
        regular(obj)
        assert sha(obj) == original['olean_sha256']
        command = original['command']
        producer_obj = Path(command[command.index('-o') + 1])
        if not producer_obj.is_absolute():
            producer_obj = ROOT / producer_obj
        regular(producer_obj)
        assert sha(producer_obj) == original['olean_sha256']
        retained = build / object_relative
        retained.parent.mkdir(parents=True, exist_ok=True)
        os.link(obj, retained)
        regular(retained)
        assert sha(retained) == original['olean_sha256']
        reference = dict(references[module], source=original['source'],
                         source_sha256=original['source_sha256'], olean_sha256=original['olean_sha256'])
        copied = dict(original, authenticated_copy_object=relative(retained),
                      compilation_performed_by_this_audit=False, reuse_authentication=reference)
        checks.append(copied)
        reused.append(reference)
        selected[module] = {'source': original['source'], 'source_sha256': original['source_sha256'],
                            'olean_sha256': original['olean_sha256'],
                            'authenticated_copy_object': relative(retained),
                            'successful_public_producer': reference['audit'],
                            'successful_public_producer_sha256': reference['audit_sha256'],
                            'exact_record_location': reference['exact_record_location']}
        artifacts[relative(source)] = original['source_sha256']
        if index and index % 1000 == 0:
            print('Authenticated', index, 'exact successful source/object pairs', flush=True)
    # Authenticate the input and producer commitments again before publication.
    assert sha(SCOPE) == scope_hash and sha(bindings_path) == binding_hash
    for path, digest in artifacts.items():
        assert sha(ROOT / path) == digest
    for module, row in selected.items():
        assert sha(ROOT / row['authenticated_copy_object']) == row['olean_sha256']
    result = {
        'status': 'CHECKED', 'started_utc': started, 'stopped_utc': now(),
        'lean_version': VERSION, 'mathlib_revision': MATHLIB,
        'scope': 'Complete recursive public dependency closure of the unconditional actual saved-graph theorem; exact objects consumed by its accepted compiler.',
        'accepted_case_count': 2431, 'accepted_interval_count': 38,
        'source_object_pair_count': 12563, 'fresh_compilation_count': 0,
        'authenticated_reuse_count': 12563,
        'checks_are_copied_successful_compiler_records': True,
        'checks': checks, 'reused_compilations': reused,
        'normalized_selected_source_object_commitments': selected,
        'artifact_sha256': artifacts,
        'actual_consumer_scope': relative(SCOPE), 'actual_consumer_scope_sha256': scope_hash,
        'exact_actual_consumed_versions_selected': True,
        'complete_recursive_project_import_closure_authenticated': True,
        'all_public_sources_and_regular_retained_and_original_producer_objects_rehashed': True,
        'original_before_import_manifests_not_retroactively_claimed': True,
        'reported_axioms': sorted(axes), 'ordinary_rank_conclusion_claimed': False,
        'verifier': relative(Path(__file__)), 'verifier_sha256': sha(Path(__file__)),
    }
    destination.parent.mkdir(parents=True, exist_ok=True)
    temporary = destination.with_suffix(destination.suffix + '.tmp')
    assert not temporary.exists()
    temporary.write_text(json.dumps(result, indent=2) + '\n')
    temporary.replace(destination)
    print('CHECKED', len(checks), 'exact successful source/object pairs; no new compilation; SHA', sha(destination))


if __name__ == '__main__':
    main()
