#!/usr/bin/env python3
"""Incremental binding of six actual-getter graph dispatcher modules."""
import importlib.util
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
HELPER = HERE.parent / 'output_graph_branch_cover_verification/bind_fiber_masks.py'
spec = importlib.util.spec_from_file_location('helper', HELPER)
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    result_dir = ROOT / 'results/P_6_2/saved_graph_case_dispatch'
    full_path = result_dir / 'formal_verification_000320.json'
    scoped_path = result_dir / 'scoped_verification_000320.json'
    old_path = ROOT / 'results/P_6_2/output_graph_branch_cover_verification/grouped_rows_formal_000320.json'
    rep_path = ROOT / 'results/P_6_2/prefix_refined_output_code_obstruction/representative_formal_verification.json'
    old_binding_path = HERE.parent / 'output_graph_branch_cover_verification/agent4_grouped_rows_000320_binding.json'
    rep_binding_path = HERE.parent / 'prefix_refined_output_code_obstruction/agent4_representative_kernel_binding.json'
    assert helper.sha(full_path) == 'e93c331b31304af08735a2e70946fa22543358d4e96c3ea67582e25e39eb3c9c'
    assert helper.sha(scoped_path) == 'e943e75d5d8332fc534eec8ed0541f02578f37bc5643bf66b8cd8ea4f21211ef'
    assert helper.sha(rep_binding_path) == 'fb0ab202a4cd16e1c89debb335bd751931a3b0ded1da8088a30bdd759e168d10'
    full, scoped, old, rep = [json.loads(p.read_text()) for p in [full_path, scoped_path, old_path, rep_path]]
    old_binding, rep_binding = [json.loads(p.read_text()) for p in [old_binding_path, rep_binding_path]]
    assert old_binding['artifact_sha256'][str(old_path.relative_to(ROOT))] == helper.sha(old_path)
    assert rep_binding['artifact_sha256'][str(rep_path.relative_to(ROOT))] == helper.sha(rep_path)
    assert full['status'] == scoped['status'] == old['status'] == rep['status'] == 'CHECKED'
    assert len(full['checks']) == 0 and len(full['reused_compilations']) == 2791
    assert len(scoped['checks']) == 6
    known = {}
    for audit in [old, rep]:
        for row in audit['checks'] + audit['reused_compilations']:
            known.setdefault(row['source'], set()).add((row['source_sha256'], row['olean_sha256']))
    rows = {r['source']: r for r in full['reused_compilations']}
    fresh = {r['source']: r for r in scoped['checks']}
    prefix = 'lean/P_6_2/saved_graph_case_dispatch/'
    expected = {prefix+'Base.lean', *(prefix+f'Group{g:03d}.lean' for g in [0,1,2,3,10])}
    assert set(fresh) == expected and len(rows) == 2791
    axioms = set(old_binding['reported_axioms']) | set(rep_binding['reported_axioms'])
    audit_paths, digest_cache = {full_path, scoped_path, old_path, rep_path}, {}
    for source, row in rows.items():
        p = ROOT / row['audit']; audit_paths.add(p)
        if p not in digest_cache:
            digest_cache[p] = helper.sha(p)
        assert digest_cache[p] == row['audit_sha256']
        assert helper.sha(ROOT / source) == row['source_sha256']
        pair = (row['source_sha256'], row['olean_sha256'])
        if source in fresh:
            r = fresh[source]
            assert pair == (r['source_sha256'], r['olean_sha256'])
            assert p == scoped_path
            axioms.update(helper.checked_record(r))
            assert helper.sha(ROOT / r['checked_source']) == r['source_sha256']
            assert r['public_source_byte_identical_to_checked_source'] is True
        else:
            assert pair in known[source], (source, 'unauthenticated prior object version')
            committed = (old_binding['artifact_sha256'].get(source), rep_binding['artifact_sha256'].get(source))
            assert row['source_sha256'] in committed
        for mod in re.findall(r'^import (P_6_2\.\S+)', (ROOT / source).read_text(), re.M):
            assert 'lean/'+mod.replace('.', '/')+'.lean' in rows
    base = (ROOT / (prefix+'Base.lean')).read_text()
    assert '∀ j : Nat, lo≤j → j<hi →' in base
    assert 'F : Coeff →ₗ[F2] Packed' in base
    assert "rw [(CertificateData.representative_access_eq j hj).1]" in base
    assert '(j/16))[j%16]!).orderedWeights[q.val]!' in base
    leaves = []
    for g in [0,1,2,3,10]:
        text = (ROOT / (prefix+f'Group{g:03d}.lean')).read_text()
        lo, hi = 64*g, 64*(g+1)
        assert f'SavedGraphsExcludedOn {lo} {hi}' in text
        equations = [int(v) for v in re.findall(r'have he : j=(\d+) := by omega', text)]
        transfers = [int(v) for v in re.findall(r'apply representative_graph_transport (\d+) \(by decide\)', text)]
        cases = [int(v) for v in re.findall(r'exact GroupedCase(\d{4})\.no_ordered_weight_graph', text)]
        assert equations == transfers == cases == list(range(lo,hi))
        leaves.extend(cases)
    assert len(leaves) == len(set(leaves)) == 320
    snapshots, input_union, alternate_inputs, manifest_views = [], {}, [], []
    for source in sorted(fresh):
        name = Path(source).stem
        snapshot = ROOT / f'.work/agent1/P_6_2/saved_graph_dispatch/audits/{name}.inputs.json'
        snapshots.append(snapshot)
        inputs = json.loads(snapshot.read_text())
        manifest_views.append(dict(consumer_source=source,
            original_manifest_sha256=helper.sha(snapshot),
            loaded_modules=sorted(inputs)))
        for mod, item in inputs.items():
            src = 'lean/'+mod.replace('.', '/')+'.lean'
            pair = (item['source_sha256'],item['olean_sha256'])
            if src in fresh:
                assert pair == (fresh[src]['source_sha256'],fresh[src]['olean_sha256'])
            else:
                assert pair in known[src]
            assert item['source_sha256'] == rows[src]['source_sha256']
            if item['olean_sha256'] != rows[src]['olean_sha256']:
                assert src.endswith(('RepresentativeSmallPart000.lean','RepresentativeSmallPart002.lean'))
                alternate_inputs.append(dict(consumer=source, imported_source=src,
                    loaded_object_sha256=item['olean_sha256'], selected_closure_object_sha256=rows[src]['olean_sha256']))
            for imported in item['imports']:
                assert imported in inputs
            normalized = dict(source=src, source_sha256=item['source_sha256'],
                olean_sha256=item['olean_sha256'], project_imports=item['imports'])
            if mod in input_union:
                assert input_union[mod] == normalized
            input_union[mod] = normalized
    assert len(alternate_inputs) == 12 and len({v['imported_source'] for v in alternate_inputs}) == 2
    artifacts = [Path(__file__), HELPER, HERE/'agent4_dispatch_000320_review.md',
                 HERE/'proof.md', ROOT/'lean/P_6_2/saved_graph_case_dispatch/semantics.md',
                 old_binding_path, rep_binding_path, *audit_paths, *snapshots,
                 *(ROOT / s for s in sorted(rows))]
    output = dict(status='INDEPENDENT_INCREMENTAL_ACTUAL_GETTER_GRAPH_DISPATCH_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in artifacts},
        complete_selected_closure_records=2791, newly_authenticated_dispatch_compilations=6,
        reused_previously_authenticated_source_object_pairs=2785,
        actual_getter_case_indices=leaves, checked_group_intervals=[[0,64],[64,128],[128,192],[192,256],[640,704]],
        original_case_labels_and_fixed_coefficient_labels_preserved=True,
        previously_authenticated_loaded_versions_distinct_from_selected_closure=alternate_inputs,
        immutable_input_manifest_union_records=len(input_union),
        normalized_public_loaded_input_commitments=input_union,
        per_compilation_input_manifest_commitments_and_membership=manifest_views,
        all_project_local_imports_preserved=True, reported_axioms=sorted(axioms),
        repeated_bulk_rehash_of_all_prior_import_objects=False,
        new_compilations_performed_by_binding=False, complete_case_census_excluded=False,
        complete_concrete_Certificate_constructed=False, released_ordinary_rank_conclusion=False,
        scope='Bounded actual-getter graph exclusions at320 of2431 indices, with six new compiler-object authentications and exact prior independently authenticated import-version commitments.')
    path = HERE/'agent4_dispatch_000320_binding.json'
    encoded = json.dumps(output,indent=2)+'\n'
    if path.exists():
        assert path.read_text() == encoded, 'Refusing to change a frozen binding.'
    else:
        path.write_text(encoded)
    print(json.dumps({k:v for k,v in output.items() if k not in ['artifact_sha256','actual_getter_case_indices',
          'previously_authenticated_loaded_versions_distinct_from_selected_closure',
          'normalized_public_loaded_input_commitments',
          'per_compilation_input_manifest_commitments_and_membership']},indent=2))


if __name__ == '__main__':
    main()
