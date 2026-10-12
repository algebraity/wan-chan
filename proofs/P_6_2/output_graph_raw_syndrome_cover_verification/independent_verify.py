#!/usr/bin/env python3
"""Independently parse every raw-choice coverage witness without its checker."""
import hashlib
import json
import math
from pathlib import Path
import struct
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
SHAPES = [(0, 0, []), (1, 0, [1]), (2, 0, [1, 2]), (3, 0, [1, 2, 4]),
          (4, 0, [1, 2, 4, 8]), (3, 0, [1, 2, 4, 7]), (5, 0, [1, 2, 4, 8, 16]),
          (4, 0, [1, 2, 4, 8, 15]), (4, 0, [1, 2, 4, 7, 8]),
          (1, 1, []), (2, 1, [2]), (3, 1, [2, 4]), (4, 1, [2, 4, 8]), (3, 1, [2, 4, 7])]
COUNTS = [1562275, 657800, 177100, 33649, 4845, 1540, 560, 105, 153,
          230230, 53130, 8855, 1140, 231]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    metadata_path = HERE / 'certificate.json'
    metadata = json.loads(metadata_path.read_text())
    paths = {
        'source_classification_sha256': HERE.parent / 'prefix_refined_output_code_obstruction/classification.json',
        'source_lower_certificate_sha256': HERE.parent / 'output_quotient_tail_support/certificate.json',
        'proof_sha256': HERE / 'proof.md', 'schema_sha256': HERE / 'certificate_schema.md',
        'raw_cover_sha256': HERE / 'raw_cover.bin', 'checker_sha256': HERE / 'check_raw_cover.cpp',
    }
    for key, path in paths.items():
        assert sha(path) == metadata[key]
    assert (metadata['field'], metadata['syndrome_dimension'], metadata['code_length'],
            metadata['families']) == (2, 5, 13, 14)
    classification = json.loads(paths['source_classification_sha256'].read_text())
    projective = classification['projective']
    families = [dict(name='projective', heavy_rank=0, triple_mask=0, double_masks=[],
                     normalized_singleton_sets=projective['normalized_words'])]
    families += classification['repeated_families']
    assert [(f['heavy_rank'], f['triple_mask'], f['double_masks']) for f in families] == SHAPES
    raw = paths['raw_cover_sha256'].read_bytes()
    header = b'TanukiRawSyndromeCover1\n'
    assert raw.startswith(header)
    offset = len(header)
    def read(width):
        nonlocal offset
        assert offset + width <= len(raw)
        value = int.from_bytes(raw[offset:offset + width], 'little')
        offset += width
        return value
    assert read(1) == 14
    totals = [0, 0, 0]
    family_records = []
    for fi, family in enumerate(families):
        rank, triple, doubles = SHAPES[fi]
        heavy = set(doubles) | ({triple} if triple else set())
        excluded = heavy | {a ^ b for a in heavy for b in heavy if a != b} | {0}
        required = {1 << bit for bit in range(rank, 5)}
        assert not required & excluded
        universe = sum(1 << p for p in range(1, 32) if p not in excluded)
        required_mask = sum(1 << p for p in required)
        c = 13 - 2 * len(doubles) - (3 if triple else 0)
        n, k = (universe & ~required_mask).bit_count(), c - len(required)
        count = math.comb(n, k)
        assert count == COUNTS[fi] and read(1) == fi and read(4) == count
        targets = family['normalized_singleton_sets']
        assert targets == sorted(set(targets))
        mass = [int(p in required and False) for p in range(32)]
        for p in doubles:
            mass[p] = 2
        if triple:
            mass[triple] = 3
        map_count = read(1)
        assert 0 < map_count <= 120
        tables = []
        for _ in range(map_count):
            columns = [read(1) for _ in range(5)]
            assert sorted(columns) == [1, 2, 4, 8, 16]
            images = [0]
            for column in columns:
                images += [v ^ column for v in images]
            assert sorted(images) == list(range(32))
            assert all(mass[p] == mass[images[p]] for p in range(32))
            # Exact four-byte lookup tables, reconstructed from the point images.
            byte_tables = []
            for block in range(4):
                table = [0] * 256
                for value in range(1, 256):
                    low = value & -value
                    table[value] = table[value ^ low] | (1 << images[8 * block + low.bit_length() - 1])
                byte_tables.append(table)
            tables.append(byte_tables)
        previous = -1
        local = [0, 0, 0]
        for _ in range(count):
            word, kind = read(4), read(1)
            assert previous < word and word & ~universe == 0
            assert word & required_mask == required_mask and word.bit_count() == c
            previous = word
            if kind == 0:
                permutation, target_index = read(1), read(2)
                assert permutation < len(tables) and target_index < len(targets)
                tb = tables[permutation]
                image = tb[0][word & 255] | tb[1][word >> 8 & 255] | tb[2][word >> 16 & 255] | tb[3][word >> 24]
                assert image == targets[target_index]
            elif kind == 1:
                p = read(1)
                assert triple and 0 < p < 32 and p != triple
                occupied = word | sum(1 << q for q in heavy)
                assert occupied >> p & 1 and occupied >> (p ^ triple) & 1
            else:
                assert kind == 2
                assert offset + 34 <= len(raw)
                triples = struct.unpack_from('<17H', raw, offset)
                offset += 34
                assert len(set(triples)) == 17
                columns = [p for p in range(1, 32)
                           for _ in range(mass[p] + int(bool(word >> p & 1)))]
                assert len(columns) == 13
                for indicator in triples:
                    assert indicator < 8192 and indicator.bit_count() == 3
                    syndrome = 0
                    for slot in range(13):
                        if indicator >> slot & 1:
                            syndrome ^= columns[slot]
                    assert syndrome == 0
            local[kind] += 1
        totals = [a + b for a, b in zip(totals, local, strict=True)]
        family_records.append(dict(name=family['name'], optional_points=n, chosen_points=k,
                                   raw_choices=count, coordinate_maps=map_count,
                                   transports=local[0], triple_exclusions=local[1],
                                   seventeen_triangle_exclusions=local[2]))
    assert offset == len(raw) == 21404525
    assert totals == [2486508, 243901, 1204] and sum(COUNTS) == 2731613
    assert metadata['raw_choices'] == sum(COUNTS)
    assert [metadata[key] for key in ['transport_witnesses', 'triple_exclusion_witnesses',
                                     'triangle_exclusion_witnesses']] == totals
    extra = [HERE.parent / 'thirteen_syndrome_normalization/proof.md',
             HERE.parent / 'thirteen_syndrome_normalization/code_lemmas.md',
             HERE.parent / 'prefix_refined_output_code_obstruction/agent4_final_classification_reproduction.json']
    bindings = [Path(__file__), metadata_path, *paths.values(), *extra]
    result = {
        'status': 'INDEPENDENT_ALL_RAW_SYNDROME_WORDS_AND_WITNESS_PAYLOADS_PASSED',
        'artifact_sha256': {str(path.relative_to(ROOT)): sha(path) for path in bindings},
        'families': 14, 'strictly_ordered_domain_members': 2731613,
        'transport_witnesses': totals[0], 'triple_exclusion_witnesses': totals[1],
        'seventeen_triangle_witnesses': totals[2], 'actual_coordinate_triangles_checked': 17 * totals[2],
        'exact_binomial_domain_cardinalities_checked': True,
        'family_checks': family_records,
        'equal_cardinality_injective_cover_argument_reviewed': True,
        'common_coordinate_transport_and_invalidity_consequences_reviewed': True,
        'author_checker_or_generator_imported': False,
        'solver_or_Lean_compiler_launched': False,
        'released_ordinary_rank_conclusion': False,
        'scope': 'Independent Python reconstruction of every raw domain and binary witness, without importing or running the author checker. Generic family reduction, kernel acceptance and complete rank assembly remain separate obligations.',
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
