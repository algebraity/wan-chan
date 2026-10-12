#!/usr/bin/env python3
"""Authenticate generic and case-zero exclusion with their complete source closure."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('audit_helper', HERE/'bind_fiber_masks.py')
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    audit_path = ROOT/'results/P_6_2/output_graph_branch_cover_verification/case_exclusion_formal_verification.json'
    scoped_path = audit_path.with_name('case_exclusion_scoped_verification.json')
    assert helper.sha(audit_path) == '48f6bfad30f34fb6dde7cbd810acfb370cd0ac601a1835bb27c176a13a13a139'
    assert helper.sha(scoped_path) == '79896080994beeaccb7f3efd32bf6d6af1ce55ac200f4be1d4e3aba7a547ef18'
    audits = {}
    resolved = {}
    records = {}
    axioms = set()
    def load(path):
        if path not in audits:
            a = json.loads(path.read_text())
            assert a['status'] == 'CHECKED'
            audits[path] = a
        return audits[path]
    def resolve(path, source, wanted, stack=()):
        key = (path, source, wanted)
        if key in resolved:
            return resolved[key]
        assert path not in stack
        a = load(path)
        direct = [r for r in a['checks'] if r['source'] == source]
        assert len(direct) <= 1
        if direct:
            row = direct[0]
            axioms.update(helper.checked_record(row))
        else:
            reused = [r for r in a['reused_compilations'] if r['source'] == source]
            assert len(reused) == 1
            link = reused[0]
            previous = ROOT/link['audit']
            assert helper.sha(previous) == link['audit_sha256']
            row = resolve(previous, source, (link['source_sha256'], link['olean_sha256']), stack+(path,))
        assert (row['source_sha256'], row['olean_sha256']) == wanted
        if source in records:
            old = records[source]
            assert (old['source_sha256'], old['olean_sha256']) == wanted
        records[source] = row
        resolved[key] = row
        return row
    a = load(audit_path)
    assert len(a['checks']) == 1 and len(a['reused_compilations']) == 992
    seen = set()
    for row in a['checks']+a['reused_compilations']:
        source = row['source']
        assert source not in seen
        seen.add(source)
        resolve(audit_path, source, (row['source_sha256'], row['olean_sha256']))
    for source in seen:
        for module in re.findall(r'^import (P_6_2\.\S+)', (ROOT/source).read_text(), re.M):
            assert 'lean/'+module.replace('.', '/')+'.lean' in seen
    scoped = load(scoped_path)
    assert len(scoped['checks']) == 3
    for row in scoped['checks']:
        axioms.update(helper.checked_record(row))
        existing = records[row['source']]
        assert (existing['source_sha256'], existing['olean_sha256']) == (row['source_sha256'], row['olean_sha256'])
    leaf = 'lean/P_6_2/output_graph_branch_cover_verification/'
    assert '.accepted_case_no_embedding' in records[leaf+'CaseExclusion.lean']['stdout']
    assert '.AcceptedCase0000.no_embedding' in records[leaf+'Case0000Exclusion.lean']['stdout']
    assert 'does not depend on any axioms' in records[leaf+'CaseWeightBindings.lean']['stdout']
    manifest_path = ROOT/(leaf+'row_case_manifest.json')
    manifest = json.loads(manifest_path.read_text())
    case = manifest['cases'][0]
    assert case['index'] == 0 and case['node_count'] == 175 and case['block_count'] == 3
    for prior_path in [HERE/'agent4_accepted_case_semantics_binding.json', HERE/'agent4_first_row_cases_binding.json']:
        prior = json.loads(prior_path.read_text())
        for source, digest in prior['artifact_sha256'].items():
            if source in seen:
                assert records[source]['source_sha256'] == digest
    documents = [HERE/'agent4_case_exclusion_review.md',
                 ROOT/(leaf+'case_exclusion_semantics.md'), manifest_path,
                 HERE/'agent4_accepted_case_semantics_binding.json', HERE/'agent4_first_row_cases_binding.json']
    artifacts = [Path(__file__), HERE/'bind_fiber_masks.py', *audits, *documents, *(ROOT/p for p in seen)]
    result = dict(
        status='INDEPENDENT_CASE_EXCLUSION_KERNEL_CLOSURE_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in artifacts},
        authenticated_source_object_records=993,
        root_audit_fresh_records=1, root_audit_authenticated_reuses=992,
        scoped_records_authenticated=3,
        every_project_local_import_and_recursive_audit_commitment_authenticated=True,
        generic_tree_exclusion_and_exact_root_scope_reviewed=True,
        unconditional_concrete_exclusion_cases=[0],
        original_case_zero_rows=175,
        labelled_array_helper_has_no_axioms=True,
        actual_representative_weights_remain_separate=True,
        reported_axioms=sorted(axioms),
        new_compilations_performed_by_binding=False,
        released_ordinary_rank_conclusion=False,
        scope='Generic accepted-case tree exclusion and unconditional case-zero exclusion. Full representative/census acceptance and final ordinary-rank assembly remain separate.')
    output = HERE/'agent4_case_exclusion_binding.json'
    encoded = json.dumps(result, indent=2)+'\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
