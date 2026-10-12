#!/usr/bin/env python3
"""Bind every emitted literal to the unrestricted truncated-product circuit.

This numeric audit checks allocation and gate truth tables. The mathematical
equivalence with ordinary quotient multiplication needs the separate Lean
proofs; a successful numeric audit alone establishes no tensor-rank bound.
"""
import argparse
import hashlib
from itertools import product
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import ROOT, encode


def audit(rank=17, lean_sources=()):
    if rank < 2:
        raise ValueError('This allocation audit covers circuits with at least two terms.')
    cnf, factors = encode(rank=rank)
    primary = 21 * rank
    first = [[1 + 7 * term + i for i in range(7)] for term in range(rank)]
    second = [[1 + 7 * rank + 7 * term + j for j in range(7)] for term in range(rank)]
    output = [[1 + 14 * rank + 7 * term + k for k in range(7)] for term in range(rank)]
    assert factors == [first, second, output]
    assert cnf.primary_variables == primary
    clauses, gates, targets = [], [], []
    cursor = primary + 1

    def gate(a, b, operation):
        nonlocal cursor
        c = cursor
        cursor += 1
        assert 0 < a < c and 0 < b < c and a != b
        if operation == 'and':
            emitted = [[-c, a], [-c, b], [c, -a, -b]]
        else:
            emitted = [[a, b, -c], [a, -b, c], [-a, b, c], [-a, -b, -c]]
        for x, y, z in product((False, True), repeat=3):
            values = {a: x, b: y, c: z}
            accepted = all(any(values[abs(v)] == (v > 0) for v in row) for row in emitted)
            assert accepted == (z == (x and y if operation == 'and' else x != y))
        clauses.extend(emitted)
        gates.append((a, b, c, operation))
        return c

    pairs = [[[gate(first[term][i], second[term][j], 'and') for j in range(7)]
              for i in range(7)] for term in range(rank)]
    for i in range(7):
        for j in range(7):
            for k in range(7):
                contributions = [gate(pairs[term][i][j], output[term][k], 'and')
                                 for term in range(rank)]
                previous = contributions[0]
                for contribution in contributions[1:-1]:
                    previous = gate(previous, contribution, 'xor')
                last = contributions[-1]
                target = i + j == k
                emitted = ([[previous, last], [-previous, -last]] if target else
                           [[previous, -last], [-previous, last]])
                for x, y in product((False, True), repeat=2):
                    values = {previous: x, last: y}
                    accepted = all(any(values[abs(v)] == (v > 0) for v in row) for row in emitted)
                    assert accepted == ((x != y) == target)
                clauses.extend(emitted)
                targets.append((i, j, k, int(target)))

    assert clauses == cnf.clauses
    assert cnf.variables == cursor - 1 == 756 * rank - 686
    assert len(clauses) == 2548 * rank - 2058
    assert [g[2] for g in gates] == list(range(primary + 1, cnf.variables + 1))
    assert len(targets) == 343 and sum(t[3] for t in targets) == 28
    assert all(0 < abs(v) <= cnf.variables for row in clauses for v in row)
    # Every basis product agrees with carryless multiplication followed by
    # truncation, independently of the tensor-array construction in encode.py.
    for i in range(7):
        for j in range(7):
            coefficients = sum(int(i + j == k) << k for k in range(7))
            assert coefficients == ((1 << (i + j)) & 127)

    sources = ['code/C_6_2/encode.py', 'code/T_7_2/encode.py', 'code/T_7_2/audit_encoding.py']
    for source in lean_sources:
        path = (ROOT / source).resolve()
        assert path.is_relative_to(ROOT / 'lean/T_7_2') and path.suffix == '.lean'
        sources.append(str(path.relative_to(ROOT)))
    return {
        'status': 'PASS', 'field': 2, 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'rank': rank,
        'tensor_dimensions': [7, 7, 7],
        'primary_variables': primary, 'variables': cnf.variables, 'clauses': len(clauses),
        'counts': {'pair_and': 49 * rank, 'term_and': 343 * rank,
                   'xor_auxiliary': 343 * (rank - 2), 'final_parity_clauses': 686,
                   'coefficient_equations': 343, 'nonzero_target_coefficients': 28},
        'all_ordered_clauses_and_gate_allocations_match': True,
        'every_gate_truth_table_checked': True,
        'fresh_disjoint_auxiliaries_in_topological_order': True,
        'all_actual_truncated_basis_products_checked': True,
        'baseline_sorting_or_nonzero_clauses': False,
        'independent_input_factors': True,
        'cnf_sha256': hashlib.sha256(cnf.dimacs().encode()).hexdigest(),
        'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources},
        'scope': 'Exact binary emitter layout and truth tables. Ordinary quotient semantics, functional completeness and circuit equivalence require separate successful Lean checks. No rank bound or search outcome is asserted.',
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rank', type=int, default=17)
    parser.add_argument('--lean-source', action='append', default=[])
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    record = audit(args.rank, args.lean_source)
    if args.output:
        output = args.output.resolve()
        if not output.is_relative_to(ROOT / '.work'):
            parser.error('New audit output belongs under .work until reviewed for publication.')
        output.parent.mkdir(parents=True, exist_ok=True)
        output.write_text(json.dumps(record, indent=2) + '\n')
    print(json.dumps(record, indent=2))


if __name__ == '__main__':
    main()
