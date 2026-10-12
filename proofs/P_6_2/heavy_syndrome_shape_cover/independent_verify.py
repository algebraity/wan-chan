#!/usr/bin/env python3
"""Check every finite heavy-shape witness without importing its generator/checker."""
import hashlib
import json
import math
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
SHAPES = [(0, []), (0, [1]), (0, [1, 2]), (0, [1, 2, 4]),
          (0, [1, 2, 4, 8]), (0, [1, 2, 4, 7]),
          (0, [1, 2, 4, 8, 16]), (0, [1, 2, 4, 8, 15]),
          (0, [1, 2, 4, 7, 8]), (1, []), (1, [2]),
          (1, [2, 4]), (1, [2, 4, 8]), (1, [2, 4, 7])]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    metadata_path = HERE / 'certificate.json'
    metadata = json.loads(metadata_path.read_text())
    bindings = {
        'source_classification_sha256': HERE.parent / 'prefix_refined_output_code_obstruction/classification.json',
        'proof_sha256': HERE / 'proof.md', 'schema_sha256': HERE / 'certificate_schema.md',
        'heavy_cover_sha256': HERE / 'heavy_cover.bin', 'checker_sha256': HERE / 'check_heavy_cover.cpp',
    }
    for key, path in bindings.items():
        assert sha(path) == metadata[key]
    assert (metadata['field'], metadata['syndrome_dimension'], metadata['frames']) == (2, 5, 10)
    classification = json.loads(bindings['source_classification_sha256'].read_text())
    families = [dict(triple_mask=0, double_masks=[])] + classification['repeated_families']
    assert [(f['triple_mask'], f['double_masks']) for f in families] == SHAPES
    targets = [sum(1 << p for p in doubles) | ((1 << triple) if triple else 0)
               for triple, doubles in SHAPES]
    raw = bindings['heavy_cover_sha256'].read_bytes()
    header = b'TanukiHeavyShapeCover1\n'
    assert raw.startswith(header)
    offset = len(header)
    def read(width):
        nonlocal offset
        assert offset + width <= len(raw)
        value = int.from_bytes(raw[offset:offset+width], 'little')
        offset += width
        return value
    assert read(1) == 10
    maps = {}
    def images(columns):
        assert len(columns) == 5 and all(0 <= x < 32 for x in columns)
        if columns not in maps:
            points = [0]
            for c in columns:
                points += [p ^ c for p in points]
            assert len(points) == 32
            maps[columns] = points
        return maps[columns]
    frames = []
    totals = [0, 0]
    for fi in range(10):
        marked = int(fi >= 6)
        k = fi if not marked else fi - 5
        count = math.comb(31, k) * (k if marked else 1)
        assert (read(1), read(1), read(4)) == (marked, k, count)
        previous = -1
        local = [0, 0]
        for _ in range(count):
            word = read(4)
            mark = read(1) if marked else 0
            key = (word << 5) | mark if marked else word
            assert previous < key and not word & 1 and word.bit_count() == k
            assert word < (1 << 32)
            if marked:
                assert 0 < mark < 32 and word >> mark & 1
            previous = key
            kind = read(1)
            if kind == 0:
                x, y = read(1), read(1)
                assert 0 < x < 32 and 0 < y < 32 and x != y
                assert all(word >> p & 1 for p in [x, y, x ^ y])
            else:
                assert kind == 1
                family = read(1)
                assert family < 14
                forward = images(tuple(read(1) for _ in range(5)))
                inverse = images(tuple(read(1) for _ in range(5)))
                # Two actual linear inverse identities, checked at every point.
                assert all(inverse[forward[p]] == p and forward[inverse[p]] == p for p in range(32))
                assert bool(SHAPES[family][0]) == bool(marked)
                assert targets[family].bit_count() == k
                image = sum(1 << forward[p] for p in range(1, 32) if word >> p & 1)
                assert image == targets[family]
                if marked:
                    assert forward[mark] == SHAPES[family][0] == 1
            local[kind] += 1
        totals = [a+b for a,b in zip(totals, local, strict=True)]
        frames.append(dict(marked=bool(marked),heavy_points=k,exact_domain_size=count,
                           occupied_sum_violations=local[0],invertible_transports=local[1]))
    assert offset == len(raw) == 4988279
    assert sum(f['exact_domain_size'] for f in frames[:6]) == metadata['unmarked_records'] == 206368
    assert sum(f['exact_domain_size'] for f in frames[6:]) == metadata['marked_records'] == 140306
    assert totals == [metadata['occupied_sum_violations'], metadata['transport_witnesses']] == [77655, 269019]
    assert sum(totals) == metadata['records'] == 346674
    extra = [HERE.parent / 'thirteen_syndrome_normalization/proof.md',
             HERE.parent / 'thirteen_syndrome_normalization/code_lemmas.md']
    paths = [Path(__file__), metadata_path, *bindings.values(), *extra]
    result = dict(
        status='INDEPENDENT_ALL_HEAVY_SHAPE_DOMAINS_AND_ACTUAL_WITNESSES_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in paths},
        frames=frames,strictly_ordered_domain_members=346674,
        invertible_transports=269019,actual_occupied_sum_violations=77655,
        two_sided_inverse_point_equalities_checked=269019*64,
        exact_binomial_domain_cardinalities_checked=True,
        equal_cardinality_injective_cover_argument_reviewed=True,
        marked_triple_and_all_heavy_multiplicities_preserved=True,
        singleton_basis_extension_argument_reviewed=True,
        author_generator_or_checker_imported=False,solver_or_Lean_compiler_launched=False,
        released_ordinary_rank_conclusion=False,
        scope='Independent exact binary witness and finite-domain verification. The generic code restrictions, corresponding kernel acceptance and complete tensor-rank assembly remain separate obligations.')
    output = HERE / 'agent4_review.json'
    encoded = json.dumps(result,indent=2)+'\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing review.'
    else:
        output.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__ == '__main__':
    main()
