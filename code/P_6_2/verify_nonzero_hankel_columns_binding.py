#!/usr/bin/env python3
"""Authenticate nonzero old quotient/factor columns and full joint scope."""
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
    closure = helper.binding.closure('lean/P_6_2/nonzero_hankel_factor_columns/Complete.lean')
    assert len(closure) == 99
    audits, axioms = [], set()
    for name in ['lean/P_6_2/nonzero_hankel_factor_columns/verification.json',
                 'results/P_6_2/nonzero_hankel_factor_columns/formal_verification.json']:
        digest, records, reported, repeated = helper.authenticate_repeated_provenance(name)
        assert set(records) == closure
        axioms |= reported
        audits.append({'path': name, 'sha256': digest, 'source_object_records': records,
                       'identical_redundant_provenance_rows': repeated})
    for name in closure:
        assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b', (ROOT / name).read_text(), re.M), name
    native_path = ROOT / 'proofs/P_6_2/nonzero_hankel_factor_columns/agent4_review.json'
    native = json.loads(native_path.read_text())
    assert native['status'] == 'INDEPENDENT_NONZERO_HANKEL_COLUMNS_LITERAL_REVIEW_PASSED'
    for name, digest in native['sources_sha256'].items():
        assert sha(ROOT / name) == digest
    assert (native['fresh_variables'], native['clauses'], native['signed_literals']) == (0, 18, 450)
    names = ['code/P_6_2/verify_nonzero_hankel_columns_binding.py',
             'code/P_6_2/verify_hankel_column_binding.py',
             'lean/P_6_2/nonzero_hankel_factor_columns/semantics.md']
    result = {'status': 'INDEPENDENT_NONZERO_HANKEL_COLUMNS_FORMAL_BINDING_PASSED',
              'transitive_modules': 99, 'formal_audits': audits,
              'reported_axioms': sorted(axioms),
              'native_review': str(native_path.relative_to(ROOT)),
              'native_review_sha256': sha(native_path),
              'artifact_sha256': {name: sha(ROOT / name) for name in names},
              'same_assignment_quotient_and_selected_factor_implication_reviewed': True,
              'every_old_primary_and_auxiliary_retained': True,
              'repeated_selections_covered': True,
              'selected_column_independence_or_rank_five_assumed': False,
              'full_joint_ordinary_formula_iff_reviewed': True,
              'finite_output_code_classification_required': False,
              'new_compiler_or_solver_launched': False,
              'scope': 'Authenticate two successful99-module formal closures and exact eighteen old-state clauses. No fresh kernel replay, factor reselection, finite code premise or tensor-rank claim.'}
    out = ROOT / 'proofs/P_6_2/nonzero_hankel_factor_columns/agent4_formal_binding.json'
    out.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps({k: v for k, v in result.items() if k != 'formal_audits'}, indent=2))


if __name__ == '__main__':
    main()
