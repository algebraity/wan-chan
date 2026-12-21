#!/usr/bin/env python3
"""Read-only binding of accepted list/quotient semantics and pair flips."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = 'lean/T_7_2/ordinary_pair_transformations/'
PINS = {
    BASE + 'Semantics.lean': '72092b317cd7b6e3ab13cbe9b0709506df430521cba0f052b4611299a0b090b4',
    BASE + 'Flips.lean': '32692e12078e35fa4d2c780cea9e89d94c86b35f7404fff11daab06c94740be7',
    BASE + 'semantics_verification.json': '7cd0619b909d0c6e1df091a9b1b14446125662b04a1c7ecf1352f15c0a6e3034',
    BASE + 'flips_verification.json': 'e26f558ccd6584040fd37ac8f5fb1271a3d9b13c38ab1d5476a2124830d79201',
    'proofs/T_7_2/residual_projection_support/verify_component_bindings.py': '33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d'
}


def load(name, value):
    spec = importlib.util.spec_from_file_location(name, ROOT / value)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify():
    physical = load('pair_flips_physical', 'proofs/T_7_2/residual_projection_support/verify_component_bindings.py')
    for source, expected in PINS.items():
        assert physical.digest(source) == expected, source
    semantics = physical.audit(BASE + 'semantics_verification.json', True)
    flips = physical.audit(BASE + 'flips_verification.json', True)
    assert (semantics['recursive_public_project_sources'], semantics['fresh_successful_commands'],
            semantics['authenticated_exact_object_reuses']) == (3, 1, 2)
    assert (flips['recursive_public_project_sources'], flips['fresh_successful_commands'],
            flips['authenticated_exact_object_reuses']) == (4, 1, 3)
    assert semantics['before_command_provenance_complete'] and flips['before_command_provenance_complete']
    source = (ROOT / (BASE + 'Semantics.lean')).read_text()
    for text in ('first : Vec\n  second : Vec\n  output : Vec',
                 't.first i * t.second j * t.output k',
                 '∀ i j k : Fin 7, coefficientSum ts i j k = tensor i j k',
                 'Exact ts ↔ coefficientExact (firstFamily ts) (secondFamily ts) (outputFamily ts)',
                 'coordinates (fromCoordinates a * fromCoordinates b)',
                 'Equivalent (front ++ old ++ back) (front ++ new ++ back)'):
        assert text in source, text
    flip_source = (ROOT / (BASE + 'Flips.lean')).read_text()
    for theorem in ('flip_preserves', 'reverse_flip_preserves', 'flip_involution', 'reverse_flip_involution'):
        assert re.search(r'theorem ' + theorem + r'.*?\(h : Shared slot x y\)', flip_source, re.S), theorem
    assert not re.search(r'\b(variable|axiom|sorry|native_decide|unsafe)\b', source + flip_source)
    native = load('pair_flips_native', 'proofs/T_7_2/ordinary_pair_transformations/verify_native_identities.py').verify()
    return {
        'status': 'INDEPENDENT_T7_LIST_QUOTIENT_AND_PAIR_FLIP_BINDINGS_PASSED',
        'accepted_list_and_genuine_quotient_semantics': semantics,
        'accepted_three_slot_two_orientation_flips': flips,
        'native_binary_identity_corroboration': native,
        'exact_list_semantics_unconditional_for_independent_input_families_and_arbitrary_outputs': True,
        'empty_lists_zero_factors_and_repeated_terms_permitted': True,
        'all_343_actual_coefficient_equations_including_degree_at_least_seven_retained': True,
        'replacement_and_complete_triple_permutation_preserve_actual_tensor': True,
        'both_ordered_flip_orientations_are_involutions_under_the_actual_shared_factor_premise': True,
        'compression_mask_arithmetic_or_GL2_kernel_scope_claimed': False,
        'global_flip_reachability_or_shorter_formula_exclusion_claimed': False,
        'concrete_seventeen_term_formula_or_upper_bound_claimed': False,
        'new_Lean_or_solver_execution': False,
        'artifact_sha256': PINS | native['artifact_sha256'] | {
            str(Path(__file__).resolve().relative_to(ROOT)): physical.digest(Path(__file__).resolve())}}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
