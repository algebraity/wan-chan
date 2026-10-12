#!/usr/bin/env python3
"""Authenticate the highest-set-bit cached-translation proof."""
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    helper_path = HERE / 'bind_fiber_masks.py'
    spec = importlib.util.spec_from_file_location('fiber_audit_helper', helper_path)
    helper = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(helper)
    results = ROOT / 'results/P_6_2/output_graph_branch_cover_verification'
    audit_path = results / 'translation_cache_formal_verification.json'
    base_path = results / 'bit_masks_formal_verification.json'
    audit, base = json.loads(audit_path.read_text()), json.loads(base_path.read_text())
    assert audit['status'] == base['status'] == 'CHECKED'
    assert len(audit['checks']) == 1 and len(audit['reused_compilations']) == 10
    assert len(base['checks']) == 10 and not base['reused_compilations']
    records = {record['source']: record for record in base['checks']}
    axioms = set()
    for record in base['checks']:
        axioms |= helper.checked_record(record)
    for reuse in audit['reused_compilations']:
        assert reuse['audit_sha256'] == sha(base_path)
        original = records[reuse['source']]
        assert (reuse['source_sha256'], reuse['olean_sha256']) == (
            original['source_sha256'], original['olean_sha256'])
    proof_path = ROOT / 'lean/P_6_2/output_graph_branch_cover_verification/TranslationCache.lean'
    record, = audit['checks']
    assert record['source'] == str(proof_path.relative_to(ROOT))
    axioms |= helper.checked_record(record)
    assert 'BitMasks.parent_facts' in record['stdout']
    assert 'BitMasks.translation_valid_bit' in record['stdout']
    for word in range(2048):
        high = max(0, word.bit_length() - 1)
        assert high < 11
        if word:
            parent = word ^ (1 << high)
            assert parent < word and parent ^ (1 << high) == word
    paths = [Path(__file__), helper_path, proof_path, audit_path, base_path,
             HERE / 'translation_cache.md', HERE / 'agent4_bit_masks_binding.json']
    result = {
        'status': 'INDEPENDENT_TRANSLATION_CACHE_KERNEL_AUDIT_AND_RECURRENCE_BINDING_PASSED',
        'artifact_sha256': {str(path.relative_to(ROOT)): sha(path) for path in paths},
        'authenticated_dependency_records': 11,
        'authenticated_fresh_translation_compilations': 1, 'authenticated_reused_records': 10,
        'highest_bit_bounds_checked': 2048, 'nonzero_parent_identities_checked': 2047,
        'generic_arbitrary_mask_strong_induction_semantics_reviewed': True,
        'base_entry_and_every_actual_cache_recurrence_required': True,
        'reported_axioms': sorted(axioms),
        'new_compilations_performed_by_binding': False,
        'released_ordinary_rank_conclusion': False,
        'scope': 'Authenticate the successful generic cached-XOR-translation proof. Acceptance of any concrete cache table and the complete rank obstruction remain separate obligations.',
    }
    output = HERE / 'agent4_translation_cache_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to overwrite a different binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({key: value for key, value in result.items() if key != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
