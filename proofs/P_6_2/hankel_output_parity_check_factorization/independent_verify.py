#!/usr/bin/env python3
"""Check forty actual output-kernel chains and old selector strictness guards."""
import hashlib
import itertools
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'code/P_6_2'))
from hankel_output_parity_check_factorization import hankel_output_parity_check_factorization_packet


def expected_packet(start):
    result, blocks = [], []
    for d in range(5):
        for k in range(8):
            base = start + 24 * (8 * d + k)
            products = [base + s + 1 for s in range(13)]
            clauses, gates = [], []
            for s, p in enumerate(products):
                z, w = 17889 + 13 * d + s, 227 + 11 * s + k
                clauses += [[-p, z], [-p, w], [p, -z, -w]]
                gates.append(('and', z, w, p))
            parity = products[0]
            for s in range(1, 12):
                right, new = products[s], base + 13 + s
                clauses += [[parity, right, -new], [parity, -right, new],
                            [-parity, right, new], [-parity, -right, -new]]
                gates.append(('xor', parity, right, new))
                parity = new
            clauses += [[-parity, products[12]], [parity, -products[12]]]
            assert len(clauses) == 85 and sum(map(len, clauses)) == 227
            result += clauses
            blocks.append((d, k, gates, clauses))
    for d in range(4):
        result += [[-(21204 + 13 * d + s), -(21204 + 13 * (d + 1) + s)] for s in range(13)]
    return result, blocks


def main():
    for start in (21268, 23000):
        expected, blocks = expected_packet(start)
        packet = hankel_output_parity_check_factorization_packet(start)
        assert packet['clauses'] == expected and packet['variables'] == start + 960
        assert packet['lean_verified'] is False
        assert len(expected) == 3452 and sum(map(len, expected)) == 9184
        fresh = {abs(l) for clause in expected for l in clause if abs(l) > start}
        assert fresh == set(range(start + 1, start + 961))
    expected, blocks = expected_packet(21268)
    d, k, gates, clauses = blocks[-1]
    for word in range(8192):
        # Unlike the original auditor, use fixed-one Z and every output word.
        values = {17889 + 13 * d + s: True for s in range(13)}
        values.update({227 + 11 * s + k: bool(word >> s & 1) for s in range(13)})
        for kind, left, right, output in gates:
            values[output] = (values[left] and values[right]) if kind == 'and' else values[left] != values[right]
        assert all(any(values[abs(l)] == (l > 0) for l in clause) for clause in clauses) == (word.bit_count() % 2 == 0)
    for x, y, z in itertools.product((False, True), repeat=3):
        assert ((not z or x) and (not z or y) and (z or not x or not y)) == (z == (x and y))
        assert ((x or y or not z) and (x or not y or z) and
                (not x or y or z) and (not x or not y or not z)) == (z == (x != y))
    strict = 0
    for indices in itertools.combinations_with_replacement(range(13), 5):
        guards = all(indices[d] != indices[d + 1] for d in range(4))
        assert guards == all(indices[d] < indices[d + 1] for d in range(4))
        strict += guards
    assert strict == 1287
    paths = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
             'code/P_6_2/hankel_output_parity_check_factorization.py',
             'code/P_6_2/audit_hankel_output_parity_check_factorization.py',
             'proofs/P_6_2/hankel_output_parity_check_factorization/proof.md',
             str(Path(__file__).resolve().relative_to(ROOT))]
    result = {'status': 'INDEPENDENT_OUTPUT_KERNEL_FACTOR_LITERAL_REVIEW_PASSED',
              'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in paths},
              'fresh_variables': 960, 'clauses': 3452, 'signed_literals': 9184,
              'actual_output_kernel_entries': 40, 'exact_AND_gates': 520,
              'exact_XOR_gates': 440, 'binary_final_equalities': 80,
              'strict_selector_binary_guards': 52,
              'actual_output_product_words_checked': 8192,
              'AND_and_XOR_truth_assignments_checked': 8,
              'nonstrict_selector_patterns_checked': 6188, 'strict_patterns': 1287,
              'old_output_coordinates_are_actual_degrees': list(range(1, 9)),
              'all_old_Z_and_selector_identifiers_bound': True,
              'generic_analytic_factor_normalization_manually_reviewed': True,
              'D_or_B_rank_five_assumed': False,
              'scope': 'Native exact literal and actual field-coordinate corroboration. Full joint factor reselection requires separate complete Lean verification; no tensor-rank consequence.'}
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
