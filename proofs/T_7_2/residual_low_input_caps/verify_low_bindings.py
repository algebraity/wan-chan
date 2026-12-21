#!/usr/bin/env python3
"""Read-only authentication of actual low-cap compiler and joint bindings."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = 'lean/T_7_2/residual_low_input_caps/'
PRODUCTION = 'results/T_7_2/rank17/low_input_formal_verification.json'
PINS = {
    PRODUCTION: '1f1390bc4a838c9f0b2e7b3424cb144aab79da5b393a6e3efd637319744172ea',
    BASE + 'Core.lean': '7210beda0dcbb2b0e957b03f7b444a0dd68b975ace5e68fdc830353a0c23eea2',
    BASE + 'Packet.lean': 'b4ff3bdf7b179a0ec019ebed9c9b83ef87f3a15cece645560d11e9416864f8b0',
    BASE + 'core_verification.json': 'a6157fe90c0a546bba72bd6e4e0d0970237e900c8cb7a6e402a9da31839797fd',
    BASE + 'packet_verification.json': 'dd777abce959fa60e353f1c8383d68fec8a0f1cad2aafd8b606a7f5c0d232f69',
    'proofs/T_7_2/residual_projection_support/verify_component_bindings.py': '33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d',
    'proofs/T_7_2/bilateral_socle_normalization/agent4_packet_binding.json': 'e3f1387339a10782a8e9ded19a89e36f932c617135d9f5fccc0b74828cb3e798',
    'proofs/T_7_2/residual_projection_support/agent4_packet_binding.json': '2c64e2da110c41b71ec347880e58ddf2e333623da1f5e05859a631e14523c2fb',
    'proofs/T_7_2/normalized_residual_support/agent4_monomial_binding.json': '7f802979cf2449e4fffcadaa4fc8643a25de812919fff2c50cd9d744cf4842bd',
    'proofs/T_7_2/residual_hyperplane_multiplicities/agent4_input_binding.json': '580c8a1e6a511699be4937178a0eec3ca8f2f5b441a36755706966cd33a44baa',
    'proofs/T_7_2/normalized_residual_support/agent4_small_output_binding.json': 'b347c5a075d07ea7de952331d8cac32262bac657499153c0c2c5817010e5d4b7',
    'proofs/T_7_2/residual_hyperplane_tail_caps/agent4_packet_binding.json': 'ee973ade8d50f110fa53ebee124ff5a6fb2e15f27f43e185d80ebf17563e5020',
    'proofs/T_7_2/residual_output_contractions/agent4_packet_binding.json': '385925316849e8ca5f57ae1fd323a6d033ae5db75757adf65f07520499c133aa'
}


def load(name, source):
    spec = importlib.util.spec_from_file_location(name, ROOT / source)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify():
    auditor = load('low_physical', 'proofs/T_7_2/residual_projection_support/verify_component_bindings.py')
    for source, expected in PINS.items():
        assert auditor.digest(source) == expected, source
    production = auditor.audit(PRODUCTION, True)
    original = auditor.audit(BASE + 'packet_verification.json', True)
    core = auditor.audit(BASE + 'core_verification.json', True)
    assert (production['recursive_public_project_sources'], production['fresh_successful_commands'],
            production['authenticated_exact_object_reuses']) == (151, 2, 149)
    assert (original['recursive_public_project_sources'], original['fresh_successful_commands'],
            original['authenticated_exact_object_reuses']) == (151, 1, 150)
    assert (core['recursive_public_project_sources'], core['fresh_successful_commands'],
            core['authenticated_exact_object_reuses']) == (147, 1, 146)
    assert all(scope['before_command_provenance_complete'] for scope in (production, original, core))
    doc = json.loads((ROOT / PRODUCTION).read_text())
    assert {r['source'] for r in doc['checks']} == {BASE + 'Core.lean', BASE + 'Packet.lean'}
    old = {r['source']: r for r in original['records']}
    new = {r['source']: r for r in production['records']}
    assert set(old) == set(new)
    versions = []
    for source, row in new.items():
        previous = old[source]
        assert previous['source_sha256'] == row['source_sha256']
        versions.append({'source': source, 'source_sha256': row['source_sha256'],
                         'original_object_sha256': previous['object_sha256'],
                         'production_object_sha256': row['object_sha256'],
                         'both_actual_object_versions_physically_rehashed': True,
                         'object_bytes_equal': previous['object_sha256'] == row['object_sha256']})
    assert new[BASE + 'Core.lean']['object_sha256'] == 'edff41c1aa28ae1b7d14e499d5ac8db4dc652679767ba4373f37deba8fb0c7f9'
    assert new[BASE + 'Packet.lean']['object_sha256'] == 'b1499da74c4d5e3670bed3244cbe2ad6e60246f3053b158dd1623a9f309526e3'
    source = (ROOT / (BASE + 'Core.lean')).read_text()
    for text in ('def lowQuery (m : Fin 3) : Fin 64 := ⟨m.val + 1, by omega⟩',
                 'def fullBound : Fin 3 → Nat := ![13,14,14]',
                 'def prefixCount : Fin 3 → Nat := ![1,2,2]',
                 '(actual_support_bound (lowChild m))',
                 'low_first_support v u w (Contraction.swap_inputs u v w he) m',
                 'fullBound m = prefixCount m + 12',
                 'ResidualTailCaps.card_seventeen_split (fun s => active m (a s))',
                 'ResidualTailCaps.different_word_exact (lowQuery m) _ (hr s).1 (hr s).2',
                 'SubsetCardinality.clauses_iff_true_card _ (show 12 ≤ 15 by decide)'):
        assert text in source, text
    packet = (ROOT / (BASE + 'Packet.lean')).read_text()
    endpoint = re.search(r'theorem ordinary_bound_iff_low_input_packet .*? := by', packet, re.S)[0]
    for text in ('r ≤ 17', 'BilateralSocle.ShapeClauses a b c', 'Fin 14 → Comparator.Aux',
                 'BooleanCircuit.Circuit', 'ResidualProjection.TripletClauses c',
                 'ResidualSupportPacket.MonomialClauses a b c', 'ResidualHyperplanes.InputClauses a b',
                 'ResidualSupportPacket.SmallOutputClauses (fun j : Fin 4 => j) c out',
                 'ResidualTailCaps.TailInputClauses a b ∧ ResidualOutputUnion.UnionClauses out ∧',
                 'LowInputClauses a b'):
        assert text in endpoint, text
    for text in ('BilateralSocle.same_final_formula_extension u v w h',
                 'ResidualSupportPacket.small_output_extension (fun j : Fin 4 => j) a b c he hn',
                 'ResidualOutputUnion.union_clauses_of_normalized a b c he hn out hout',
                 'low_clauses_of_normalized a b c he hn',
                 'ZeroPadding.extend_seventeen u v w h hr',
                 'BooleanCircuit.circuit_sound _ _ _ _ _ _ hc'):
        assert text in packet, text
    assert not re.search(r'\b(variable|axiom|sorry|native_decide|unsafe)\b', source + packet)
    native = load('low_literals', 'proofs/T_7_2/residual_low_input_caps/verify_low_literals.py')
    literals = native.verify(native.CERTIFICATE, native.CANDIDATE)
    return {
        'status': 'INDEPENDENT_T7_LOW_INPUT_CAP_COMPONENT_BINDINGS_PASSED',
        'clean_production_closure': production, 'original_accepted_joint_closure': original,
        'original_accepted_universal_core_closure': core,
        'actual_original_and_production_object_comparisons': versions,
        'literal_and_native_checks': literals,
        'accepted_joint_endpoint': 'TanukiT72.ResidualLowInputCaps.ordinary_bound_iff_low_input_packet',
        'all_seven_prior_packets_same_final_primaries_auxiliaries_and_existing_output_flags_retained': True,
        'actual_mask_one_prefix_occurrence_subtracted_in_each_independent_family': True,
        'unconditional_closed_internal_support_child_bounds_used': [13, 14, 14],
        'source_equality_substituted_for_object_equality': False,
        'new_lean_or_solver_execution_by_this_checker': False,
        'artifact_sha256': PINS | {
            'proofs/T_7_2/residual_low_input_caps/verify_low_bindings.py': auditor.digest(Path(__file__).resolve())}}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
