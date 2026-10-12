#!/usr/bin/env python3
"""Regenerate the complete normalized domain and verify actual cover maps."""
from collections import Counter
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
SHAPES = [(0, 0, []), (1, 0, [1]), (2, 0, [1, 2]), (3, 0, [1, 2, 4]),
          (4, 0, [1, 2, 4, 8]), (3, 0, [1, 2, 4, 7]), (5, 0, [1, 2, 4, 8, 16]),
          (4, 0, [1, 2, 4, 8, 15]), (4, 0, [1, 2, 4, 7, 8]),
          (1, 1, []), (2, 1, [2]), (3, 1, [2, 4]), (4, 1, [2, 4, 8]), (3, 1, [2, 4, 7])]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def span(columns):
    values = [0]
    for column in columns:
        assert column not in values
        values += [q ^ column for q in values]
    return values


def main():
    raw = (HERE / 'classification.json').read_bytes()
    cert = json.loads(raw)
    assert (cert['field'], cert['code_length'], cert['code_dimension'], cert['syndrome_dimension']) == (2, 13, 8, 5)
    sources = {key: ROOT / path for key, path in [
        ('source_lower_certificate_sha256', 'proofs/P_6_2/output_quotient_tail_support/certificate.json'),
        ('source_actual_minor_certificate_sha256', 'proofs/P_6_2/complete_prefix_conditional_output_support/certificate.json'),
        ('source_group_certificate_sha256', 'proofs/P_6_2/output_graph_six_symmetry_normalization/certificate.json')]}
    for key, path in sources.items():
        assert sha(path) == cert[key]
    assert sha(HERE / 'embedding_trees.txt') == cert['embedding_tree_sha256']
    projective = cert['projective']
    families = [dict(name='projective', heavy_rank=0, triple_mask=0, double_masks=[],
                     normalized_singleton_sets=projective['normalized_words'],
                     representative_indices=projective['representative_indices'],
                     forest_edges=projective['forest_edges'])] + cert['repeated_families']
    assert [(f['heavy_rank'], f['triple_mask'], f['double_masks']) for f in families] == SHAPES
    expected_codes = []
    census_input = ['14']
    forest_count = vertex_count = 0
    for fi, family in enumerate(families):
        words = family['normalized_singleton_sets']
        assert words == sorted(set(words))
        rank, triple, doubles = SHAPES[fi]
        census_input.append(' '.join(map(str, [family['name'], rank, triple, len(doubles),
                                              *doubles, len(words), *words])))
        parent = list(range(len(words)))
        def root(i):
            while parent[i] != i:
                parent[i] = parent[parent[i]]
                i = parent[i]
            return i
        for source, target, *columns in family['forest_edges']:
            assert source in range(len(words)) and target in range(len(words))
            assert len(columns) == 5 and all(q in range(1, 32) for q in columns)
            permutation = span(columns)
            assert sorted(permutation) == list(range(32))
            assert sorted(permutation[q] for q in doubles) == sorted(doubles)
            assert not triple or permutation[triple] == triple
            assert sum(1 << permutation[q] for q in range(1, 32) if words[source] >> q & 1) == words[target]
            a, b = root(source), root(target)
            assert a != b
            parent[max(a, b)] = min(a, b)
            forest_count += 1
        reps = [i for i in range(len(words)) if root(i) == i]
        assert reps == family['representative_indices']
        assert len(reps) + len(family['forest_edges']) == len(words)
        vertex_count += len(words)
        expected_codes.extend((fi, i, words[i]) for i in reps)
    assert (vertex_count, forest_count, len(expected_codes)) == (71524, 69093, 2431)
    codes = cert['representative_codes']
    assert len(codes) == len(expected_codes)
    zero_row_codes = repeated_row_codes = 0
    for ci, (record, (fi, index, word)) in enumerate(zip(codes, expected_codes, strict=True)):
        assert (record['case_index'], record['family_index'], record['normalized_index'], record['singleton_word']) == (ci, fi, index, word)
        assert record['case_key'] == (word if fi == 0 else (fi << 32) | word)
        rank, triple, doubles = SHAPES[fi]
        columns = sorted([q for q in range(1, 32) if word >> q & 1]
                         + [q for q in doubles for _ in range(2)] + ([triple] * 3 if triple else []))
        assert columns == record['syndrome_columns'] and len(columns) == 13
        minor = record['syndrome_identity_minor_columns']
        assert len(set(minor)) == len(minor) == 5 and all(s in range(13) for s in minor)
        assert [columns[s] for s in minor] == [1 << j for j in range(5)]
        H = [sum((q >> j & 1) << s for s, q in enumerate(columns)) for j in range(5)]
        assert H == record['parity_check_rows']
        generators, free = record['kernel_generators'], record['kernel_identity_minor_rows']
        assert len(generators) == len(free) == len(set(free)) == 8 and all(s in range(13) for s in free)
        for j, generator in enumerate(generators):
            assert 0 <= generator < 8192
            assert [(generator >> s) & 1 for s in free] == [int(i == j) for i in range(8)]
            assert all((generator & h).bit_count() % 2 == 0 for h in H)
        rows = [sum((g >> s & 1) << j for j, g in enumerate(generators)) for s in range(13)]
        assert rows == record['profile_rows']
        domain = span(record['domain_basis'])
        assert sorted(domain) == list(range(256)) and domain == record['original_points']
        weights = [sum((q & row).bit_count() % 2 for row in rows) for q in domain]
        assert weights == record['ordered_weights']
        zero_row_codes += int(0 in rows)
        repeated_row_codes += int(len(set(rows)) < 13)
    scratch = ROOT / '.work/agent4/P_6_2/independent_classification_reproduction'
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=scratch) as temporary:
        run = Path(temporary)
        input_path, executable = run / 'input.txt', run / 'census'
        input_path.write_text('\n'.join(census_input) + '\n')
        subprocess.run(['g++', '-O3', '-std=c++17', str(HERE / 'independent_census.cpp'), '-o', str(executable)], check=True)
        output = subprocess.run([str(executable), str(input_path)], check=True, text=True, capture_output=True).stdout
        assert output.endswith('ALL_FAMILIES_EXACTLY_REGENERATED 14\n')
    review_paths = [ROOT / 'proofs/P_6_2/complete_prefix_conditional_output_support/agent4_review.json',
                    ROOT / 'proofs/P_6_2/output_graph_six_symmetry_normalization/agent4_review.json']
    for path in review_paths:
        review = json.loads(path.read_text())
        assert review['status'] in ['INDEPENDENT_COMPLETE_ACTUAL_CONTRACTION_MINORS_AND_TYPED_DATA_PASSED',
                                   'INDEPENDENT_SIX_PACKED_LINEAR_LOWER_COLOR_SYMMETRIES_PASSED']
        for name, digest in review['artifact_sha256'].items():
            assert sha(ROOT / name) == digest
    paths = [Path(__file__), HERE / 'independent_census.cpp', HERE / 'classification.json',
             HERE / 'embedding_trees.txt', HERE / 'proof.md', HERE / 'check_embedding_trees.cpp',
             ROOT / 'proofs/P_6_2/thirteen_syndrome_normalization/proof.md',
             ROOT / 'proofs/P_6_2/prefix_refined_output_code_bridge/proof.md', *sources.values(), *review_paths]
    result = {'status': 'INDEPENDENT_COMPLETE_THIRTEEN_SYNDROME_COVER_REGENERATION_PASSED',
              'artifact_sha256': {str(p.relative_to(ROOT)): sha(p) for p in paths},
              'complete_normalized_families': 14, 'normalized_vertices': vertex_count,
              'actual_invertible_forest_transports': forest_count, 'representative_codes': len(codes),
              'complete_normalized_domain_regeneration': output.splitlines(),
              'H_rank_five_and_G_rank_eight_actual_identity_minors_checked': True,
              'kernel_inclusions_and_full_domain_span_weights_checked': True,
              'representatives_with_zero_generator_rows': zero_row_codes,
              'representatives_with_repeated_generator_rows': repeated_row_codes,
              'generic_uncompressed_coordinate_bridge_and_all_heavy_cases_reviewed': True,
              'exact_GL_orbit_component_classification_required': False,
              'scope': 'Independently regenerate every normalized singleton domain and authenticate all explicit forest, syndrome, kernel and domain bindings, with saved actual minor/group review commitments. Tree bytes are committed but tree closure and full generic/finite Lean verification require separate checks. No global rank conclusion.'}
    out = HERE / 'agent4_classification_review.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical review.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
