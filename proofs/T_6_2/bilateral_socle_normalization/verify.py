#!/usr/bin/env python3
"""Read-only finite corroboration; this is not a Lean semantic approval."""
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def mul(a, b):
    out = 0
    for i in range(6):
        if (a >> i) & 1:
            out ^= (b << i) & 63
    return out


def dot(h, a):
    return (h & a).bit_count() & 1


def pull(h, u):
    return sum(dot(h, mul(u, 1 << i)) << i for i in range(6))


def exact(terms, first_size=6, second_size=6):
    for i in range(first_size):
        for j in range(second_size):
            value = 0
            for a, b, c in terms:
                if ((a >> i) & 1) and ((b >> j) & 1):
                    value ^= c
            assert value == ((1 << (i + j)) if i + j < 6 else 0)


def main():
    rows = json.loads((HERE.parent / 'unit_first_form_normalization' / 'table.json').read_text())['rows']
    by_form = {r['first_form_mask']: r for r in rows}
    for row in rows:
        h, z, u = (row[k] for k in
                   ('first_form_mask', 'paired_element', 'unit_precomposition'))
        assert mul(z, u) == 1 == mul(u, z)
        assert pull(h, u) == 32
        assert pull(1, u) == 1
        assert mul(z, 32) == 32
        for a in range(64):
            assert dot(h, mul(u, a)) == ((a >> 5) & 1)
            for b in range(64):
                assert mul(z, mul(a, mul(u, b))) == mul(a, b)
    # Verify the target-slice replacement for all coefficient positions.
    for i in range(6):
        for k in range(6):
            assert int(i == 0 and k == 5) == int(i + 5 == k)
    witness = json.loads((HERE.parent / 'rank_14_upper_bound' / 'witness.json').read_text())
    terms = [(t['alpha'], t['beta'], t['gamma']) for t in witness['terms']]
    exact(terms)
    selected = next(s for s, (a, b, c) in enumerate(terms)
                    if (a & 32) and (b & 1) and (c & 32))
    h = terms[selected][0]
    row = by_form[h]
    u, z = row['unit_precomposition'], row['paired_element']
    terms = [(pull(a, u), b, mul(z, c)) for a, b, c in terms]
    assert terms[selected][0] == 32
    terms[0], terms[selected] = terms[selected], terms[0]
    terms = [(32, 1, 32)] + [(a & 31, b, c) for a, b, c in terms[1:]]
    exact(terms)
    selected = next(s for s, (a, b, c) in enumerate(terms)
                    if (a & 1) and (b & 32) and (c & 32))
    assert selected != 0
    row = by_form[terms[selected][1]]
    u, z = row['unit_precomposition'], row['paired_element']
    terms = [(a, pull(b, u), mul(z, c)) for a, b, c in terms]
    assert terms[0] == (32, 1, 32)
    assert terms[selected][1] == 32
    exact(terms)
    terms = [(1, 32, 32) if s == selected else (a, b & 31, c)
             for s, (a, b, c) in enumerate(terms)]
    terms[1], terms[selected] = terms[selected], terms[1]
    terms[2:] = sorted(terms[2:], key=lambda t: t[0])
    exact(terms)
    assert terms[0] == (32, 1, 32)
    assert terms[1] == (1, 32, 32)
    assert all(a < 32 and b < 32 for a, b, _ in terms[2:])
    assert all(a <= aa for (a, _, _), (aa, _, _) in zip(terms[1:], terms[2:]))
    exact(terms[2:], 5, 5)
    certificate = json.loads((HERE / 'certificate.json').read_text())
    assert certificate['bilateral_normalized_upper14_terms'] == [list(t) for t in terms]
    assert certificate['restricted_5x5x6_upper12_terms'] == [list(t) for t in terms[2:]]
    print('PASS:32 right-unit rows;131072 ordinary isotopy identities;'
          'canonical preservation;36 right-socle slice entries;'
          'upper14 normalization and exact5x5x6 upper12 witness.')


if __name__ == '__main__':
    main()
