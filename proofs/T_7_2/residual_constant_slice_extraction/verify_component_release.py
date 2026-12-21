#!/usr/bin/env python3
"""Read-only authentication of the original complete constant-slice proof scope."""
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
LEAN = ROOT/'lean/T_7_2/residual_constant_slice_extraction'
HELPER = ROOT/'proofs/T_7_2/residual_projection_support/verify_component_bindings.py'
HELPER_SHA = '33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d'
GLOBAL_SHA = '534039d437a6a760e5e33cb1be606b18fc0df40f9781835bd796876fc8161a1e'


def digest(path):
    assert path.is_file() and not path.is_symlink()
    return hashlib.sha256(path.read_bytes()).hexdigest()


def module(path,name):
    spec = importlib.util.spec_from_file_location(name,path)
    result = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


def verify():
    assert digest(HELPER) == HELPER_SHA
    assert digest(LEAN/'global_verification.json') == GLOBAL_SHA
    physical = module(HELPER,'constant_slice_original_physical')
    scopes = {name:physical.audit(str((LEAN/(name+'_verification.json')).relative_to(ROOT)),True)
              for name in ['extraction','residual','data','global']}
    final = scopes['global']
    assert (final['recursive_public_project_sources'],final['fresh_successful_commands'],
            final['authenticated_exact_object_reuses']) == (24,1,23)
    assert (final['physical_before_manifest_checks'],final['physical_original_import_pairs'],
            final['standard_axiom_reports']) == (24,155,95)
    native = module(HERE/'verify_actual_tables.py','constant_slice_actual_tables').verify()
    assert native == json.loads((HERE/'agent4_native_verification.json').read_text())
    paths = [HELPER,Path(__file__).resolve()]
    paths += [HERE/name for name in ['proof.md','certificate.json','verify.py','native_verification.json',
                                   'verify_actual_tables.py','agent4_native_verification.json',
                                   'agent4_component_review.md']]
    paths += [LEAN/name for name in ['Extraction.lean','Residual.lean','Data.lean','Global.lean',
                                   'extraction_verification.json','residual_verification.json',
                                   'data_verification.json','global_verification.json',
                                   'semantics.md','reproduce.md']]
    for scope in scopes.values():
        for row in scope['records']:
            paths += [ROOT/row['source'],ROOT/row['accepted_producer_audit']]
    artifacts = {str(p.relative_to(ROOT)):digest(p) for p in sorted(set(paths))}
    return dict(status='INDEPENDENT_T7_CONSTANT_SLICE_ORIGINAL_COMPONENT_BINDING_PASSED',
                actual_original_kernel_scopes=scopes,
                independent_actual_tensor_Lean_literal_and_lift_checks=native,
                universal_whole_coefficient_array_rank_one_replacement_closed=True,
                arbitrary_natural_residual_n_plus_one_iff_deformed_n_closed=True,
                complete_actual_sixty_four_parameter_enumeration_closed=True,
                ordinary_full_T7_seventeen_iff_case_fourteen_closed=True,
                every_case_witness_actual_full_quotient_lift_closed=True,
                independent_input_factors_zero_and_repeated_terms_allowed=True,
                old_primary_assignments_or_auxiliary_flags_preserved_claim=False,
                additional_fresh_Root_gate_authenticated=False,
                new_case_exclusion_rank_witness_or_solver_conclusion_claim=False,
                compiler_solver_or_production_replay_started=False,
                artifact_sha256=artifacts)


if __name__ == '__main__':
    print(json.dumps(verify(),indent=2))
