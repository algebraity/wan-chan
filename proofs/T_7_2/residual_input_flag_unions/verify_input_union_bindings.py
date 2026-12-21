#!/usr/bin/env python3
"""Read-only literal, actual compiler and joint input-union release gate."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = 'lean/T_7_2/residual_input_flag_unions/'
PRODUCTION = 'results/T_7_2/rank17/input_union_formal_verification.json'
PINS = {
    PRODUCTION: 'ef0abd28392b62a8dee83de62558d4e787abf7948d9d8a8ffc69ec1a36e40bfe',
    BASE + 'Core.lean': '8aa1e45fdb3661b2a9825f3537bfefc32a2d3d7ee18964201dfefda6b2273bea',
    BASE + 'Packet.lean': '65fda47936b0e97b5eaa99ab9e18eb420c3ebe9fe503325db5dfd0de8bc57229',
    BASE + 'core_verification.json': '93e6eed1f45abe961ee2477187e76cc7726d4f76dedbecbd6481e52fcd6b8ea2',
    BASE + 'packet_verification.json': '03913f16d2c26b3c47fbc4872d71b6abbe551c18d650ead65f28ea40424cd135',
    'proofs/T_7_2/residual_projection_support/verify_component_bindings.py': '33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d',
    'proofs/T_7_2/bilateral_socle_normalization/agent4_packet_binding.json': 'e3f1387339a10782a8e9ded19a89e36f932c617135d9f5fccc0b74828cb3e798',
    'proofs/T_7_2/residual_projection_support/agent4_packet_binding.json': '2c64e2da110c41b71ec347880e58ddf2e333623da1f5e05859a631e14523c2fb',
    'proofs/T_7_2/normalized_residual_support/agent4_monomial_binding.json': '7f802979cf2449e4fffcadaa4fc8643a25de812919fff2c50cd9d744cf4842bd',
    'proofs/T_7_2/residual_hyperplane_multiplicities/agent4_input_binding.json': '580c8a1e6a511699be4937178a0eec3ca8f2f5b441a36755706966cd33a44baa',
    'proofs/T_7_2/normalized_residual_support/agent4_small_output_binding.json': 'b347c5a075d07ea7de952331d8cac32262bac657499153c0c2c5817010e5d4b7',
    'proofs/T_7_2/residual_hyperplane_tail_caps/agent4_packet_binding.json': 'ee973ade8d50f110fa53ebee124ff5a6fb2e15f27f43e185d80ebf17563e5020',
    'proofs/T_7_2/residual_output_contractions/agent4_packet_binding.json': '385925316849e8ca5f57ae1fd323a6d033ae5db75757adf65f07520499c133aa',
    'proofs/T_7_2/residual_low_input_caps/agent4_packet_binding.json': '1758cc5baa26076ffb0db4f35b9dfc12d8009032c810ea5e28809c54d3bf1e74'
}


def load(name, value):
    spec = importlib.util.spec_from_file_location(name, ROOT / value)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify():
    physical = load('input_union_actual_physical', 'proofs/T_7_2/residual_projection_support/verify_component_bindings.py')
    for source, expected in PINS.items():
        assert physical.digest(source) == expected, source
    production = physical.audit(PRODUCTION, True)
    original = physical.audit(BASE + 'packet_verification.json', True)
    core = physical.audit(BASE + 'core_verification.json', True)
    for scope, expected in ((production, (153, 2, 151)), (original, (153, 1, 152)), (core, (51, 1, 50))):
        assert (scope['recursive_public_project_sources'], scope['fresh_successful_commands'],
                scope['authenticated_exact_object_reuses']) == expected
        assert scope['before_command_provenance_complete']
    doc = json.loads((ROOT / PRODUCTION).read_text())
    assert {row['source'] for row in doc['checks']} == {BASE + 'Core.lean', BASE + 'Packet.lean'}
    old = {row['source']: row for row in original['records']}
    new = {row['source']: row for row in production['records']}
    assert set(old) == set(new)
    comparisons = []
    for source, row in new.items():
        previous = old[source]
        assert previous['source_sha256'] == row['source_sha256']
        comparisons.append({'source': source, 'source_sha256': row['source_sha256'],
                            'original_object_sha256': previous['object_sha256'],
                            'production_object_sha256': row['object_sha256'],
                            'both_actual_object_versions_physically_rehashed': True,
                            'object_bytes_equal': previous['object_sha256'] == row['object_sha256']})
    assert new[BASE + 'Core.lean']['object_sha256'] == 'f4b2198f3d8c732dd7e83f6e9cf68bfa880c8e2f14975f90f392433a08e0d732'
    assert new[BASE + 'Packet.lean']['object_sha256'] == 'b7bc2ad6d16386d249ed66cdf712113837355b09b4358ffa744359a38018bc6f'
    source = (ROOT / (BASE + 'Core.lean')).read_text()
    for text in ('def queryTwo (j : Fin 3) : Fin 63 := ⟨j.val, by omega⟩',
                 'def queryThree (j : Fin 7) : Fin 63 := ⟨j.val, by omega⟩',
                 'word.val.testBit 0 || word.val.testBit 1',
                 'word.val.testBit 0 || word.val.testBit 1 || word.val.testBit 2',
                 'threshold (.first (queryTwo j))) = 18',
                 'threshold (.first (queryThree j))) = 41',
                 'theorem pointwise_two : ∀ word : Fin 128',
                 'theorem pointwise_three : ∀ word : Fin 128',
                 'exact all_counts a b c he hn (.first q)',
                 'exact all_counts a b c he hn (.second q)',
                 'SubsetCardinality.clauses_iff_true_card _ (show 9 ≤ 15 by decide)',
                 'SubsetCardinality.clauses_iff_true_card _ (show 11 ≤ 15 by decide)'):
        assert text in source, text
    packet = (ROOT / (BASE + 'Packet.lean')).read_text()
    endpoint = re.search(r'theorem ordinary_bound_iff_input_union_packet .*? := by', packet, re.S)[0]
    for text in ('r ≤ 17', 'BilateralSocle.ShapeClauses a b c', 'Fin 14 → Comparator.Aux',
                 'BooleanCircuit.Circuit', 'ResidualProjection.TripletClauses c',
                 'ResidualSupportPacket.MonomialClauses a b c', 'ResidualHyperplanes.InputClauses a b',
                 'ResidualSupportPacket.SmallOutputClauses (fun j : Fin 4 => j) c out',
                 'ResidualTailCaps.TailInputClauses a b ∧ ResidualOutputUnion.UnionClauses out',
                 'ResidualLowInputCaps.LowInputClauses a b ∧ InputUnionClauses a b'):
        assert text in endpoint, text
    assert 'input_union_clauses_of_normalized a b c he hn' in packet
    assert 'ResidualOutputUnion.union_clauses_of_normalized a b c he hn out hout' in packet
    assert 'ResidualLowInputCaps.low_clauses_of_normalized a b c he hn' in packet
    assert not re.search(r'\b(variable|axiom|sorry|native_decide|unsafe)\b', source + packet)
    native = load('input_union_native_literal', 'proofs/T_7_2/residual_input_flag_unions/verify_input_union_literals.py')
    literals = native.verify('proofs/T_7_2/residual_input_flag_unions/packet_literal_certificate.json', native.CANDIDATE)
    return {
        'status': 'INDEPENDENT_T7_INPUT_UNION_COMPONENT_BINDINGS_PASSED',
        'clean_production_closure': production, 'original_accepted_joint_closure': original,
        'original_accepted_universal_core_closure': core,
        'actual_original_and_production_object_comparisons': comparisons,
        'literal_and_native_checks': literals,
        'accepted_joint_endpoint': 'TanukiT72.ResidualInputUnion.ordinary_bound_iff_input_union_packet',
        'all_eight_prior_packets_same_final_primaries_auxiliaries_and_existing_output_flags_retained': True,
        'input_parity_evaluations_are_derived_values_not_freely_assigned_variables': True,
        'separate_actual_input_family_lower_bounds': [9, 11],
        'source_equality_substituted_for_object_equality': False,
        'new_Lean_or_solver_execution_by_this_checker': False,
        'artifact_sha256': PINS | {
            str(Path(__file__).resolve().relative_to(ROOT)): physical.digest(Path(__file__).resolve())}}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
