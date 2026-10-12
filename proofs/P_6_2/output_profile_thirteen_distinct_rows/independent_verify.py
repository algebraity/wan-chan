#!/usr/bin/env python3
"""Independent finite model, normalized-cover and saved-tree verification."""
import collections
import hashlib
import itertools
import json
from pathlib import Path
import sys
import time
import subprocess
import tempfile

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
WORK = Path(__file__).resolve().parent


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def linear(columns, x):
    value = 0
    for i, col in enumerate(columns):
        if x >> i & 1:
            value ^= col
    return value


def masses(word):
    return [0] + [(word >> (2 * (q - 1))) & 3 for q in range(1, 16)]


def encode_mass(values):
    return sum(values[q] << (2 * (q - 1)) for q in range(1, 16))


def transport(values, columns):
    answer = [0] * 16
    for q in range(1, 16):
        answer[linear(columns, q)] = values[q]
    return answer


LINES = [(a, b, a ^ b) for a in range(1, 16) for b in range(a + 1, 16) if b < a ^ b]


def needed_mass(values, total, z):
    occupied = [q for q in range(1, 16) if values[q]]
    doubled = [q for q in occupied if values[q] >= 2]
    triples = [q for q in occupied if values[q] == 3]
    if sum(values) != total or len(triples) > 1:
        return False
    if len(doubled) > (4 if triples else 5):
        return False
    if any(values[a ^ b] for a, b in itertools.combinations(doubled, 2)):
        return False
    if triples and any(values[triples[0] ^ q] for q in occupied if q != triples[0]):
        return False
    odd3 = sum(values[a] * values[b] * values[c] for a, b, c in LINES)
    if z == 1:
        odd3 += values[1]
    return odd3 <= 16


def normalized_mass_family(total, z):
    required = {2, 4, 8} if z == 1 else {1, 2, 4, 8}
    permutations = itertools.permutations(range(1, 4) if z == 1 else range(4))
    coordinate_maps = [([1] + [1 << j for j in p]) if z == 1 else [1 << j for j in p]
                       for p in permutations]
    canonical = set()
    normalized_tested = 0
    universe = set(range(1, 16))
    # Choose the single possible triple class first, then the double classes,
    # and fill remaining mass with distinct singleton syndrome classes.
    for triple in [None] + list(range(1, 16)):
        for double_count in range(4 if triple else 6):
            single_count = total - (3 if triple else 0) - 2 * double_count
            if single_count < 0:
                continue
            for doubles in itertools.combinations(sorted(universe - ({triple} if triple else set())), double_count):
                multiple = set(doubles) | ({triple} if triple else set())
                forbidden = {a ^ b for a, b in itertools.combinations(multiple, 2)}
                if multiple & forbidden:
                    continue
                available = universe - multiple - forbidden
                forced = required - multiple
                if not forced <= available or len(forced) > single_count:
                    continue
                for optional in itertools.combinations(sorted(available - forced), single_count - len(forced)):
                    singles = forced | set(optional)
                    values = [0] * 16
                    for q in singles:
                        values[q] = 1
                    for q in doubles:
                        values[q] = 2
                    if triple:
                        values[triple] = 3
                    normalized_tested += 1
                    if not needed_mass(values, total, z):
                        continue
                    key = encode_mass(values)
                    if all(key <= encode_mass(transport(values, columns)) for columns in coordinate_maps):
                        canonical.add(key)
    return canonical, normalized_tested


