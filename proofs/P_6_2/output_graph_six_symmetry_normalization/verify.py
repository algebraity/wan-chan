#!/usr/bin/env python3
"""Check the saved linear group and source lower-color invariance directly."""
from pathlib import Path
from collections import Counter
import hashlib
import json

directory = Path(__file__).resolve().parent
raw = (directory / 'certificate.json').read_bytes()
certificate = json.loads(raw)
source_raw = (directory.parent / 'complete_prefix_conditional_output_support/certificate.json').read_bytes()
assert certificate['source_certificate_sha256'] == hashlib.sha256(source_raw).hexdigest()
assert certificate['field'] == 2 and certificate['packed_dimension'] == 11
assert certificate['evaluation_dimension'] == 3 and certificate['quotient_dimension'] == 8
colors = [0] * 2048
for record in json.loads(source_raw)['adjusted_covectors']:
    colors[(record['coordinate_word'] << 3) | record['prefix_evaluation_word']] = record['lower']
columns = certificate['packed_basis_columns']
assert len(columns) == 6 and all(len(matrix) == 11 for matrix in columns)
assert columns[0] == [1 << i for i in range(11)]
assert all(0 <= c < 2048 for matrix in columns for c in matrix)


def linear(matrix, word):
    answer = 0
    for i, column in enumerate(matrix):
        if (word >> i) & 1:
            answer ^= column
    return answer


maps = [[linear(matrix, word) for word in range(2048)] for matrix in columns]
assert len({tuple(g) for g in maps}) == 6
products = certificate['group_composition']
inverses = certificate['group_inverses']
assert len(products) == len(inverses) == 6 and all(len(row) == 6 for row in products)
basis_checks = 0
color_checks = 0
for i, g in enumerate(maps):
    assert sorted(g) == list(range(2048))
    assert set(g[:8]) == set(range(8))
    assert sorted(g[1 << j] for j in range(3)) == [1, 2, 4]
    quotient = [g[q << 3] >> 3 for q in range(256)]
    assert sorted(quotient) == list(range(256))
    assert all(g[(q << 3) | t] >> 3 == quotient[q] for q in range(256) for t in range(8))
    for j, h in enumerate(maps):
        k = products[i][j]
        assert 0 <= k < 6
        for bit in range(11):
            assert g[h[1 << bit]] == maps[k][1 << bit]
            basis_checks += 1
    inverse = inverses[i]
    assert 0 <= inverse < 6
    assert products[i][inverse] == products[inverse][i] == 0
    for word in range(8, 2048):
        assert g[word] >= 8 and colors[g[word]] == colors[word]
        color_checks += 1
canonical = [word for word in range(8, 2048)
             if word == min(g[word] for g in maps)]
assert canonical == certificate['canonical_first_candidates']
counts = dict(Counter(colors[word] for word in canonical))
assert counts == {2: 3, 3: 9, 4: 40, 5: 132, 6: 188}
print(json.dumps(dict(
    status='PASSED_NATIVE_SAVED_LINEAR_GROUP_AND_LOWER_COLORS',
    certificate_sha256=hashlib.sha256(raw).hexdigest(),
    source_certificate_sha256=hashlib.sha256(source_raw).hexdigest(),
    maps=6, actual_group_composition_basis_checks=basis_checks,
    saved_lower_invariance_checks=color_checks,
    canonical_first_lower_distribution=counts,
    scope='Finite matrix/color identities; typed embedding orbit normalization is separate.'
), indent=2))
