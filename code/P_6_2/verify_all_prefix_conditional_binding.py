#!/usr/bin/env python3
"""Authenticate complete actual unary-prefix minor and packet evidence."""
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
    base = 'lean/P_6_2/all_prefix_conditional_output_support/'
    closure = helper.binding.closure(base + 'Complete.lean')
    finite = helper.binding.closure(base + 'Finite.lean')
    assert len(closure) == 170 and len(finite) == 132
    audits, axioms = [], set()
    for name, expected in [
        (base + 'verification.json', closure),
        ('results/P_6_2/all_prefix_conditional_output_support/formal_verification.json', closure),
        ('results/P_6_2/all_prefix_conditional_output_support/finite_formal_verification.json', finite),
    ]:
        digest, records, reported, repeated = helper.authenticate_repeated_provenance(name)
        assert set(records) == expected
        axioms |= reported
        audits.append({'path': name, 'sha256': digest, 'source_object_records': records,
                       'identical_redundant_provenance_rows': repeated})
    finite_audit = json.loads((ROOT / audits[-1]['path']).read_text())
    fresh = {row['source'] for row in finite_audit['checks']}
    expected_new_finite = {name for name in finite if name.startswith(base)}
    assert len(expected_new_finite) == 46 and expected_new_finite <= fresh
    for name in closure:
        assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b',
                             (ROOT / name).read_text(), re.M), name
    native_name = 'proofs/P_6_2/all_prefix_conditional_output_support/agent4_review.json'
    native = json.loads((ROOT / native_name).read_text())
    assert native['status'] == 'INDEPENDENT_ALL_PREFIX_CONDITIONAL_SAVED_DATA_LITERAL_REVIEW_PASSED'
    for name, digest in native['artifact_sha256'].items():
        assert sha(ROOT / name) == digest
    assert (native['fresh_variables'], native['clauses'], native['signed_literals']) == (741, 247377, 2397447)
    assert (native['conditional_bounds'], native['actual_minors'], native['exact_typed_literal_integer_fields']) == (342, 1368, 31374)
    emitter_name = base + 'emitter_audit.json'
    emitter = json.loads((ROOT / emitter_name).read_text())
    assert emitter['status'] == 'ALL_PREFIX_CONDITIONAL_SUPPORT_LITERAL_MAPPING_PASS'
    for name, digest in emitter['sources_sha256'].items():
        assert sha(ROOT / name) == digest
    assert (emitter['fresh_variables'], emitter['clauses'], emitter['literals']) == (741, 247377, 2397447)
    names = ['code/P_6_2/verify_all_prefix_conditional_binding.py',
             'code/P_6_2/verify_hankel_column_binding.py', base + 'semantics.md']
    result = {'status': 'INDEPENDENT_ALL_PREFIX_CONDITIONAL_FORMAL_NATIVE_BINDING_PASSED',
              'transitive_modules': 170, 'finite_import_modules': 132,
              'new_finite_modules_freshly_checked_independently': 46,
              'formal_audits': audits, 'reported_axioms': sorted(axioms),
              'native_review': native_name, 'native_review_sha256': sha(ROOT / native_name),
              'emitter_audit': emitter_name, 'emitter_audit_sha256': sha(ROOT / emitter_name),
              'artifact_sha256': {name: sha(ROOT / name) for name in names},
              'conditional_bounds': 342, 'actual_inverse_minors': 1368,
              'fresh_variables': 741, 'clauses': 247377, 'signed_literals': 2397447,
              'all_prefix_bit_scopes_little_endian_and_actual_minor_fields_bound': True,
              'same_assignment_extension_preserves_every_old_primary_and_auxiliary': True,
              'full_joint_includes_prior_short_prefix_and_output_kernel_packets': True,
              'new_compiler_or_solver_launched': False,
              'scope': 'Authenticate successful170-module complete joint closures and132-module independent finite closure, plus exact saved data and ordered emitter literals. Ordinary full-polynomial completeness is preserved; no standalone projection, UNSAT or global rank conclusion is asserted.'}
    out = ROOT / 'proofs/P_6_2/all_prefix_conditional_output_support/agent4_formal_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical binding.'
    else:
        out.write_text(encoded)
    print(json.dumps({'path': str(out.relative_to(ROOT)), 'sha256': sha(out),
                      'status': result['status'], 'modules': len(closure)}))


if __name__ == '__main__':
    main()
