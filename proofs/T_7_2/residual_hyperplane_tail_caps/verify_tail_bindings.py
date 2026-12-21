#!/usr/bin/env python3
"""Read-only physical provenance and joint-scope binding of the tail caps."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = 'lean/T_7_2/residual_hyperplane_tail_caps/'
PRODUCTION = 'results/T_7_2/rank17/tail_hyperplane_formal_verification.json'
PINS = {
    'proofs/T_7_2/residual_projection_support/verify_component_bindings.py': '33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d',
    BASE + 'Core.lean': '64bc3b94040b3f8ef9d81ffd6639c5946624a225d2b8d796e66795f1099e4566',
    BASE + 'Packet.lean': '3f396d675c9c76bfcb6f2e47cd2ebe652121957724c4dd50536b1d10f324a229',
    BASE + 'core_verification.json': 'cccebc1c1bd25949ea96c0e1b1fc9ef41623a2e2664738569948a329deb199d9',
    BASE + 'packet_verification.json': '5d3bc2db61341bea8cf24227d324c8955d35809f7594325494fb4e816a30bcc9',
    'proofs/T_7_2/bilateral_socle_normalization/agent4_packet_binding.json': 'e3f1387339a10782a8e9ded19a89e36f932c617135d9f5fccc0b74828cb3e798',
    'proofs/T_7_2/residual_projection_support/agent4_packet_binding.json': '2c64e2da110c41b71ec347880e58ddf2e333623da1f5e05859a631e14523c2fb',
    'proofs/T_7_2/normalized_residual_support/agent4_monomial_binding.json': '7f802979cf2449e4fffcadaa4fc8643a25de812919fff2c50cd9d744cf4842bd',
    'proofs/T_7_2/residual_hyperplane_multiplicities/agent4_input_binding.json': '580c8a1e6a511699be4937178a0eec3ca8f2f5b441a36755706966cd33a44baa',
    'proofs/T_7_2/normalized_residual_support/agent4_small_output_binding.json': 'b347c5a075d07ea7de952331d8cac32262bac657499153c0c2c5817010e5d4b7',
    'proofs/T_7_2/rank_16_lower_bound/agent4_formal_binding.json': '99b77aafb861cac7640c8b349c4db38f82d03eaa63395637e7cd415477770463'
}


def load(name, source):
    spec = importlib.util.spec_from_file_location(name, ROOT / source)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify(production_sha):
    auditor = load('tail_physical', 'proofs/T_7_2/residual_projection_support/verify_component_bindings.py')
    for source, expected in PINS.items():
        assert auditor.digest(source) == expected, source
    assert re.fullmatch(r'[0-9a-f]{64}', production_sha)
    assert auditor.digest(PRODUCTION) == production_sha
    production = auditor.audit(PRODUCTION, True)
    original = auditor.audit(BASE + 'packet_verification.json', True)
    core = auditor.audit(BASE + 'core_verification.json', True)
    assert (production['recursive_public_project_sources'], production['fresh_successful_commands'],
            production['authenticated_exact_object_reuses']) == (147, 2, 145)
    assert (original['recursive_public_project_sources'], original['fresh_successful_commands'],
            original['authenticated_exact_object_reuses']) == (147, 1, 146)
    assert (core['recursive_public_project_sources'], core['fresh_successful_commands'],
            core['authenticated_exact_object_reuses']) == (146, 1, 145)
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
    assert old[BASE + 'Packet.lean']['object_sha256'] == '83646bc401b403c59d6d441ae147594c569bdd43ea16b416204e1a4917c4b88c'
    packet = (ROOT / (BASE + 'Packet.lean')).read_text()
    expected = '''(∀ m : Fin 56, SubsetCardinality.allSubsetClauses
    (fun s : Fin 15 => ResidualHyperplanes.differentLow (a s.succ.succ) (highQuery m)) 3) ∧
  (∀ m : Fin 56, SubsetCardinality.allSubsetClauses
    (fun s : Fin 15 => ResidualHyperplanes.differentLow (b s.succ.succ) (highQuery m)) 3)'''
    definition = re.search(r'def TailInputClauses .*? :=\s+(.*?)(?=\n\ntheorem)', packet, re.S)[1]
    normalize = lambda text: re.sub(r'\s+', ' ', text).strip()
    assert normalize(definition) == normalize(expected)
    endpoint = re.search(r'theorem ordinary_bound_iff_tail_packet .*? := by', packet, re.S)[0]
    for text in ('r ≤ 17', 'BilateralSocle.ShapeClauses a b c', 'Fin 14 → Comparator.Aux',
                 'BooleanCircuit.Circuit', 'ResidualProjection.TripletClauses c',
                 'ResidualSupportPacket.MonomialClauses a b c',
                 'ResidualHyperplanes.InputClauses a b',
                 'ResidualSupportPacket.SmallOutputClauses chosen c out ∧ TailInputClauses a b'):
        assert text in endpoint, text
    assert 'tail_same_final_formula_extension chosen' in packet
    assert 'small_output_extension chosen a b c he hn' in packet
    assert not re.search(r'\b(variable|axiom|sorry|native_decide|unsafe)\b', packet)
    literals = load('tail_literals', 'proofs/T_7_2/residual_hyperplane_tail_caps/verify_tail_literals.py').verify(
        'proofs/T_7_2/residual_hyperplane_tail_caps/packet_literal_certificate.json',
        '.work/agent1/T_7_2/packet_candidates/0006_residual_hyperplane_tail_caps.json')
    return {
        'status': 'INDEPENDENT_T7_TAIL_HYPERPLANE_COMPONENT_BINDINGS_PASSED',
        'clean_production_closure': production, 'original_accepted_joint_closure': original,
        'original_accepted_core_closure': core,
        'actual_original_and_production_object_comparisons': versions,
        'literal_checks': literals,
        'accepted_joint_endpoint': 'TanukiT72.ResidualTailCaps.ordinary_bound_iff_tail_packet',
        'chosen_specialization': 'n=4; chosen j=j',
        'both_actual_first_and_second_families_all_global_triples': True,
        'all_five_prior_packets_and_same_existing_small_output_flags_retained': True,
        'source_equality_substituted_for_object_equality': False,
        'new_lean_or_solver_execution_by_this_checker': False,
        'artifact_sha256': PINS | {PRODUCTION: production_sha,
            'proofs/T_7_2/residual_hyperplane_tail_caps/verify_tail_bindings.py': auditor.digest(Path(__file__).resolve())}
    }


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--production-sha', required=True,
                        help='Expected SHA-256 of the immutable completed public Root gate.')
    args = parser.parse_args()
    print(json.dumps(verify(args.production_sha), indent=2))
