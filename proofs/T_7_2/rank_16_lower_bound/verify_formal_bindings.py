#!/usr/bin/env python3
"""Read-only authentication of the completed internal ordinary lower16 proof.

Kernel proof acceptance comes from the actual preserved successful producer
records. This checker independently rehashes their inputs/objects and binds the
four direct unconditional type guards. It never runs Lean or a SAT solver.
"""
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = 'lean/T_7_2/rank_16_lower_bound/'
ROOT_GATE = 'results/T_7_2/rank_16_lower_bound/formal_verification.json'
PINS = {
    ROOT_GATE: 'cbcddabdf4c007a7b8171f0603a226c8bbf58e78765d69f8a7520b2887d595c3',
    BASE + 'formal_verification.json': 'b4dda8cb0393b971503e2b3219dc50d0acc7a0c64d244367493d2f62e54a92dd',
    BASE + 'endpoint_types_verification.json': 'efc6ef6c528e0233bbdfcfeb83bf8bcee1c831649733fdcb830847346ef86907',
    'proofs/T_7_2/residual_projection_support/verify_component_bindings.py':
        '33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d',
    'proofs/T_7_2/rank_16_lower_bound/agent4_native_binding.json':
        '2ae2ad3f7f6f276a7cfc5b528f2bfa5e599edfbc8909cfd61ae00367ac24a95d',
    BASE + 'Complete.lean': '49bf4597fb2ba99dd3e2fe54717585b1c1c12e050451472d0ef736d213ecc60e',
    BASE + 'EndpointTypes.lean': '1d43b791a7c8c5b576d01402b75877ed046b56753c6beab38dd2e00a86f88517'
}


def digest(path):
    p = ROOT / path if not isinstance(path, Path) else path
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, ROOT / path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def normalized(value):
    return re.sub(r'\s+', ' ', value).strip()


