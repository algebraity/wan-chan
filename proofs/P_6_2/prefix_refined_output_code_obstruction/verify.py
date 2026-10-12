#!/usr/bin/env python3
"""Authenticate actual saved cover/code data and replay complete graph trees.

Exhaustive regeneration of the normalized singleton domain is a separate
independent check. This program contains no matrix rank or inversion routine.
"""
from pathlib import Path
from itertools import combinations
import argparse
import hashlib
import json
import subprocess
import tempfile

directory = Path(__file__).resolve().parent
parser = argparse.ArgumentParser()
parser.add_argument('--data-only', action='store_true')
args = parser.parse_args()
raw = (directory / 'classification.json').read_bytes()
certificate = json.loads(raw)
assert certificate['field'] == 2 and certificate['code_length'] == 13
assert certificate['code_dimension'] == 8 and certificate['syndrome_dimension'] == 5
sources = {
    'source_lower_certificate_sha256': directory.parent / 'output_quotient_tail_support/certificate.json',
    'source_actual_minor_certificate_sha256': directory.parent / 'complete_prefix_conditional_output_support/certificate.json',
    'source_group_certificate_sha256': directory.parent / 'output_graph_six_symmetry_normalization/certificate.json',
}
source_objects = {}
for key, path in sources.items():
    source_raw = path.read_bytes()
    assert hashlib.sha256(source_raw).hexdigest() == certificate[key]
    source_objects[key] = json.loads(source_raw)
tree_path = directory / 'embedding_trees.txt'
assert hashlib.sha256(tree_path.read_bytes()).hexdigest() == certificate['embedding_tree_sha256']

lower = [0] * 256
for record in source_objects['source_lower_certificate_sha256']['all_nonzero_quotient_words']:
    lower[record['coordinate_word']] = record['lower']
b2 = {q for q in range(1, 256) if lower[q] <= 2}
b3 = {q for q in range(1, 256) if lower[q] <= 3}
assert b2 == {1, 73, 146, 170, 219, 255} and len(b3) == 26
span = [0]
for q in [73, 146, 1, 170, 255]:
    span += [word ^ q for word in span]
assert len(set(span)) == 32 and b2 <= set(span)
lines = {tuple(sorted((a, b, a ^ b))) for a, b in combinations(b2, 2) if a ^ b in b2}
assert lines == {(73, 146, 219)}
for a, b in combinations(b2, 2):
    for t in range(256):
        assert len(b3 & {t, t ^ a, t ^ b, t ^ a ^ b}) <= 3
s2 = {0, 73, 146, 219}
assert all(len(b3 & {t ^ q for q in s2}) <= 1 for t in range(256) if t not in s2)
assert all(sum((q & r).bit_count() % 2 for q in b3) <= 16 for r in range(256))


def linear(columns, q):
    value = 0
    for i, column in enumerate(columns):
        if (q >> i) & 1:
            value ^= column
    return value


def points(word):
    assert 0 <= word < (1 << 32) and word & 1 == 0
    return [p for p in range(1, 32) if (word >> p) & 1]


families = [dict(name='projective', heavy_rank=0, triple_mask=0, double_masks=[],
                 normalized_singleton_sets=certificate['projective']['normalized_words'],
                 representative_indices=certificate['projective']['representative_indices'],
                 forest_edges=certificate['projective']['forest_edges'])] + certificate['repeated_families']
assert len(families) == 14
expected_shapes = [(0, 0, []), (1, 0, [1]), (2, 0, [1, 2]), (3, 0, [1, 2, 4]),
                   (4, 0, [1, 2, 4, 8]), (3, 0, [1, 2, 4, 7]),
                   (5, 0, [1, 2, 4, 8, 16]), (4, 0, [1, 2, 4, 8, 15]),
                   (4, 0, [1, 2, 4, 7, 8]), (1, 1, []), (2, 1, [2]),
                   (3, 1, [2, 4]), (4, 1, [2, 4, 8]), (3, 1, [2, 4, 7])]
assert [(f['heavy_rank'], f['triple_mask'], f['double_masks']) for f in families] == expected_shapes
expected_cases = []
forest_checks = 0
normalized_vertices = 0
for family_index, family in enumerate(families):
    words = family['normalized_singleton_sets']
    assert words == sorted(set(words))
    normalized_vertices += len(words)
    triple = family['triple_mask']
    doubles = family['double_masks']
    heavy = set(doubles) | ({triple} if triple else set())
    required = {1 << i for i in range(family['heavy_rank'], 5)}
    excluded = {a ^ b for a, b in combinations(heavy, 2)}
    singleton_count = 13 - 2 * len(doubles) - (3 if triple else 0)
    for word in words:
        singleton = set(points(word))
        assert len(singleton) == singleton_count and required <= singleton
        assert not singleton & (heavy | excluded) and not heavy & excluded
        occupied = singleton | heavy
        assert not triple or all(p ^ triple not in occupied for p in occupied if p != triple)
        counts = {p: 1 for p in singleton}
        counts.update({p: 2 for p in doubles})
        if triple:
            counts[triple] = 3
        triangles = sum(counts[a] * counts[b] * counts.get(a ^ b, 0)
                        for a, b in combinations(sorted(occupied), 2) if b < (a ^ b))
        assert triangles <= 16
    parents = list(range(len(words)))

    def root(i):
        while parents[i] != i:
            parents[i] = parents[parents[i]]
            i = parents[i]
        return i

    for source, target, *columns in family['forest_edges']:
        assert 0 <= source < len(words) and 0 <= target < len(words)
        assert len(columns) == 5 and all(0 < q < 32 for q in columns)
        images = [linear(columns, q) for q in range(32)]
        assert sorted(images) == list(range(32))
        assert {images[p] for p in doubles} == set(doubles)
        assert not triple or images[triple] == triple
        assert {images[p] for p in points(words[source])} == set(points(words[target]))
        a, b = root(source), root(target)
        assert a != b
        parents[max(a, b)] = min(a, b)
        forest_checks += 1
    representatives = [i for i in range(len(words)) if root(i) == i]
    assert representatives == family['representative_indices']
    expected_cases += [(family_index, index, words[index]) for index in representatives]
