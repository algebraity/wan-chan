"""Read-only scoped common-point support/parity Lean proof review."""
from pathlib import Path
import hashlib,json,re,time
H=Path(__file__).resolve().parent
ROOT=H.parents[2]
L=ROOT/'lean/sl3_F_2'/H.name
PIN='e432b5e3f9803c02b2b1f1204f07ecbd81176087429cd8dd313cc68344380051'
STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def main():
    start=time.monotonic();rp=L/'common_point_verification.json';assert sha(rp)==PIN
    d=json.loads(rp.read_text());pins={}
    for field in ('formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes','inherited_cached_dependency_olean_hashes'):
        for path,value in d[field].items():
            if path in pins:assert pins[path]==value
            else:assert sha(ROOT/path)==value,path;pins[path]=value
    assert len(d['formal_source_hashes'])==23 and len(d['inherited_cached_dependency_olean_hashes'])==22
    for pathkey,hashkey in (('rebuilt_olean_path','rebuilt_olean_sha256'),('compile_log_path','compile_log_sha256')):
        assert sha(ROOT/d[pathkey])==d[hashkey]
    text=(ROOT/d['compile_log_path']).read_text();assert 'error:'not in text and 'sorryAx'not in text
    gates={name:{a.strip()for a in raw.split(',')}for name,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
    expected={'Sl3Rank.Sl3.Sem12CommonPoint.'+n:STD for n in (
        'original_common_point_first_support_six','original_common_point_both_supports_six','original_common_point_full_middle_sum_zero')}
    assert gates==expected and {k:sorted(v)for k,v in gates.items()}==d['exact_public_axiom_gates']
    assert set(d['qualified_axioms'])==STD and d['new_native_premises']==0
    source=(ROOT/d['source']).read_text();assert not re.search(r'\b(sorry|axiom|native_decide)\b',source)
    for needle in ('(hR : R.card=6)','(hyRank : (tau.contract1 y).rank=4)',
        '(hA : firstSupport D y⊆R)','(hC : thirdSupport D y⊆R)',
        '(hB : 2≤(middleRSupport D R y).card)','D.tight_slice','D.near_tight_slice',
        'let E := D.swap12.swap23.swap12','(∑ t∈R,D.b t)=0','funext j'):
        assert needle in source
    for field in ('actual_rank_four_point_assumed','original_six_slot_support_R_assumed',
        'both_original_outer_point_supports_subset_R_assumed','at_least_two_original_middle_R_columns_nonzero_at_point_assumed',
        'both_original_outer_point_supports_equal_R_proved','all_eight_coordinates_of_original_middle_R_sum_zero_proved',
        'arbitrary_lengths_and_original_zero_or_repeated_factors_covered','no_sem_live_count_or_FLAG_five_or_global18_premise'):
        assert d[field]is True
    for field in ('literal_common_point_certificate_cover_formalized','actual_whole_SEM12_point6_exclusion_proved',
        'intrinsic_SEM_rank13_claim','production_changed','extension_field_tensor_rank_claim'):assert d[field]is False
    assert d['solver_calls']==0 and d['global_rank_claim']is None
    for p,value in pins.items():assert sha(ROOT/p)==value,p
    assert sha(rp)==PIN
    out=dict(status='INDEPENDENT_SCOPED_ORIGINAL_COMMON_POINT_SUPPORT_AND_FULL_SUM_LEAN_REVIEW_PASS',
        frozen_receipt_sha256=PIN,audit_source_sha256=sha(H/'independent_common_point_lean_audit.py'),
        authenticated_source_tool_input_cached_object_pins=len(pins),authenticated_fresh_object_and_log=2,
        exact_standard_three_axiom_gates=3,new_native_premises=0,
        original_six_R_common_support_and_middle_weight_two_hypotheses_explicit=True,
        tight_four_and_both_near_five_alternatives_excluded_by_original_support_counts=True,
        whole_A_C_swap_preserves_middle_R_support_and_rank_four_point=True,
        actual_alternating_identity_gives_full_eight_coordinate_original_B_R_sum_zero=True,
        arbitrary_length_all_full_lifts_zeros_repeats_retained=True,
        literal_leaf_coverage_and_whole_SEM12_point6_exclusion_remain_separate=True,
        no_duplicate_Lean_build=True,all_frozen_bytes_preserved=True,
        production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_common_point_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
