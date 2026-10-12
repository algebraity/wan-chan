#!/usr/bin/env python3
"""Verify actual direct transports and selected-color finite branch covers."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import tempfile


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def linear(columns, point):
    result = 0
    for i, column in enumerate(columns):
        if point >> i & 1:
            result ^= column
    return result


def points(word):
    return {point for point in range(1, 32) if word >> point & 1}


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--data-only', action='store_true')
parser.add_argument('--direct-lean', type=Path)
args = parser.parse_args()
directory = Path(__file__).resolve().parent
metadata = json.loads((directory / 'certificate.json').read_text())
bindings = {
    'source_classification_sha256': directory.parent / 'prefix_refined_output_code_obstruction/classification.json',
    'source_tree_sha256': directory.parent / 'prefix_refined_output_code_obstruction/embedding_trees.txt',
    'source_actual_minor_certificate_sha256': directory.parent / 'complete_prefix_conditional_output_support/certificate.json',
    'source_group_certificate_sha256': directory.parent / 'output_graph_six_symmetry_normalization/certificate.json',
    'proof_sha256': directory / 'proof.md',
    'color_witness_sha256': directory / 'color_witnesses.bin',
    'direct_transport_sha256': directory / 'direct_transports.json',
    'branch_checker_sha256': directory / 'check_branch_covers.cpp',
}
for key, path in bindings.items():
    assert metadata[key] == digest(path)
classification = json.loads(bindings['source_classification_sha256'].read_text())
direct = json.loads(bindings['direct_transport_sha256'].read_text())
assert direct['source_classification_sha256'] == metadata['source_classification_sha256']
families = [dict(name='projective', triple_mask=0, double_masks=[],
                 normalized_singleton_sets=classification['projective']['normalized_words'])]
families += classification['repeated_families']
records = direct['records']
assert len(records) == metadata['normalized_vertices'] == 71524
assert len(direct['family_offsets']) == len(families) == 14
offset = 0
for family_index, family in enumerate(families):
    words = family['normalized_singleton_sets']
    assert direct['family_offsets'][family_index] == dict(
        family_index=family_index, offset=offset, count=len(words))
    for index, word in enumerate(words):
        representative, *columns = records[offset + index]
        assert 0 <= representative < 2431
        assert len(columns) == 5 and all(0 < c < 32 for c in columns)
        images = [linear(columns, point) for point in range(32)]
        assert sorted(images) == list(range(32))
        target = classification['representative_codes'][representative]
        assert target['family_index'] == family_index
        assert {images[p] for p in family['double_masks']} == set(family['double_masks'])
        triple = family['triple_mask']
        assert not triple or images[triple] == triple
        assert {images[p] for p in points(word)} == points(target['singleton_word'])
    offset += len(words)
assert offset == 71524
saved_check = subprocess.run(
    ['python3', str(directory.parent / 'prefix_refined_output_code_obstruction/verify.py'), '--data-only'],
    check=True, capture_output=True, text=True)
saved_result = json.loads(saved_check.stdout)
assert saved_result['classification_sha256'] == metadata['source_classification_sha256']
result = dict(status='PASSED_NATIVE_DIRECT_TRANSPORT_AND_SOURCE_BINDINGS',
              certificate_sha256=digest(directory / 'certificate.json'),
              direct_transport_sha256=metadata['direct_transport_sha256'],
              color_witness_sha256=metadata['color_witness_sha256'],
              vertices=71524, representatives=2431,
              scope='Native saved-data and branch-cover verification; Lean/global rank closure is separate.')
if args.direct_lean:
    source = args.direct_lean.read_text()
    assert re.search(r'structure RawDirectTransport where\s+representative\s*:\s*Nat\s+'
                     r'columns\s*:\s*Array Nat\s+deriving Inhabited, Repr', source)
    array = re.search(r'def directTransportArray : Array RawDirectTransport := #\[(.*?)\]\s*'
                      r'theorem directTransportArray_size', source, re.S)
    assert array is not None
    pattern = r'\u27e8\s*([0-9]+)\s*,\s*#\[([0-9,\s]+)\]\s*\u27e9'
    parsed = [[int(rep), *[int(c) for c in cols.split(',')]]
              for rep, cols in re.findall(pattern, array.group(1))]
    assert re.fullmatch(r'[\s,]*', re.sub(pattern, '', array.group(1)))
    assert parsed == records
    for key in ['familyOffsets', 'familyCounts']:
        match = re.search(r'def ' + key + r' : Array Nat := #\[([0-9,\s]+)\]', source)
        assert match is not None
        field = 'offset' if key == 'familyOffsets' else 'count'
        assert [int(n) for n in match.group(1).split(',')] == [r[field] for r in direct['family_offsets']]
    result['direct_lean_literal_sha256'] = digest(args.direct_lean)
if not args.data_only:
    minors = json.loads(bindings['source_actual_minor_certificate_sha256'].read_text())
    group = json.loads(bindings['source_group_certificate_sha256'].read_text())
    colors = [0] * 2048
    for record in minors['adjusted_covectors']:
        colors[(record['coordinate_word'] << 3) | record['prefix_evaluation_word']] = record['lower']
    code_input = ['2431', ' '.join(['0'] * 255)]
    for record in classification['representative_codes']:
        code_input += [str(record['case_key']) + ' ' + ' '.join(map(str, record['profile_rows'])),
                       ' '.join(map(str, record['original_points'])),
                       ' '.join(map(str, record['ordered_weights']))]
    table = [' '.join(map(str, colors))]
    table += [' '.join(map(str, columns)) for columns in group['packed_basis_columns']]
    scratch = directory.parents[2] / '.work/P_6_2/output_graph_branch_cover_verification'
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='verification_', dir=scratch) as temporary:
        run = Path(temporary)
        input_path, table_path, executable = run / 'input.txt', run / 'table.txt', run / 'checker'
        input_path.write_text('\n'.join(code_input) + '\n')
        table_path.write_text('\n'.join(table) + '\n')
        subprocess.run(['g++', '-std=c++17', '-O3', str(directory / 'check_branch_covers.cpp'),
                        '-o', str(executable)], check=True)
        checked = subprocess.run([str(executable), str(input_path), str(table_path),
                                  str(bindings['source_tree_sha256']), str(directory / 'color_witnesses.bin')],
                                 check=True, capture_output=True, text=True)
        assert checked.stdout.startswith('PASSED_SELECTED_COLOR_BITSET_BRANCH_COVERS cases 2431 ')
        assert 'nodes 4435396 edges 4432965 selected_color_tests 9570023' in checked.stdout
        result['branch_cover_verification'] = checked.stdout.strip()
        result['status'] = 'PASSED_NATIVE_DIRECT_TRANSPORTS_AND_ALL_BITSET_BRANCH_COVERS'
print(json.dumps(result, indent=2))
