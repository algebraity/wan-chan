#!/usr/bin/env python3
"""Read-only independent binary correspondence for pair transformations.

Checks the explicit three-slot XOR constructors, scalar identities and
involutions, and exercises both orientations on every shared-factor pair
of the unchanged certified eighteen-term witness. This is corroboration,
not a new formula search, universal kernel proof, or upper-seventeen claim.
"""
import hashlib
import itertools
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
PINS = {
    'proofs/T_7_2/ordinary_pair_transformations/proof.md': 'fdac5d271a87896eb95ca0ed48fac46b0825bddb0bca35e7085e0ab16a206add',
    'lean/T_7_2/ordinary_pair_transformations/Semantics.lean': '72092b317cd7b6e3ab13cbe9b0709506df430521cba0f052b4611299a0b090b4',
    'lean/T_7_2/ordinary_pair_transformations/Flips.lean': '32692e12078e35fa4d2c780cea9e89d94c86b35f7404fff11daab06c94740be7',
    'proofs/T_7_2/rank_18_upper_bound/witness.json': 'df143f519132a23df03b741fc43bec90260590745396726b4e8b70b4e8037c41'
}


def sha(value):
    p = Path(value)
    p = p if p.is_absolute() else ROOT / p
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def flip(slot, x, y):
    if slot == 0:
        return (x[0], x[1], x[2] ^ y[2]), (x[0], x[1] ^ y[1], y[2])
    if slot == 1:
        return (x[0], x[1], x[2] ^ y[2]), (x[0] ^ y[0], x[1], y[2])
    assert slot == 2
    return (x[0], x[1] ^ y[1], x[2]), (x[0] ^ y[0], y[1], x[2])


def reverse_flip(slot, x, y):
    left, right = flip(slot, y, x)
    return right, left


def coefficient(terms, i, j, k):
    return sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
               for a, b, c in terms) % 2


def multiply(a, b):
    output = 0
    for i in range(7):
        for j in range(7 - i):
            if a & (1 << i) and b & (1 << j):
                output ^= 1 << (i + j)
    return output


def verify():
    for source, expected in PINS.items():
        assert sha(source) == expected, source
    source = (ROOT / 'lean/T_7_2/ordinary_pair_transformations/Flips.lean').read_text()
    for text in (
            '(⟨x.first, x.second, x.output + y.output⟩,\n   ⟨x.first, x.second + y.second, y.output⟩)',
            '(⟨x.first, x.second, x.output + y.output⟩,\n   ⟨x.first + y.first, x.second, y.output⟩)',
            '(⟨x.first, x.second + y.second, x.output⟩,\n   ⟨x.first + y.first, y.second, x.output⟩)',
            'let z := flip slot y x\n  (z.2, z.1)'):
        assert text in source, text
    scalar_cases = involution_cases = 0
    for slot in range(3):
        for a, b, c, d, e in itertools.product(range(2), repeat=5):
            if slot == 0:
                x, y = (a, b, c), (a, d, e)
            elif slot == 1:
                x, y = (b, a, c), (d, a, e)
            else:
                x, y = (b, c, a), (d, e, a)
            for operation in (flip, reverse_flip):
                new = operation(slot, x, y)
                assert new[0][slot] == new[1][slot] == a
                assert coefficient([x, y], 0, 0, 0) == coefficient(new, 0, 0, 0)
                assert operation(slot, *new) == (x, y)
                scalar_cases += 1
                involution_cases += 1
    witness = json.loads((ROOT / 'proofs/T_7_2/rank_18_upper_bound/witness.json').read_text())
    assert witness['ordinary_tensor_rank_upper_bound'] == 18
    terms = [(row['alpha'], row['beta'], row['gamma']) for row in witness['terms']]
    assert len(terms) == 18 and all(type(word) is int and 0 <= word < 128
                                  for term in terms for word in term)
    coordinates = list(itertools.product(range(7), repeat=3))
    for i, j, k in coordinates:
        assert coefficient(terms, i, j, k) == (i + j == k)
    for a in range(128):
        for b in range(128):
            actual = 0
            for u, v, w in terms:
                if ((u & a).bit_count() % 2) and ((v & b).bit_count() % 2):
                    actual ^= w
            assert actual == multiply(a, b)
    shared = [0, 0, 0]
    actual_cases = coefficient_cases = 0
    for slot in range(3):
        for p, q in itertools.combinations(range(18), 2):
            x, y = terms[p], terms[q]
            if x[slot] != y[slot]:
                continue
            shared[slot] += 1
            for operation in (flip, reverse_flip):
                transformed = operation(slot, x, y)
                assert operation(slot, *transformed) == (x, y)
                changed = list(terms)
                changed[p], changed[q] = transformed
                assert len(changed) == 18
                for i, j, k in coordinates:
                    assert coefficient(changed, i, j, k) == (i + j == k)
                    coefficient_cases += 1
                actual_cases += 1
    assert shared == [2, 1, 4] and actual_cases == 14 and coefficient_cases == 4802
    return {
        'status': 'INDEPENDENT_T7_PAIR_BINARY_IDENTITY_CORROBORATION_PASSED',
        'actual_slot_constructors': 3, 'both_flip_orientations': True,
        'scalar_coefficient_identity_cases': scalar_cases,
        'ordered_pair_involution_cases': involution_cases,
        'unchanged_eighteen_term_witness_coefficient_cases': 343,
        'unchanged_eighteen_term_witness_actual_input_pairs': 16384,
        'actual_existing_witness_shared_factor_pairs_by_slot': shared,
        'actual_existing_witness_flip_replacements': actual_cases,
        'actual_changed_witness_coefficient_checks': coefficient_cases,
        'native_tests_are_not_a_universal_kernel_proof': True,
        'no_slot_permutation_or_identification_of_input_families': True,
        'new_Lean_or_solver_or_construction_search_started': False,
        'upper_seventeen_or_rank_exclusion_claimed': False,
        'artifact_sha256': PINS | {
            str(Path(__file__).resolve().relative_to(ROOT)): sha(Path(__file__).resolve())}}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
