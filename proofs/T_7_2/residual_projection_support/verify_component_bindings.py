#!/usr/bin/env python3
"""Read-only physical compiler provenance audit for the T7 projection packet.

The production scope requires genuine before-command manifests for every
producer. Legacy accepted T6 commands are retained separately and do not acquire
before-command provenance from a later build of the same source.
"""
import argparse
from datetime import datetime
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}


def path(value):
    p = Path(value)
    return p if p.is_absolute() else ROOT / p


def digest(value):
    p = path(value)
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def canonical_digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def local_imports(source):
    names = []
    for line in path(source).read_text().splitlines():
        if line.startswith('import '):
            names.extend(token for token in line[7:].split()
                         if token.startswith(('T_7_2.', 'T_6_2.')))
    return ['lean/' + name.replace('.', '/') + '.lean' for name in names]


def import_closure(source):
    result = set()
    def visit(p):
        if p in result:
            return
        result.add(p)
        for child in local_imports(p):
            visit(child)
    visit(source)
    return result


def axiom_reports(record):
    out = record['stdout'] + '\n' + record['stderr']
    assert 'sorryAx' not in out
    reports = re.findall(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)", out)
    for _, names in reports:
        assert {name.strip() for name in names.split(',') if name.strip()} <= STANDARD
    expected = re.findall(r'^#print axioms\s+(\S+)', path(record['source']).read_text(), re.M)
    for name in expected:
        assert any(printed == name or printed.endswith('.' + name) for printed, _ in reports), (record['source'], name)
    return reports


def audit(value, strict_before=True):
    audit_path = path(value)
    doc = json.loads(audit_path.read_text())
    assert doc['status'] == 'CHECKED'
    assert doc['all_project_sources_and_objects_unchanged_at_completion'] is True
    rows = [(r, False, ['checks', i]) for i, r in enumerate(doc['checks'])]
    rows += [(r, True, ['reused_compilations', i]) for i, r in enumerate(doc['reused_compilations'])]
    pairs = {row['source']: (row['source_sha256'], row['olean_sha256']) for row, _, _ in rows}
    assert len(pairs) == len(rows) == doc['project_source_count']
    closure = set().union(*(import_closure('lean/' + target) for target in doc['targets']))
    assert closure == set(pairs)
    assert len(doc['checks']) == doc['fresh_kernel_checks']
    assert len(doc['reused_compilations']) == doc['authenticated_reuse_count']
    assert doc['project_import_graph'] == {
        source.removeprefix('lean/'): [child.removeprefix('lean/') for child in local_imports(source)]
        for source in pairs}
    limits, records = [], []
    manifests, imported_pairs, report_count = 0, 0, 0
    seen_manifests = set()
    for row, reused, location in rows:
        source, source_sha, object_sha = row['source'], row['source_sha256'], row['olean_sha256']
        assert digest(source) == source_sha
        assert doc['all_project_sources_pinned_before_commands'][source.removeprefix('lean/')] == source_sha
        producer, producer_location = value, location
        if reused:
            producer, producer_location = row['audit'], row['exact_record_location']
            assert digest(producer) == row['audit_sha256']
            producer_doc = json.loads(path(producer).read_text())
            assert producer_doc['status'] == 'CHECKED'
            assert (producer_doc['lean_version'], producer_doc['mathlib_revision']) == (doc['lean_version'], doc['mathlib_revision'])
            record = producer_doc
            for part in producer_location:
                record = record[part]
            assert (record['source'], record['source_sha256'], record['olean_sha256']) == (source, source_sha, object_sha)
            assert digest(row['authenticated_copy_object']) == object_sha
        else:
            record = row
        assert record['exitcode'] == 0 and record['source_unchanged_during_check'] is True
        if 'source_sha256_after' in record:
            assert record['source_sha256_after'] == source_sha
        original_object = record['command'][record['command'].index('-o') + 1]
        assert digest(original_object) == object_sha
        assert path(record['command'][-1]) == path(source)
        reports = axiom_reports(record)
        report_count += len(reports)
        retained = 'inputs_before_compilation' in record
        record_result = {
            'source': source, 'source_sha256': source_sha, 'object_sha256': object_sha,
            'authenticated_exact_object_reuse': reused,
            'accepted_producer_audit': str(path(producer).relative_to(ROOT)),
            'accepted_producer_audit_sha256': digest(producer),
            'accepted_producer_record_location': producer_location,
            'original_accepted_object': str(path(original_object).relative_to(ROOT)),
            'original_accepted_object_bytes_rehashed': True,
            'retained_actual_before_command_manifest': retained,
            'standard_axiom_reports': len(reports)
        }
        if retained:
            manifest_name = record['inputs_before_compilation']
            assert digest(manifest_name) == record['inputs_before_compilation_sha256']
            manifest = json.loads(path(manifest_name).read_text())
            assert manifest['status'] == 'PINNED_BEFORE_COMPILATION'
            assert datetime.fromisoformat(manifest['created_utc']) <= datetime.fromisoformat(record['started_utc'])
            assert (manifest['lean_version'], manifest['mathlib_revision']) == (doc['lean_version'], doc['mathlib_revision'])
            imports = record['actual_imports_before_compilation']
            assert manifest['imports'] == imports
            expected_import_sources = import_closure(source) - {source}
            assert {entry['source'] for entry in imports.values()} == expected_import_sources
            assert len(imports) == len(expected_import_sources)
            for module, entry in imports.items():
                assert module == entry['source'].removeprefix('lean/').removesuffix('.lean').replace('/', '.')
                assert digest(entry['source']) == entry['source_sha256']
                assert digest(entry['object']) == entry['object_sha256']
                if not reused:
                    assert pairs[entry['source']] == (entry['source_sha256'], entry['object_sha256'])
            assert record['inputs_unchanged_after_compilation'] is True
            # Within a scope, different successful producer commands must have
            # different actual manifest paths. Reuses retain their producer path.
            assert manifest_name not in seen_manifests
            seen_manifests.add(manifest_name)
            manifests += 1
            imported_pairs += len(imports)
            record_result.update(
                before_command_manifest=manifest_name,
                before_command_manifest_sha256=record['inputs_before_compilation_sha256'],
                actual_original_imported_source_object_pairs=len(imports),
                actual_original_import_tuples_sha256=canonical_digest(imports),
                actual_before_after_imports_physically_rehashed=True)
        else:
            assert not strict_before, source
            limits.append({'source': source, 'accepted_producer_audit': producer,
                           'legacy_producer_has_no_before_command_import_manifest_or_tuple_record': True,
                           'later_receipts_not_retroattributed': True})
        records.append(record_result)
    return {
        'audit': str(audit_path.relative_to(ROOT)), 'audit_sha256': digest(value),
        'lean_version': doc['lean_version'], 'mathlib_revision': doc['mathlib_revision'],
        'targets': doc['targets'], 'recursive_public_project_sources': len(rows),
        'fresh_successful_commands': len(doc['checks']),
        'authenticated_exact_object_reuses': len(doc['reused_compilations']),
        'physical_before_manifest_checks': manifests, 'physical_original_import_pairs': imported_pairs,
        'standard_axiom_reports': report_count, 'records': records,
        'complete_actual_recursive_project_import_closure_checked': True,
        'all_recorded_source_and_original_object_bytes_rehashed': True,
        'before_command_provenance_complete': not limits,
        'legacy_producer_provenance_limits': limits
    }


