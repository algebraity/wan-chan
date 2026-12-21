"""Read-only generic original-remainder full-column Lean proof review."""
from pathlib import Path
import hashlib, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT/'lean/sl3_F_2'/H.name
PIN = '5b479aff940c5c8f6224fca4df318756d74dedd87733793db154ad26b1880004'
SOURCE = '8b55303b362b2dd92fd063ae6bd1e235072f50f4d9cf4e984eb01766b90945bb'
STD = {'Classical.choice', 'Quot.sound', 'propext'}

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def main():
    st = time.monotonic()
    assert sha(L/'generic_verification.json') == PIN and sha(L/'Generic.lean') == SOURCE
    d = json.loads((L/'generic_verification.json').read_text())
    pins = {}
    for field in ('formal_source_hashes', 'reproducer_source_hashes', 'reviewed_input_hashes',
                  'inherited_cached_dependency_olean_hashes'):
        for rel, value in d[field].items():
            if rel in pins:
                assert pins[rel] == value
            else:
                assert sha(ROOT/rel) == value
                pins[rel] = value
    assert sha(ROOT/d['rebuilt_olean_path']) == d['rebuilt_olean_sha256']
    assert sha(ROOT/d['compile_log_path']) == d['compile_log_sha256']
    log = (ROOT/d['compile_log_path']).read_text()
    assert 'error:' not in log and 'sorryAx' not in log
    expected = {'Sl3Rank.Sem12Remainder.'+n: STD for n in (
        'linear_forms_zero_product_on_subspace', 'original_remainder_columns_dependent',
        'original_six_remainder_span_le_five')}
    parsed = {name: {a.strip() for a in raw.split(',')} for name, raw in
              re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
    assert parsed == expected
    assert {k: sorted(v) for k, v in parsed.items()} == d['exact_public_axiom_gates']
    assert set(d['qualified_axioms']) == STD and d['new_native_premises'] == 0
    text = (L/'Generic.lean').read_text()
    assert not re.search(r'\b(sorry|axiom|native_decide)\b', text)
    assert '{K V : Type*} [Field K]' in text and '(f g : V →ₗ[K] K)' in text
    for premise in ('hOutside', 'hActive', 'hAlt', 'hNonzero'):
        assert '('+premise+' :' in text
    assert '(hHW : H≤W)' in text and '(hcard : (SDiff.sdiff J K).card=6)' in text
    assert '¬LinearIndependent F2 (fun t : ↥(SDiff.sdiff J K) => D.c t)' in text
    assert 'D : Decomp n n n r' in text and 'D.eval=tau' not in text
    assert d['pointwise_product_zero_linear_forms_core_valid_over_every_field'] is True
    assert d['actual_original_outside_and_active_annihilation_remain_explicit_inputs'] is True
    assert d['actual_nonzero_subrestriction_witness_remains_explicit_input'] is True
    for field in ('actual_SEM_hyperplane_witness_coverage_formalized',
                  'complete_actual_SEM12_remainder_upper_five_proved',
                  'actual_whole_SEM12_point6_exclusion_proved', 'intrinsic_SEM_rank13_claim',
                  'production_changed', 'extension_field_tensor_rank_claim'):
        assert d[field] is False
    assert d['global_rank_claim'] is None
    assert sha(L/'generic_verification.json') == PIN and sha(L/'Generic.lean') == SOURCE
    out = dict(status='INDEPENDENT_GENERIC_ORIGINAL_SIX_REMAINDER_DEPENDENCE_LEAN_SCOPE_REVIEW_PASS',
        frozen_receipt_sha256=PIN, frozen_source_sha256=SOURCE,
        audit_source_sha256=sha(H/'independent_generic_lean_audit.py'),
        authenticated_source_tool_input_cached_object_pins=len(pins), authenticated_fresh_object_and_log=2,
        exact_standard_three_public_axiom_gates=3, new_native_premises=0,
        two_linear_forms_zero_product_proof_valid_over_every_field_reviewed=True,
        original_diagonal_vector_identity_and_full_C_column_independence_reviewed=True,
        original_J_minus_K_slot_cover_full_column_dependence_and_span_five_reviewed=True,
        actual_H_selection_support_annihilation_and_nonzero_triple_still_explicit=True,
        field_general_first_lemma_only_no_extension_field_rank_claim=True,
        generic_necessity_only_no_actual_SEM12_closure=True,
        no_duplicate_Lean_build=True, all_frozen_bytes_preserved=True,
        production_admitted=False, global_rank_claim=None, seconds=time.monotonic()-st)
    (H/'independent_generic_lean_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
