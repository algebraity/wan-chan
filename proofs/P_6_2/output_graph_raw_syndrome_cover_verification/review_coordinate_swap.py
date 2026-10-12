#!/usr/bin/env python3
"""Independently check literal maps and chronological point-swap images."""
import hashlib
import itertools
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    path = HERE / 'CoordinateSwapEvaluation.json'
    assert sha(path) == 'da40054f457a5ce3bf685c3e0946c2b47a1cdb2e71ccc0bf81029ea0ea615327'
    data = json.loads(path.read_text())
    full = (1 << 32) - 1
    assert data['full_mask'] == full
    masks = {}
    for rec, pair in zip(data['masks'], itertools.combinations(range(5), 2), strict=True):
        a, b = pair
        assert (rec['a'], rec['b'], rec['delta']) == (a, b, (1 << b) - (1 << a))
        keep = sum(1 << p for p in range(32) if ((p >> a) & 1) == ((p >> b) & 1))
        low = sum(1 << p for p in range(32) if p & (1 << a) and not p & (1 << b))
        high = sum(1 << p for p in range(32) if p & (1 << b) and not p & (1 << a))
        assert (rec['keep'], rec['low'], rec['high']) == (keep, low, high)
        assert keep | low | high == full and not (keep & low or keep & high or low & high)
        masks[pair] = rec

    def evaluate(word, swaps):
        word &= full
        for pair in swaps:
            r = masks[tuple(pair)]
            word = (word & r['keep']) | ((word & r['low']) << r['delta']) | ((word & r['high']) >> r['delta'])
        return word

    def action(columns, point):
        value = 0
        for j, c in enumerate(columns):
            if point & (1 << j):
                value ^= c
        return value

    records = data['permutation_records']
    assert len(records) == 120
    columns_seen = set()
    point_checks = singleton_checks = word_checks = 0
    for i, rec in enumerate(records):
        assert rec['index'] == i
        columns, swaps = rec['columns'], rec['swaps']
        assert sorted(columns) == [1, 2, 4, 8, 16] and len(swaps) <= 4
        assert all(0 <= a < b < 5 for a, b in swaps)
        columns_seen.add(tuple(columns))
        for p in range(32):
            v = p
            for a, b in swaps:
                if ((v >> a) & 1) != ((v >> b) & 1):
                    v ^= (1 << a) | (1 << b)
            assert v == action(columns, p)
            point_checks += 1
            assert evaluate(1 << p, swaps) == 1 << v
            singleton_checks += 1
        for word in [0, full, 0x13579bdf, 0x89abcdef, 1 << 32,
                     (1 << 100) | 0x12345678, (1 << 100) | full]:
            expected = sum(1 << action(columns, p) for p in range(32) if word & (1 << p))
            assert evaluate(word, swaps) == expected
            word_checks += 1
    assert columns_seen == set(itertools.permutations([1, 2, 4, 8, 16]))
    counts = [120, 24, 12, 12, 24, 12, 120, 24, 6, 24, 6, 4, 6, 4]
    bound_paths = []
    for f, (family, binding, count) in enumerate(zip(data['families'], data['source_bindings'], counts, strict=True)):
        assert family['family'] == f and len(family['indices']) == count
        source = ROOT / binding['source']
        assert sha(source) == binding['sha256']
        assert source.name == f'FastFrame{f:02d}.lean'
        literals = re.findall(r'def coordinateMap([0-9]{2})_([0-9]{3}) : Array Nat := #\[([0-9, ]*)\]', source.read_text())
        assert len(literals) == count
        for i, (ff, ii, raw) in enumerate(literals):
            assert int(ff) == f and int(ii) == i
            columns = [int(v) for v in raw.split(',')]
            assert columns == records[family['indices'][i]]['columns']
        bound_paths.append(source)
    proof = ROOT / data['proof_binding']['source']
    assert sha(proof) == data['proof_binding']['sha256']
    artifacts = [Path(__file__), path, proof, HERE / 'agent4_coordinate_swap_review.md', *bound_paths]
    result = dict(
        status='INDEPENDENT_COORDINATE_SWAP_LITERAL_AND_ACTION_REVIEW_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): sha(p) for p in artifacts},
        mask_partition_and_shift_witnesses=10,
        distinct_coordinate_permutations=120,
        exact_ordered_family_map_bindings=sum(counts),
        actual_point_actions_checked=point_checks,
        singleton_word_images_checked=singleton_checks,
        additional_arbitrary_high_digit_words_checked=word_checks,
        initial_32_bit_clipping_including_empty_identity_list_reviewed=True,
        chronological_composition_orientation_reviewed=True,
        general_coordinate_predicate_not_used_to_infer_permutation=True,
        equality_to_original_selected_set_image_reviewed=True,
        new_kernel_compilations=False,
        released_ordinary_rank_conclusion=False,
        scope='Exact native data binding and analytic equality review for the saved coordinate-permutation evaluator. Kernel acceptance of evaluator substitution remains separate.')
    output = HERE / 'agent4_coordinate_swap_review.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing review.'
    else:
        output.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
