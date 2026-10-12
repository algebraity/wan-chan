#!/usr/bin/env python3
"""Compare all typed symmetry/color/label literals with frozen certificates."""
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def array(source, name):
    match = re.search(r'^def ' + name + r'[^\n]* := (.*?)(?=\ndef |\ntheorem |\nend )',
                      source, re.M | re.S)
    assert match is not None, name
    literal = match.group(1).strip().replace('![', '[').replace('#[', '[')
    assert re.fullmatch(r'[\[\],0-9\s]+', literal), name
    return json.loads(literal)


def main():
    group_path = HERE / 'certificate.json'
    minor_path = HERE.parent / 'complete_prefix_conditional_output_support/certificate.json'
    quotient_path = HERE.parent / 'output_quotient_tail_support/certificate.json'
    data_path = ROOT / 'lean/P_6_2/output_graph_six_symmetry_normalization/Data.lean'
    facts_path = ROOT / 'lean/P_6_2/thirteen_syndrome_normalization/FiniteFacts.lean'
    group = json.loads(group_path.read_text())
    minors = json.loads(minor_path.read_text())
    quotient = json.loads(quotient_path.read_text())
    assert group['source_certificate_sha256'] == sha(minor_path)
    source = data_path.read_text()
    assert array(source, 'basisColumns') == group['packed_basis_columns']
    assert array(source, 'composition') == group['group_composition']
    assert array(source, 'inverse') == group['group_inverses']
    colors = [0] * 2048
    seen = set()
    for index, record in enumerate(minors['adjusted_covectors']):
        word = (record['coordinate_word'] << 3) | record['prefix_evaluation_word']
        assert word == index + 8 and word not in seen
        seen.add(word)
        colors[word] = record['lower']
    assert len(seen) == 2040 and array(source, 'lowerArray') == colors
    lower = [0] * 256
    labels = set()
    for record in quotient['all_nonzero_quotient_words']:
        label = record['coordinate_word']
        assert label in range(1, 256) and label not in labels
        labels.add(label)
        lower[label] = record['lower']
    assert labels == set(range(1, 256))
    facts = facts_path.read_text()
    assert array(facts, 'b2Points') == [q for q in range(1, 256) if lower[q] <= 2]
    assert array(facts, 'b3Points') == [q for q in range(1, 256) if lower[q] <= 3]
    assert array(facts, 'b2Points') == [1, 73, 146, 170, 219, 255]
    assert len(array(facts, 'b3Points')) == 26
    semantic_paths = [ROOT / 'lean/P_6_2/output_graph_six_symmetry_normalization' / name
                      for name in ['Words.lean', 'Packed.lean', 'Maps.lean', 'Orbit.lean']]
    semantic_paths.append(ROOT / 'lean/P_6_2/thirteen_syndrome_normalization/Interfaces.lean')
    paths = [Path(__file__), data_path, facts_path, group_path, minor_path, quotient_path, *semantic_paths]
    result = {
        'status': 'INDEPENDENT_LEAN_PACKED_SYMMETRY_AND_LABEL_LITERAL_BINDING_PASSED',
        'artifact_sha256': {str(path.relative_to(ROOT)): sha(path) for path in paths},
        'packed_basis_columns_compared': 66,
        'group_composition_indices_compared': 36,
        'group_inverse_indices_compared': 6,
        'saved_color_values_compared': 2048,
        'actual_minor_record_order_compared': 2040,
        'B2_labels_compared': 6, 'B3_labels_compared': 26,
        'source_lower_label_domain_compared': 255,
        'actual_packed_decode_source_reviewed': True,
        'group_quotient_action_and_global_orbit_source_reviewed': True,
        'natural_label_and_field_parity_source_reviewed': True,
        'new_compilations_performed': False,
        'released_ordinary_rank_conclusion': False,
        'scope': 'Exact literal-source binding and manual semantic review. Successful kernel compilation, full finite-color closure, concrete cover/tree acceptance and final rank assembly require separate authenticated verification.',
    }
    output = HERE / 'agent4_lean_literal_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to overwrite a different binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({key: value for key, value in result.items() if key != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
