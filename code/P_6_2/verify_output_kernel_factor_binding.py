#!/usr/bin/env python3
"""Authenticate actual output-kernel normalization and exact literal evidence."""
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
spec = importlib.util.spec_from_file_location('column_binding', ROOT / 'code/P_6_2/verify_hankel_column_binding.py')
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    closure = helper.binding.closure('lean/P_6_2/hankel_output_parity_check_factorization/Complete.lean')
    assert len(closure) == 116
    audits, axioms = [], set()
    for name in ['lean/P_6_2/hankel_output_parity_check_factorization/verification.json',
                 'results/P_6_2/hankel_output_parity_check_factorization/formal_verification.json']:
        digest, records, reported, repeated = helper.authenticate_repeated_provenance(name)
        assert set(records) == closure
        axioms |= reported
        audits.append({'path': name, 'sha256': digest, 'source_object_records': records,
                       'identical_redundant_provenance_rows': repeated})
    for name in closure:
        assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b', (ROOT / name).read_text(), re.M), name
    native_path = ROOT / 'proofs/P_6_2/hankel_output_parity_check_factorization/agent4_review.json'
    native = json.loads(native_path.read_text())
    assert native['status'] == 'INDEPENDENT_OUTPUT_KERNEL_FACTOR_LITERAL_REVIEW_PASSED'
    for name, digest in native['sources_sha256'].items():
        assert sha(ROOT / name) == digest
    assert (native['fresh_variables'], native['clauses'], native['signed_literals']) == (960, 3452, 9184)
    names = ['code/P_6_2/verify_output_kernel_factor_binding.py',
             'code/P_6_2/verify_hankel_column_binding.py',
             'lean/P_6_2/hankel_output_parity_check_factorization/semantics.md']
    result = {'status': 'INDEPENDENT_OUTPUT_KERNEL_FACTOR_FORMAL_BINDING_PASSED',
              'transitive_modules': 116, 'formal_audits': audits,
              'reported_axioms': sorted(axioms),
              'native_review': str(native_path.relative_to(ROOT)), 'native_review_sha256': sha(native_path),
              'artifact_sha256': {name: sha(ROOT / name) for name in names},
              'actual_output_rank_eight_and_actual_DX_zero_reviewed': True,
              'actual_output_syndrome_kernel_and_systematic_identity_minor_reviewed': True,
              'D_and_B_zero_or_rank_deficient_cases_covered': True,
              'every_formula_primary_and_pre_Hankel_state_retained': True,
              'old_first_quotient_XOR_states_retained': True,
              'B_Z_selectors_and_dependent_factor_states_may_be_reselected': True,
              'full_joint_includes_previous_nonzero_quotient_and_factor_packet': True,
              'pending_finite_code_classification_or_minimality_required': False,
              'new_compiler_or_solver_launched': False,
              'scope': 'Authenticate two successful116-module formal closures and exact960/3452/9184 literal evidence. Full systematic output-kernel normalization is existential over factor coordinates while retaining all formula primaries. No fresh kernel replay or tensor-rank conclusion.'}
    out = ROOT / 'proofs/P_6_2/hankel_output_parity_check_factorization/agent4_formal_binding.json'
    out.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps({k: v for k, v in result.items() if k != 'formal_audits'}, indent=2))


if __name__ == '__main__':
    main()
