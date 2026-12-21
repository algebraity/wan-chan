"""Read-only exact-five original-remainder Lean proof and artifact review."""
from pathlib import Path
import hashlib,json,re,time

H=Path(__file__).resolve().parent
ROOT=H.parents[2]
L=ROOT/'lean/sl3_F_2'/H.name
PIN='d1f74836a21705ea8c5c091446b73cba364a90a5daa071d93c5c9cb8fdfb2174'
TOOL='cc5ff7d7a533932dc8d64800b7f23c40df5592e6ef465e6cbd86da49e64ec726'
STD={'Classical.choice','Quot.sound','propext'}
ACTUAL=STD|{f'Sl3Rank.Sat.verify_{n}._native.native_decide.ax_1_1' for n in ('E12','H1')}


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def main():
    start=time.monotonic()
    assert sha(L/'verification.json')==PIN
    assert sha(ROOT/'code/sl3_F_2/verify_sem12_remainders_exact5_actual_lean.py')==TOOL
    d=json.loads((L/'verification.json').read_text())
    pins={}
    for field,count in (('formal_source_hashes',175),('reproducer_source_hashes',3),
                        ('reviewed_input_hashes',2),('authenticated_prior_receipt_hashes',5),
                        ('authenticated_prior_source_object_log_and_input_hashes',469),
                        ('inherited_cached_dependency_olean_hashes',70)):
        assert len(d[field])==count
        for path,value in d[field].items():
            if path in pins:assert pins[path]==value
            else:
                assert sha(ROOT/path)==value,path
                pins[path]=value
    assert d['authenticated_prior_objects']==103
    expected={'Sl3Rank.Sem12ExactRemainder.'+n:STD for n in (
        'exists_nonzero_in_subspace_and_linear_kernel','original_point_row_span_le',
        'rank_add_one_le_of_row_span_and_separator')}
    for n in ('actual_sem_point6_third_remainder_exact_five_with_physical_witness',
              'actual_sem_point6_both_full_remainder_matrix_ranks_exact_five'):
        expected['Sl3Rank.Sl3.Sem12ExactRemainderActual.'+n]=ACTUAL
    parsed={}
    assert len(d['rebuilt_objects_and_logs'])==d['fresh_sources_compiled']==2
    for source,r in d['rebuilt_objects_and_logs'].items():
        assert source in d['formal_source_hashes']
        assert not re.search(r'\b(sorry|axiom|native_decide)\b',(ROOT/source).read_text())
        for kind in ('olean','log'):
            path,value=r[kind+'_path'],r[kind+'_sha256']
            assert sha(ROOT/path)==value
            if path in pins:assert pins[path]==value
            pins[path]=value
        log=(ROOT/r['log_path']).read_text()
        assert 'error:'not in log and 'sorryAx'not in log
        for name,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):
            assert name not in parsed
            parsed[name]={v.strip()for v in raw.split(',')}
    assert parsed==expected
    assert {k:sorted(v)for k,v in parsed.items()}==d['exact_public_axiom_gates']
    assert set(d['qualified_actual_axioms'])==ACTUAL and set(d['qualified_generic_axioms'])==STD
    assert d['new_native_premises']==0
    generic=(L/'Generic.lean').read_text();main=(L/'Main.lean').read_text()
    for needle in ('LinearMap.finrank_range_add_finrank_ker','original_point_row_span_le',
                   'fullOutput_eval','hseparator','M*ᵥy=0','Matrix.rank_eq_finrank_span_row'):
        assert needle in generic
    for needle in ('actual_sem_point6_original_active_covector','outsideFirstKernel_finrank_ge_two',
                   'outsideFirstKernel_le_actual_radical','actual_point_not_mem_outsideFirstKernel',
                   'actual_sem_point6_third_remainder_contains_actual_image',
                   'actual_sem_image_separates_other_radical_point','rank_contract_ge_four',
                   'actual_sem_point6_third_remainder_full_span_le_five',
                   'let E := D.swap12.swap23.swap12','(hr : r≤18)',
                   '(hl : subspaceLive D.b (radical tau (vec 8 x))=12)',
                   '(hk : D.wt2 (vec 8 x)=6)'):
        assert needle in main
    assert 'threshold_pair'not in main and 'OutsideBases'not in main
    for field in ('arbitrary_original_covector_lifts_included','no_H_or_line_catalogue_normal_form_premise',
                  'physical_witness_in_original_outside_kernel_and_original_active_covector_kernel',
                  'physical_witness_nonzero_other_radical_point','no_outside_full_rank_six_premise',
                  'no_regular_tight_cross_mode_premise','both_original_full_remainder_matrix_ranks_exactly_five',
                  'original_full_zero_and_repeated_factors_preserved','all_ordinary_lengths_at_most18_covered'):
        assert d[field]is True
    assert d['physical_witness_contraction_rank']==4
    for field in ('all35_or_nine_domain_catalogue_formalized','requires_FLAG_five_exclusion',
                  'requires_global_lower18','requires_old_pencil_certificates','intrinsic_SEM_rank13_claim',
                  'actual_whole_SEM12_point6_exclusion_proved','actual_whole_SEM12_completion_exclusion_proved',
                  'production_changed','extension_field_tensor_rank_claim'):
        assert d[field]is False
    assert d['solver_calls']==0 and d['global_rank_claim']is None
    for path,value in pins.items():assert sha(ROOT/path)==value,path
    assert sha(L/'verification.json')==PIN
    out=dict(status='INDEPENDENT_ACTUAL_BOTH_FULL_REMAINDER_EXACT_FIVE_LEAN_REVIEW_PASS',
        frozen_receipt_sha256=PIN,audit_source_sha256=sha(H/'independent_lean_audit.py'),
        authenticated_unique_source_object_log_tool_input_prior_receipt_pins=len(pins),
        authenticated_fresh_objects_and_logs=4,exact_public_axiom_gates=5,
        exact_actual_axioms=5,new_native_premises=0,
        direct_original_outside_kernel_intersect_original_active_covector_witness_reviewed=True,
        actual_y_nonzero_in_W_avoids_x_and_original_all_nonremainder_A_vanish=True,
        complete_actual_D3_separator_strictly_increments_point_row_rank=True,
        full_row_image_plus_separator_and_upper_five_force_actual_point4_remainder5=True,
        separate_A_C_witnesses_and_original_middle_sets_preserved=True,
        no_outside_rank6_or_regular_tight_or_old_pencil_or_FLAG5_or_global18_premises=True,
        original_full_zero_repeated_columns_all_lifts_shorter_lengths_retained=True,
        no_new_finite_cover_or_duplicate_Lean_build=True,all_frozen_bytes_preserved=True,
        complete_domain_catalogue_and_whole_case_exclusion_remain_separate=True,
        production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))


if __name__=='__main__':main()
