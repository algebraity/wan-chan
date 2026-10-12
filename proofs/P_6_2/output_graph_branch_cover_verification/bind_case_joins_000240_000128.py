#!/usr/bin/env python3
"""Authenticate a fixed bounded case/weight/exclusion checkpoint."""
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


def main():
    results = ROOT / 'results/P_6_2/output_graph_branch_cover_verification'
    path = results / 'case_joins_formal_000240_000128.json'
    assert helper.sha(path) == '5a8e319aecc5d323134abeea31bff03fce7ee1ab418ba8016bc2caf3275fb9f5'
    audits, resolved, records, axioms = {}, {}, {}, set()

    def load(p):
        if p not in audits:
            a = json.loads(p.read_text())
            assert a['status'] == 'CHECKED'
            audits[p] = a
        return audits[p]

    def resolve(p, source, wanted, stack=()):
        assert p not in stack
        key = (p, source, wanted)
        if key in resolved:
            return resolved[key]
        a = load(p)
        direct = [r for r in a.get('checks', []) if r['source'] == source]
        assert len(direct) <= 1
        if direct:
            row = direct[0]
            if source not in records:
                axioms.update(helper.checked_record(row))
        else:
            links = [r for r in a.get('reused_compilations', []) if r['source'] == source]
            assert len(links) == 1
            link = links[0]
            previous = ROOT / link['audit']
            assert helper.sha(previous) == link['audit_sha256']
            row = resolve(previous, source, (link['source_sha256'], link['olean_sha256']), stack + (p,))
        assert (row['source_sha256'], row['olean_sha256']) == wanted
        if source in records:
            assert (records[source]['source_sha256'], records[source]['olean_sha256']) == wanted
        records[source] = row
        resolved[key] = row
        return row

    audit = load(path)
    assert len(audit['checks']) == 2 and len(audit['reused_compilations']) == 2356
    scope = set()
    for item in audit['checks'] + audit['reused_compilations']:
        assert item['source'] not in scope
        scope.add(item['source'])
        resolve(path, item['source'], (item['source_sha256'], item['olean_sha256']))
    assert len(scope) == 2358
    for source in scope:
        for module in re.findall(r'^import (P_6_2\.\S+)', (ROOT / source).read_text(), re.M):
            assert 'lean/' + module.replace('.', '/') + '.lean' in scope
    rows_path = results / 'row_cases_kernel_000240.json'
    joins_path = results / 'case_joins_kernel_000467_002.json'
    rows, joins = load(rows_path), load(joins_path)
    manifest_path = ROOT / rows['case_manifest']
    assert helper.sha(manifest_path) == rows['case_manifest_sha256'] == joins['case_manifest_sha256']
    manifest = json.loads(manifest_path.read_text())
    expected = {c['index']: c for c in manifest['cases']}
    assert len(expected) == 2431
    accepted = {c['case_index']: c for c in rows['accepted_cases']}
    assert len(accepted) == rows['accepted_case_count'] == 240
    assert sum(c['nodes'] for c in accepted.values()) == rows['accepted_node_count'] == 117809
    assert sum(c['blocks'] for c in accepted.values()) == rows['accepted_block_count'] == 1970
    for i, c in accepted.items():
        original = expected[i]
        assert c['status'] == 'CHECKED'
        assert c['nodes'] == original['node_count'] and c['root'] == original['root']
        assert c['key'] == original['key'] and c['blocks'] == (c['nodes'] + 63) // 64
    assert joins['accepted_weight_case_count'] == len(set(joins['accepted_weight_cases'])) == 467
    assert joins['accepted_exclusion_case_count'] == 128
    assert joins['accepted_exclusion_groups'] == [
        dict(group=0, case_start=0, case_stop=64),
        dict(group=2, case_start=128, case_stop=192)]
    excluded = list(range(64)) + list(range(128, 192))
    assert set(excluded) <= accepted.keys()
    assert set(excluded) <= set(joins['accepted_weight_cases'])
    additional = {}
    for checkpoint in [rows, joins]:
        for row in checkpoint['checks']:
            if row['source'] in records:
                current = records[row['source']]
                assert (row['source_sha256'], row['olean_sha256']) == (
                    current['source_sha256'], current['olean_sha256'])
            else:
                # The scoped collection also records unused weight bindings.
                # They are not members of the 2,358-source import closure.
                if row['source'] not in additional:
                    axioms.update(helper.checked_record(row))
                    additional[row['source']] = row
                else:
                    previous = additional[row['source']]
                    assert (row['source_sha256'], row['olean_sha256']) == (
                        previous['source_sha256'], previous['olean_sha256'])
    prefix = 'lean/P_6_2/output_graph_branch_cover_verification/'
    for i in excluded:
        group = i // 64
        endpoint = records[prefix + f'CaseExclusions{group:03d}.lean']
        assert f'AcceptedCase{i:04d}.no_ordered_weight_graph' in endpoint['stdout']
        text = (ROOT / (prefix + f'Case{i:04d}WeightBinding.lean')).read_text()
        assert f'representativeBlock{i // 16:04d}[{i % 16}]!' in text
        assert f'Case{i:04d}.weights=representative.orderedWeights' in text
    docs = [HERE / 'agent4_case_joins_000240_000128_review.md',
            ROOT / (prefix + 'case_joins_semantics.md'),
            HERE.parent / 'prefix_refined_output_code_obstruction/agent4_representative_kernel_binding.json',
            HERE / 'agent4_case_exclusion_binding.json']
    artifacts = [Path(__file__), HELPER, *audits, manifest_path, *docs,
                 *(ROOT / p for p in scope), *(ROOT / p for p in additional)]
    result = dict(
        status='INDEPENDENT_BOUNDED_CASE_ROW_WEIGHT_AND_EXCLUSION_JOIN_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in artifacts},
        authenticated_source_object_records=2358,
        additional_scoped_collection_source_object_records=len(additional),
        root_audit_fresh_records=2, root_audit_authenticated_reuses=2356,
        exact_original_row_cases=240, exact_original_row_nodes=117809,
        exact_original_row_blocks=1970, exact_saved_weight_cases=467,
        exact_unconditional_saved_weight_exclusion_cases=excluded,
        every_project_local_import_and_historical_reuse_commitment_authenticated=True,
        full_import_closure_claim_for_unused_extra_weight_bindings=False,
        original_row_predicate_and_root_scope_reviewed=True,
        exact_global_representative_block_and_offset_checked=True,
        coefficient_labels_preserved_by_weight_function_equality=True,
        reported_axioms=sorted(axioms), new_compilations_performed_by_binding=False,
        complete_all2431_graph_exclusions_claimed=False,
        released_ordinary_rank_conclusion=False,
        scope='Exact bounded row/weight/graph-exclusion checkpoint. Remaining case exclusions and final complete concrete rank certificate are separate.')
    output = HERE / 'agent4_case_joins_000240_000128_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
