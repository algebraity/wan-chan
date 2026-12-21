#!/usr/bin/env python3
"""Read-only physical and finite corroboration of actual T7 Frobenius permutations.

The native checks exercise constructors and the unchanged eighteen-term formula.
The universal statements are the authenticated Lean proofs. No native search,
solver, compiler, improved witness or formula-orbit exhaustion is claimed.
"""
import importlib.util
import itertools
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = 'lean/T_7_2/ordinary_frobenius_permutations/'
PINS = {
    BASE + 'Core.lean': 'c4e6be54ce407b02993d09d81cc3a5aebe13d9577c1d30199545f3b4f0631c17',
    BASE + 'Words.lean': '30272cfc4deab56a1ea9c4f74eaf686928befc7d0a43d75021957967caa8419f',
    BASE + 'Complete.lean': 'a5f40390bad0fa8788bcbedf578613ba07b663066274bae6ebdaa335a16899af',
    BASE + 'core_verification.json': '4bfe33c12983cf05391794eb2485af46d42aba0a51a65121f498e2102d55d760',
    BASE + 'words_verification.json': '2e8f7bacd22e4075d588f793e15f74a38ba5e5bca8980018ba24e7779b8019ad',
    BASE + 'complete_verification.json': 'fd173bc0390f54d0c6fccf46f208fefc6ac0f912dfe3fc242035716490a4d539',
    BASE + 'semantics.md': '37456c8d548617007667d7061863cf52b7adefa5f2402743b14553454ffe9ae7',
    'proofs/T_7_2/ordinary_frobenius_permutations/proof.md': '16d2ca7cf5dd5fa7275bd6f55da338251c9ff443d6b8d0d1cf950c82f7891818',
    'proofs/T_7_2/rank_18_upper_bound/witness.json': 'df143f519132a23df03b741fc43bec90260590745396726b4e8b70b4e8037c41',
    'proofs/T_7_2/residual_projection_support/verify_component_bindings.py': '33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d'
}


def physical_helper():
    path = ROOT / 'proofs/T_7_2/residual_projection_support/verify_component_bindings.py'
    spec = importlib.util.spec_from_file_location('frobenius_original_physical', path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def reverse(word):
    return sum(((word >> i) & 1) << (6-i) for i in range(7))


def coefficient(terms, i, j, k):
    return sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
               for a, b, c in terms) % 2


