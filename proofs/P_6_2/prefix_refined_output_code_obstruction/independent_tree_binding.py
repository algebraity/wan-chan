#!/usr/bin/env python3
"""Bind and replay the saved postorder certificate from mathematical data."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    review_paths = [HERE / 'agent4_classification_review.json',
                    ROOT / 'proofs/P_6_2/complete_prefix_conditional_output_support/agent4_review.json',
                    ROOT / 'proofs/P_6_2/output_graph_six_symmetry_normalization/agent4_review.json']
    expected = ['INDEPENDENT_COMPLETE_THIRTEEN_SYNDROME_COVER_REGENERATION_PASSED',
                'INDEPENDENT_COMPLETE_ACTUAL_CONTRACTION_MINORS_AND_TYPED_DATA_PASSED',
                'INDEPENDENT_SIX_PACKED_LINEAR_LOWER_COLOR_SYMMETRIES_PASSED']
    addendum_path = HERE / 'agent4_final_proof_binding.json'
    addendum = json.loads(addendum_path.read_text())
    assert addendum['status'] == 'INDEPENDENT_CLASSIFICATION_FINAL_PROOF_BINDING_ADDENDUM_PASSED'
    assert addendum['historical_review_sha256'] == sha(review_paths[0])
    assert sha(ROOT / addendum['final_proof']) == addendum['final_proof_sha256']
    for name, digest in addendum['unchanged_mathematical_artifact_sha256'].items():
        assert sha(ROOT / name) == digest
    for path, status in zip(review_paths, expected, strict=True):
        review = json.loads(path.read_text())
        assert review['status'] == status
        for name, digest in review['artifact_sha256'].items():
            if path == review_paths[0] and name == addendum['final_proof']:
                assert digest == addendum['historical_proof_sha256']
                continue
            assert sha(ROOT / name) == digest
    cert = json.loads((HERE / 'classification.json').read_text())
    assert sha(HERE / 'embedding_trees.txt') == cert['embedding_tree_sha256']
    lower_path = ROOT / 'proofs/P_6_2/output_quotient_tail_support/certificate.json'
    minor_path = ROOT / 'proofs/P_6_2/complete_prefix_conditional_output_support/certificate.json'
    group_path = ROOT / 'proofs/P_6_2/output_graph_six_symmetry_normalization/certificate.json'
    assert sha(lower_path) == cert['source_lower_certificate_sha256']
    assert sha(minor_path) == cert['source_actual_minor_certificate_sha256']
    assert sha(group_path) == cert['source_group_certificate_sha256']
    lower = [0] * 256
    for r in json.loads(lower_path.read_text())['all_nonzero_quotient_words']:
        lower[r['coordinate_word']] = r['lower']
    codes = cert['representative_codes']
    lines = [str(len(codes)), ' '.join(map(str, lower[1:]))]
    for ci, record in enumerate(codes):
        assert record['case_index'] == ci
        lines.extend([str(record['case_key']) + ' ' + ' '.join(map(str, record['profile_rows'])),
                      ' '.join(map(str, record['original_points'])),
                      ' '.join(map(str, record['ordered_weights']))])
    colors = [0] * 2048
    for r in json.loads(minor_path.read_text())['adjusted_covectors']:
        colors[(r['coordinate_word'] << 3) | r['prefix_evaluation_word']] = r['lower']
    group = json.loads(group_path.read_text())['packed_basis_columns']
    table = [' '.join(map(str, colors))] + [' '.join(map(str, columns)) for columns in group]
    scratch = ROOT / '.work/agent4/P_6_2/independent_tree_reproduction'
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=scratch) as temporary:
        run = Path(temporary)
        data, table_path, executable = run / 'codes.txt', run / 'colors.txt', run / 'checker'
        data.write_text('\n'.join(lines) + '\n')
        table_path.write_text('\n'.join(table) + '\n')
        subprocess.run(['g++', '-O3', '-std=c++17', str(HERE / 'check_embedding_trees.cpp'), '-o', str(executable)], check=True)
        checked = subprocess.run([str(executable), str(data), str(table_path), str(HERE / 'embedding_trees.txt')],
                                 check=True, text=True, capture_output=True).stdout.strip()
    assert checked == ('PASSED_SAVED_COMPLETE_COUPLED_GRAPH_TREES cases 2431 nodes 4435396 edges 4432965 '
                       'allowed_candidate_checks 548734312 depths 2431 8332 46781 243598 871534 2030568 1181336 50816')
    paths = [Path(__file__), HERE / 'classification.json', HERE / 'embedding_trees.txt', HERE / 'proof.md',
             HERE / 'check_embedding_trees.cpp', lower_path, minor_path, group_path, addendum_path, *review_paths]
    result = {'status': 'INDEPENDENT_SAVED_COUPLED_GRAPH_TREE_REPLAY_AND_BINDINGS_PASSED',
              'artifact_sha256': {str(p.relative_to(ROOT)): sha(p) for p in paths},
              'checked_cases': 2431, 'checked_nodes': 4435396, 'checked_edges': 4432965,
              'checked_allowed_candidates': 548734312,
              'depth_counts': [2431, 8332, 46781, 243598, 871534, 2030568, 1181336, 50816],
              'postorder_child_prefix_and_every_admissible_candidate_scope_reviewed': True,
              'lexicographic_stabilizer_normalization_reviewed': True,
              'no_depth_eight_success_allowed': True,
              'matrix_rank_or_inversion_routine_used_by_checker': False,
              'solver_or_Lean_compiler_launched': False,
              'scope': 'Replay the saved exhaustive postorder rejection certificate using exact code weights, certified actual-minor lower colors and independently checked finite group maps. Native checker completeness and the analytic bridges have been reviewed; full generic and finite Lean closure is still required before a global rank conclusion.'}
    out = HERE / 'agent4_tree_review.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical review.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
