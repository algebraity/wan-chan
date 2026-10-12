#!/usr/bin/env python3
"""Check actual prefix exclusions, quotient classification, and old coordinates."""
import hashlib
import itertools
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'code/P_6_2'))
from tail_prefix_product_avoidance import tail_prefix_product_avoidance_packet
from hankel_rank_five_tail_factorization import hankel_rank_five_tail_factorization_packet


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def primary(family, slot, bit):
    return 1 + 96 * family + 6 * slot + bit


def coordinate(d, s):
    return 17889 + 13 * d + s


def dyad(a, b):
    return [(a >> i & 1) * (b >> j & 1) for i in range(6) for j in range(6)]


def quotient(a, b):
    values = dyad(a, b)
    answer = []
    for i, j in [(i, j) for i in range(1, 5) for j in range(6)] + [(5, 0)]:
        k = i + j
        base = (0, k) if k <= 5 else (5, k - 5)
        answer.append(values[6 * i + j] ^ values[6 * base[0] + base[1]])
    return answer


def evaluations(w):
    return (w & 1, w >> 10 & 1, w.bit_count() & 1)


def tensor(rows):
    result = [0] * 36
    for a, b, w in rows:
        result = [old ^ (w if bit else 0) for old, bit in zip(result, dyad(a, b))]
    return result


def main():
    expected = []
    forbidden = (1, 32, 63)
    for slot in range(3, 16):
        for mask in forbidden:
            expected.append([(-primary(family, slot, bit) if mask >> bit & 1
                              else primary(family, slot, bit))
                             for family in range(2) for bit in range(6)])
    expected.extend([[coordinate(d, s) for d in range(5)] for s in range(13)])
    assert len(expected) == 52 and sum(map(len, expected)) == 533
    calibrations = []
    for start in (21203, 21268, 23000):
        actual = tail_prefix_product_avoidance_packet(start)
        assert actual['clauses'] == expected and actual['variables'] == start
        assert actual['lean_verified'] is False
        calibrations.append(start)

    patterns = 0
    for mask in forbidden:
        for a, b in itertools.product(range(64), repeat=2):
            signs = [(not (a >> i & 1)) if mask >> i & 1 else bool(a >> i & 1)
                     for i in range(6)]
            signs += [(not (b >> i & 1)) if mask >> i & 1 else bool(b >> i & 1)
                      for i in range(6)]
            assert any(signs) == (a != mask or b != mask)
            patterns += 1

    zeros = [(a, b) for a, b in itertools.product(range(1, 64), repeat=2)
             if not any(quotient(a, b))]
    assert zeros == [(mask, mask) for mask in forbidden]
    assert any(quotient(2, 1))
    old = hankel_rank_five_tail_factorization_packet(17763)
    old_coordinate_scopes = 0
    for r in range(25):
        for s in range(13):
            for d in range(5):
                e = 13 * r + s
                product = 17954 + 10 * e + d
                factor = 17764 + 5 * r + d
                offset = 37 * e + 3 * d
                assert old['clauses'][offset:offset + 3] == [
                    [-product, factor], [-product, coordinate(d, s)],
                    [product, -factor, -coordinate(d, s)]]
                old_coordinate_scopes += 1
    for word in range(32):
        assert any(word >> d & 1 for d in range(5)) == (word != 0)

    # These deterministic shaped coefficient arrays are corroboration of the
    # displayed absorption identity, not asserted tensor-multiplication formulas.
    synthetic = 0
    for trial in range(128):
        rows = [(1, 1, 3), (32, 32, 1026), (63, 63, 2)]
        for s in range(13):
            middle = (trial * 41 + s * 17) & 255
            w = (middle << 1) | ((middle.bit_count() & 1) << 9)
            if (trial + s) % 4 < 3:
                h = forbidden[(trial + s) % 4]
                a = b = h
            else:
                a, b = 1 + (trial + 11 * s) % 63, 1 + (trial * 3 + 7 * s) % 63
            rows.append((a, b, w))
        assert [evaluations(w) for _, _, w in rows[:3]] == [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
        assert all(evaluations(w) == (0, 0, 0) for _, _, w in rows[3:])
        before = tensor(rows)
        after = list(rows)
        for s in range(3, 16):
            a, b, w = after[s]
            if a == b and a in forbidden:
                j = forbidden.index(a)
                pa, pb, pw = after[j]
                after[j] = (pa, pb, pw ^ w)
                after[s] = (2, 1, 0)
        assert tensor(after) == before
        assert all(a and b for a, b, _ in after)
        assert all(not (a == b and a in forbidden) for a, b, _ in after[3:])
        assert [evaluations(w) for _, _, w in after] == [evaluations(w) for _, _, w in rows]
        assert all(any(quotient(a, b)) for a, b, _ in after[3:])
        assert tensor(after[:3] + sorted(after[3:], key=lambda row: row[0])) == before
        synthetic += 1

    paths = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
             'code/P_6_2/hankel_rank_five_tail_factorization.py',
             'code/P_6_2/tail_prefix_product_avoidance.py',
             'code/P_6_2/audit_tail_prefix_product_avoidance.py',
             'proofs/P_6_2/tail_prefix_product_avoidance/proof.md',
             str(Path(__file__).resolve().relative_to(ROOT))]
    result = {'status': 'INDEPENDENT_TAIL_PREFIX_AVOIDANCE_LITERAL_REVIEW_PASSED',
              'sources_sha256': {path: sha(ROOT / path) for path in paths},
              'fresh_variables': 0, 'clauses': 52, 'signed_literals': 533,
              'direct_primary_exclusions': 39, 'nonzero_coordinate_clauses': 13,
              'calibrated_starting_variables': calibrations,
              'primary_pattern_truth_cases': patterns,
              'nonzero_independent_input_pairs_classified': 3969,
              'zero_quotient_pairs': zeros,
              'existing_AND_coordinate_scopes_checked': old_coordinate_scopes,
              'five_bit_nonzero_cases': 32,
              'synthetic_shaped_absorption_cases': synthetic,
              'generic_analytic_normalization_manually_reviewed': True,
              'generic_Lean_or_rank_consequence_claimed': False,
              'scope': 'Native exact literal/coordinate and finite dyad checks. Synthetic shaped coefficient arrays corroborate absorption but are not multiplication formulas. Joint existential normalization is a separate formal binding.'}
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
