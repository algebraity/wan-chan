#!/usr/bin/env python3
"""Authenticate the closed standalone projection and exact prefix index shift."""
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'code/P_6_2'))
spec = importlib.util.spec_from_file_location('column_binding', ROOT / 'code/P_6_2/verify_hankel_column_binding.py')
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)
import prefix_profile_search as wrapper
from output_profile import encode_profile
from profile_row_sorting import profile_row_sorting_packet
from output_profile_parity_lines import profile_parity_lines_packet


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    base = 'lean/P_6_2/prefix_refined_output_profile_projection/'
    closure = helper.binding.closure(base + 'Complete.lean')
    assert len(closure) == 172
    audits, axioms = [], set()
    for name in [base + 'verification.json',
                 'results/P_6_2/prefix_refined_output_profile_projection/formal_verification.json']:
        digest, records, reported, repeated = helper.authenticate_repeated_provenance(name)
        assert set(records) == closure
        axioms |= reported
        audits.append({'path': name, 'sha256': digest, 'source_object_records': records,
                       'identical_redundant_provenance_rows': repeated})
    for name in closure:
        assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b',
                             (ROOT / name).read_text(), re.M), name
    emitter_name = base + 'emitter_audit.json'
    emitter = json.loads((ROOT / emitter_name).read_text())
    assert emitter['status'] == 'PREFIX_REFINED_PROFILE_LITERAL_MAPPING_PASS'
    for name, digest in emitter['sources_sha256'].items():
        assert sha(ROOT / name) == digest
    native_name = 'proofs/P_6_2/all_prefix_conditional_output_support/agent4_formal_binding.json'
    native = json.loads((ROOT / native_name).read_text())
    assert native['status'] == 'INDEPENDENT_ALL_PREFIX_CONDITIONAL_FORMAL_NATIVE_BINDING_PASSED'
    for name, digest in native['artifact_sha256'].items():
        assert sha(ROOT / name) == digest
    old, _ = encode_profile()
    sorting = profile_row_sorting_packet(old.variables)
    old.variables = sorting['variables']
    old.clauses.extend(sorting['clauses'])
    parity = profile_parity_lines_packet(old.variables)
    old.clauses.extend(parity['clauses'])
    assert old.variables == 3471 and len(old.clauses) == 183584
    actual, (prefixes, tails) = wrapper.encode()
    assert prefixes == [[1 + 8 * p + j for j in range(8)] for p in range(3)]
    assert tails == [[25 + 8 * s + j for j in range(8)] for s in range(13)]
    assert sorted(v for row in prefixes + tails for v in row) == list(range(1, 129))
    occurrences = 0
    for old_clause, new_clause in zip(old.clauses, actual.clauses[:183584], strict=True):
        assert len(old_clause) == len(new_clause)
        for old_literal, new_literal in zip(old_clause, new_clause, strict=True):
            assert (old_literal > 0) == (new_literal > 0)
            assert abs(new_literal) == abs(old_literal) + 24
            occurrences += 1
    assert occurrences == 1363005
    assert (actual.primary_variables, actual.variables, len(actual.clauses), sum(map(len, actual.clauses))) == (128, 4236, 430961, 3760452)
    assert hashlib.sha256(actual.dimacs().encode()).hexdigest() == emitter['cnf_sha256']
    assert 'check_prefix_profile' in wrapper.check.__code__.co_names
    source = (ROOT / 'code/P_6_2/prefix_profile_search.py').read_text()
    assert 'if not endpoints <= checks.keys():' in source
    approved = wrapper.baseline_approval()
    assert base + 'Complete.lean' in approved and base + 'Projection.lean' in approved
    names = ['code/P_6_2/verify_prefix_profile_projection_binding.py',
             'code/P_6_2/verify_hankel_column_binding.py', base + 'semantics.md',
             'proofs/P_6_2/prefix_refined_output_profile_projection/proof.md']
    names += ['code/P_6_2/' + name for name in ['prefix_profile_search.py',
              'prefix_profile_reconstruct.py', 'prefix_profile_stream_verify.py',
              'record_prefix_profile_status.py', 'prefix_refined_output_profile.py', 'profile_search.py']]
    result = {'status': 'INDEPENDENT_PREFIX_REFINED_PROFILE_FORMAL_NATIVE_BINDING_PASSED',
              'transitive_modules': 172, 'formal_audits': audits, 'reported_axioms': sorted(axioms),
              'artifact_sha256': {name: sha(ROOT / name) for name in names},
              'conditional_packet_binding': native_name, 'conditional_packet_binding_sha256': sha(ROOT / native_name),
              'emitter_audit': emitter_name, 'emitter_audit_sha256': sha(ROOT / emitter_name),
              'primary_variables': 128, 'variables': 4236, 'clauses': 430961, 'signed_literals': 3760452,
              'cnf_sha256': emitter['cnf_sha256'], 'sign_preserving_shift': 24,
              'old_clauses_independently_compared': 183584, 'shifted_signed_literal_occurrences_compared': occurrences,
              'complete_ordinary_formula_forward_projection_reviewed': True,
              'whole_tail_rows_and_parity_blocks_permuted_with_prefixes_fixed': True,
              'zero_and_repeated_tail_rows_allowed': True,
              'encoder_checker_substitution_preserves_prefix_and_tail_families': True,
              'approval_requires_both_Projection_and_Complete_endpoints': True,
              'private_controls_and_public_mathematical_projection_reviewed': True,
              'new_compiler_or_solver_launched': False,
              'scope': 'Authenticate closed172-module ordinary-formula projection and literal emitter, independently compare every24-index shifted old literal, and review wrapper encoder/checker/reconstruction/RAM interfaces. SAT gives no tensor formula; no refutation or tensor-rank consequence is asserted.'}
    out = ROOT / 'proofs/P_6_2/prefix_refined_output_profile_projection/agent4_formal_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical binding.'
    else:
        out.write_text(encoded)
    print(json.dumps({'path': str(out.relative_to(ROOT)), 'sha256': sha(out),
                      'status': result['status'], 'modules': len(closure), 'cnf_sha256': result['cnf_sha256']}))


if __name__ == '__main__':
    main()
