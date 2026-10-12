#!/usr/bin/env python3
"""Preserve the historical native cover review and bind the final proof text."""
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
DRAFT = 'e9bf6c828e8c04abe6df59a04afc4258ee803ab2a39fa021dc7f471df1211fb7'
FINAL = '10e5f71fb54914d237793dc4d114976579251f99d4513a8a956bb5d6bf3a9788'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    original_path = HERE / 'agent4_classification_review.json'
    original = json.loads(original_path.read_text())
    assert original['status'] == 'INDEPENDENT_COMPLETE_THIRTEEN_SYNDROME_COVER_REGENERATION_PASSED'
    proof_name = 'proofs/P_6_2/prefix_refined_output_code_obstruction/proof.md'
    assert original['artifact_sha256'][proof_name] == DRAFT
    assert sha(ROOT / proof_name) == FINAL
    unchanged = {}
    for name, digest in original['artifact_sha256'].items():
        if name == proof_name:
            continue
        assert sha(ROOT / name) == digest, name
        unchanged[name] = digest
    assert (original['normalized_vertices'], original['actual_invertible_forest_transports'],
            original['representative_codes']) == (71524, 69093, 2431)
    result = {'status': 'INDEPENDENT_CLASSIFICATION_FINAL_PROOF_BINDING_ADDENDUM_PASSED',
              'historical_review': str(original_path.relative_to(ROOT)),
              'historical_review_sha256': sha(original_path),
              'historical_proof_sha256': DRAFT, 'final_proof_sha256': FINAL,
              'final_proof': proof_name,
              'unchanged_mathematical_artifact_sha256': unchanged,
              'addendum_verifier_sha256': sha(Path(__file__)),
              'complete_final_analytic_argument_manually_reviewed': True,
              'historical_records_rewritten': False,
              'new_compilation_enumeration_solver_or_tree_replay_launched': False,
              'scope': 'The historical native cover review captured an earlier proof-document digest. Every mathematical dataset, verifier and saved tree is unchanged and still authenticates. Bind the final independently reviewed proof text explicitly without altering historical commitments. This is a provenance addendum, not a new finite or formal verification or rank conclusion.'}
    out = HERE / 'agent4_final_proof_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical addendum.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'unchanged_mathematical_artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
