"""Read-only original-support extraction source and exact fresh-gate audit."""
from pathlib import Path
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
L=ROOT/'lean/sl3_F_2'/H.name;F=ROOT/'.work/agent3/sem_original_extraction_fresh'
PIN='eb4fb84bfbf538dae92f8975d240dbd45471f1d6d385206c2db7d03642265e7a'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    st=time.monotonic();assert sha(L/'extraction_verification.json')==PIN
    assert sha(F/'verification.json')==PIN
    d=json.loads((L/'extraction_verification.json').read_text());n=0
    for field in ('formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes','inherited_cached_dependency_olean_hashes'):
        for rel,pin in d[field].items():assert sha(ROOT/rel)==pin;n+=1
    assert sha(F/'Extraction.olean')==d['rebuilt_olean_sha256']
    assert sha(F/'Extraction.log')==d['compile_log_sha256']
    log=(F/'Extraction.log').read_text();assert 'sorryAx' not in log and 'error:' not in log
    parsed={k:sorted(a.strip() for a in v.split(',')) for k,v in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
    assert parsed==d['exact_public_axiom_gates'] and len(parsed)==8
    assert all(set(v)=={'propext','Classical.choice','Quot.sound'} for v in parsed.values())
    text=(L/'Extraction.lean').read_text();assert not re.search(r'\b(sorry|axiom|native_decide)\b',text)
    for theorem in ('length_eighteen_of_zero_side','actual_near_five_length_eighteen','exact_five_original_zero_slots','actual_near_five_orientations','original_IHG_cover','original_P3_H4_G9_counts','original_IHG_factor_facts'):
        assert 'theorem '+theorem in text
    assert 'hfloorB : 13≤subspaceLive D.b (radical tau x)' in text
    assert 'hfloorC : 13≤subspaceLive D.c (radical tau x)' in text
    assert 'D.near_tight_slice' in text and 'D.swap23' in text
    assert d['full_completion_B_C_live_floors13_are_explicit_hypotheses'] is True
    assert d['intrinsic_SEM_radical_restriction_rank13_premise_used'] is False
    assert d['actual_no_SEM_live_le12_completion_theorem_formalized'] is False
    assert d['full_P3H4_parameterization_G_rank7_and_literal_context_coverage_formalized'] is False
    assert d['new_native_premises']==0 and d['production_changed'] is False
    assert sha(L/'extraction_verification.json')==PIN
    out=dict(status='INDEPENDENT_ACTUAL_ORIGINAL_NEAR_FIVE_EXTRACTION_LEAN_SCOPE_REVIEW_PASS',
        frozen_lean_receipt_sha256=PIN,audit_source_sha256=sha(H/'independent_extraction_lean_audit.py'),
        authenticated_source_tool_input_cached_object_pins=n,authenticated_fresh_objects_and_logs=2,
        exact_standard_three_public_axiom_gates=8,
        original_matrix_near_tight_zero_side_length_and_support_proofs_reviewed=True,
        opposite_completion_live13_explicit_no_intrinsic_rank13_premise=True,
        actual_SEM_completion_floor_still_upstream=True,
        parameter_G_rank_and_context_bridge_still_downstream=True,
        no_duplicate_Lean_build=True,frozen_receipts_preserved=True,
        production_and_global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_extraction_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