def verify():
    for path, value in PINS.items():
        assert digest(path) == value, path
    physical = load_module('lower16_physical', 'proofs/T_7_2/residual_projection_support/verify_component_bindings.py')
    literal = load_module('lower16_literals', 'proofs/T_7_2/rank_16_lower_bound/verify_lean_literals.py').verify()
    production = physical.audit(ROOT_GATE, True)
    original = physical.audit(BASE + 'formal_verification.json', False)
    original_types = physical.audit(BASE + 'endpoint_types_verification.json', False)
    assert (production['recursive_public_project_sources'], production['fresh_successful_commands'],
            production['authenticated_exact_object_reuses']) == (109, 4, 105)
    assert production['before_command_provenance_complete']
    assert production['physical_before_manifest_checks'] == 109
    assert (original['recursive_public_project_sources'], original['fresh_successful_commands'],
            original['authenticated_exact_object_reuses']) == (108, 1, 107)
    assert (original_types['recursive_public_project_sources'], original_types['fresh_successful_commands'],
            original_types['authenticated_exact_object_reuses']) == (109, 1, 108)
    old = {r['source']: r for r in original_types['records']}
    new = {r['source']: r for r in production['records']}
    assert set(old) == set(new)
    versions = []
    for source, row in new.items():
        prior = old[source]
        assert prior['source_sha256'] == row['source_sha256']
        versions.append({'source': source, 'source_sha256': row['source_sha256'],
                         'agent3_original_object_sha256': prior['object_sha256'],
                         'root_gate_object_sha256': row['object_sha256'],
                         'both_actual_object_versions_physically_rehashed': True,
                         'exact_object_bytes_equal': prior['object_sha256'] == row['object_sha256']})
    doc = json.loads((ROOT / ROOT_GATE).read_text())
    fresh = {r['source'] for r in doc['checks']}
    assert fresh == {'lean/T_6_2/encoding_semantics/Quotient.lean',
                     'lean/T_6_2/square_zero_pencil_bound/Pencil.lean',
                     BASE + 'Complete.lean', BASE + 'EndpointTypes.lean'}
    assert {r['source'] for r in original_types['legacy_producer_provenance_limits']} == {
        'lean/T_6_2/encoding_semantics/Quotient.lean',
        'lean/T_6_2/square_zero_pencil_bound/Pencil.lean'}
    # A direct @ reference must satisfy exactly this whole type; extra hidden
    # certificate hypotheses cannot be silently inferred as theorem arguments.
    guards = {
        'coefficient_lower': (
            '∀ (r : Nat) (u v w : Fin r → Vec), coefficientExact u v w → 16 ≤ r',
            '@InternalRank16.ordinary_length_at_least_sixteen'),
        'genuine_quotient_lower': (
            '∀ (r : Nat) (u v w : Fin r → Vec), (∀ a b : Vec, reconstructed u v w a b = coordinates (fromCoordinates a * fromCoordinates b)) → 16 ≤ r',
            '@InternalRank16.genuine_quotient_length_at_least_sixteen'),
        'actual_functional_lower': (
            '∀ (r : Nat) (alpha beta : Fin r → (QuotientType →ₗ[F2] F2)) (c : Fin r → QuotientType), LinearForms.ActualFormulaExact alpha beta c → 16 ≤ r',
            '@InternalRank16.actual_ordinary_length_at_least_sixteen'),
        'excluded_fifteen': (
            '¬ ∃ (r : Nat), r ≤ 15 ∧ ∃ u v w : Fin r → Vec, coefficientExact u v w',
            '@InternalRank16.no_fifteen')
    }
    source = (ROOT / (BASE + 'EndpointTypes.lean')).read_text()
    found = re.findall(r'^theorem (\w+) :\s+(.*?) :=\s+(.*?)(?=\n\n|\Z)', source, re.M | re.S)
    assert len(found) == 4
    for name, typ, proof in found:
        expected_type, expected_proof = guards[name]
        assert normalized(typ) == expected_type, name
        assert normalized(proof) == expected_proof, name
    assert not re.search(r'\b(variable|axiom|sorry|native_decide|unsafe)\b', source)
    complete = next(r for r in doc['checks'] if r['source'] == BASE + 'Complete.lean')
    typed = next(r for r in doc['checks'] if r['source'] == BASE + 'EndpointTypes.lean')
    assert complete['olean_sha256'] == '8595a4bf7ad568fb13b0b8515c2aa8ead00038269616a12cc543e7976b1c4c15'
    assert typed['olean_sha256'] == '53189f6d6d10f11edaf925a02da38d75b232fb4240fa2248841632ce80e426fd'
    for name in guards:
        assert any(n.endswith('.' + name) for n, _ in physical.axiom_reports(typed))
    native = json.loads((ROOT / 'proofs/T_7_2/rank_16_lower_bound/agent4_native_binding.json').read_text())
    for path, value in native['artifact_sha256'].items():
        assert digest(path) == value
    return {
        'status': 'INDEPENDENT_INTERNAL_T7_ORDINARY_LOWER16_FORMAL_BINDING_PASSED',
        'field': 2, 'algebra': 'F2[x]/(x^7)', 'tensor_dimensions': [7, 7, 7],
        'ordinary_length_lower_bound': 16,
        'clean_root_release_closure': production,
        'original_agent3_complete_closure': original,
        'original_agent3_exact_type_closure': original_types,
        'actual_original_and_release_object_version_comparisons': versions,
        'four_exact_unconditional_types': {name: typ for name, (typ, _) in guards.items()},
        'actual_lean_literal_and_coordinate_checks': literal,
        'native_corroboration_binding_sha256': PINS['proofs/T_7_2/rank_16_lower_bound/agent4_native_binding.json'],
        'native_execution_is_a_premise_of_lean_proof': False,
        'independent_input_factor_families_arbitrary_outputs_zero_and_repeated_terms_allowed': True,
        'full_actual_recursive_closure_and_original_before_import_tuples_authenticated': True,
        'source_equality_substituted_for_object_equality': False,
        'legacy_missing_manifests_retroattributed_from_fresh_compilations': False,
        'outside_rank_bound_or_orbit_census_or_search_result_or_external_certificate_hypothesis': False,
        'new_lean_execution_by_this_read_only_checker': False,
        'sat_unsat_or_exact_rank_claim': False,
        'artifact_sha256': PINS | {
            'proofs/T_7_2/rank_16_lower_bound/verify_formal_bindings.py': digest(Path(__file__).resolve()),
            'proofs/T_7_2/rank_16_lower_bound/verify_lean_literals.py': literal['checker_sha256']}
    }


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
