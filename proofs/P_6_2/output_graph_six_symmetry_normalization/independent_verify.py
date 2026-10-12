#!/usr/bin/env python3
"""Check the explicit packed linear group and immutable lower-color action."""
from collections import Counter
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def linear(columns, q):
    answer = 0
    for j, image in enumerate(columns):
        if q >> j & 1:
            answer ^= image
    return answer


def main():
    cert = json.loads((HERE / 'certificate.json').read_text())
    source = ROOT / 'proofs/P_6_2/complete_prefix_conditional_output_support/certificate.json'
    assert cert['source_certificate_sha256'] == sha(source)
    lower = [0] * 2048
    for r in json.loads(source.read_text())['adjusted_covectors']:
        lower[(r['coordinate_word'] << 3) | r['prefix_evaluation_word']] = r['lower']
    matrices = cert['packed_basis_columns']
    assert len(matrices) == 6 and len({tuple(columns) for columns in matrices}) == 6
    assert matrices[0] == [1 << j for j in range(11)]
    maps = [[linear(columns, q) for q in range(2048)] for columns in matrices]
    for columns, images in zip(matrices, maps):
        assert len(columns) == 11 and all(0 < column < 2048 for column in columns)
        assert sorted(images) == list(range(2048))
        assert sorted(images[:8]) == list(range(8))
        assert sorted(images[q << 3] >> 3 for q in range(256)) == list(range(256))
        for q in range(256):
            assert all(images[(q << 3) | t] >> 3 == images[q << 3] >> 3 for t in range(8))
    comparisons = 0
    for a in range(6):
        for b in range(6):
            c = cert['group_composition'][a][b]
            assert c in range(6)
            assert all(maps[a][maps[b][1 << j]] == matrices[c][j] for j in range(11))
            comparisons += 11
        inverse = cert['group_inverses'][a]
        assert cert['group_composition'][a][inverse] == cert['group_composition'][inverse][a] == 0
    color_checks = 0
    for images in maps:
        for q in range(8, 2048):
            assert lower[images[q]] == lower[q]
            color_checks += 1
    canonical = [q for q in range(8, 2048) if q == min(images[q] for images in maps)]
    assert canonical == cert['canonical_first_candidates']
    distribution = Counter(lower[q] for q in canonical)
    assert dict(distribution) == {2: 3, 3: 9, 4: 40, 5: 132, 6: 188}
    names = [str(p.relative_to(ROOT)) for p in [Path(__file__), HERE / 'certificate.json',
             HERE / 'proof.md', HERE / 'verify.py', source]]
    result = {'status': 'INDEPENDENT_SIX_PACKED_LINEAR_LOWER_COLOR_SYMMETRIES_PASSED',
              'artifact_sha256': {name: sha(ROOT / name) for name in names},
              'explicit_maps': 6, 'basis_composition_checks': comparisons,
              'actual_saved_lower_color_checks': color_checks,
              'canonical_first_candidates': len(canonical),
              'canonical_first_lower_distribution': dict(sorted(distribution.items())),
              'evaluation_span_and_invertible_quotient_action_checked': True,
              'finite_lexicographic_orbit_minimum_argument_reviewed': True,
              'production_formula_normalization_or_exact_rank_invariance_assumed': False,
              'scope': 'Explicit linear group identities and action on the saved necessary lower-color predicate. Pointwise stabilizer exclusions preserve a lexicographically minimal orbit representative. Formal verification and complete failed-tree/cover checks remain separate requirements; no rank conclusion.'}
    out = HERE / 'agent4_review.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical review.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
