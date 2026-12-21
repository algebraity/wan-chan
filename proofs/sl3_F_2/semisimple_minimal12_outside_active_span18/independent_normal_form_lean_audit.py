"""Read-only grouped review of six actual original SEM12 normal-form sources."""
from pathlib import Path
import hashlib, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
BASE = ROOT/'lean/sl3_F_2'
STD = {'Classical.choice', 'Quot.sound', 'propext'}
R12 = STD | {f'Sl3Rank.Sat.verify_{n}._native.native_decide.ax_1_1' for n in ('E12', 'H1')}
FULL = R12 | {f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1' for i in range(70)}
P5 = '43b3174bb20702e6ce1230cce912d105ede6a8cc10dfc40656849c20bf416afa'
RECEIPTS = {
 'semisimple_minimal12_outside_active_span18/rank_tradeoff_verification.json': 'e3d6ed7336b7224b9b912ca07c1ec9a7e08db00966816a704e91413cb2c5d40b',
 'semisimple_minimal12_active_lines18/actual_core_verification.json': '4349d1647e2260a8cb2bedd775cecd7eabb6293158fed847c5525bb41c66a941',
 'semisimple_minimal12_active_lines18/full_ranks_verification.json': 'd7573185d5b489bdc9fd535d256cba0b0c9055b69067753fe1602b828c222de7',
 'semisimple_minimal12_exclusion18/selected_nonzero_verification.json': 'dec0d2c790e7bc17e422e75370c0a8c3b94f17cb265112f780362f35fa7b64f6',
 'semisimple_minimal12_outside_active_span18/outside_bases_verification.json': '6e6ac049071f141fd1db657a2b54fce973935209bc44503c4102ef49eaae5c47',
 'semisimple_minimal12_outside_active_span18/outside_kernels_verification.json': '34ab11ea7b0681b913bbd92166dd1b9f6a64eaedadcf9c27bc6facdf4da19ce3',
}

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def expected_gates():
    out = {}
    def add(prefix, names, axioms):
        for name in names.split():
            out[prefix+name] = axioms
    p = 'Sl3Rank.Sl3.Sem12OutsideActive.'
    add(p, 'original_outside_active_first_rank_ge_seven actual_image_le_full_outside_first_span', R12)
    add(p, 'actual_sem_outside_active_both_ranks_ge_seven actual_sem_outside_active_both_full_spans_ge_seven '
           'actual_sem_point6_first_outside_basis actual_sem_point6_both_outside_independent '
           'actual_sem_point6_forces_length_eighteen actual_sem_point6_first_outside_kernel_geometry '
           'actual_sem_point6_both_outside_kernel_geometries', FULL)
    add(p, 'factorSpan_union actual_image_le_full_active_first_span', STD)
    p = 'Sl3Rank.Sl3.Sem12Active.'
    add(p, 'actual_live12_opposite_lives_ge_thirteen actual_live12_point6_active_both_rank_one '
           'actual_sem_live12_opposite_lives_ge_thirteen actual_sem_point6_active_both_rank_one '
           'actual_sem_point7_one_active_rank_one actual_sem_point6_active_both_full_rank_five', R12)
    add(p, 'live_add_point_le_of_active_vanish restrictedActive_rank_pos actual_active_radical_defect '
           'actual_sem_slice_rank_four actual_original_active_factorization '
           'active_full_rank_ge_five_of_restriction_positive', STD)
    add('Sl3Rank.Decomp.', 'ordinary_minimal_all_factors_ne_zero', STD)
    add('Sl3Rank.Sl3.Sem12Actual.', 'actual_live12_original_selected_full_factors_ne_zero', R12)
    assert len(out) == 25
    return out

def main():
    st = time.monotonic()
    assert sha(BASE/'semisimple_minimal12_point5_obstruction18/verification.json') == P5
    pins = {}
    entries = 0
    def pin(path, value):
        nonlocal entries
        assert isinstance(path, str) and re.fullmatch('[0-9a-f]{64}', value)
        if path in pins:
            assert pins[path] == value, path
        else:
            assert sha(ROOT/path) == value, path
            pins[path] = value
        entries += 1
    parsed = {}
    records = {}
    for rel, value in RECEIPTS.items():
        p = BASE/rel
        pin(str(p.relative_to(ROOT)), value)
        d = json.loads(p.read_text())
        assert d['status'].endswith('LEAN_PASS') and d['new_native_premises'] == 0
        for field in ('formal_source_hashes', 'reproducer_source_hashes', 'reviewed_input_hashes',
                      'inherited_cached_dependency_olean_hashes',
                      'authenticated_prior_source_object_log_and_input_hashes',
                      'authenticated_prior_receipt_hashes'):
            for path, expected in d.get(field, {}).items():
                pin(path, expected)
        if 'authenticated_prior_point5_receipt' in d:
            pin(d['authenticated_prior_point5_receipt'], d['authenticated_prior_point5_receipt_sha256'])
            assert d['authenticated_prior_point5_receipt_sha256'] == P5
        pin(d['rebuilt_olean_path'], d['rebuilt_olean_sha256'])
        pin(d['compile_log_path'], d['compile_log_sha256'])
        text = (ROOT/d['compile_log_path']).read_text()
        assert 'error:' not in text and 'sorryAx' not in text
        local = {name: {a.strip() for a in raw.split(',')} for name, raw in
                 re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", text, re.S)}
        assert {k: sorted(v) for k, v in local.items()} == d['exact_public_axiom_gates']
        assert not set(local) & set(parsed)
        parsed.update(local)
        source = (ROOT/d['source']).read_text()
        assert not re.search(r'\b(sorry|axiom|native_decide)\b', source)
        assert '(hD : D.eval=tau)' in source
        for field in ('intrinsic_SEM_rank13_claim', 'actual_whole_SEM12_completion_exclusion_proved',
                      'requires_FLAG_five_exclusion', 'requires_global_lower18', 'production_changed'):
            assert d[field] is False
        assert d['global_tensor_rank_claim'] is None
        records[rel] = d
    assert parsed == expected_gates()
    rank = records['semisimple_minimal12_outside_active_span18/rank_tradeoff_verification.json']
    assert rank['requires_length_bound'] is False and rank['selected_point_weight_ge_five_required'] is True
    rtext = (ROOT/rank['source']).read_text()
    assert '(hk : 5≤D.wt2 (vec 8 x))' in rtext and '(hr : r≤18)' not in rtext
    nonzero = records['semisimple_minimal12_exclusion18/selected_nonzero_verification.json']
    assert nonzero['requires_length_bound'] is False and nonzero['original_nonzero_factor_assumption_used'] is False
    core = records['semisimple_minimal12_active_lines18/actual_core_verification.json']
    assert core['true_intrinsic_lower12_and_completion_opposite_live13_distinguished'] is True
    assert core['point6_both_active_restriction_ranks_exactly_one'] is True
    assert core['point7_at_least_one_active_restriction_rank_exactly_one'] is True
    full = records['semisimple_minimal12_active_lines18/full_ranks_verification.json']
    assert full['original_nonzero_factor_assumption_used'] is False
    bases = records['semisimple_minimal12_outside_active_span18/outside_bases_verification.json']
    assert bases['branch_forces_total_length_eighteen_without_global_lower18'] is True
    assert bases['full_outside_intersect_active_equals_actual_rank_four_image'] is True
    kernel = records['semisimple_minimal12_outside_active_span18/outside_kernels_verification.json']
    assert kernel['two_physical_kernels_kept_separate_and_not_assumed_equal'] is True
    assert kernel['outside_full_middle_factors_still_allowed_zero_or_repeated'] is True
    assert kernel['literal_plane_line_catalogue_parameterization_formalized'] is False
    for path, value in pins.items():
        assert sha(ROOT/path) == value, path
    out = dict(status='INDEPENDENT_ACTUAL_SEM12_ORIGINAL_NORMAL_FORM_SIX_SOURCE_LEAN_REVIEW_PASS',
        audit_source_sha256=sha(H/'independent_normal_form_lean_audit.py'),
        frozen_subject_receipts=RECEIPTS, authenticated_unique_file_pins=len(pins),
        authenticated_pin_entries=entries, authenticated_new_objects_and_logs=12,
        exact_new_public_axiom_gates=25, permitted_exact_axiom_sets=[3, 5, 75], new_native_premises=0,
        actual_original_rank_tradeoff_without_length_bound_reviewed=True,
        actual_original_completion_opposite_live13_and_active_rank_defect_reviewed=True,
        selected_full_nonzero_is_conclusion_of_local_minimality=True,
        point6_both_restricted_rank_one_and_full_rank_five_reviewed=True,
        point7_one_restricted_rank_one_reviewed=True,
        point6_both_outside_original_six_column_bases_and_exact_shared_image_reviewed=True,
        point6_length_eighteen_conclusion_does_not_assume_global_lower18=True,
        two_separate_original_physical_kernels_and_own_active_transversality_reviewed=True,
        outside_original_middle_factors_not_assumed_nonzero_or_distinct=True,
        literal_plane_line_catalogue_and_whole_SEM12_exclusion_still_separate=True,
        no_FLAG_five_global_lower18_or_intrinsic_thirteen_premise=True,
        no_duplicate_Lean_build=True, all_frozen_sources_receipts_and_objects_preserved=True,
        production_admitted=False, global_rank_claim=None, seconds=time.monotonic()-st)
    (H/'independent_normal_form_lean_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
