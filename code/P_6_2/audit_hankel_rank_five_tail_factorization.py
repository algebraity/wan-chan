#!/usr/bin/env python3
"""Bind every quotient row, old pair atom, factor bit, gate and literal."""
import hashlib
from itertools import product
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import encode
from hankel_rank_five_tail_factorization import hankel_rank_five_tail_factorization_packet

ROOT = Path(__file__).resolve().parents[2]


def audit():
    baseline, factors, old_gates = encode(6, 16, retain_gates=True)
    pair_ids = {}
    for s, i, j in product(range(16), range(6), range(6)):
        offset = 36 * s + 6 * i + j
        gate = old_gates[offset]
        expected = (factors[0][s][i], factors[1][s][j], 369 + offset, 'and')
        assert gate == expected
        pair_ids[s, i, j] = gate[2]
    rows = [(i, j) for i in range(1, 5) for j in range(6)] + [(5, 0)]
    bases = [(0, k) if k < 6 else (5, k - 5) for k in range(11)]
    assert set(rows).isdisjoint(bases)
    assert set(rows) | set(bases) == set(product(range(6), repeat=2))
    assert all(a + b == k for k, (a, b) in enumerate(bases))
    entry_cases = 0
    for start in (12824, 17763, 19000):
        actual = hankel_rank_five_tail_factorization_packet(start)
        cursor = start + 1
        left = [[cursor + 5 * q + d for d in range(5)] for q in range(25)]
        cursor += 125
        right = [[cursor + 13 * d + s for s in range(13)] for d in range(5)]
        cursor += 65
        clauses, gates = [], []

        def conjunction(u, v):
            nonlocal cursor
            w = cursor
            cursor += 1
            clauses.extend([[-w, u], [-w, v], [w, -u, -v]])
            gates.append((u, v, w, 'and'))
            return w

        def xor(u, v):
            nonlocal cursor
            w = cursor
            cursor += 1
            clauses.extend([[u, v, -w], [u, -v, w], [-u, v, w], [-u, -v, -w]])
            gates.append((u, v, w, 'xor'))
            return w

        for q, (i, j) in enumerate(rows):
            a, b = bases[i + j]
            for s in range(13):
                begin, gate_begin = len(clauses), len(gates)
                terms = [conjunction(left[q][d], right[d][s]) for d in range(5)]
                x, y = pair_ids[s + 3, i, j], pair_ids[s + 3, a, b]
                acc = xor(x, y)
                for t in terms[:4]:
                    acc = xor(acc, t)
                clauses.extend([[acc, -terms[4]], [-acc, terms[4]]])
                assert len(clauses) - begin == 37
                if q == 0 and s == 0:
                    for bits in product((False, True), repeat=12):
                        values = {x: bits[0], y: bits[1]}
                        values.update({left[q][d]: bits[d + 2] for d in range(5)})
                        values.update({right[d][s]: bits[d + 7] for d in range(5)})
                        for u, v, w, kind in gates[gate_begin:]:
                            values[w] = values[u] and values[v] if kind == 'and' else values[u] != values[v]
                        satisfied = all(any(values[abs(v)] == (v > 0) for v in c) for c in clauses[begin:])
                        expected = (bits[0] != bits[1]) == bool(sum(bits[d + 2] and bits[d + 7] for d in range(5)) % 2)
                        assert satisfied == expected
                        entry_cases += 1
        assert actual['clauses'] == clauses
        assert actual['variables'] == cursor - 1 == start + 3440
        assert len(clauses) == 12025 and sum(map(len, clauses)) == 32175
        assert actual['input_variables'] == start and actual['lean_verified'] is False
        assert actual['clauses'] and all(0 < abs(v) <= actual['variables'] for c in clauses for v in c)
    sources = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
               'code/P_6_2/hankel_rank_five_tail_factorization.py',
               'code/P_6_2/audit_hankel_rank_five_tail_factorization.py']
    return {'status': 'HANKEL_FACTOR_LITERAL_MAPPING_PASS', 'field': 2,
            'tensor': 'full_polynomial', 'dimension': 6, 'output_dimension': 11, 'rank': 16,
            'quotient_rows': rows, 'degree_bases': bases, 'tail_slots': list(range(3, 16)),
            'old_pair_atoms_checked': 576, 'factor_bits': 190, 'factor_product_states': 1625,
            'xor_states': 1625, 'fresh_variables': 3440, 'clauses': 12025, 'literals': 32175,
            'all_ordered_literals_match': True, 'factor_entry_cases_checked': entry_cases,
            'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources},
            'scope': 'Exact 25-row quotient and gate mapping; rank-five necessity and joint extension require complete Lean approval'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
