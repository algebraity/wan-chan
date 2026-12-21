"""Agent2 independent row reconstruction; no primary verifier imports."""
from pathlib import Path
from itertools import product
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
DATA = '35be5648e66f3b8a7e049b432c697d1c09cb2931bbeb752eec9964b6fa12ac08'
SOURCE = '6641048a0fd79fcd6bef02c9b86ee99ddb6da23c0ae4c93b72ea8017ad41a8b1'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def weighted_sum(columns, row):
    coords = [0, 0, 0, 0]
    for i, col in enumerate(columns):
        if row & (1 << i):
            for j in range(4):
                coords[j] ^= (col >> j) & 1
    return sum(v << j for j, v in enumerate(coords))


def main():
    started = time.monotonic()
    assert sha(HERE / 'data.json') == DATA
    assert sha(HERE / 'verify.py') == SOURCE
    d = json.loads((HERE / 'data.json').read_text())
    assert {r['C_x'] for r in d['seven_C_support_patterns']} == {
        c for c in range(64) if c.bit_count() in (5, 6)}
    for r in d['seven_C_support_patterns']:
        perm = r['new_to_old_term_permutation']
        assert sorted(perm) == list(range(6))
        a = sum(((31 >> old) & 1) << new for new, old in enumerate(perm))
        c = sum(((r['C_x'] >> old) & 1) << new for new, old in enumerate(perm))
        assert a == 31 and c == r['canonical_C_x']
        assert c in (31, 47, 63)
    count = 0
    for kind, records in [('FRAME5', d['five_circuit_frames']),
                          ('CIRCUIT4', d['four_circuit_frames'])]:
        for r in records:
            B = r['B_columns4']
            a, c = (31, 31 | (r['epsilon'] << 5)) if kind == 'FRAME5' else (31, 47)
            ar = [u for u in range(64) if weighted_sum(B, u & c) == 0]
            cr = [v for v in range(64) if weighted_sum(B, v & a) == 0]
            assert ar == r['allowed_A_rows6'] and cr == r['allowed_C_rows6']
            assert len(ar) == len(cr) == 4
            for u, v in product(ar, cr):
                value = weighted_sum(B, u & v)
                if kind == 'FRAME5':
                    eps = r['epsilon']
                    assert all(((v >> i) & 1) == (v & 1) for i in range(5))
                    coefficient = ((u >> 5) & 1) & (((v >> 5) & 1) ^ (eps & (v & 1)))
                    assert value == coefficient * B[5]
                else:
                    assert ((u >> 5) & 1) == ((v >> 4) & 1) == 0
                    assert all(((u >> i) & 1) == (u & 1) for i in range(4))
                    assert all(((v >> i) & 1) == (v & 1) for i in range(4))
                    assert value == 0
                count += 1
    assert len(d['five_circuit_frames']) == 32
    assert {(r['epsilon'], r['sixth_B_covector']) for r in d['five_circuit_frames']} == set(product(range(2), range(16)))
    assert {r['sixth_B_covector'] for r in d['four_circuit_frames']} == set(range(8, 16))
    assert count == 640
    control = d['positive_row_only_rankone_control']
    values = [weighted_sum(control['B_columns4'], a & c)
              for a in control['A_W_rows6'] for c in control['C_W_rows6']]
    assert values == control['tensor4vector_entries']
    assert sum(v != 0 for v in values) == 1
    assert not control['actual_tensor_control']
    result = {'status': 'ANALYTIC_INDEPENDENT_OUTSIDE_DOUBLE_RESTRICTION_PASS',
              'data_sha256': DATA, 'primary_verifier_sha256': SOURCE,
              'audit_sha256': sha(Path(__file__)), 'support_patterns': 7,
              'canonical_full_B_column_lists': 40, 'row_pair_identities': count,
              'full_original_B_middle_factor_retained': True,
              'new_FLAG_exclusion_used': False, 'global_branch_exclusion': False,
              'seconds': time.monotonic() - started}
    (HERE / 'analytic_independent_audit.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
