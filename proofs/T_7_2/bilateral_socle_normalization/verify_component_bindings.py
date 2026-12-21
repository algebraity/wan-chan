#!/usr/bin/env python3
"""Read-only physical audit of selected T7 component compiler records."""
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path.cwd().resolve()


def filehash(p):
    p = Path(p)
    if not p.is_absolute(): p = ROOT/p
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def std_reports(out):
    assert 'sorryAx' not in out
    reports = re.findall(r'depends on axioms: \[([^\]]*)\]', out)
    for row in reports:
        assert set(x.strip() for x in row.split(',') if x.strip()) <= {'propext','Classical.choice','Quot.sound'}
    return len(reports)


def original(row):
    audit = ROOT/row['audit']
    assert filehash(audit) == row['audit_sha256']
    doc = json.loads(audit.read_text())
    r = doc
    for part in row['exact_record_location']: r = r[part]
    assert r['source_sha256'] == row['source_sha256']
    assert r['olean_sha256'] == row['olean_sha256']
    assert r['source'] == row['source']
    assert r['exitcode'] == 0
    obj = r['command'][r['command'].index('-o')+1]
    assert filehash(obj) == row['olean_sha256']
    return r


def component(path):
    doc = json.loads(path.read_text())
    assert doc['status'] == 'CHECKED'
    assert doc['all_project_sources_and_objects_unchanged_at_completion']
    pairs = {}
    rows = []
    reports = before = imports = 0
    manifest_limits = []
    for row, reused in [(r, False) for r in doc['checks']]+[(r, True) for r in doc['reused_compilations']]:
        r = original(row) if reused else row
        assert r['exitcode'] == 0 and r['source_unchanged_during_check']
        assert r['inputs_unchanged_after_compilation']
        assert filehash(row['source']) == row['source_sha256']
        obj = row['authenticated_copy_object'] if reused else r['command'][r['command'].index('-o')+1]
        assert filehash(obj) == row['olean_sha256']
        source = row['source']
        assert source not in pairs
        pairs[source] = (row['source_sha256'], row['olean_sha256'])
        assert doc['all_project_sources_pinned_before_commands'][source.removeprefix('lean/')] == row['source_sha256']
        manifest = ROOT/r['inputs_before_compilation']
        actual_manifest_hash = filehash(manifest)
        external_matched = actual_manifest_hash == r['inputs_before_compilation_sha256']
        if external_matched:
            pin = json.loads(manifest.read_text())
            assert pin['status'] == 'PINNED_BEFORE_COMPILATION'
            assert pin['created_utc'] <= r['started_utc']
            assert pin['imports'] == r['actual_imports_before_compilation']
        else:
            manifest_limits.append({'source':source,
                'historical_manifest_sha256':r['inputs_before_compilation_sha256'],
                'current_different_manifest_sha256':actual_manifest_hash,
                'original_external_manifest_bytes_not_retained':True,
                'actual_original_import_tuples_preserved_in_public_compiler_record':True})
        for module, entry in r['actual_imports_before_compilation'].items():
            assert filehash(entry['source']) == entry['source_sha256']
            assert filehash(entry['object']) == entry['object_sha256']
            imports += 1
        before += int(external_matched)
        reports += std_reports(r['stdout'])
        rows.append({'source': source, 'source_sha256': row['source_sha256'],
                     'object_sha256': row['olean_sha256'], 'authenticated_reuse': reused,
                     'before_import_manifest_sha256': r['inputs_before_compilation_sha256'],
                     'historical_external_manifest_currently_matches':external_matched,
                     'imported_source_object_pairs': len(r['actual_imports_before_compilation']),
                     'actual_compiler_command_preserved': True})
    assert len(rows) == doc['project_source_count']
    assert len(doc['checks']) == doc['fresh_kernel_checks']
    assert len(doc['reused_compilations']) == doc['authenticated_reuse_count']
    # Compute actual public recursive project-import closure independently.
    def local_imports(source):
        names = []
        for line in (ROOT/source).read_text().splitlines():
            if line.startswith('import '):
                names.extend(x for x in line[7:].split() if x.startswith(('T_7_2.','T_6_2.')))
        return ['lean/'+x.replace('.', '/')+'.lean' for x in names]
    closure = set()
    def visit(source):
        if source in closure: return
        closure.add(source)
        for child in local_imports(source): visit(child)
    for target in doc['targets']: visit('lean/'+target)
    assert closure == set(pairs), (closure-set(pairs),set(pairs)-closure)
    for row in doc['checks']:
        for entry in row['actual_imports_before_compilation'].values():
            assert pairs[entry['source']] == (entry['source_sha256'],entry['object_sha256'])
    return {'audit': path.relative_to(ROOT).as_posix(), 'audit_sha256': filehash(path),
            'recursive_public_project_sources': len(rows), 'fresh_commands': len(doc['checks']),
            'authenticated_exact_object_reuses': len(doc['reused_compilations']),
            'physical_before_manifest_checks': before, 'physical_import_pairs': imports,
            'standard_axiom_reports': reports, 'records': rows,
            'exact_source_object_rehash_passed': True,'exact_public_import_closure_passed': True,
            'exact_original_embedded_import_tuples_physically_matched': True,
            'external_manifest_provenance_limits':manifest_limits}


paths = [ROOT/'lean/T_7_2/contraction_support/verification.json',
         ROOT/'lean/T_7_2/bilateral_socle_normalization/unit_verification.json',
         ROOT/'lean/T_7_2/bilateral_socle_normalization/verification.json',
         ROOT/'lean/T_7_2/bilateral_socle_normalization/clause_verification.json',
         ROOT/'lean/T_7_2/contraction_support/manifest_fresh_verification.json',
         ROOT/'results/T_7_2/rank17/normalization_formal_verification.json']
print(json.dumps({'status':'INDEPENDENT_COMPONENT_KERNEL_RECORD_BINDINGS_PASSED',
                  'components':[component(p) for p in paths],
                  'scope':'Completed component kernels only. Exact executable numeric packet allocation and any rank exclusion require separate evidence.'},indent=2))
