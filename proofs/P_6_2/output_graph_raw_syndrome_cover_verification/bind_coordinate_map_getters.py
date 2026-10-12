#!/usr/bin/env python3
"""Authenticate the 398 accepted coordinate leaves and original-getter dispatch."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
HELPER = HERE.parent/'output_graph_branch_cover_verification/bind_fiber_masks.py'
spec = importlib.util.spec_from_file_location('audit_helper', HELPER)
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    leaf = ROOT/'lean/P_6_2/output_graph_raw_syndrome_cover_verification'
    audit_path = leaf/'coordinate_maps_verification.json'
    assert helper.sha(audit_path) == 'a2f214616613c0643672b057635f7fdf97ddd23cef4e634de20b1c0e35d9aa14'
    a = json.loads(audit_path.read_text())
    assert a['status'] == 'CHECKED' and len(a['checks']) == 49
    counts = [120,24,12,12,24,12,120,24,6,24,6,4,6,4]
    assert a['map_counts'] == counts and sum(counts) == a['map_count'] == 398
    records = {}
    axioms = set()
    declarations = set()
    for row in a['checks']:
        assert row['source'] not in records
        records[row['source']] = row
        axioms.update(helper.checked_record(row))
        checked = ROOT/row['checked_source']
        assert row['public_source_byte_identical_to_checked_source'] is True
        assert checked.read_bytes() == (ROOT/row['source']).read_bytes()
        text = (ROOT/row['source']).read_text()
        for f, i in re.findall(r'^theorem coordinate_map_(\d{2})_(\d{3})\s*:', text, re.M):
            pair = (int(f), int(i))
            assert pair not in declarations
            declarations.add(pair)
            assert f'coordinateMapCheck FastFrames.frame{f} FastFrames.coordinateMap{f}_{i}=true := by decide +kernel' in text
    expected = {(f, i) for f, n in enumerate(counts) for i in range(n)}
    assert declarations == expected
    for f in range(14):
        source = leaf/f'Agent4CoordinateGetter{f:02d}.lean'
        text = source.read_text()
        assert f'coordinate_family_{f:02d} (i : Nat) (hi : i<(getRawFrame {f}).coordinateMaps.size)' in text
        assert f'coordinateMapCheck (getRawFrame {f}) (getRawFrame {f}).coordinateMaps[i]! = true' in text
        assert f'change i<{counts[f]} at hi' in text
        assert f'.coordinate_family_{f:02d}' in records[str(source.relative_to(ROOT))]['stdout']
    endpoint = leaf/'Agent4CoordinateGetterAssembly.lean'
    text = endpoint.read_text()
    assert 'coordinate_getter_all (family : Nat) (hf : family<14)' in text
    assert 'coordinateMapCheck (getRawFrame family) (getRawFrame family).coordinateMaps[i]! = true' in text
    assert '.coordinate_getter_all' in records[str(endpoint.relative_to(ROOT))]['stdout']
    for source, digest in a['input_public_artifact_sha256'].items():
        assert helper.sha(ROOT/source) == digest
    artifacts = [Path(__file__), HELPER, audit_path, leaf/'coordinate_maps_semantics.md',
                 HERE/'coordinate_map_getter_assembly.md', *(ROOT/p for p in records),
                 *(ROOT/p for p in a['input_public_artifact_sha256'])]
    result = dict(
        status='EXACT_ORIGINAL_COORDINATE_GETTER_KERNEL_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in artifacts},
        accepted_source_object_records=49,
        actual_coordinate_map_leaves=398, original_frame_families=14,
        exact_original_bounded_getter_endpoint_authenticated=True,
        all_leaf_family_and_map_indices_exhaustively_bound=True,
        definitional_getter_correspondence_checked_in_accepted_proof_terms=True,
        reported_axioms=sorted(axioms),
        new_compilations_performed_by_binding=False,
        complete_import_closure_claimed=False,
        released_ordinary_rank_conclusion=False,
        scope='Authenticate the accepted coordinate-map component and exact original bounded getters. Full closure and all other final Certificate fields remain separate.')
    output = HERE/'agent4_coordinate_map_getters_binding.json'
    encoded = json.dumps(result, indent=2)+'\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
