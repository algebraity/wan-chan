#!/usr/bin/env python3
"""Incrementally authenticate three new modules over a frozen verified closure."""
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
    results = ROOT / 'results/P_6_2/final_code_cover_composition'
    current_path = results / 'concrete_finite_integration_formal_verification.json'
    old_path = results / 'transport_swap_formal_verification.json'
    binding_path = HERE / 'agent4_transport_swap_binding.json'
    assert helper.sha(current_path) == 'b33c67da676e9c8624e7f6c9cd5a967fa8467a328a9a693c97ab936c6814f8b2'
    assert helper.sha(old_path) == 'c82e16309b225a9632be5111323e82a2224517c9ab2348e41c7f17128fe7a72a'
    assert helper.sha(binding_path) == '6ba9f07f6a2d6e2ea6b64566ea7b05a7ae4f03656d331559c2699c850d08879f'
    current, old = json.loads(current_path.read_text()), json.loads(old_path.read_text())
    prior = json.loads(binding_path.read_text())
    assert current['status'] == old['status'] == 'CHECKED'
    assert current['lean_version'] == old['lean_version']
    assert current['mathlib_revision'] == old['mathlib_revision']
    records = {r['source']: r for r in current['checks']}
    old_records = {r['source']: r for r in old['checks']}
    assert len(records) == len(current['checks']) == 2035
    assert len(old_records) == 2032 and set(old_records) <= set(records)
    reuses = {r['source']: r for r in current['reused_compilations']}
    old_reuses = {r['source']: r for r in old['reused_compilations']}
    assert set(reuses) == set(old_records)
    audit_paths, digest_cache = {old_path, current_path}, {}
    coordinate_versions = {r['source']: r for r in prior['independently_authenticated_coordinate_object_versions']}
    alternate_coordinate_versions = []
    for source, previous in old_records.items():
        row, link = records[source], reuses[source]
        assert row['source_sha256'] == previous['source_sha256']
        wanted = (row['source_sha256'], row['olean_sha256'])
        alternative = row['olean_sha256'] != previous['olean_sha256']
        if alternative:
            version = coordinate_versions[source]
            assert version['unchanged_source_sha256'] == row['source_sha256']
            assert version['fresh_object_sha256'] == previous['olean_sha256']
            assert version['historical_object_sha256'] == row['olean_sha256']
            alternate_coordinate_versions.append(source)
        assert (link['source_sha256'], link['olean_sha256']) == wanted
        assert prior['artifact_sha256'][source] == previous['source_sha256']
        assert helper.sha(ROOT / source) == previous['source_sha256']
        path = ROOT / link['audit'];audit_paths.add(path)
        if path not in digest_cache:
            digest_cache[path] = helper.sha(path)
        assert digest_cache[path] == link['audit_sha256']
        if alternative:
            assert link['audit'] == 'results/P_6_2/output_graph_raw_syndrome_cover_verification/coordinate_maps_normalized_verification.json'
            assert link['audit_sha256'] == 'b74f00cc4b0561f256167f0d7494960b05d307e0349033faa78d49d96f5a3bc0'
            normalized = json.loads(path.read_text())
            match = [r for r in normalized['checks'] if r['source'] == source]
            assert len(match) == 1 and (match[0]['source_sha256'], match[0]['olean_sha256']) == wanted
        elif source in old_reuses:
            assert link == old_reuses[source]
        else:
            assert path == old_path and link['audit_sha256'] == helper.sha(old_path)
    assert len(alternate_coordinate_versions) == 49
    fresh = set(records) - set(old_records)
    prefix = 'lean/P_6_2/output_graph_raw_syndrome_cover_verification/'
    assert fresh == {prefix + 'AdjacentListEvaluation.lean', prefix + 'HierarchicalStreams.lean',
                     'lean/P_6_2/final_code_cover_composition/ConcreteFiniteFields.lean'}
    axioms = set(prior['reported_axioms'])
    direct_imports = set()
    for source in records:
        imports = re.findall(r'^import (P_6_2\.\S+)', (ROOT / source).read_text(), re.M)
        for module in imports:
            imported = 'lean/' + module.replace('.', '/') + '.lean'
            assert imported in records
            if source in fresh:
                direct_imports.add(imported)
    for source in fresh:
        row = records[source]
        axioms.update(helper.checked_record(row))
        assert helper.sha(ROOT / row['authenticated_copy_object']) == row['olean_sha256']
    for source in direct_imports:
        row = records[source]
        p = ROOT / row['authenticated_copy_object']
        assert p.is_file() and not p.is_symlink()
        assert helper.sha(p) == row['olean_sha256']
    endpoints = {
        prefix + 'AdjacentListEvaluation.lean': ['adjacent_array_sound', 'adjacent_block_sound'],
        prefix + 'HierarchicalStreams.lean': ['joined_index', 'checked_stream_of_parts'],
        'lean/P_6_2/final_code_cover_composition/ConcreteFiniteFields.lean': ['certificate_of_raw_and_saved_graphs']}
    for source, names in endpoints.items():
        for name in names:
            assert '.' + name in records[source]['stdout']
    constructor = (ROOT / 'lean/P_6_2/final_code_cover_composition/ConcreteFiniteFields.lean').read_text()
    assert '(hraw : RawStreamAccepted get) (hgraphs : SavedGraphsExcluded)' in constructor
    assert 'Fin (getRawFrame f).expectedLength' in constructor
    assert 'no_true_graph_getter j hj (hgraphs j hj)' in constructor
    for text in ['shapes := HeavyShapeCover.CertificateData.acceptedShapes',
                 'mapsAccepted := RawSyndromeCover.Agent4CoordinateCertificates.coordinate_getter_all',
                 'directAccepted := OutputGraphBranchCover.Agent4DirectCertificates.direct_getter_all',
                 'representativeAccepted := OutputGraphObstruction.CertificateData.representative_check_all',
                 'addressBound := OutputGraphObstruction.CertificateData.code_address_getter_all',
                 'representativeAddress := OutputGraphObstruction.CertificateData.representative_address_all']:
        assert text in constructor
    artifacts = [Path(__file__), HELPER, *audit_paths, binding_path,
                 HERE / 'agent4_concrete_finite_integration_review.md',
                 *(ROOT / s for s in sorted(records))]
    result = dict(
        status='INDEPENDENT_INCREMENTAL_CONCRETE_FINITE_CONSTRUCTOR_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in artifacts},
        complete_import_source_records=2035, newly_authenticated_compilations=3,
        exact_reused_source_object_provenance_pairs=2032,
        reused_prior_primary_object_versions=1983,
        reused_previously_authenticated_historical_coordinate_versions=alternate_coordinate_versions,
        previously_authenticated_full_closure_binding_sha256=helper.sha(binding_path),
        direct_import_copy_objects_rehashed=len(direct_imports),
        repeated_independent_bulk_rehash_of_all2032_reused_objects=False,
        all_project_local_imports_and_prior_record_commitments_preserved=True,
        adjacent_list_checker_implies_original_complete_block_predicate=True,
        hierarchical_checked_parts_preserve_all_original_stream_obligations=True,
        constructor_unconditional_components_and_actual_addresses_reviewed=True,
        remaining_constructor_hypotheses=['RawStreamAccepted get', 'SavedGraphsExcluded (all2431 exact ordered-weight tables)'],
        reported_axioms=sorted(axioms), new_compilations_performed_by_binding=False,
        complete_concrete_Certificate_constructed=False, released_ordinary_rank_conclusion=False,
        scope='Three new accepted modules with exact reused2032-source closure commitments and copied direct-import checks. Actual exhaustive raw acceptance and all-case graph exclusions remain explicit hypotheses.')
    output = HERE / 'agent4_concrete_finite_integration_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
