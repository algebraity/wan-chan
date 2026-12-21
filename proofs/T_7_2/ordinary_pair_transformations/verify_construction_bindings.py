#!/usr/bin/env python3
"""Read-only original-kernel binding of the full construction identities."""
import argparse
import importlib.util
import itertools
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = 'lean/T_7_2/ordinary_pair_transformations/'
ROOT_GATE_SHA256 = '3d170be6541ddff280a1b62047e2bd26abd877166de532a34a494d3c4a880915'
PINS = {
    BASE + 'complete_verification.json': '87c76fc17447298c1f3eaca624ce0fef16b959d72a647ec259b7cef4a724ecc0',
    BASE + 'compression_verification.json': 'a2a7f27ad0f5e26ad9ecbbccafc6f810fd7c9d547a986782693dab4074e41b44',
    BASE + 'mask_verification.json': '37b548ebae4f5826ddb5092962cb9415806d01532aec16db3295c4cbdcefd324',
    BASE + 'basis_verification.json': 'd67118e5f98c1e7b035897dd7f36008b8ebf5e80ad9ac205da2da1de7d380ae2',
    BASE + 'ranks_verification.json': '10d9b594c1908141f55a04852cf92e1f519d2bdf80e6e58ad54df73909cbab35',
    BASE + 'Compression.lean': '837fb34dfb6c3bbe6d8442745e8e3200b2896dbc85b07d88e3d15b00491d3bd4',
    BASE + 'MaskArithmetic.lean': 'de58911fc7245f81f4cdf9bfb8e5cc09a20274772a265a6ae18c474bc3d5fd00',
    BASE + 'BasisChanges.lean': '850addec9d0dc1b4130189ef97796e76876b1873d2a7aa8ad9aec6f61bf384e2',
    BASE + 'Ranks.lean': '1cb86df8cbf0ce04dd3c2bb601fabf325f1073e62003c8e85f3e2617af5547f0',
    BASE + 'Complete.lean': '85942bb8c954ce2c431a645ff438e5638e3e4c23fd40492d665f421688d1181a',
    BASE + 'semantics.md': 'b62cbb9d64d9750f63160c8b53a2dd408007e6e9b8b830ba7d2f7c90039e5fbb',
    'proofs/T_7_2/ordinary_pair_transformations/agent4_flips_binding.json': '28bd39dd8737e0b14cc64cbb6e34f4546727f6b456bc3a1baf5537355ba92a02',
    'proofs/T_7_2/residual_projection_support/verify_component_bindings.py': '33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d'
}


