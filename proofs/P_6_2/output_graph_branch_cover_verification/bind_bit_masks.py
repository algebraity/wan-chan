#!/usr/bin/env python3
"""Authenticate the public kernel audit and exact half-block mask semantics."""
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
STANDARD_AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    data_path = ROOT / 'lean/P_6_2/output_graph_branch_cover_verification/BitMaskData.lean'
    proof_path = data_path.with_name('BitMasks.lean')
    audit_path = ROOT / 'results/P_6_2/output_graph_branch_cover_verification/bit_masks_formal_verification.json'
    audit = json.loads(audit_path.read_text())
    assert audit['status'] == 'CHECKED'
    assert audit['reused_compilations'] == [] and len(audit['checks']) == 10
    records = {}
    dependencies = set()
    for record in audit['checks']:
        assert record['exitcode'] == 0 and record['source_unchanged_during_check'] is True
        source = ROOT / record['source']
        assert sha(source) == record['source_sha256']
        command = record['command']
        assert command.count('-o') == 1
        obj = Path(command[command.index('-o') + 1])
        assert sha(obj) == record['olean_sha256']
        assert not record['stderr']
        assert not re.search(r'\bsorry\b|Lean\.ofReduceBool|Lean\.trustCompiler', record['stdout'])
        for raw in re.findall(r'depends on axioms: \[([^\]]*)\]', record['stdout']):
            axioms = {word.strip() for word in raw.split(',') if word.strip()}
            assert axioms <= STANDARD_AXIOMS
            dependencies |= axioms
        records[record['source']] = record
    data_record = records[str(data_path.relative_to(ROOT))]
    proof_record = records[str(proof_path.relative_to(ROOT))]
    assert 'BitMasks.index_facts' in data_record['stdout']
    assert 'BitMasks.translate_bit' in proof_record['stdout']
    assert 'BitMasks.inclusion' in proof_record['stdout']
    source = data_path.read_text()
    match = re.search(r'def lowMasks : Array Nat := #\[([0-9,]+)\]', source)
    assert match is not None
    masks = [int(value) for value in match.group(1).split(',')]
    assert len(masks) == 11
    checked = 0
    for bit, mask in enumerate(masks):
        assert mask == sum(1 << v for v in range(2048) if not (v >> bit & 1))
        delta = 1 << bit
        for v in range(2048):
            if v >> bit & 1:
                assert delta <= v and mask >> (v - delta) & 1
                assert not (mask >> v & 1) and (v ^ delta) == v - delta
            else:
                assert delta > v or not (mask >> (v - delta) & 1)
                assert mask >> v & 1 and (v ^ delta) == v + delta
            checked += 1
    paths = [Path(__file__), data_path, proof_path, audit_path,
             HERE / 'bit_masks.md', HERE / 'cached_masks.md']
    result = {
        'status': 'INDEPENDENT_BITMASK_KERNEL_AUDIT_AND_MEMBERSHIP_BINDING_PASSED',
        'artifact_sha256': {str(path.relative_to(ROOT)): sha(path) for path in paths},
        'authenticated_fresh_compilations': 10,
        'mask_source_object_bindings': {
            str(path.relative_to(ROOT)): {
                'source_sha256': records[str(path.relative_to(ROOT))]['source_sha256'],
                'olean_sha256': records[str(path.relative_to(ROOT))]['olean_sha256'],
            } for path in [data_path, proof_path]
        },
        'low_mask_literals_checked': 11,
        'bounded_index_facts_checked': checked,
        'arbitrary_natural_mask_toggle_and_translation_semantics_reviewed': True,
        'survivor_inclusion_semantics_reviewed': True,
        'reported_axioms': sorted(dependencies),
        'new_compilations_performed_by_binding': False,
        'released_ordinary_rank_conclusion': False,
        'scope': 'Authenticate successful existing public compiler evidence and exact finite mask meanings. Concrete colored masks, cached-state acceptance, complete syndrome coverage and the final ordinary-rank consequence are separate obligations.',
    }
    output = HERE / 'agent4_bit_masks_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to overwrite a different binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({key: value for key, value in result.items() if key != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
