"""Read-only original active marker, kernel-line and parity Lean review."""
from pathlib import Path
import hashlib, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT/'lean/sl3_F_2'/H.name
PIN = '63e7d99691283ca61bcfc77be542f53dcfadf286d88000b43ac9e198c4ff26a1'
STD = {'Classical.choice', 'Quot.sound', 'propext'}
R12 = STD | {f'Sl3Rank.Sat.verify_{n}._native.native_decide.ax_1_1' for n in ('E12', 'H1')}

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def main():
    st = time.monotonic()
    assert sha(L/'markers_verification.json') == PIN
    d = json.loads((L/'markers_verification.json').read_text())
    pins = {}
    for field in ('formal_source_hashes', 'reproducer_source_hashes', 'reviewed_input_hashes',
                  'authenticated_prior_receipt_hashes',
                  'authenticated_prior_source_object_log_and_input_hashes',
                  'inherited_cached_dependency_olean_hashes'):
        for path, value in d[field].items():
            if path in pins:
                assert pins[path] == value
            else:
                assert sha(ROOT/path) == value, path
                pins[path] = value
    for kind, pathfield, hashfield in (
        ('object', 'rebuilt_olean_path', 'rebuilt_olean_sha256'),
        ('log', 'compile_log_path', 'compile_log_sha256')):
        assert sha(ROOT/d[pathfield]) == d[hashfield]
    log = (ROOT/d['compile_log_path']).read_text()
    assert 'sorryAx' not in log and 'error:' not in log
    prefix = 'Sl3Rank.Sl3.Sem12Active.'
    expected = {prefix+n: STD for n in ('binary_rank_one_row_marker',
        'binary_kernel_marker_support_ge_two', 'six_column_rank_five_kernel_eq_marker_line')}
    expected[prefix+'actual_sem_point6_original_markers'] = R12
    parsed = {name: {x.strip() for x in raw.split(',')} for name, raw in
              re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
    assert parsed == expected
    assert {k: sorted(v) for k, v in parsed.items()} == d['exact_public_axiom_gates']
    assert set(d['qualified_actual_axioms']) == R12
    text = (L/'Markers.lean').read_text()
    assert not re.search(r'\b(sorry|axiom|native_decide)\b', text)
    assert '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)' in text
    assert '(hl : subspaceLive D.b (radical tau (vec 8 x))=12)' in text
    assert '(hk : D.wt2 (vec 8 x)=6)' in text
    assert 'actual_live12_original_selected_full_factors_ne_zero' in text
    assert 'actual_original_active_factorization' in text
    assert 'p ⬝ᵥ q=0' in text
    for field in ('new_native_premises',):
        assert d[field] == 0
    for field in ('actual_whole_SEM12_completion_exclusion_proved', 'intrinsic_SEM_rank13_claim',
                  'requires_FLAG_five_exclusion', 'requires_global_lower18', 'production_changed',
                  'literal_seven_value_line_parameterization_formalized'):
        assert d[field] is False
    assert d['markers_are_actual_original_basis_evaluation_rows'] is True
    assert d['both_full_active_kernel_lines_equal_marker_spans'] is True
    for path, value in pins.items():
        assert sha(ROOT/path) == value
    assert sha(L/'markers_verification.json') == PIN
    out = dict(status='INDEPENDENT_ACTUAL_SEM12_POINT6_ORIGINAL_MARKERS_LEAN_REVIEW_PASS',
        frozen_receipt_sha256=PIN, audit_source_sha256=sha(H/'independent_markers_lean_audit.py'),
        authenticated_unique_source_object_log_input_tool_and_prior_receipt_pins=len(pins),
        exact_standard_three_generic_gates=3, exact_intrinsic_twelve_five_axiom_actual_gates=1,
        marker_words_are_original_evaluation_rows_not_independent_masks=True,
        nonzero_markers_exactly_detect_original_active_radical_support=True,
        opposite_full_kernel_lines_and_support_weight_at_least_two_reviewed=True,
        parity_from_actual_original_coefficient_identity_reviewed=True,
        selected_nonzero_factors_derived_and_full_lifts_retained=True,
        literal_line_catalogue_and_whole_SEM12_exclusion_still_separate=True,
        no_new_native_FLAG_five_global_lower18_or_intrinsic13_premise=True,
        no_duplicate_Lean_build=True, all_frozen_bytes_preserved=True,
        production_admitted=False, global_rank_claim=None, seconds=time.monotonic()-st)
    (H/'independent_markers_lean_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