def verify():
    physical = physical_helper()
    for source, expected in PINS.items():
        assert physical.digest(source) == expected, source
    artifacts = dict(PINS)
    scopes = {}
    for name, count in [('core', 3), ('words', 4), ('complete', 5)]:
        scopes[name] = physical.audit(BASE + name + '_verification.json', True)
        row = scopes[name]
        assert (row['recursive_public_project_sources'], row['fresh_successful_commands'],
                row['authenticated_exact_object_reuses']) == (count, 1, count-1)
        assert row['before_command_provenance_complete']
    for row in scopes['complete']['records']:
        artifacts[row['source']] = row['source_sha256']
    src = {name: (ROOT / (BASE + name + '.lean')).read_text()
           for name in ('Core', 'Words', 'Complete')}
    assert not re.search(r'\b(variable|axiom|sorry|native_decide|unsafe)\b', '\n'.join(src.values()))
    table = re.search(r'def slotIndex .*? :=\s*\n\s*!\[([^\n]+)\]', src['Core'])[1]
    permutations = [tuple(map(int, row.split(',')))
                    for row in re.findall(r'!\[([^\]]+)\]', table)]
    assert permutations == list(itertools.permutations(range(3)))
    for text in ('fun i => v i.rev', 'if i.val + j.val + l.val = 6 then 1 else 0',
                 'tensor i j l.rev = symmetricTensor i j l',
                 'fun s => reversal (w s)',
                 'fun s => reversal (permutedSlot n u v (fun t => reversal (w t)) 2 s)',
                 'theorem all_permutations_listed', 'theorem actual_quotient_preservation'):
        assert text in src['Core'], text
    for text in ('2 ^ (6-i.val)', 'Masks.mask (reverseWord word) i = Masks.mask word i.rev',
                 'fun s => reverseWord (sourceWord a b c (slotIndex n 2) s)',
                 'theorem first_words_exact', 'theorem second_words_exact',
                 'theorem output_words_exact', 'theorem word_quotient_preservation'):
        assert text in src['Words'], text
    assert 'coordinates ((basis i * basis j) * basis l) 6 = symmetricTensor i j l' in src['Complete']
    assert 'p : Equiv.Perm (Fin 3)' in src['Complete']
    assert 'theorem arbitrary_permutation_quotient' in src['Complete']
    witness = json.loads((ROOT / 'proofs/T_7_2/rank_18_upper_bound/witness.json').read_text())
    terms = [(t['alpha'], t['beta'], t['gamma']) for t in witness['terms']]
    assert len(terms) == witness['ordinary_tensor_rank_upper_bound'] == 18
    assert all(type(x) is int and 0 <= x < 128 for term in terms for x in term)
    word_cases = target_cases = scalar_cases = witness_cases = input_cases = 0
    for word in range(128):
        assert reverse(word) < 128 and reverse(reverse(word)) == word
        for i in range(7):
            assert ((reverse(word) >> i) & 1) == ((word >> (6-i)) & 1)
            word_cases += 1
    for i, j, k in itertools.product(range(7), repeat=3):
        assert coefficient(terms, i, j, k) == (i+j == k)
    for p in permutations:
        for i, j, l in itertools.product(range(7), repeat=3):
            assert (i+j == 6-l) == (i+j+l == 6)
            z = (i, j, l)
            assert (sum(z) == 6) == (sum(z[n] for n in p) == 6)
            target_cases += 1
        for z in itertools.product(range(2), repeat=3):
            assert z[0]*z[1]*z[2] == z[p[0]]*z[p[1]]*z[p[2]]
            scalar_cases += 1
        changed = []
        for a, b, c in terms:
            z = (a, b, reverse(c))
            changed.append((z[p[0]], z[p[1]], reverse(z[p[2]])))
        assert len(changed) == 18
        for i, j, k in itertools.product(range(7), repeat=3):
            assert coefficient(changed, i, j, k) == (i+j == k)
            witness_cases += 1
        for a, b in itertools.product(range(128), repeat=2):
            actual = 0
            for u, v, w in changed:
                if (u & a).bit_count() % 2 and (v & b).bit_count() % 2:
                    actual ^= w
            expected = 0
            for i in range(7):
                for j in range(7-i):
                    if a & (1 << i) and b & (1 << j):
                        expected ^= 1 << (i+j)
            assert actual == expected
            input_cases += 1
    return {
        'status': 'INDEPENDENT_T7_FROBENIUS_COMPONENT_BINDINGS_PASSED',
        'actual_original_kernel_scopes': scopes,
        'exact_lexicographic_global_slot_permutations': permutations,
        'reverse_word_coordinate_cases': word_cases,
        'reverse_word_involution_cases': 128,
        'actual_target_permutation_cases': target_cases,
        'scalar_product_permutation_cases': scalar_cases,
        'unchanged_eighteen_term_witness_coefficient_cases': 343,
        'six_transformed_formula_coefficient_cases': witness_cases,
        'six_transformed_formula_actual_input_pair_cases': input_cases,
        'same_one_permutation_applies_to_every_term_of_the_formula': True,
        'both_seven_coordinate_output_reversals_retained': True,
        'no_per_term_independent_slot_permutation_claim': True,
        'arbitrary_length_coefficient_and_genuine_quotient_endpoints_are_kernel_proofs': True,
        'concrete_seventeen_term_witness_or_orbit_exhaustion_claimed': False,
        'new_compiler_solver_or_construction_search_execution': False,
        'artifact_sha256': artifacts | {
            str(Path(__file__).resolve().relative_to(ROOT)): physical.digest(Path(__file__).resolve())}}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
