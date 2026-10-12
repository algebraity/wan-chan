#!/usr/bin/env python3
"""Bind actual first-prefix guards and all thirteen-tail support subsets."""
import hashlib
import itertools
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'code/P_6_2'))
from prefix_conditional_output_support import prefix_conditional_output_support_packet
from output_quotient_tail_support import output_quotient_tail_support_packet


def atom(mask, row):
    if mask & (mask - 1) == 0:
        return 226 + 11 * row + mask.bit_length()
    return 14553 + 247 * row + mask - 1 - mask.bit_length()


def xor_clauses(x, y, z):
    return [[x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]]


def main():
    old = output_quotient_tail_support_packet(14552)['clauses']
    gates = []
    for row in range(13):
        for mask in range(1, 256):
            if mask & (mask - 1):
                low = mask & -mask
                gates += xor_clauses(atom(mask ^ low, row), atom(low, row), atom(mask, row))
    assert gates == old[:12844]
    assert len({atom(mask, row) for row in range(13) for mask in range(1, 256)}) == 3315
    masks, bounds = [48, 88, 104], [5, 4, 4]
    for start in (17763, 22228, 23000):
        expected = xor_clauses(198, 199, start + 1) + xor_clauses(197, 200, start + 2)
        expected += xor_clauses(start + 2, 198, start + 3) + xor_clauses(start + 2, 199, start + 4)
        for q, bound, guard in zip(masks, bounds, [start + 1, start + 3, start + 4]):
            expected += [[guard] + [atom(q, s) for s in subset]
                         for subset in itertools.combinations(range(13), 14 - bound)]
        actual = prefix_conditional_output_support_packet(start)
        assert actual['clauses'] == expected and actual['variables'] == start + 4
        assert actual['lean_verified'] is False
        assert len(expected) == 1303 and sum(map(len, expected)) == 13490
    truth_cases = 0
    for primary in range(16):
        bits = {197 + i: bool(primary >> i & 1) for i in range(4)}
        forced = [bits[198] != bits[199], bits[197] != bits[200]]
        forced += [forced[1] != bits[198], forced[1] != bits[199]]
        assert (forced[0] != forced[2]) == forced[3]
        for states in range(16):
            values = dict(bits)
            values.update({22229 + i: bool(states >> i & 1) for i in range(4)})
            actual = prefix_conditional_output_support_packet(22228)['clauses'][:16]
            holds = all(any(values[abs(l)] == (l > 0) for l in clause) for clause in actual)
            assert holds == ([(states >> i) & 1 for i in range(4)] == forced)
            truth_cases += 1
    cardinal_cases = 0
    for bound in [4, 5]:
        subset_masks = [sum(1 << i for i in subset) for subset in itertools.combinations(range(13), 14 - bound)]
        for word in range(8192):
            positive_clauses_hold = all(word & subset for subset in subset_masks)
            assert positive_clauses_hold == (word.bit_count() >= bound)
            cardinal_cases += 1
    minor_review_path = ROOT / 'proofs/P_6_2/output_profile_witness_tensor_obstruction/agent4_review.json'
    minor_review = json.loads(minor_review_path.read_text())
    assert minor_review['status'] == 'INDEPENDENT_ACTUAL_PREFIX_ADJUSTED_HANKEL_MINOR_REVIEW_PASSED'
    assert minor_review['covectors'] == masks and minor_review['invertible_minor_sizes'] == bounds
    for name, digest in minor_review['artifact_sha256'].items():
        assert hashlib.sha256((ROOT / name).read_bytes()).hexdigest() == digest
    names = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
             'code/P_6_2/output_quotient_tail_support.py', 'code/P_6_2/output_profile_parity_lines.py',
             'code/P_6_2/prefix_conditional_output_support.py',
             'code/P_6_2/audit_prefix_conditional_output_support.py',
             'proofs/P_6_2/prefix_conditional_output_support/proof.md',
             str(Path(__file__).resolve().relative_to(ROOT))]
    result = {'status': 'INDEPENDENT_PREFIX_CONDITIONAL_OUTPUT_SUPPORT_LITERAL_REVIEW_PASSED',
              'sources_sha256': {name: hashlib.sha256((ROOT / name).read_bytes()).hexdigest() for name in names},
              'fresh_variables': 4, 'clauses': 1303, 'signed_literals': 13490,
              'all_old_actual_tail_atoms_checked': 3315, 'old_exact_XOR_clauses_checked': 12844,
              'prefix_primary_degrees': [4, 5, 6, 7], 'prefix_primary_and_state_truth_cases': truth_cases,
              'tail_cardinality_words_checked': cardinal_cases,
              'guarded_family_sizes': [715, 286, 286], 'guard_masks': masks,
              'lower_if_first_prefix_evaluation_zero': bounds,
              'independent_actual_minor_review_sha256': hashlib.sha256(minor_review_path.read_bytes()).hexdigest(),
              'same_assignment_generic_analytic_necessity_reviewed': True,
              'fixed_profile_or_rank_minimality_assumed': False,
              'scope': 'Exact old-tail/new-prefix literal correspondence and independent actual minor bindings. Complete joint Lean verification is separate; no global tensor-rank conclusion.'}
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