def main():
    started = time.monotonic()
    source = ROOT / 'proofs/P_6_2/output_quotient_tail_support/certificate.json'
    lower = [0] * 256
    for record in json.loads(source.read_text())['all_nonzero_quotient_words']:
        lower[record['coordinate_word']] = record['lower']
    assert all(2 <= l <= 6 for l in lower[1:])
    cert_path = WORK / 'classification.json'
    cert = json.loads(cert_path.read_text())
    assert cert['source_certificate_sha256'] == sha(source)
    assert cert['preceding_twelve_row_certificate_sha256'] == sha(ROOT / 'proofs/P_6_2/output_profile_twelve_distinct_rows/certificate.json')
    assert cert['embedding_tree_sha256'] == sha(WORK / cert['embedding_tree_file'])
    assert len(cert['cases']) == 547
    for p, row in enumerate(cert['parity_slices']):
        assert row == {'parity_word': p, 'allowed_odd': [q for q in range(1, 256) if lower[q] <= 3 and (p & q).bit_count() % 2]}
        assert len(row['allowed_odd']) <= 16
    assert len(cert['parity_slices']) == 256

    matrix_checks = 0
    conservative_extra_cases = []
    for index, case in enumerate(cert['cases']):
        assert case['case_index'] == index
        z = case['weighted_syndrome']
        mass = masses(case['singleton_mass_word'])
        columns = [q for q in range(1, 16) for _ in range(mass[q])]
        if z is not None:
            columns.append(z)
        assert columns == case['syndrome_columns'] and len(columns) == 12
        assert case['representative_word'] == case['singleton_mass_word'] * (16 if z is not None else 1) + (z or 0)
        H = [sum(((q >> i) & 1) << s for s, q in enumerate(columns)) for i in range(4)]
        assert H == case['parity_check_rows']
        minor = [columns[s] for s in case['parity_minor_columns']]
        inverse = case['parity_minor_inverse_columns']
        assert len(minor) == len(inverse) == 4
        assert all(linear(inverse, linear(minor, q)) == q for q in range(16))
        generators = case['kernel_generators']
        free = case['kernel_identity_minor_rows']
        assert len(generators) == len(free) == 8
        assert all(((g >> s) & 1) == (i == j) for i, g in enumerate(generators) for j, s in enumerate(free))
        assert all(not ((h & g).bit_count() & 1) for h in H for g in generators)
        kernel = {linear(generators, q) for q in range(256)}
        actual_kernel = {q for q in range(4096) if linear(columns, q) == 0}
        assert len(kernel) == 256 and kernel == actual_kernel
        outputs = [sum(((g >> s) & 1) << i for i, g in enumerate(generators)) for s in range(12)]
        assert all(outputs)
        if len(set(outputs)) != 12:
            conservative_extra_cases.append(index)
        profile = outputs + [0 if z is None else outputs[-1]]
        assert profile == case['profile_rows'] and len(profile) == 13
        basis = case['domain_basis']
        inv = case['domain_basis_inverse_columns']
        assert len(basis) == len(inv) == 8
        assert all(linear(inv, linear(basis, q)) == q for q in range(256))
        matrix_checks += 1

    cover_entries = 0
    families = []
    for family in cert['families']:
        total, z = family['singleton_total'], family['weighted_syndrome']
        actual_keys = [entry['mass_word'] for entry in family['cover']]
        assert actual_keys == sorted(set(actual_keys))
        expected, tested = normalized_mass_family(total, z)
        assert set(actual_keys) == expected, (family['kind'], len(actual_keys), len(expected))
        assert len(actual_keys) == family['normalized_canonical_pattern_count']
        for entry in family['cover']:
            case = cert['cases'][entry['case_index']]
            assert case['weighted_syndrome'] == z
            forward = entry['representative_to_actual_columns']
            inverse = entry['actual_to_representative_columns']
            assert len(forward) == len(inverse) == 4
            assert all(linear(inverse, linear(forward, q)) == q for q in range(16))
            if z == 1:
                assert forward[0] == inverse[0] == 1
            moved = transport(masses(case['singleton_mass_word']), forward)
            assert encode_mass(moved) == entry['mass_word']
            assert needed_mass(moved, total, z)
            cover_entries += 1
        families.append({'kind': family['kind'], 'independently_generated_normalized_keys': len(expected), 'normalized_mass_candidates_tested': tested})
    assert cover_entries == 9406

    nodes = 0
    with (WORK / cert['embedding_tree_file']).open() as stream:
        assert stream.readline().strip() == 'TanukiOutputCodeEmbeddingTrees1'
        assert int(stream.readline()) == 547
        for index, case in enumerate(cert['cases']):
            tag, ci, key, count, root = stream.readline().split()
            assert tag == 'CASE' and int(ci) == index and int(key) == case['representative_word']
            assert int(root) + 1 == int(count)
            tag, *words = stream.readline().split()
            assert tag == 'ROWS' and list(map(int, words)) == case['profile_rows']
            tag, *words = stream.readline().split()
            points = list(map(int, words))
            assert tag == 'ORIGINAL_POINTS' and points == [linear(case['domain_basis'], q) for q in range(256)]
            tag, *words = stream.readline().split()
            weights = list(map(int, words))
            assert tag == 'WEIGHTS' and weights == [sum((point & row).bit_count() & 1 for row in case['profile_rows']) for point in points]
            for _ in range(int(count)):
                parts = stream.readline().split()
                assert parts[0] == 'N' and len(parts) == int(parts[3]) + 4
            nodes += int(count)
        assert stream.read().strip() == ''
    assert nodes == 599683
    with tempfile.TemporaryDirectory(prefix='independent-output-code-', dir=ROOT / '.work') as temporary:
        tmp = Path(temporary)
        (tmp / 'lower.txt').write_text(' '.join(map(str, lower[1:])) + '\n')
        subprocess.run(['g++', '-O3', '-std=c++17', str(WORK / 'check_embedding_trees.cpp'), '-o', str(tmp / 'checker')], check=True)
        edge_result = json.loads(subprocess.check_output([str(tmp / 'checker'), str(WORK / cert['embedding_tree_file']), str(tmp / 'lower.txt')], text=True))
    assert edge_result['status'] == 'PASSED_NATIVE_SAVED_TREE_CHECK'
    assert (edge_result['cases'], edge_result['nodes'], edge_result['edges'], edge_result['candidate_checks']) == (547, 599683, 599136, 152919165)
    paths = [source, cert_path, WORK / cert['embedding_tree_file'], WORK / 'check_embedding_trees.cpp', WORK / 'proof.md', ROOT / 'proofs/P_6_2/output_profile_code_bridge/proof.md', Path(__file__).resolve()]
    result = {'status': 'INDEPENDENT_THIRTEEN_DISTINCT_PROFILE_FINITE_REVIEW_PASSED',
              'artifact_sha256': {str(p.relative_to(ROOT)): sha(p) for p in paths},
              'cases_with_exact_H_kernel_minor_and_domain_bindings': matrix_checks,
              'conservative_extra_cases_with_repeated_compressed_rows': conservative_extra_cases,
              'parity_slices_checked': 256, 'cover_transport_entries_checked': cover_entries,
              'normalized_family_regeneration': families,
              'tree_header_profile_domain_and_weight_bindings_checked': 547,
              'tree_nodes_structurally_read': nodes,
              'elapsed_seconds': time.monotonic() - started,
              'saved_edge_checker': edge_result,
              'postorder_tree_closure_and_generic_analytic_bridge_manually_reviewed': True,
              'generic_profile_bridge_or_Lean_claimed': False,
              'scope': 'Native exact saved-matrix, necessary-family and complete rejection-tree corroboration. Generic proof reviewed analytically; complete Lean verification remains required before certified use. No remaining thirteen-row profile or tensor-rank claim.'}
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
