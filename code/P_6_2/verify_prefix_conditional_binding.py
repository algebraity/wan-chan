#!/usr/bin/env python3
"""Authenticate the actual minor obstruction and conditional packet closures."""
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
    base = 'lean/P_6_2/'
    obstruction = helper.binding.closure(base + 'output_profile_witness_tensor_obstruction/Complete.lean')
    packet = helper.binding.closure(base + 'prefix_conditional_output_support/Complete.lean')
    assert len(obstruction) == 87 and len(packet) == 121
    union = obstruction | packet
    assert len(union) == 122
    audits, axioms = [], set()
    for name, expected in [
        (base + 'output_profile_witness_tensor_obstruction/verification.json', obstruction),
        (base + 'prefix_conditional_output_support/verification.json', packet),
        ('results/P_6_2/prefix_conditional_output_support/formal_verification.json', union),
    ]:
        digest, records, reported, repeated = helper.authenticate_repeated_provenance(name)
        assert set(records) == expected
        axioms |= reported
        audits.append({'path': name, 'sha256': digest, 'source_object_records': records,
                       'identical_redundant_provenance_rows': repeated})
    for name in union:
        assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b',
                             (ROOT / name).read_text(), re.M), name
    native_audits = []
    for directory, status, field in [
        ('output_profile_witness_tensor_obstruction', 'INDEPENDENT_ACTUAL_PREFIX_ADJUSTED_HANKEL_MINOR_REVIEW_PASSED', 'artifact_sha256'),
        ('prefix_conditional_output_support', 'INDEPENDENT_PREFIX_CONDITIONAL_OUTPUT_SUPPORT_LITERAL_REVIEW_PASSED', 'sources_sha256'),
    ]:
        path = ROOT / ('proofs/P_6_2/' + directory + '/agent4_review.json')
        record = json.loads(path.read_text())
        assert record['status'] == status
        for name, digest in record[field].items():
            assert sha(ROOT / name) == digest, name
        native_audits.append({'path': str(path.relative_to(ROOT)), 'sha256': sha(path)})
        if directory == 'prefix_conditional_output_support':
            assert (record['fresh_variables'], record['clauses'], record['signed_literals']) == (4, 1303, 13490)
            assert record['independent_actual_minor_review_sha256'] == native_audits[0]['sha256']

    cert_path = ROOT / 'proofs/P_6_2/output_profile_witness_tensor_obstruction/certificate.json'
    cert = json.loads(cert_path.read_text())
    finite_path = ROOT / (base + 'output_profile_witness_tensor_obstruction/Finite.lean')
    source = finite_path.read_text()
    literal = re.search(r'def inverseRows : Array \(Array Nat\) :=\s*(#\[.*?\])\s*def inverse', source, re.S).group(1)
    inverses = json.loads(literal.replace('#[', '['))
    assert inverses == [m['inverse_row_words'] for c in cert['covectors']
                        for m in c['zero_first_prefix_evaluation_minors']]
    assert [c['coordinate_word'] - 1 for c in cert['covectors']] == [47, 87, 103]
    assert 'def label : Fin 3 → Fin 255 := ![47,87,103]' in source
    checked = 0
    for i, c in enumerate(cert['covectors']):
        assert c['required_minor_size'] == (5 if i == 0 else 4)
        assert c['actual_profile_weight'] == (4 if i == 0 else 3)
        for third, minor in enumerate(c['zero_first_prefix_evaluation_minors']):
            rows = list(range(5)) if i == 0 else ([0, 1, 2, 5] if i == 1 else [0, 1, 2, 4])
            columns = list(range(5)) if i == 0 and third else list(range(1, 6)) if i == 0 else [0, 2, 3, 4]
            assert minor['input_rows'] == rows and minor['input_columns'] == columns
            assert minor['third_prefix_evaluation'] == third
            for second, actual in enumerate(minor['actual_covector_words']):
                assert actual == ((2 * c['coordinate_word']) ^ (1024 * second) ^ (2047 * third))
                checked += 1
    names = ['code/P_6_2/verify_prefix_conditional_binding.py',
             'code/P_6_2/verify_hankel_column_binding.py',
             base + 'output_profile_witness_tensor_obstruction/semantics.md',
             base + 'prefix_conditional_output_support/semantics.md']
    common = {'formal_audits': audits, 'native_reviews': native_audits,
              'reported_axioms': sorted(axioms),
              'artifact_sha256': {name: sha(ROOT / name) for name in names},
              'literal_inverse_matrices_bound': 6, 'actual_adjusted_covectors_bound': checked,
              'minor_sizes': [5, 4, 4], 'actual_witness_support_counts': [4, 3, 3],
              'actual_tail_contraction_and_prefix_linearity_reviewed': True,
              'new_compiler_or_solver_launched': False,
              'global_tensor_rank_conclusion': False}
    reports = {
        'output_profile_witness_tensor_obstruction': {
            **common, 'status': 'INDEPENDENT_ACTUAL_PROFILE_TENSOR_OBSTRUCTION_FORMAL_BINDING_PASSED',
            'endpoint_transitive_modules': 87,
            'scope': 'Authenticate successful generic and finite kernel checks excluding the displayed profile from exact three-evaluation-shaped tensor realization. No tail sorting, factor normalization, finite code census or CDCL premise is required; no global rank bound.'},
        'prefix_conditional_output_support': {
            **common, 'status': 'INDEPENDENT_PREFIX_CONDITIONAL_PACKET_FORMAL_BINDING_PASSED',
            'endpoint_transitive_modules': 121, 'joint_root_audit_modules': 122,
            'fresh_variables': 4, 'clauses': 1303, 'signed_literals': 13490,
            'exact_four_XOR_and_old_DAG_literal_bindings_reviewed': True,
            'same_assignment_extension_retains_every_old_value': True,
            'full_joint_includes_previous_output_kernel_factor_packet': True,
            'scope': 'Authenticate the complete ordinary-polynomial-bound equivalence and exact four-state conditional packet, with all earlier approved constraints. This is a same-assignment extension after the prior existential normalization, assuming no saved profile or rank-minimality premise. No fresh compilation, solver run or global tensor-rank conclusion.'},
    }
    for directory, report in reports.items():
        out = ROOT / ('proofs/P_6_2/' + directory + '/agent4_formal_binding.json')
        encoded = json.dumps(report, indent=2) + '\n'
        if out.exists():
            assert out.read_text() == encoded, 'Refusing to replace a different historical binding.'
        else:
            out.write_text(encoded)
        print(json.dumps({'path': str(out.relative_to(ROOT)), 'sha256': sha(out),
                          'status': report['status'], 'modules': report['endpoint_transitive_modules']}))


if __name__ == '__main__':
    main()