assert normalized_vertices == 71524 and forest_checks == 69093 and len(expected_cases) == 2431

codes = certificate['representative_codes']
assert len(codes) == 2431
input_lines = ['2431', ' '.join(map(str, lower[1:]))]
for index, (record, expected) in enumerate(zip(codes, expected_cases)):
    assert record['case_index'] == index
    family_index, normalized_index, word = expected
    assert (record['family_index'], record['normalized_index'], record['singleton_word']) == expected
    key = word if family_index == 0 else (family_index << 32) | word
    assert record['case_key'] == key
    family = families[family_index]
    columns = sorted(points(word) + [p for p in family['double_masks'] for _ in range(2)]
                     + ([family['triple_mask']] * 3 if family['triple_mask'] else []))
    assert record['syndrome_columns'] == columns and len(columns) == 13
    h = [sum(((p >> i) & 1) << s for s, p in enumerate(columns)) for i in range(5)]
    assert record['parity_check_rows'] == h
    minor_columns = record['syndrome_identity_minor_columns']
    assert len(set(minor_columns)) == len(minor_columns) == 5
    assert all(columns[s] == 1 << i for i, s in enumerate(minor_columns))
    generators = record['kernel_generators']
    free = record['kernel_identity_minor_rows']
    assert len(generators) == len(free) == 8 and len(set(free)) == 8
    assert all(0 <= s < 13 for s in free)
    assert all(0 <= g < 8192 for g in generators)
    assert all(((g >> s) & 1) == int(i == j)
               for i, g in enumerate(generators) for j, s in enumerate(free))
    assert all((row & g).bit_count() % 2 == 0 for row in h for g in generators)
    rows = [sum(((g >> s) & 1) << i for i, g in enumerate(generators)) for s in range(13)]
    assert record['profile_rows'] == rows
    basis = record['domain_basis']
    assert len(basis) == 8 and all(0 < q < 256 for q in basis)
    original = [linear(basis, q) for q in range(256)]
    assert original == record['original_points'] and sorted(original) == list(range(256))
    weights = [sum((point & row).bit_count() % 2 for row in rows) for point in original]
    assert weights == record['ordered_weights']
    input_lines += [str(key) + ' ' + ' '.join(map(str, rows)),
                    ' '.join(map(str, original)), ' '.join(map(str, weights))]

colors = [0] * 2048
for record in source_objects['source_actual_minor_certificate_sha256']['adjusted_covectors']:
    colors[(record['coordinate_word'] << 3) | record['prefix_evaluation_word']] = record['lower']
group = source_objects['source_group_certificate_sha256']['packed_basis_columns']
table_lines = [' '.join(map(str, colors))] + [' '.join(map(str, matrix)) for matrix in group]
result = dict(status='PASSED_NATIVE_SAVED_SYNDROME_AND_CODE_BINDINGS',
              classification_sha256=hashlib.sha256(raw).hexdigest(),
              embedding_tree_sha256=certificate['embedding_tree_sha256'],
              normalized_vertices=normalized_vertices, forest_transport_checks=forest_checks,
              representative_codes=len(codes), finite_label_cap_checks='PASSED',
              scope='Saved mathematical bindings; exhaustive normalized-domain regeneration and generic/formal consequence are separate.')
if not args.data_only:
    scratch = directory.parents[2] / '.work/P_6_2/prefix_refined_output_code_obstruction'
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='verification_', dir=scratch) as temporary:
        run = Path(temporary)
        input_path, table_path, executable = run / 'input.txt', run / 'table.txt', run / 'checker'
        input_path.write_text('\n'.join(input_lines) + '\n')
        table_path.write_text('\n'.join(table_lines) + '\n')
        subprocess.run(['g++', '-std=c++17', '-O3', str(directory / 'check_embedding_trees.cpp'),
                        '-o', str(executable)], check=True)
        checked = subprocess.run([str(executable), str(input_path), str(table_path), str(tree_path)],
                                 check=True, capture_output=True, text=True)
        assert checked.stdout.startswith('PASSED_SAVED_COMPLETE_COUPLED_GRAPH_TREES cases 2431 ')
        result['tree_verification'] = checked.stdout.strip()
        result['status'] = 'PASSED_NATIVE_SAVED_BINDINGS_AND_COMPLETE_GRAPH_TREES'
print(json.dumps(result, indent=2))
