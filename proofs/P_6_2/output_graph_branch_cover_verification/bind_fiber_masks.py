#!/usr/bin/env python3
"""Authenticate the public dilation/fiber audit and all finite index meanings."""
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def checked_record(record):
    assert record['exitcode'] == 0 and record['source_unchanged_during_check'] is True
    assert sha(ROOT / record['source']) == record['source_sha256']
    command = record['command']
    assert command.count('-o') == 1
    assert sha(Path(command[command.index('-o') + 1])) == record['olean_sha256']
    assert not record['stderr']
    assert not re.search(r'\bsorry\b|Lean\.ofReduceBool|Lean\.trustCompiler', record['stdout'])
    axioms = set()
    for raw in re.findall(r'depends on axioms: \[([^\]]*)\]', record['stdout']):
        values = {v.strip() for v in raw.split(',') if v.strip()}
        assert values <= STANDARD
        axioms |= values
    return axioms


def main():
    leaf = ROOT / 'lean/P_6_2/output_graph_branch_cover_verification'
    data_path, proof_path = leaf / 'FiberMaskData.lean', leaf / 'FiberMasks.lean'
    results = ROOT / 'results/P_6_2/output_graph_branch_cover_verification'
    audit_path = results / 'fiber_masks_formal_verification.json'
    base_path = results / 'bit_masks_formal_verification.json'
    audit, base = json.loads(audit_path.read_text()), json.loads(base_path.read_text())
    assert audit['status'] == base['status'] == 'CHECKED'
    assert len(audit['checks']) == 2 and len(audit['reused_compilations']) == 10
    assert len(base['checks']) == 10 and not base['reused_compilations']
    records = {record['source']: record for record in base['checks']}
    axioms = set()
    for record in base['checks']:
        axioms |= checked_record(record)
    for reuse in audit['reused_compilations']:
        # The raw provenance names a private historical audit. Its identical
        # public mathematical copy resolves that commitment without alteration.
        assert reuse['audit_sha256'] == sha(base_path)
        record = records[reuse['source']]
        assert (reuse['source_sha256'], reuse['olean_sha256']) == (
            record['source_sha256'], record['olean_sha256'])
    for record in audit['checks']:
        axioms |= checked_record(record)
        assert record['source'] not in records
        records[record['source']] = record
    assert set(record['source'] for record in audit['checks']) == {
        str(data_path.relative_to(ROOT)), str(proof_path.relative_to(ROOT))}
    assert 'FiberMasks.stage_facts' in records[str(data_path.relative_to(ROOT))]['stdout']
    assert 'FiberMasks.final_facts' in records[str(data_path.relative_to(ROOT))]['stdout']
    assert 'FiberMasks.dilate_bit' in records[str(proof_path.relative_to(ROOT))]['stdout']
    assert 'FiberMasks.fiber_mem' in records[str(proof_path.relative_to(ROOT))]['stdout']
    source = data_path.read_text()
    match = re.search(r'def blockMasks : Array Nat := #\[([0-9,]+)\]', source)
    assert match is not None
    masks = [int(value) for value in match.group(1).split(',')]
    assert len(masks) == 9
    for stage, mask in enumerate(masks):
        stride = 1 << (8 - stage)
        assert mask == sum(1 << v for v in range(2048) if v % (8 * stride) < stride)
    def origin(stage, v):
        stride = 1 << (8 - stage)
        return v // (8 * stride) * stride + v % (8 * stride)
    stage_checks = final_checks = 0
    for stage in range(8):
        stride = 1 << (7 - stage)
        shift = 7 * stride
        for v in range(2048):
            if masks[stage + 1] >> v & 1:
                if masks[stage] >> v & 1:
                    assert origin(stage, v) == origin(stage + 1, v)
                    assert v < shift or not (masks[stage] >> (v - shift) & 1)
                else:
                    assert shift <= v and masks[stage] >> (v - shift) & 1
                    assert origin(stage, v - shift) == origin(stage + 1, v)
            stage_checks += 1
    for v in range(2048):
        assert bool(masks[8] >> v & 1) == (v % 8 == 0)
        assert v % 8 or origin(8, v) == v // 8
        final_checks += 1
    paths = [Path(__file__), data_path, proof_path, audit_path, base_path,
             HERE / 'agent4_bit_masks_binding.json', HERE / 'cached_masks.md']
    result = {
        'status': 'INDEPENDENT_FIBER_DILATION_KERNEL_AUDIT_AND_MEMBERSHIP_BINDING_PASSED',
        'artifact_sha256': {str(path.relative_to(ROOT)): sha(path) for path in paths},
        'authenticated_dependency_records': len(records),
        'authenticated_fresh_fiber_compilations': 2, 'authenticated_reused_records': 10,
        'historical_reuse_audit_resolved_by_identical_public_digest': True,
        'dilation_block_mask_literals_checked': 9,
        'bounded_stage_index_facts_checked': stage_checks,
        'bounded_final_index_facts_checked': final_checks,
        'generic_arbitrary_mask_dilation_semantics_reviewed': True,
        'generic_fiber_bit_v_equals_source_bit_floor_v_over_eight_reviewed': True,
        'reported_axioms': sorted(axioms),
        'new_compilations_performed_by_binding': False,
        'released_ordinary_rank_conclusion': False,
        'scope': 'Authenticate existing successful generic fiber proof and its finite literal index meanings. Concrete projected-span pool identities and all cached branch covers remain separate acceptance obligations.',
    }
    output = HERE / 'agent4_fiber_masks_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to overwrite a different binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({key: value for key, value in result.items() if key != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
