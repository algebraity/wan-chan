#!/usr/bin/env python3
"""Authenticate exact numerical streams and accepted-shape getter assembly."""
import importlib.util
import json
import math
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
    finite_path = ROOT / 'results/P_6_2/heavy_syndrome_shape_cover/finite_verification.json'
    assembly_path = ROOT / 'lean/P_6_2/heavy_syndrome_shape_cover/accepted_stream_verification.json'
    assert helper.sha(finite_path) == '0e90e8ed9097f0d59a86a4e6106abbaeb50b2313f4c98b2f95c3dacae64a69aa'
    assert helper.sha(assembly_path) == '9ff5a9cbf684236dcf6bf2f9a88d34945788f2cd3775d071c41cf429a8cbd557'
    finite = json.loads(finite_path.read_text())
    assembly = json.loads(assembly_path.read_text())
    assert finite['status'] == assembly['status'] == 'CHECKED'
    lengths = [math.comb(31, k) for k in range(6)] + [k * math.comb(31, k) for k in range(1, 5)]
    assert finite['frame_lengths'] == assembly['stream_lengths'] == lengths
    assert sum(lengths) == finite['record_count'] == assembly['records'] == 346674
    blocks = sum((n + 255) // 256 for n in lengths)
    assert blocks == finite['block_count'] == assembly['blocks'] == 1359
    assert sum((n + 255) // 256 - 1 for n in lengths) == 1349
    assert assembly['marked_zero_length'] == 0 and assembly['streams'] == 10
    assert len(finite['checks']) == 120
    records, axioms = {}, set()
    for row in finite['checks']:
        assert row['source'] not in records
        axioms.update(helper.checked_record(row))
        records[row['source']] = row
    assert len(assembly['authenticated_completed_numerical_modules']) == 71
    for item in assembly['authenticated_completed_numerical_modules']:
        row = records[item['source']]
        assert (item['source_sha256'], item['object_sha256']) == (
            row['source_sha256'], row['olean_sha256'])
    assert len(assembly['accepted_modules']) == 24
    audit_paths = []
    assembly_sources = []
    for item in assembly['accepted_modules']:
        source = ROOT / item['source']
        assert helper.sha(source) == item['source_sha256']
        assert item['exitcode'] == 0 and item['source_unchanged'] is True
        stem = source.stem
        audit_path = ROOT / ('.work/agent2/P_6_2/heavy_global_assembly/' + stem + '.audit.json')
        assert helper.sha(audit_path) == item['compilation_audit_sha256']
        raw = json.loads(audit_path.read_text())
        assert raw['exitcode'] == 0 and raw['source_unchanged'] is True
        assert helper.sha(ROOT / raw['source']) == helper.sha(source)
        assert raw['source_sha256'] == item['source_sha256']
        assert raw['olean_sha256'] == item['object_sha256']
        normalized = dict(raw, source=item['source'], source_unchanged_during_check=True)
        axioms.update(helper.checked_record(normalized))
        assert item['axiom_diagnostics'] == [line for line in raw['stdout'].splitlines()
                                             if 'depends on axioms:' in line]
        records[item['source']] = normalized
        assembly_sources.append(item['source'])
        audit_paths.append(audit_path)
    endpoint = 'lean/P_6_2/heavy_syndrome_shape_cover/AcceptedShapes.lean'
    assert '.acceptedShapes' in records[endpoint]['stdout']
    assert '.heavy_record_get_eq' in records[endpoint]['stdout']
    source_text = (ROOT / endpoint).read_text()
    for token in ['def acceptedShapes : HeavyShapeCover.AcceptedShapes', 'unmarked', 'marked', 'Fin.elim0']:
        assert token in source_text
    documents = [HERE / 'agent4_accepted_stream_review.md']
    for field in ['proof', 'semantic_correspondence']:
        doc = ROOT / assembly[field]['source']
        assert helper.sha(doc) == assembly[field]['sha256']
        documents.append(doc)
    artifacts = [Path(__file__), HELPER, finite_path, assembly_path, *audit_paths,
                 *documents, *(ROOT / p for p in records)]
    result = dict(
        status='INDEPENDENT_COMPLETE_HEAVY_NUMERICAL_STREAM_AND_ASSEMBLY_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in artifacts},
        authenticated_finite_source_object_records=120,
        authenticated_assembly_source_object_records=24,
        authenticated_numerical_records_shared_with_assembly=71,
        actual_heavy_domain_records=346674, streams=10,
        exact_stream_lengths=lengths, exact_blocks=1359, exact_cross_block_boundaries=1349,
        marked_zero_domain_explicitly_empty=True,
        strict_order_plus_exact_domain_cardinality_scope_reviewed=True,
        total_getter_and_partial_final_block_binding_reviewed=True,
        unconditional_concrete_acceptedShapes_endpoint_authenticated=True,
        complete_import_closure_claimed_by_this_binding=False,
        reported_axioms=sorted(axioms), new_compilations_performed_by_binding=False,
        complete_concrete_rank_Certificate_constructed=False,
        released_ordinary_rank_conclusion=False,
        scope='Complete heavy numerical component and scoped accepted stream/getter assembly. Full import closure and all remaining concrete rank-certificate components are separate.')
    output = HERE / 'agent4_accepted_stream_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
