#!/usr/bin/env python3
"""Reproduce the frozen cover with its explicit final-proof publication bridge."""
import hashlib
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import tempfile

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    original_path = HERE / 'agent4_classification_review.json'
    bridge_path = HERE / 'agent4_final_proof_binding.json'
    old = json.loads(original_path.read_text())
    bridge = json.loads(bridge_path.read_text())
    assert bridge['status'] == 'INDEPENDENT_CLASSIFICATION_FINAL_PROOF_BINDING_ADDENDUM_PASSED'
    assert sha(original_path) == bridge['historical_review_sha256']
    assert sha(ROOT / bridge['final_proof']) == bridge['final_proof_sha256']
    for name, digest in bridge['unchanged_mathematical_artifact_sha256'].items():
        assert sha(ROOT / name) == digest
    spec = importlib.util.spec_from_file_location('frozen_classification_verifier', HERE / 'independent_classification_verify.py')
    verifier = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(verifier)
    cert = json.loads((HERE / 'classification.json').read_text())
    projective = cert['projective']
    families = [dict(name='projective', heavy_rank=0, triple_mask=0, double_masks=[],
                     normalized_singleton_sets=projective['normalized_words'])] + cert['repeated_families']
    assert [(f['heavy_rank'], f['triple_mask'], f['double_masks']) for f in families] == verifier.SHAPES
    lines = ['14']
    for family in families:
        lines.append(' '.join(map(str, [family['name'], family['heavy_rank'], family['triple_mask'],
                      len(family['double_masks']), *family['double_masks'],
                      len(family['normalized_singleton_sets']), *family['normalized_singleton_sets']])))
    scratch = ROOT / '.work/agent4/P_6_2/final_classification_reproduction'
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=scratch) as temporary:
        run = Path(temporary)
        input_path, executable = run / 'input.txt', run / 'census'
        input_path.write_text('\n'.join(lines) + '\n')
        subprocess.run(['g++', '-O3', '-std=c++17', str(HERE / 'independent_census.cpp'), '-o', str(executable)], check=True)
        log = subprocess.run([str(executable), str(input_path)], check=True, text=True, capture_output=True).stdout.splitlines()
    assert log == old['complete_normalized_domain_regeneration']
    result = {'status': 'INDEPENDENT_FINAL_CLASSIFICATION_DOMAIN_REPRODUCTION_PASSED',
              'artifact_sha256': {str(p.relative_to(ROOT)): sha(p) for p in
                  [Path(__file__), original_path, bridge_path, HERE / 'independent_census.cpp',
                   HERE / 'independent_classification_verify.py', HERE / 'classification.json', ROOT / bridge['final_proof']]},
              'normalized_families_freshly_regenerated': 14, 'normalized_vertices_freshly_compared': 71524,
              'unchanged_historical_forest_kernel_and_domain_bindings_authenticated': True,
              'final_proof_sha256': bridge['final_proof_sha256'],
              'historical_records_rewritten': False,
              'scope': 'Freshly regenerate the full normalized domain under the final proof publication binding. Authenticate unchanged original69093forest and2431code bindings; do not rewrite the earlier review or claim a new formal/global rank result.'}
    out = HERE / 'agent4_final_classification_reproduction.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical reproduction.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
