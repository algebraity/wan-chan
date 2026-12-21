#!/usr/bin/env python3
"""Check complete public Lean import closures with actual before/after inputs.

The default checks the ordinary T7 baseline, including arbitrary quotient
linear functionals. Each build is isolated. Accepted prior compilations may
be reused only by matching both source and original regular-object digests.
"""
import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[2]
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}
LEAN_VERSION = 'Lean (version 4.34.1, x86_64-unknown-linux-gnu, commit 5045d0056413266e57c625dcd7c365b10e377c52, Release)'
MATHLIB_REVISION = 'd13f23b723b8a846827a245b89c10fc7d3f11612'


def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def now():
    return datetime.now(timezone.utc).isoformat()


def save(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix(path.suffix + '.tmp')
    temporary.write_text(json.dumps(value, indent=2) + '\n')
    temporary.replace(path)


def dependencies(targets):
    ordered, visited, active, direct = [], set(), set(), {}
    def visit(name):
        if name in visited:
            return
        if name in active:
            raise ValueError(f'Cyclic project import: {name}')
        active.add(name)
        source = ROOT / 'lean' / name
        children = []
        for line in re.findall(r'^import\s+([^\n]+)', source.read_text(), re.M):
            for module in line.split():
                child = module.replace('.', '/') + '.lean'
                if (ROOT / 'lean' / child).is_file():
                    children.append(child)
                    visit(child)
        direct[name] = children
        active.remove(name)
        visited.add(name)
        ordered.append(name)
    for name in targets:
        visit(name)
    return ordered, direct


def accepted(row):
    output = row.get('stdout', '') + row.get('stderr', '')
    axes = {a.strip() for group in re.findall(r'depends on axioms:\s*\[([^]]*)\]', output)
            for a in group.split(',') if a.strip()}
    return (row.get('exitcode') == 0 and row.get('source_unchanged_during_check') is True
            and row.get('olean_sha256') and not axes - STANDARD
            and not re.search(r'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler|declaration uses .sorry.', output))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--target', action='append', default=[],
                        help='Target relative to lean; defaults to T7 ActualForms.lean')
    parser.add_argument('--lean', type=Path, default=ROOT / '.work/agent3/lean-4.34.1-linux/bin/lean')
    parser.add_argument('--mathlib', type=Path, default=ROOT / '.work/agent3/mathlib')
    parser.add_argument('--build', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--reuse-audit', type=Path, action='append', default=[])
    args = parser.parse_args()
    build, destination = args.build.resolve(), args.output.resolve()
    if not build.is_relative_to(ROOT / '.work') or not destination.is_relative_to(ROOT / '.work'):
        parser.error('Generated objects and new audit outputs belong under .work.')
    if destination.exists() or (build.exists() and any(build.iterdir())):
        parser.error('Choose a new empty build and new audit path.')
    targets = args.target or ['T_7_2/encoding_semantics/ActualForms.lean']
    for name in targets:
        path = (ROOT / 'lean' / name).resolve()
        if not path.is_relative_to(ROOT / 'lean') or path.suffix != '.lean':
            parser.error('Targets must be public repository Lean sources.')
    ordered, direct = dependencies(targets)
    source_pins = {name: sha(ROOT / 'lean' / name) for name in ordered}
    build.mkdir(parents=True, exist_ok=True)
    mathlib, lean = args.mathlib.resolve(), args.lean.resolve()
    paths = [build, mathlib / '.lake/build/lib/lean']
    paths.extend(p / '.lake/build/lib/lean' for p in sorted((mathlib / '.lake/packages').iterdir()))
    env = dict(os.environ, LEAN_PATH=':'.join(map(str, paths)))
    version = subprocess.run([str(lean), '--version'], capture_output=True, text=True, check=True).stdout.strip()
    revision = subprocess.run(['git', 'rev-parse', 'HEAD'], cwd=mathlib,
                              capture_output=True, text=True, check=True).stdout.strip()
    assert (version, revision) == (LEAN_VERSION, MATHLIB_REVISION)
    audit = {'status': 'RUNNING', 'started_utc': now(), 'lean_version': version,
             'mathlib_revision': revision, 'targets': targets, 'checks': [],
             'reused_compilations': [], 'project_import_graph': direct,
             'all_project_sources_pinned_before_commands': source_pins,
             'scope': 'Complete actual project import closure, source pins made before commands, fresh kernel checks or exact accepted source/object reuse, actual imported objects fixed before and rehashed after every new command. Numeric literal emission and solver conclusions remain separate.'}
    reusable = {}
    for path in args.reuse_audit:
        path = path.resolve()
        old = json.loads(path.read_text())
        assert (old.get('status'), old.get('lean_version'), old.get('mathlib_revision')) == ('CHECKED', version, revision)
        for index, row in enumerate(old.get('checks', [])):
            if accepted(row):
                reusable[row['source']] = (path, index, row)
    objects, versions = {}, {}
    def imported_names(name):
        found = set()
        def add(child):
            if child not in found:
                found.add(child)
                for descendant in direct[child]:
                    add(descendant)
        for child in direct[name]:
            add(child)
        return sorted(found)
    failed = False
    for name in ordered:
        source, output = ROOT / 'lean' / name, build / Path(name).with_suffix('.olean')
        output.parent.mkdir(parents=True, exist_ok=True)
        assert sha(source) == source_pins[name], name
        relative = str(source.relative_to(ROOT))
        old = reusable.get(relative)
        if old and old[2]['source_sha256'] == source_pins[name]:
            previous_path, index, row = old
            original = Path(row['command'][row['command'].index('-o') + 1])
            if not original.is_absolute():
                original = ROOT / original
            assert original.is_file() and not original.is_symlink() and sha(original) == row['olean_sha256']
            shutil.copyfile(original, output)
            assert sha(output) == row['olean_sha256']
            audit['reused_compilations'].append({'source': relative,
                'source_sha256': source_pins[name], 'olean_sha256': sha(output),
                'authenticated_copy_object': str(output), 'audit': str(previous_path.relative_to(ROOT)),
                'audit_sha256': sha(previous_path), 'exact_record_location': ['checks', index]})
            print('reused', name, flush=True)
        else:
            imports = {}
            for child in imported_names(name):
                assert sha(ROOT / 'lean' / child) == source_pins[child]
                assert objects[child].is_file() and not objects[child].is_symlink()
                assert sha(objects[child]) == versions[child]
                imports[child.removesuffix('.lean').replace('/', '.')] = {
                    'source': 'lean/' + child, 'source_sha256': source_pins[child],
                    'object': str(objects[child]), 'object_sha256': versions[child]}
            manifest = {'status': 'PINNED_BEFORE_COMPILATION', 'created_utc': now(),
                        'lean_version': version, 'mathlib_revision': revision, 'imports': imports}
            manifest_path = build / '_verification_inputs' / Path(name).with_suffix('.json')
            assert not manifest_path.exists(), 'An actual before manifest must never be overwritten.'
            save(manifest_path, manifest)
            command = [str(lean), '-j1', '-R', str(ROOT / 'lean'), '-DmaxRecDepth=100000',
                       '-DmaxHeartbeats=0', '-o', str(output), str(source)]
            started = now()
            run = subprocess.run(command, cwd=ROOT, env=env, capture_output=True, text=True)
            after_inputs = all(sha(ROOT / value['source']) == value['source_sha256']
                               and sha(Path(value['object'])) == value['object_sha256']
                               for value in imports.values())
            row = {'source': relative, 'source_sha256': source_pins[name], 'command': command,
                   'exitcode': run.returncode, 'started_utc': started, 'checked_utc': now(),
                   'source_unchanged_during_check': sha(source) == source_pins[name],
                   'olean_sha256': sha(output) if run.returncode == 0 and output.is_file() else None,
                   'stdout': run.stdout, 'stderr': run.stderr,
                   'inputs_before_compilation': str(manifest_path.relative_to(ROOT)),
                   'inputs_before_compilation_sha256': sha(manifest_path),
                   'actual_imports_before_compilation': imports,
                   'inputs_unchanged_after_compilation': after_inputs}
            audit['checks'].append(row)
            save(destination, audit)
            if not accepted(row) or not after_inputs:
                failed = True
                print('failed', name, flush=True)
                break
            print('checked', name, flush=True)
        objects[name], versions[name] = output, sha(output)
    audit.update(status='FAILED' if failed else 'CHECKED', stopped_utc=now(),
                 project_source_count=len(ordered), fresh_kernel_checks=len(audit['checks']),
                 authenticated_reuse_count=len(audit['reused_compilations']))
    if not failed:
        assert all(sha(ROOT / 'lean' / name) == source_pins[name] and sha(objects[name]) == versions[name]
                   for name in ordered)
        audit['all_project_sources_and_objects_unchanged_at_completion'] = True
    save(destination, audit)
    return int(failed)


if __name__ == '__main__':
    raise SystemExit(main())
