"""Read-only actual original six-remainder Lean semantic/artifact review."""
from pathlib import Path
import hashlib, importlib.util, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT/'lean/sl3_F_2'/H.name
PIN = '205435e61102a1526c43ac552e86827739b2171b2a579cb6cfa79a6e528b950f'
TOOL = '2ff7f15253775705b8334f2e711b29e2e72f118eea6b2abbe6ce6e39739e1f24'
HELPER = 'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
STD = {'Classical.choice', 'Quot.sound', 'propext'}
ACTUAL = STD | {f'Sl3Rank.Sat.verify_{n}._native.native_decide.ax_1_1' for n in ('E12', 'H1')}
PREFIX = 'Sl3Rank.Sl3.Sem12RemainderActual.'


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def load(name, p):
    s = importlib.util.spec_from_file_location(name, p)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


def span(vs):
    out = {0}
    for v in vs:
        out |= {v ^ w for w in tuple(out)}
    return out


def dot(a, b):
    return (a & b).bit_count() % 2


def main():
    start = time.monotonic()
    assert sha(L/'verification.json') == PIN
    assert sha(ROOT/'code/sl3_F_2/verify_sem12_remainder_actual_lean.py') == TOOL
    d = json.loads((L/'verification.json').read_text())
    pins = {}
    for field in ('formal_source_hashes', 'reproducer_source_hashes', 'reviewed_input_hashes',
                  'authenticated_prior_receipt_hashes', 'authenticated_prior_source_object_log_and_input_hashes',
                  'inherited_cached_dependency_olean_hashes', 'generated_export_hashes'):
        for path, value in d[field].items():
            if path in pins:
                assert pins[path] == value
            else:
                assert sha(ROOT/path) == value, path
                pins[path] = value
    assert len(d['formal_source_hashes']) == 140 and d['authenticated_prior_objects'] == 37
    expected = {PREFIX+n: STD for n in (
        'equal_basis_profiles_equal_on_subspace', 'restricted_active_column_profile', 'bitDot_correct',
        'physical_witness_cover_from_complete_checks', 'actual_witness_cover', 'actual_witness_positive',
        'actual_sem_physical_witness_cover', 'remainderFull_rank_eq_span')}
    for n in ('actual_sem_point6_original_active_covector',
              'actual_sem_point6_third_remainder_span_le_five_of_physical_witness_cover',
              'actual_sem_point6_third_remainder_full_span_le_five',
              'actual_sem_point6_both_remainder_full_spans_le_five',
              'actual_sem_point6_both_remainder_full_matrix_ranks_le_five'):
        expected[PREFIX+n] = ACTUAL
    for i in range(28):
        expected[PREFIX+f'actual_witness_{i}_cover'] = STD - {'Classical.choice'}
        expected[PREFIX+f'actual_witness_{i}_positive'] = STD
    assert len(expected) == 69
    parsed = {}
    assert len(d['rebuilt_objects_and_logs']) == d['fresh_sources_compiled'] == 33
    for source, r in d['rebuilt_objects_and_logs'].items():
        assert source in d['formal_source_hashes']
        assert not re.search(r'\b(sorry|axiom|native_decide)\b', (ROOT/source).read_text())
        for kind in ('olean', 'log'):
            p, value = r[kind+'_path'], r[kind+'_sha256']
            assert sha(ROOT/p) == value
            if p in pins:
                assert pins[p] == value
            pins[p] = value
        text = (ROOT/r['log_path']).read_text()
        assert 'error:' not in text and 'sorryAx' not in text
        for name, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", text, re.S):
            assert name not in parsed
            parsed[name] = {a.strip() for a in raw.split(',')}
    assert parsed == expected
    assert {k: sorted(v) for k, v in parsed.items()} == d['exact_public_axiom_gates']
    assert set(d['qualified_actual_axioms']) == ACTUAL and len(ACTUAL) == 5
    assert set(d['qualified_generic_axioms']) == STD and d['new_native_premises'] == 0
    # Pure export function: comparison only, no generator main or writes.
    gen = load('independent_remainder_pure_exports', ROOT/'code/sl3_F_2/generate_sem12_remainder_witness_lean.py')
    exports = gen.export()
    assert len(exports) == d['generated_exports_byte_checked'] == 30
    for name, content in exports.items():
        assert (L/name).read_bytes() == content.encode()
    hp = H.parent/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp) == HELPER
    A = load('independent_remainder_actual_covectors', hp)
    records = json.loads((H/'data.json').read_text())['all28_actual_SEM_records']
    centers = list(map(int, re.findall(r'^  ⟨(\d+),!\[',
        (ROOT/'lean/sl3_F_2/semisimple_minimal12_point5_obstruction18/PencilContexts.lean').read_text(), re.M)))
    assert len(centers) == len(set(centers)) == len(records) == 28
    assert centers == [r['SEM_input'] for r in records]
    assert set(centers) == {x for x in range(1,256) if A.mm(A.M[x], A.M[x]) == A.M[x]}
    eligible = checked = positive = 0
    for r in records:
        x = r['SEM_input']
        W = {z for z in range(256) if not A.image(x, z)}
        assert len(W) == 16 and W == span(r['W_basis'])
        triples = [q['nonzero_actual_triple'] for q in r['all7_active_line_kernels']]
        assert len(triples) == 7
        for u,v,w in triples:
            assert u in W and v in W and w in W and A.tau(u,v,w) == 1
            positive += 1
        for alpha in range(256):
            checked += 1
            if dot(alpha, x) or not any(dot(alpha, z) for z in W):
                continue
            eligible += 1
            assert any(not dot(alpha,u) and not dot(alpha,v) for u,v,w in triples)
    assert checked == d['complete_full_covector_contexts'] == 7168
    assert eligible == d['eligible_full_covector_contexts'] == 3136
    assert positive == d['actual_positive_triples'] == 196
    active = (L/'ActiveCovector.lean').read_text()
    witness = (L/'PhysicalWitness.lean').read_text()
    main = (L/'Main.lean').read_text()
    assert '∃ t0 : pointActive D x' in active
    assert 'actual_sem_point6_active_both_rank_one' in active
    assert 'binary_rank_one_columns_equal_general' in active
    assert 'basisRows_mulVec_zero_iff' in active and 'actual_live12_selected_opposites_point_zero' in active
    assert 'let H := radical tau (vec 8 x)⊓LinearMap.ker' in witness
    assert 'exists_vec 8 (D.a t0)' in witness and 'original_six_remainder_span_le_five' in witness
    assert 'outside_middle_vanishes' in witness and 'hcard : (selected D x\\pointActive D x).card=6' in witness
    assert 'let E := D.swap12.swap23.swap12' in main
    assert '(hr : r≤18)' in main and '(hl : subspaceLive D.b (radical tau (vec 8 x))=12)' in main
    assert '(hk : D.wt2 (vec 8 x)=6)' in main and 'f t i' in main
    for field in ('common_annihilator_chosen_from_an_original_nonzero_active_full_column',
                  'arbitrary_original_covector_lifts_included', 'no_H_or_line_catalogue_normal_form_premise',
                  'both_original_full_remainder_matrix_ranks_at_most_five',
                  'original_full_zero_and_repeated_factors_preserved', 'all_ordinary_lengths_at_most18_covered'):
        assert d[field] is True
    for field in ('requires_FLAG_five_exclusion', 'requires_global_lower18', 'requires_old_pencil_certificates',
                  'intrinsic_SEM_rank13_claim', 'actual_whole_SEM12_point6_exclusion_proved',
                  'actual_whole_SEM12_completion_exclusion_proved', 'production_changed',
                  'extension_field_tensor_rank_claim'):
        assert d[field] is False
    assert d['solver_calls'] == 0 and d['global_rank_claim'] is None
    for path, value in pins.items():
        assert sha(ROOT/path) == value, path
    assert sha(L/'verification.json') == PIN
    out = dict(status='INDEPENDENT_ACTUAL_ORIGINAL_SEM12_BOTH_REMAINDER_UPPER_FIVE_LEAN_REVIEW_PASS',
        frozen_receipt_sha256=PIN, audit_source_sha256=sha(H/'independent_lean_audit.py'),
        authenticated_unique_source_object_log_input_tool_prior_receipt_pins=len(pins),
        authenticated_fresh_sources_objects_and_logs=33, exact_public_axiom_gates=69,
        exact_actual_axioms=5, new_native_premises=0, pure_generated_exports_compared=30,
        all_actual_SEM_centers=28, all_full_covector_contexts=7168,
        eligible_full_original_covectors_including_all_lifts=3136, actual_positive_triples_checked=196,
        original_t0_nonzero_full_covector_and_actual_common_H_extraction_reviewed=True,
        abstract_basis_profile_equalities_imply_all_physical_W_equalities_reviewed=True,
        generic_pointwise_product_dependence_applied_to_exact_original_R6=True,
        whole_first_third_swap_preserves_original_middle_support_and_active_sets=True,
        both_full_original_remainder_matrix_ranks_at_most_five_only=True,
        exact_five_and_complete_SEM12_point6_exclusion_still_separate=True,
        no_FLAG_five_or_old_pencil_or_global_lower18_premises=True,
        no_duplicate_Lean_build=True, all_frozen_bytes_preserved=True,
        production_admitted=False, global_rank_claim=None, seconds=time.monotonic()-start)
    (H/'independent_lean_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
