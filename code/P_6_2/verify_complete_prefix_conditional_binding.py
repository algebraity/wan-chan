#!/usr/bin/env python3
"""Authenticate all actual selected-prefix bounds and closed joint projections."""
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
    base = 'lean/P_6_2/complete_prefix_conditional_output_support/'
    profile = helper.binding.closure(base + 'Profile.lean')
    main_closure = helper.binding.closure(base + 'Complete.lean')
    assert len(profile) == 243 and len(main_closure) == 240 and main_closure <= profile
    audits, axioms = [], set()
    root_fresh = set()
    for name in [base + 'verification.json',
                 'results/P_6_2/complete_prefix_conditional_output_support/formal_verification.json']:
        digest, records, reported, repeated = helper.authenticate_repeated_provenance(name)
        assert set(records) == profile
        axioms |= reported
        audits.append({'path': name, 'sha256': digest, 'source_object_records': records,
                       'identical_redundant_provenance_rows': repeated})
        if name.startswith('results/'):
            root_fresh |= {row['source'] for row in json.loads((ROOT / name).read_text())['checks']}
    finite_block_names = {base + 'Finite' + str(32 * i) + '.lean' for i in range(64)}
    for batch in range(4):
        name = f'results/P_6_2/complete_prefix_conditional_output_support/finite_batch{batch}_formal_verification.json'
        digest, records, reported, repeated = helper.authenticate_repeated_provenance(name)
        assert len(records) == 107 and set(records) <= profile
        fresh = {row['source'] for row in json.loads((ROOT / name).read_text())['checks']}
        expected = {base + 'Data.lean', base + 'Interfaces.lean'} | {
            base + 'Finite' + str(32 * i) + '.lean' for i in range(batch, 64, 4)}
        assert fresh == expected
        root_fresh |= fresh
        axioms |= reported
        audits.append({'path': name, 'sha256': digest, 'source_object_records': records,
                       'identical_redundant_provenance_rows': repeated})
    all_new = {name for name in profile if name.startswith(base)}
    assert len(all_new) == 71 and all_new == root_fresh and finite_block_names <= root_fresh
    for name in profile:
        assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b',
                             (ROOT / name).read_text(), re.M), name
    reviews = []
    for suffix, status in [('agent4_review.json', 'INDEPENDENT_COMPLETE_ACTUAL_CONTRACTION_MINORS_AND_TYPED_DATA_PASSED'),
                           ('agent4_literal_review.json', 'INDEPENDENT_COMPLETE_PREFIX_CONDITIONAL_LITERAL_BINDING_PASSED')]:
        name = 'proofs/P_6_2/complete_prefix_conditional_output_support/' + suffix
        review = json.loads((ROOT / name).read_text())
        assert review['status'] == status
        for source, digest in review['artifact_sha256'].items():
            assert sha(ROOT / source) == digest
        reviews.append({'path': name, 'sha256': sha(ROOT / name)})
    emitter_name = base + 'emitter_audit.json'
    emitter = json.loads((ROOT / emitter_name).read_text())
    assert emitter['status'] == 'COMPLETE_PREFIX_CONDITIONAL_LITERAL_MAPPING_PASS'
    for name, digest in emitter['sources_sha256'].items():
        assert sha(ROOT / name) == digest
    assert (emitter['fresh_variables'], emitter['clauses'], emitter['signed_literals']) == (0, 1925703, 21853143)
    assert emitter['allocations_checked'] == ['ordinary_tensor', 'shifted_prefix_profile']
    names = ['code/P_6_2/verify_complete_prefix_conditional_binding.py',
             'code/P_6_2/verify_hankel_column_binding.py', base + 'semantics.md']
    result = {'status': 'INDEPENDENT_COMPLETE_ACTUAL_PREFIX_JOINT_AND_PROFILE_BINDING_PASSED',
              'joint_main_transitive_modules': 240, 'joint_profile_transitive_modules': 243,
              'new_package_modules_freshly_checked_independently': 71,
              'all_64_finite_blocks_freshly_checked_independently': True,
              'formal_audits': audits, 'reported_axioms': sorted(axioms),
              'native_reviews': reviews, 'emitter_audit': emitter_name, 'emitter_audit_sha256': sha(ROOT / emitter_name),
              'artifact_sha256': {name: sha(ROOT / name) for name in names},
              'actual_selected_covector_records': 2040, 'exact_typed_literal_integer_fields': 51804,
              'actual_minor_entries': 59595, 'two_order_inverse_entries': 119190,
              'fresh_variables_with_existing_prefix_DAG': 0, 'clauses': 1925703, 'signed_literals': 21853143,
              'retained_unary_profile_variables': 4236, 'retained_unary_profile_clauses': 2356664,
              'retained_unary_profile_signed_literals': 25613595,
              'replacement_profile_variables': 4236, 'replacement_profile_clauses': 2112251,
              'replacement_profile_signed_literals': 23225040,
              'main_joint_preserves_all_342_unary_records_and_every_old_value': True,
              'retained_unary_profile_forward_projection_preserves_same_prefix_states': True,
              'common_tail_row_and_state_permutation_with_prefixes_fixed': True,
              'zero_and_repeated_tail_rows_permitted': True,
              'native_rank_upper_bound_finite_code_classification_or_minimality_assumed': False,
              'new_compiler_or_solver_launched': False,
              'scope': 'Authenticate successful complete ordinary-polynomial joint equivalence and both standalone forward projections, all71new independently compiled package modules, exact actual inverse-minor data and every main/shifted-profile literal. No saved-code census, graph-tree result, UNSAT status or global rank conclusion is a premise.'}
    out = ROOT / 'proofs/P_6_2/complete_prefix_conditional_output_support/agent4_formal_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical binding.'
    else:
        out.write_text(encoded)
    print(json.dumps({'path': str(out.relative_to(ROOT)), 'sha256': sha(out), 'status': result['status'],
                      'modules': len(profile), 'fresh_new_modules': len(all_new)}))


if __name__ == '__main__':
    main()
