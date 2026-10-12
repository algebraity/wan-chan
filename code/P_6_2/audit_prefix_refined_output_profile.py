#!/usr/bin/env python3
"""Check the complete sign-preserving shift and joint prefix-profile literals."""
from itertools import combinations
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from output_profile import encode_profile
from profile_row_sorting import profile_row_sorting_packet
from output_profile_parity_lines import profile_parity_lines_packet
from prefix_refined_output_profile import encode_prefix_profile

ROOT = Path(__file__).resolve().parents[2]


def audit():
    old, old_rows = encode_profile()
    sorting = profile_row_sorting_packet(old.variables)
    old.variables = sorting['variables']
    old.clauses.extend(sorting['clauses'])
    parity = profile_parity_lines_packet(old.variables)
    old.clauses.extend(parity['clauses'])
    assert old.variables == 3471 and len(old.clauses) == 183584
    assert sum(map(len, old.clauses)) == 1363005
    cnf, prefixes, tails = encode_prefix_profile()
    assert prefixes == [[1 + 8 * p + bit for bit in range(8)] for p in range(3)]
    assert tails == [[25 + 8 * row + bit for bit in range(8)] for row in range(13)]
    assert sorted(v for row in prefixes + tails for v in row) == list(range(1, 129))
    assert cnf.primary_variables == 128
    shifted_literals = 0
    for original, shifted in zip(old.clauses, cnf.clauses[:len(old.clauses)], strict=True):
        assert len(original) == len(shifted)
        for x, y in zip(original, shifted, strict=True):
            assert (x > 0) == (y > 0) and abs(y) == abs(x) + 24
            shifted_literals += 1
    # Reconstruct all actual old tail flags from their literal DAG clauses.
    tail_flags, gate = [], 0
    for row in range(13):
        known = {}
        for mask in range(1, 256):
            low = mask & -mask
            if mask == low:
                known[mask] = old_rows[row][low.bit_length() - 1] + 24
            else:
                x, y = known[mask ^ low], old_rows[row][low.bit_length() - 1] + 24
                z = -cnf.clauses[gate][2]
                assert cnf.clauses[gate:gate + 4] == [
                    [x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]]
                known[mask], gate = z, gate + 4
        tail_flags.append(known)
    assert gate == 12844
    expected, prefix_flags, variable = [], [], 3495
    for p in range(3):
        known = {}
        for mask in range(1, 256):
            low = mask & -mask
            if mask == low:
                known[mask] = 1 + 8 * p + low.bit_length() - 1
            else:
                x, y = known[mask ^ low], 1 + 8 * p + low.bit_length() - 1
                variable += 1
                z = variable
                expected.extend([[x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]])
                known[mask] = z
        prefix_flags.append(known)
    certificate = json.loads((ROOT / 'proofs/P_6_2/all_prefix_conditional_output_support/certificate.json').read_text())
    for r in certificate['conditional_bounds']:
        p, c, q, lower = (r[k] for k in
                         ('prefix_slot', 'prefix_evaluation', 'coordinate_word', 'conditional_lower'))
        guard = prefix_flags[p][q] if c == 0 else -prefix_flags[p][q]
        for subset in combinations(range(13), 14 - lower):
            expected.append([guard] + [tail_flags[row][q] for row in subset])
    assert cnf.clauses[183584:] == expected and cnf.variables == variable == 4236
    assert len(cnf.clauses) == 430961 and sum(map(len, cnf.clauses)) == 3760452
    assert all(0 < abs(v) <= cnf.variables for clause in cnf.clauses for v in clause)
    names = ['code/P_6_2/audit_prefix_refined_output_profile.py',
             'code/P_6_2/prefix_refined_output_profile.py',
             'code/P_6_2/all_prefix_conditional_output_support.py',
             'code/P_6_2/output_profile.py', 'code/P_6_2/output_quotient_tail_support.py',
             'code/P_6_2/profile_row_sorting.py', 'code/P_6_2/output_profile_parity_lines.py',
             'code/P_6_2/encode.py',
             'proofs/P_6_2/all_prefix_conditional_output_support/certificate.json']
    return {'status': 'PREFIX_REFINED_PROFILE_LITERAL_MAPPING_PASS',
            'primary_variables': 128, 'variables': 4236, 'clauses': 430961,
            'signed_literals': 3760452, 'sign_preserving_shift': 24,
            'old_clauses_checked': 183584, 'shifted_literal_occurrences_checked': shifted_literals,
            'old_actual_tail_flags_checked': 3315, 'old_shifted_XOR_clauses_checked': 12844,
            'fresh_prefix_DAG_variables': 741, 'new_clauses_checked': len(expected),
            'conditional_scopes_checked': 342, 'all_ordered_literals_match': True,
            'cnf_sha256': hashlib.sha256(cnf.dimacs().encode()).hexdigest(),
            'sources_sha256': {name: hashlib.sha256((ROOT / name).read_bytes()).hexdigest() for name in names},
            'scope': 'Exact necessary prefix-profile allocation; full ordinary-formula projection and finite minor Lean verification are separate requirements'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
