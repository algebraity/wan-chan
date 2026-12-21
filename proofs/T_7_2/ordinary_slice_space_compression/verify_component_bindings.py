#!/usr/bin/env python3
"""Read-only original-producer and finite-corroboration compression binding."""
from contextlib import redirect_stdout
import hashlib
import importlib.util
import io
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
LEAN = ROOT/'lean/T_7_2/ordinary_slice_space_compression'
HELPER = ROOT/'proofs/T_7_2/residual_projection_support/verify_component_bindings.py'
HELPER_SHA = '33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d'
COMPLETE_SHA = 'df142a13990dd691fd3392db1461a3b5251ce1c54de1aa08bac24e620885b07d'


def digest(p):
    assert p.is_file() and not p.is_symlink()
    return hashlib.sha256(p.read_bytes()).hexdigest()


def module(p,name):
    spec = importlib.util.spec_from_file_location(name,p)
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


def verify():
    assert digest(HELPER) == HELPER_SHA
    assert digest(LEAN/'complete_verification.json') == COMPLETE_SHA
    physical = module(HELPER,'compression_original_physical')
    names = ['core','criteria','supports','enumeration','slots','replacement','complete']
    scopes = {name:physical.audit(str((LEAN/(name+'_verification.json')).relative_to(ROOT)),True)
              for name in names}
    final = scopes['complete']
    assert (final['recursive_public_project_sources'],final['fresh_successful_commands'],
            final['authenticated_exact_object_reuses']) == (9,1,8)
    assert (final['physical_before_manifest_checks'],final['physical_original_import_pairs'],
            final['standard_axiom_reports']) == (9,28,58)
    output = io.StringIO()
    native = module(HERE/'verify.py','compression_frozen_native')
    with redirect_stdout(output):
        native.main()
    finite = json.loads(output.getvalue())
    assert finite == json.loads((HERE/'native_verification.json').read_text())
    paths = [HELPER,Path(__file__).resolve()]
    paths += [HERE/name for name in ['proof.md','verify.py','native_verification.json',
                                   'agent4_component_review.md']]
    paths += [LEAN/name for name in ['Core.lean','Criteria.lean','Supports.lean','Enumeration.lean',
                                   'Slots.lean','Replacement.lean','Complete.lean',
                                   'semantics.md','reproduce.md']]
    paths += [LEAN/(name+'_verification.json') for name in names]
    for scope in scopes.values():
        for row in scope['records']:
            paths += [ROOT/row['source'],ROOT/row['accepted_producer_audit']]
    artifacts = {str(p.relative_to(ROOT)):digest(p) for p in sorted(set(paths))}
    return dict(status='INDEPENDENT_T7_SLICE_SPACE_COMPRESSION_ORIGINAL_COMPONENT_BINDING_PASSED',
                actual_original_kernel_scopes=scopes,
                frozen_small_dimension_native_corroboration_replayed=finite,
                complete_ordinary_dimension_and_dimension_plus_one_equivalences_closed=True,
                all_natural_witness_lengths_zero_and_repeated_independent_factors_allowed=True,
                outside_dyad_original_factor_support_enumeration_complete=True,
                binary_row_test_and_all_little_endian_basis_words_complete=True,
                all_three_slot_common_permutations_preserve_exact_whole_formula=True,
                actual_whole_subformula_and_genuine_quotient_replacement_closed=True,
                additional_fresh_Root_gate_authenticated=False,
                concrete_improved_full_T7_witness_rank_or_search_conclusion_claim=False,
                compiler_construction_search_solver_or_production_replay_started=False,
                artifact_sha256=artifacts)


if __name__ == '__main__':
    print(json.dumps(verify(),indent=2))