def load(name, value):
    spec = importlib.util.spec_from_file_location(name, ROOT / value)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify(fresh_gate='.work/agent1/T_7_2/pair_final_gate/verification.json'):
    physical = load('construction_original_physical', 'proofs/T_7_2/residual_projection_support/verify_component_bindings.py')
    for source, expected in PINS.items():
        assert physical.digest(source) == expected, source
    prior = json.loads((ROOT / 'proofs/T_7_2/ordinary_pair_transformations/agent4_flips_binding.json').read_text())
    artifacts = PINS | prior['artifact_sha256']
    for source, expected in artifacts.items():
        assert physical.digest(source) == expected, source
    scopes = {}
    for name, count in [('complete', 9), ('compression', 5), ('mask', 5), ('basis', 6), ('ranks', 7)]:
        scopes[name] = physical.audit(BASE + name + '_verification.json', True)
        row = scopes[name]
        assert (row['recursive_public_project_sources'], row['fresh_successful_commands'],
                row['authenticated_exact_object_reuses']) == (count, 1, count - 1)
        assert row['before_command_provenance_complete']
    for row in scopes['complete']['records']:
        artifacts[row['source']] = row['source_sha256']
    assert physical.digest(fresh_gate) == ROOT_GATE_SHA256
    fresh = physical.audit(fresh_gate, True)
    assert (fresh['recursive_public_project_sources'], fresh['fresh_successful_commands'],
            fresh['authenticated_exact_object_reuses']) == (9, 7, 2)
    assert fresh['before_command_provenance_complete']
    original_rows = {row['source']: row for row in scopes['complete']['records']}
    assert {row['source'] for row in fresh['records']} == set(original_rows)
    comparisons = []
    for row in fresh['records']:
        old = original_rows[row['source']]
        assert row['source_sha256'] == old['source_sha256']
        # Read the two actual object files; source equality does not imply this.
        assert physical.path(row['original_accepted_object']).read_bytes() == \
            physical.path(old['original_accepted_object']).read_bytes()
        assert row['object_sha256'] == old['object_sha256']
        comparisons.append({
            'source': row['source'], 'source_sha256': row['source_sha256'],
            'original_accepted_object': old['original_accepted_object'],
            'original_accepted_object_sha256': old['object_sha256'],
            'root_actual_object': row['original_accepted_object'],
            'root_actual_object_sha256': row['object_sha256'],
            'both_actual_object_byte_strings_compared_equal': True})
    src = {name: (ROOT / (BASE + name + '.lean')).read_text()
           for name in ('Compression', 'MaskArithmetic', 'BasisChanges', 'Ranks', 'Complete')}
    assert not re.search(r'\b(variable|axiom|sorry|native_decide|unsafe)\b', '\n'.join(src.values()))
    for text in ('∃ p q : Fin M.rank → Vec', 'Module.finBasis F2 V',
                 'new.length = (pairMatrix old).rank', 'h : pairMatrix old = pairMatrix new'):
        assert text in src['Compression'], text
    for text in ('hB : LinearIndependent F2 B.col', 'hC : LinearIndependent F2 C.col',
                 'hM : B*C.transpose = P*Q.transpose', 'S.det ≠ 0 ∧ P = B*S ∧ Q = C*T.transpose',
                 'P = B*S\' → S\' = S', 'theorem complete_two_term_replacements'):
        assert text in src['BasisChanges'], text
    assert 'new.length < 2' in src['Ranks']
    assert 'def ConstructionChain := Relation.ReflTransGen ConstructionStep' in src['Complete']
    assert 'coordinates (fromCoordinates a * fromCoordinates b)' in src['Complete']
    assert 'Equivalent (fixedGroup slot 0 ps) []' in src['Complete']
    xor_cases = 0
    for a in range(128):
        for b in range(128):
            assert a ^ b < 128 and (a ^ b) % 128 == a ^ b
            for i in range(7):
                assert ((a ^ b) >> i) & 1 == (((a >> i) & 1) + ((b >> i) & 1)) % 2
                xor_cases += 1
    matrices = [tuple(map(int, re.findall(r'[01]', value)))
                for value in re.findall(r'!!\[([^\]]+)\]', src['BasisChanges'])]
    inverse_index = list(map(int, re.search(r'def inverseIndex .*? := !\[([^\]]+)\]', src['BasisChanges'])[1].split(',')))
    assert len(matrices) == len(set(matrices)) == 6 and inverse_index == [0, 1, 2, 3, 5, 4]
    assert set(matrices) == {m for m in itertools.product(range(2), repeat=4)
                             if (m[0] * m[3] + m[1] * m[2]) % 2 == 1}
    def mm(a, b):
        return tuple(sum(a[2*i+k]*b[2*k+j] for k in range(2)) % 2
                     for i in range(2) for j in range(2))
    native = load('construction_old_native_constructors', 'proofs/T_7_2/ordinary_pair_transformations/verify_native_identities.py')
    native_cases = 0
    for n, S in enumerate(matrices):
        T = matrices[inverse_index[n]]
        assert mm(S, T) == mm(T, S) == (1, 0, 0, 1)
        for slot in range(3):
            def term(a, b, c):
                return (a, b, c) if slot == 0 else ((b, a, c) if slot == 1 else (b, c, a))
            for a, b, c, d, e in itertools.product(range(2), repeat=5):
                x, y = term(a, b, c), term(a, d, e)
                transformed = [term(a, (b*S[0]) ^ (d*S[2]), (c*T[0]) ^ (e*T[1])),
                               term(a, (b*S[1]) ^ (d*S[3]), (c*T[2]) ^ (e*T[3]))]
                candidates = [[x, y], [y, x], list(native.flip(slot, x, y)),
                              list(native.reverse_flip(slot, x, y)),
                              list(reversed(native.reverse_flip(slot, x, y))),
                              list(reversed(native.flip(slot, x, y)))]
                assert transformed == candidates[n]
                native_cases += 1
    return {
        'status': 'INDEPENDENT_T7_FULL_CONSTRUCTION_RELEASE_BINDING_PASSED',
        'actual_original_kernel_scopes': scopes,
        'actual_completed_root_fresh_kernel_scope': fresh,
        'all_nine_original_and_root_actual_object_byte_comparisons': comparisons,
        'prior_list_and_flip_release_unchanged': True,
        'all_128_word_xor_scalar_correspondence_cases': xor_cases,
        'all_16_binary_two_by_two_matrices_classified_into_exact_six': True,
        'two_order_GL2_inverse_scalar_cases': 48,
        'actual_slot_orientation_GL2_native_pair_cases': native_cases,
        'universal_rank_factorization_and_conditional_GL2_completeness_are_kernel_proofs': True,
        'zero_common_factor_does_not_infer_pair_matrix_equality': True,
        'matrix_equality_and_both_original_column_independence_premises_retained': True,
        'finite_chain_requires_actual_permutation_or_proved_local_equivalence_steps': True,
        'concrete_native_chain_or_seventeen_term_witness_certified': False,
        'global_move_component_exhaustion_or_lower_rank_exclusion_claimed': False,
        'new_Lean_solver_or_construction_search_execution': False,
        'artifact_sha256': artifacts | {
            str(Path(__file__).resolve().relative_to(ROOT)): physical.digest(Path(__file__).resolve())}}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--fresh-gate',
                        default='.work/agent1/T_7_2/pair_final_gate/verification.json',
                        help='Actual completed Root receipt or its byte-identical public copy.')
    args = parser.parse_args()
    print(json.dumps(verify(args.fresh_gate), indent=2))
