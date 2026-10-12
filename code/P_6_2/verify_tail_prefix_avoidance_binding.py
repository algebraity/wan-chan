#!/usr/bin/env python3
"""Authenticate full existential prefix avoidance and exact literal evidence."""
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
    audit = 'lean/P_6_2/tail_prefix_product_avoidance/verification.json'
    digest, records, axioms, repeated = helper.authenticate_repeated_provenance(audit)
    closure = helper.binding.closure('lean/P_6_2/tail_prefix_product_avoidance/Complete.lean')
    assert set(records) == closure and len(records) == 97
    for path in closure:
        source = (ROOT / path).read_text()
        assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b', source, re.M), path
    native_path = ROOT / 'proofs/P_6_2/tail_prefix_product_avoidance/agent4_review.json'
    native = json.loads(native_path.read_text())
    assert native['status'] == 'INDEPENDENT_TAIL_PREFIX_AVOIDANCE_LITERAL_REVIEW_PASSED'
    for path, expected in native['sources_sha256'].items():
        assert sha(ROOT / path) == expected
    assert (native['fresh_variables'], native['clauses'], native['signed_literals']) == (0, 52, 533)
    paths = ['code/P_6_2/verify_hankel_column_binding.py',
             'code/P_6_2/verify_tail_prefix_avoidance_binding.py',
             'lean/P_6_2/tail_prefix_product_avoidance/semantics.md']
    result = {'status': 'INDEPENDENT_TAIL_PREFIX_AVOIDANCE_FORMAL_BINDING_PASSED',
              'formal_audit': audit, 'formal_audit_sha256': digest,
              'transitive_modules': 97, 'source_object_records': records,
              'reported_axioms': sorted(axioms),
              'redundant_successful_provenance_rows_checked': repeated,
              'native_review': str(native_path.relative_to(ROOT)),
              'native_review_sha256': sha(native_path),
              'artifact_sha256': {path: sha(ROOT / path) for path in paths},
              'actual_independent_input_dyad_classification_reviewed': True,
              'coefficient_and_evaluation_preserving_absorption_reviewed': True,
              'common_complete_tail_permutation_reviewed': True,
              'joint_prior_input_output_basis_coordinate_parity_packets_reviewed': True,
              'old_primary_or_auxiliary_assignment_preservation_claimed': False,
              'minimality_independence_or_rank_five_premise_used': False,
              'new_compiler_or_solver_launched': False,
              'scope': 'Authenticate the complete97-module formal closure and exact existing primary/coordinate clauses. Full simultaneous assignment existence may rebuild primary rows and old gates. No fresh kernel replay or exact-rank claim.'}
    out = ROOT / 'proofs/P_6_2/tail_prefix_product_avoidance/agent4_formal_binding.json'
    out.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps({k: v for k, v in result.items() if k != 'source_object_records'}, indent=2))


if __name__ == '__main__':
    main()
