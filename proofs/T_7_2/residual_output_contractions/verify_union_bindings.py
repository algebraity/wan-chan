#!/usr/bin/env python3
"""Read-only physical compiler and joint-scope binding of output flag union."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = 'lean/T_7_2/residual_output_contractions/'
PRODUCTION = 'results/T_7_2/rank17/output_union_formal_verification.json'
PINS = {
    PRODUCTION: 'c17531e6fcb41f26bcbb755b65ee094739e6bed64ca9227b1d5599189132b9c7',
    BASE + 'Union.lean': '502a7bbe197f572839df90cf90753670b5498e080c795c29099051042bdf9864',
    BASE + 'Packet.lean': 'b0be8cf2f1cad2bb89ff273e89a2c90adb5aa528c148784d3a0d1757866a583c',
    BASE + 'union_verification.json': 'e9f5b7e735498845ff2df15b3852e0b9cc877a98aa9518cb2ffb9e908ed31ca3',
    BASE + 'packet_verification.json': '6988930d7b53e5735793ba38b7ddba99e7ffb4f2eedd73547864f526c1ae8d5b',
    'proofs/T_7_2/residual_projection_support/verify_component_bindings.py': '33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d',
    'proofs/T_7_2/bilateral_socle_normalization/agent4_packet_binding.json': 'e3f1387339a10782a8e9ded19a89e36f932c617135d9f5fccc0b74828cb3e798',
    'proofs/T_7_2/residual_projection_support/agent4_packet_binding.json': '2c64e2da110c41b71ec347880e58ddf2e333623da1f5e05859a631e14523c2fb',
    'proofs/T_7_2/normalized_residual_support/agent4_monomial_binding.json': '7f802979cf2449e4fffcadaa4fc8643a25de812919fff2c50cd9d744cf4842bd',
    'proofs/T_7_2/residual_hyperplane_multiplicities/agent4_input_binding.json': '580c8a1e6a511699be4937178a0eec3ca8f2f5b441a36755706966cd33a44baa',
    'proofs/T_7_2/normalized_residual_support/agent4_small_output_binding.json': 'b347c5a075d07ea7de952331d8cac32262bac657499153c0c2c5817010e5d4b7',
    'proofs/T_7_2/residual_hyperplane_tail_caps/agent4_packet_binding.json': 'ee973ade8d50f110fa53ebee124ff5a6fb2e15f27f43e185d80ebf17563e5020'
}


def load(name, source):
    spec = importlib.util.spec_from_file_location(name, ROOT / source)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify():
    auditor = load('union_physical', 'proofs/T_7_2/residual_projection_support/verify_component_bindings.py')
    for source, expected in PINS.items():
        assert auditor.digest(source) == expected, source
    production = auditor.audit(PRODUCTION, True)
    original = auditor.audit(BASE + 'packet_verification.json', True)
    union = auditor.audit(BASE + 'union_verification.json', True)
    assert (production['recursive_public_project_sources'], production['fresh_successful_commands'],
            production['authenticated_exact_object_reuses']) == (149, 2, 147)
    assert (original['recursive_public_project_sources'], original['fresh_successful_commands'],
            original['authenticated_exact_object_reuses']) == (149, 1, 148)
    assert (union['recursive_public_project_sources'], union['fresh_successful_commands'],
            union['authenticated_exact_object_reuses']) == (50, 1, 49)
    assert all(scope['before_command_provenance_complete'] for scope in (production, original, union))
    doc = json.loads((ROOT / PRODUCTION).read_text())
    assert {r['source'] for r in doc['checks']} == {BASE + 'Union.lean', BASE + 'Packet.lean'}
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
    assert new[BASE + 'Union.lean']['object_sha256'] == '29639c0864640cee1d22c140e3333e42853f58b3d5e0f33c2d1f3516f4dfa7c8'
    assert new[BASE + 'Packet.lean']['object_sha256'] == '6603c4a2a941530b1b20e422318f1f965fa0b4e1889a7f6839dcd806752be663'
    source = (ROOT / (BASE + 'Union.lean')).read_text()
    addresses = [int(x) for x in re.search(r'def combinationMask .*? :=\s*!\[([^\]]+)\]', source, re.S)[1].split(',')]
    certificate = json.loads((ROOT / 'proofs/T_7_2/residual_output_contractions/certificate.json').read_text())
    assert addresses == [r['actual_mask'] - 1 for r in certificate['group']['nonzero_combinations']]
    assert 'out 0 s || out 1 s || out 2 s || out 3 s' in source
    assert 'SubsetCardinality.allSubsetClauses (flagUnion out) 5' in source
    assert 'all_counts a b c he hn (.output (combinationMask j))' in source
    assert '(xor_cnf_exact _ _ _).mp (h.1 j s)' in source
    packet = (ROOT / (BASE + 'Packet.lean')).read_text()
    endpoint = re.search(r'theorem ordinary_bound_iff_output_union_packet .*? := by', packet, re.S)[0]
    for text in ('r ≤ 17', 'BilateralSocle.ShapeClauses a b c', 'Fin 14 → Comparator.Aux',
                 'BooleanCircuit.Circuit', 'ResidualProjection.TripletClauses c',
                 'ResidualSupportPacket.MonomialClauses a b c', 'ResidualHyperplanes.InputClauses a b',
                 'ResidualSupportPacket.SmallOutputClauses (fun j : Fin 4 => j) c out',
                 'ResidualTailCaps.TailInputClauses a b ∧ UnionClauses out'):
        assert text in endpoint, text
    assert 'union_clauses_of_normalized a b c he hn out hout' in packet
    assert not re.search(r'\b(variable|axiom|sorry|native_decide|unsafe)\b', source + packet)
    literals = load('union_literals', 'proofs/T_7_2/residual_output_contractions/verify_union_literals.py').verify(
        'proofs/T_7_2/residual_output_contractions/packet_literal_certificate.json')
    return {
        'status': 'INDEPENDENT_T7_OUTPUT_UNION_COMPONENT_BINDINGS_PASSED',
        'clean_production_closure': production, 'original_accepted_joint_closure': original,
        'original_accepted_universal_union_closure': union,
        'actual_original_and_production_object_comparisons': versions,
        'literal_and_native_checks': literals,
        'accepted_joint_endpoint': 'TanukiT72.ResidualOutputUnion.ordinary_bound_iff_output_union_packet',
        'existing_chosen_specialization': 'chosen j=j on Fin4, same existing flags',
        'all_six_prior_packets_and_same_existing_small_output_flags_retained': True,
        'exact_rank_upper_kernel_vectors_are_formal_endpoint_premises': False,
        'formal_proof_uses_fifteen_prior_checked_actual_inverse_minor_lower_bounds': True,
        'source_equality_substituted_for_object_equality': False,
        'new_lean_or_solver_execution_by_this_checker': False,
        'artifact_sha256': PINS | {
            'proofs/T_7_2/residual_output_contractions/verify_union_bindings.py': auditor.digest(Path(__file__).resolve())}
    }


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