def verify():
    production = audit('results/T_7_2/rank17/residual_projection_formal_verification.json')
    assert (production['recursive_public_project_sources'], production['fresh_successful_commands'],
            production['authenticated_exact_object_reuses']) == (36, 16, 20)
    historical = audit('lean/T_7_2/residual_projection_support/packet_verification.json', False)
    residual = audit('lean/T_7_2/normalized_residual_support/verification.json')
    assert (residual['recursive_public_project_sources'], residual['fresh_successful_commands'],
            residual['authenticated_exact_object_reuses']) == (24, 4, 20)
    by_source = {row['source']: row for row in historical['records']}
    versions = []
    for row in production['records']:
        old = by_source[row['source']]
        assert old['source_sha256'] == row['source_sha256']
        versions.append({'source': row['source'], 'source_sha256': row['source_sha256'],
                         'historical_accepted_object_sha256': old['object_sha256'],
                         'production_accepted_object_sha256': row['object_sha256'],
                         'both_actual_object_versions_independently_rehashed': True,
                         'object_bytes_equal': old['object_sha256'] == row['object_sha256']})
    return {
        'status': 'INDEPENDENT_T7_PROJECTION_COMPONENT_BINDINGS_PASSED',
        'clean_production_closure': production,
        'historical_projection_packet_closure': historical,
        'genuine_six_by_six_by_seven_residual_minor_closure': residual,
        'historical_and_production_object_versions': versions,
        'source_equality_never_substituted_for_object_equality': True,
        'new_lean_or_solver_execution_by_this_check': False,
        'scope': 'Physical authentication of actual accepted compiler artifacts. Literal emission, semantic review, and search conclusions are separate.'
    }


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.parse_args()
    print(json.dumps(verify(), indent=2))
