#!/usr/bin/env python3
"""Authenticate direct transports and reproduce all selected-color covers.

This verification contains no matrix rank discovery or solver interface.
Concrete kernel acceptance and the generic rank consequence are separate.
"""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
PARENT = HERE.parent / 'prefix_refined_output_code_obstruction'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def linear(columns, mask):
    image = 0
    for bit, column in enumerate(columns):
        if mask >> bit & 1:
            image ^= column
    return image


def main():
    metadata_path = HERE / 'certificate.json'
    metadata = json.loads(metadata_path.read_text())
    paths = {
        'source_classification_sha256': PARENT / 'classification.json',
        'source_tree_sha256': PARENT / 'embedding_trees.txt',
        'source_actual_minor_certificate_sha256': HERE.parent / 'complete_prefix_conditional_output_support/certificate.json',
        'source_group_certificate_sha256': HERE.parent / 'output_graph_six_symmetry_normalization/certificate.json',
        'proof_sha256': HERE / 'proof.md',
        'color_witness_sha256': HERE / 'color_witnesses.bin',
        'direct_transport_sha256': HERE / 'direct_transports.json',
        'branch_checker_sha256': HERE / 'check_branch_covers.cpp',
    }
    for key, path in paths.items():
        assert sha(path) == metadata[key]
    assert (metadata['field'], metadata['domain_dimension'], metadata['packed_dimension'],
            metadata['code_length'], metadata['representative_codes'], metadata['nodes'],
            metadata['edges'], metadata['selected_color_tests'], metadata['normalized_vertices']) == (
                2, 8, 11, 13, 2431, 4435396, 4432965, 9570023, 71524)
    reviews = [PARENT / 'agent4_final_classification_reproduction.json',
               PARENT / 'agent4_tree_review.json',
               HERE.parent / 'complete_prefix_conditional_output_support/agent4_review.json',
               HERE.parent / 'output_graph_six_symmetry_normalization/agent4_review.json']
    for path in reviews:
        review = json.loads(path.read_text())
        assert 'PASSED' in review['status']
        for name, digest in review['artifact_sha256'].items():
            assert sha(ROOT / name) == digest
    classification = json.loads(paths['source_classification_sha256'].read_text())
    direct = json.loads(paths['direct_transport_sha256'].read_text())
    assert direct['source_classification_sha256'] == metadata['source_classification_sha256']
    projective = classification['projective']
    families = [dict(triple_mask=0, double_masks=[],
                     normalized_singleton_sets=projective['normalized_words'])]
    families += classification['repeated_families']
    assert len(families) == len(direct['family_offsets']) == 14
    codes = classification['representative_codes']
    assert len(codes) == 2431
    position = 0
    for family_index, family in enumerate(families):
        words = family['normalized_singleton_sets']
        assert direct['family_offsets'][family_index] == dict(
            family_index=family_index, offset=position, count=len(words))
        for word in words:
            representative, *columns = direct['records'][position]
            assert representative in range(2431)
            assert len(columns) == 5 and all(column in range(1, 32) for column in columns)
            images = [0]
            for column in columns:
                images += [image ^ column for image in images]
            assert sorted(images) == list(range(32))
            target = codes[representative]
            assert target['family_index'] == family_index
            assert sorted(images[point] for point in family['double_masks']) == family['double_masks']
            triple = family['triple_mask']
            assert not triple or images[triple] == triple
            assert sum(1 << images[point] for point in range(1, 32) if word >> point & 1) == target['singleton_word']
            position += 1
    assert position == len(direct['records']) == 71524

    # Parse the complete binary schema independently of the C++ cover checker.
    raw_witness = paths['color_witness_sha256'].read_bytes()
    header = b'TanukiBranchColorWitnesses1\n'
    assert raw_witness.startswith(header)
    offset = len(header)
    def read(width):
        nonlocal offset
        assert offset + width <= len(raw_witness)
        value = int.from_bytes(raw_witness[offset:offset + width], 'little')
        offset += width
        return value
    assert read(4) == 2431
    witness_nodes = witness_tests = max_selected = 0
    for case_index in range(2431):
        assert read(4) == case_index
        nodes = read(8)
        assert nodes > 0
        for _ in range(nodes):
            count = read(1)
            assert offset + count <= len(raw_witness)
            selected = raw_witness[offset:offset + count]
            offset += count
            assert list(selected) == sorted(set(selected))
            witness_tests += count
            max_selected = max(max_selected, count)
        witness_nodes += nodes
    assert offset == len(raw_witness) == 14034623
    assert (witness_nodes, witness_tests, max_selected) == (4435396, 9570023, 13)

    # Reconstruct every input row and domain weight from actual generator bits.
    code_input = [str(len(codes)), ' '.join(['0'] * 255)]
    for case_index, code in enumerate(codes):
        assert code['case_index'] == case_index
        generators = code['kernel_generators']
        rows = [sum((generator >> slot & 1) << bit for bit, generator in enumerate(generators))
                for slot in range(13)]
        assert rows == code['profile_rows']
        original = [linear(code['domain_basis'], q) for q in range(256)]
        assert sorted(original) == list(range(256)) and original == code['original_points']
        weights = [sum((q & row).bit_count() % 2 for row in rows) for q in original]
        assert weights == code['ordered_weights']
        code_input.extend([str(code['case_key']) + ' ' + ' '.join(map(str, rows)),
                           ' '.join(map(str, original)), ' '.join(map(str, weights))])
    minors = json.loads(paths['source_actual_minor_certificate_sha256'].read_text())
    colors = [0] * 2048
    seen = set()
    for record in minors['adjusted_covectors']:
        word = (record['coordinate_word'] << 3) | record['prefix_evaluation_word']
        assert word in range(8, 2048) and word not in seen
        seen.add(word)
        assert record['lower'] in range(2, 7)
        colors[word] = record['lower']
    assert seen == set(range(8, 2048))
    group = json.loads(paths['source_group_certificate_sha256'].read_text())['packed_basis_columns']
    assert len(group) == 6 and all(len(columns) == 11 for columns in group)
    table = [' '.join(map(str, colors))] + [' '.join(map(str, columns)) for columns in group]
    scratch = ROOT / '.work/agent4/P_6_2/independent_branch_cover_reproduction'
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=scratch) as temporary:
        run = Path(temporary)
        input_path, table_path, executable = run / 'input.txt', run / 'table.txt', run / 'checker'
        input_path.write_text('\n'.join(code_input) + '\n')
        table_path.write_text('\n'.join(table) + '\n')
        subprocess.run(['g++', '-std=c++17', '-O3', str(paths['branch_checker_sha256']),
                        '-o', str(executable)], check=True)
        checked = subprocess.run([str(executable), str(input_path), str(table_path),
                                  str(paths['source_tree_sha256']), str(paths['color_witness_sha256'])],
                                 check=True, capture_output=True, text=True).stdout.strip()
    expected = ('PASSED_SELECTED_COLOR_BITSET_BRANCH_COVERS cases 2431 nodes 4435396 '
                'edges 4432965 selected_color_tests 9570023 depths '
                '2431 8332 46781 243598 871534 2030568 1181336 50816')
    assert checked == expected
    bindings = [Path(__file__), metadata_path, HERE / 'certificate_schema.md',
                HERE / 'verify.py', HERE.parent / 'thirteen_syndrome_normalization/code_lemmas.md',
                *paths.values(), *reviews]
    result = {
        'status': 'INDEPENDENT_DIRECT_TRANSPORTS_AND_SELECTED_COLOR_BRANCH_COVERS_PASSED',
        'artifact_sha256': {str(path.relative_to(ROOT)): sha(path) for path in bindings},
        'families': 14, 'direct_invertible_transports': 71524, 'representative_codes': 2431,
        'binary_schema_nodes_checked': witness_nodes, 'selected_color_tests_checked': witness_tests,
        'maximum_selected_tests_per_node': max_selected, 'branch_cover_replay': checked,
        'reconstructed_actual_generators_domains_and_weights': True,
        'generic_subset_survivor_coverage_and_postorder_argument_reviewed': True,
        'constructive_small_codeword_and_fourteen_heavy_shape_arguments_reviewed': True,
        'rank_discovery_routine_used': False, 'solver_or_Lean_compiler_launched': False,
        'released_ordinary_rank_conclusion': False,
        'scope': 'Independent source/binary/direct-transport reconstruction and native replay of every selected-color branch cover. Concrete kernel acceptance and the full generic rank consequence remain separate obligations.',
    }
    output = HERE / 'agent4_review.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to overwrite a different review.'
    else:
        output.write_text(encoded)
    print(json.dumps({key: value for key, value in result.items() if key != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
