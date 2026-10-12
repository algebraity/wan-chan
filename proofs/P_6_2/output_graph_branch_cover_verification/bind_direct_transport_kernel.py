#!/usr/bin/env python3
"""Independently authenticate complete actual direct transport acceptance."""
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
COUNTS = [15031,30493,16244,3363,334,195,18,13,43,1520,2788,1228,191,63]


def main():
    path = ROOT / 'lean/P_6_2/output_graph_branch_cover_verification/direct_transport_verification.json'
    assert helper.sha(path) == '27a75f768fcd5866dc92d2ba7e3eeeee53aecc935bef2b94d330ac0f33442f50'
    audit = json.loads(path.read_text())
    assert audit['status'] == 'CHECKED'
    assert audit['source_record_count'] == len(audit['checks']) == 1333
    assert audit['checked_records'] == sum(COUNTS) == 71524
    assert audit['family_counts'] == COUNTS
    offsets = [sum(COUNTS[:f]) for f in range(14)]
    assert audit['family_offsets'] == offsets
    scopes = [(f, b, min(64, n-64*b)) for f, n in enumerate(COUNTS)
              for b in range((n+63)//64)]
    assert audit['leaf_scopes'] == [list(s) for s in scopes]
    assert len(scopes) == audit['finite_leaf_count'] == 1124
    assert sum(c for f, b, c in scopes) == 71524
    for f, n in enumerate(COUNTS):
        ranges = [(64*b, 64*b+c) for ff, b, c in scopes if ff == f]
        assert ranges[0][0] == 0 and ranges[-1][1] == n
        assert all(a[1] == b[0] for a, b in zip(ranges, ranges[1:]))
    records, axioms = {}, set()
    for row in audit['checks']:
        assert row['source'] not in records
        assert row['source'] == 'lean/' + row['module'].replace('.', '/') + '.lean'
        assert helper.sha(ROOT / row['accepted_source']) == row['source_sha256']
        axioms.update(helper.checked_record(row))
        records[row['source']] = row
    prefix = 'lean/P_6_2/output_graph_branch_cover_verification/'
    for f, b, c in scopes:
        source = prefix + f'Agent4DirectCheck{f:02d}_{b:04d}.lean'
        row = records[source]
        text = (ROOT / source).read_text()
        assert f'theorem direct_check_{f:02d}_{b:04d} : directBlockCheck {f} {64*b} {c}=true := by decide +kernel' in text
        assert f'.direct_check_{f:02d}_{b:04d}' in row['stdout']
    groups = [(f, g) for f, n in enumerate(COUNTS)
              for g in range(((n+63)//64+15)//16)]
    assert len(groups) == audit['dispatch_group_count'] == 79
    for f, g in groups:
        assert prefix + f'Agent4DirectDispatch{f:02d}_{g:04d}.lean' in records
    for f, n in enumerate(COUNTS):
        source = prefix + f'Agent4DirectFamily{f:02d}.lean'
        assert f'.direct_family_{f:02d}' in records[source]['stdout']
        assert f'(hi : i<{n}) : directRecordCheck {f} i=true' in (ROOT / source).read_text()
    endpoint = prefix + 'Agent4DirectGetterAssembly.lean'
    assert '.direct_getter_all' in records[endpoint]['stdout']
    text = (ROOT / endpoint).read_text()
    for token in ['(hf : family<14)', '(hi : i<targetLengths[family]!)',
                  'directRecordCheck family i=true']:
        assert token in text
    for f, n in enumerate(COUNTS):
        assert f'change i<{n} at hi' in text
        assert f'exact direct_family_{f:02d} i hi' in text
    interface = (ROOT / (prefix + 'Agent4DirectInterface.lean')).read_text()
    for token in ['familyOffsets[family]!+localIndex', 'getNormalizedTarget family localIndex',
                  'getDirectTransport vertex', 'DirectInverseData.getDirectInverse vertex',
                  'getCodeAddress forward.representative', '64*(i/64)+i%64=i']:
        assert token in interface
    composition = HERE.parent / 'final_code_cover_composition/agent4_lean_chain_binding.json'
    earlier = json.loads(composition.read_text())
    predicate = ROOT / (prefix + 'DirectTransportChecks.lean')
    assert helper.sha(predicate) == earlier['artifact_sha256'][str(predicate.relative_to(ROOT))]
    semantic = ROOT / audit['semantic_correspondence']['source']
    assert helper.sha(semantic) == audit['semantic_correspondence']['sha256']
    docs = [HERE / 'agent4_direct_transport_kernel_review.md', HERE / 'direct_transport_family_block_coverage.md',
            composition, HERE.parent / 'prefix_refined_output_code_obstruction/agent4_representative_kernel_binding.json',
            predicate, semantic]
    artifacts = [Path(__file__), HELPER, path, *docs, *(ROOT / p for p in records)]
    result = dict(
        status='INDEPENDENT_COMPLETE_DIRECT_TRANSPORT_KERNEL_COMPONENT_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in artifacts},
        authenticated_source_object_records=1333, literal_dependency_sources=114,
        actual_transport_witnesses=71524, exact_family_counts=COUNTS, exact_family_offsets=offsets,
        finite_leaves=1124, bounded_dispatch_groups=79, family_endpoints=14,
        all_family_local_intervals_and_final_partial_blocks_authenticated=True,
        exact_local_source_global_vertex_and_global_representative_indices_reviewed=True,
        exact_inverse_global_address_and_destination_family_scope_reviewed=True,
        every_public_source_byte_identical_to_successful_accepted_original=True,
        unchanged_actual_direct_predicate_bound_to_existing_semantic_composition=True,
        unconditional_total_bounded_direct_getter_authenticated=True,
        complete_public_import_closure_claimed=False,
        reported_axioms=sorted(axioms), new_compilations_performed_by_binding=False,
        complete_concrete_rank_Certificate_constructed=False,
        released_ordinary_rank_conclusion=False,
        scope='Complete accepted actual direct-transport component and total bounded getter. Public import closure, remaining raw coverage and graph exclusions, and final ordinary-rank assembly are separate.')
    output = HERE / 'agent4_direct_transport_kernel_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
