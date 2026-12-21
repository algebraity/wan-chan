#!/usr/bin/env python3
"""Read-only additive binding of the actual fresh T7 Frobenius release gate."""
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
COMPONENT = 'proofs/T_7_2/ordinary_frobenius_permutations/agent4_frobenius_component_binding.json'
COMPONENT_SHA256 = '6255ccac58643d0d9010f66dc66b0d9cfb102871d3b3875ed4d4024cfa3a9406'
GATE = 'results/T_7_2/ordinary_frobenius_permutations/formal_verification.json'
GATE_SHA256 = '9f9e02a3c3dd678bdae4398700c3c6dad5e83e9de87f7b611faab27845c99496'


def digest(value):
    p = Path(value)
    p = p if p.is_absolute() else ROOT / p
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def verify():
    assert digest(COMPONENT) == COMPONENT_SHA256
    assert digest(GATE) == GATE_SHA256
    prior = json.loads((ROOT / COMPONENT).read_text())
    assert prior['status'] == 'INDEPENDENT_T7_FROBENIUS_ORIGINAL_COMPONENT_BINDING_PASSED'
    assert prior['additional_root_fresh_gate_authenticated_by_this_component_record'] is False
    artifacts = prior['artifact_sha256'] | {COMPONENT: COMPONENT_SHA256, GATE: GATE_SHA256}
    for source, expected in artifacts.items():
        assert digest(source) == expected, source
    helper_path = ROOT / 'proofs/T_7_2/residual_projection_support/verify_component_bindings.py'
    spec = importlib.util.spec_from_file_location('frobenius_release_physical', helper_path)
    physical = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(physical)
    original = physical.audit('lean/T_7_2/ordinary_frobenius_permutations/complete_verification.json', True)
    fresh = physical.audit(GATE, True)
    assert (fresh['recursive_public_project_sources'], fresh['fresh_successful_commands'],
            fresh['authenticated_exact_object_reuses']) == (5, 3, 2)
    assert fresh['before_command_provenance_complete']
    expected = prior['independent_actual_verification']['actual_original_kernel_scopes']['complete']
    assert original == expected
    original_rows = {row['source']: row for row in original['records']}
    assert {row['source'] for row in fresh['records']} == set(original_rows)
    comparisons = []
    for row in fresh['records']:
        old = original_rows[row['source']]
        assert row['source_sha256'] == old['source_sha256']
        # Actual two object files, rather than an implication from source hashes.
        assert physical.path(row['original_accepted_object']).read_bytes() == \
            physical.path(old['original_accepted_object']).read_bytes()
        assert row['object_sha256'] == old['object_sha256']
        comparisons.append({
            'source': row['source'], 'source_sha256': row['source_sha256'],
            'actual_original_accepted_object': old['original_accepted_object'],
            'actual_original_accepted_object_sha256': old['object_sha256'],
            'actual_root_gate_object': row['original_accepted_object'],
            'actual_root_gate_object_sha256': row['object_sha256'],
            'both_actual_object_byte_strings_compared_equal': True})
    for source, expected in artifacts.items():
        assert digest(source) == expected, source
    return {
        'status': 'INDEPENDENT_T7_FROBENIUS_FULL_RELEASE_BINDING_PASSED',
        'frozen_original_component_binding': COMPONENT,
        'frozen_original_component_binding_sha256': COMPONENT_SHA256,
        'actual_root_public_fresh_gate': GATE,
        'actual_root_public_fresh_gate_sha256': GATE_SHA256,
        'actual_original_complete_kernel_scope': original,
        'actual_root_fresh_complete_kernel_scope': fresh,
        'all_five_original_and_root_actual_object_byte_comparisons': comparisons,
        'all_original_component_sources_audits_semantic_review_and_checker_unchanged': True,
        'universal_arbitrary_length_global_permutation_and_genuine_quotient_endpoints_released': True,
        'same_one_global_permutation_original_exactness_premise_and_both_output_reversals_retained': True,
        'finite_native_corroboration_is_the_separately_frozen_original_component_scope': True,
        'new_native_transcript_or_improved_witness_or_rank_or_orbit_exhaustion_claimed': False,
        'compiler_solver_or_native_construction_search_started': False,
        'artifact_sha256': artifacts | {
            str(Path(__file__).resolve().relative_to(ROOT)): digest(Path(__file__).resolve())}}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
