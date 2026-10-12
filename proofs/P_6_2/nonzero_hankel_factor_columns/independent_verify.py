#!/usr/bin/env python3
"""Bind nonzero-column literals to old actual quotient XOR and factor gates."""
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'code/P_6_2'))
from hankel_rank_five_tail_factorization import hankel_rank_five_tail_factorization_packet
from nonzero_hankel_factor_columns import nonzero_hankel_factor_columns_packet


def main():
    old = hankel_rank_five_tail_factorization_packet(17763)['clauses']
    pairs = [(i, j) for i in range(1, 5) for j in range(6)] + [(5, 0)]
    first_xors = []
    and_scopes = 0
    for r, (i, j) in enumerate(pairs):
        degree = i + j
        bi, bj = (0, degree) if degree <= 5 else (5, degree - 5)
        for s in range(13):
            e = 13 * r + s
            x = 369 + 36 * (s + 3) + 6 * i + j
            y = 369 + 36 * (s + 3) + 6 * bi + bj
            q1 = 17959 + 10 * e
            assert old[37 * e + 15:37 * e + 19] == [
                [x, y, -q1], [x, -y, q1], [-x, y, q1], [-x, -y, -q1]]
            first_xors.append(q1)
            for d in range(5):
                p = 17954 + 10 * e + d
                b, z = 17764 + 5 * r + d, 17889 + 13 * d + s
                assert old[37 * e + 3 * d:37 * e + 3 * d + 3] == [[-p, b], [-p, z], [p, -b, -z]]
                and_scopes += 1
    quotient = [[17959 + 10 * (13 * r + s) for r in range(25)] for s in range(13)]
    factors = [[17764 + 5 * r + d for r in range(25)] for d in range(5)]
    assert set(first_xors) == {v for column in quotient for v in column}
    assert len(set(first_xors)) == 325
    assert len({v for column in factors for v in column}) == 125
    expected = quotient + factors
    assert len(expected) == 18 and sum(map(len, expected)) == 450
    for start in (21268, 23000):
        actual = nonzero_hankel_factor_columns_packet(start)
        assert actual['clauses'] == expected and actual['variables'] == start
        assert actual['lean_verified'] is False
    paths = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
             'code/P_6_2/hankel_rank_five_tail_factorization.py',
             'code/P_6_2/nonzero_hankel_factor_columns.py',
             'code/P_6_2/audit_nonzero_hankel_factor_columns.py',
             'proofs/P_6_2/nonzero_hankel_factor_columns/proof.md',
             str(Path(__file__).resolve().relative_to(ROOT))]
    result = {'status': 'INDEPENDENT_NONZERO_HANKEL_COLUMNS_LITERAL_REVIEW_PASSED',
              'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in paths},
              'fresh_variables': 0, 'clauses': 18, 'signed_literals': 450,
              'actual_quotient_column_atoms': 325, 'selected_factor_column_atoms': 125,
              'actual_equal_degree_XOR_scopes_checked': 325,
              'existing_AND_factor_scopes_checked': and_scopes,
              'ordered_starting_variable_calibrations': [21268, 23000],
              'same_assignment_analytic_implication_manually_reviewed': True,
              'selected_column_independence_or_rank_five_assumed': False,
              'scope': 'Exact old-state literal correspondence and mathematical same-assignment review. Complete formal joint scope is authenticated separately; no satisfiability or tensor-rank conclusion.'}
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
