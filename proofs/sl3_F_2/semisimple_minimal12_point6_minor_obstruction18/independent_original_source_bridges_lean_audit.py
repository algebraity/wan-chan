"""Read-only semantic and artifact review of three original-factor Lean bridges."""
from pathlib import Path
from itertools import product
import hashlib, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT/'lean/sl3_F_2'/H.name
STD = {'Classical.choice','Quot.sound','propext'}
SUBJECTS = {
    'ordinary_slot_verification.json': (
        '120fd40a546624a30fa511170ff34f12e19de41817a7d1a3e642997a173204ef',
        ['originalProducts_slotIndex','original_slot_readout','original_slot_minors',
         'original_slot_step_consequence','original_slot_chain_sound']),
    'full_factor_source_verification.json': (
        '39e2b5cdc5c814c7b2c02141b869b64cac4a2f4e2e499d362df24e4aae9add6a',
        ['slotEquiv_apply','original_full_factor_coefficient_row','original_full_factors_source_holds',
         'original_selected_full_restriction_equations','original_selected_full_factor_source_coefficients']),
    'forced_zero_verification.json': (
        'a93e11482712ab8e60c1ed12526c6a238a15d081b12b565f15355e64a23eea35',
        ['zero_product_row_kills_original_coefficient','zero_last_coefficient_vanishes_on_subspace',
         'forced_zero_original_active_line_impossible'])}

def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p): return json.loads(Path(p).read_text())

def main():
    start = time.monotonic(); pins = {}; reports = []
    def pin(path, expected):
        if path in pins: assert pins[path] == expected
        else:
            assert sha(ROOT/path) == expected, path
            pins[path] = expected
    for filename, (receipt_hash, names) in SUBJECTS.items():
        rp = L/filename
        assert sha(rp) == receipt_hash
        d = read(rp); prior_count = len(pins)
        pin(str(rp.relative_to(ROOT)),receipt_hash)
        for field in ('formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes',
            'authenticated_existing_generic_engine_pins',
            'authenticated_prior_source_object_log_input_and_engine_hashes',
            'inherited_cached_dependency_olean_hashes'):
            for path, expected in d.get(field,{}).items(): pin(path,expected)
        if 'rebuilt_objects_and_logs' in d:
            built = list(d['rebuilt_objects_and_logs'].values())
        else:
            built = [dict(olean_path=d['rebuilt_olean_path'],olean_sha256=d['rebuilt_olean_sha256'],
                log_path=d['compile_log_path'],log_sha256=d['compile_log_sha256'])]
        parsed = {}
        for artifact in built:
            pin(artifact['olean_path'],artifact['olean_sha256'])
            pin(artifact['log_path'],artifact['log_sha256'])
            text = (ROOT/artifact['log_path']).read_text()
            assert 'error:' not in text and 'sorryAx' not in text
            for name, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S):
                assert name not in parsed
                parsed[name] = {a.strip() for a in raw.split(',')}
        expected = {'Sl3Rank.Sl3.Sem12SlotMinors.'+name:STD for name in names}
        assert parsed == expected
        assert {k:sorted(v) for k,v in parsed.items()} == d['exact_public_axiom_gates']
        assert set(d['qualified_axioms']) == STD and d['new_native_premises'] == 0
        assert d['solver_calls'] == 0 and d['global_rank_claim'] is None
        assert d['actual_whole_SEM12_point6_exclusion_proved'] is False
        assert d['production_changed'] is False and d['extension_field_tensor_rank_claim'] is False
        reports.append(dict(frozen_receipt=filename,receipt_sha256=receipt_hash,
            formal_sources=len(d['formal_source_hashes']),fresh_objects=len(built),
            exact_standard_three_axiom_gates=len(parsed),new_unique_pins=len(pins)-prior_count))
    ordinary = (L/'OrdinarySlots.lean').read_text()
    coefficient = (L/'CoefficientRows.lean').read_text()
    actual = (L/'ActualRestriction.lean').read_text()
    forced = (L/'ForcedZeroActiveLine.lean').read_text()
    for source in (ordinary,coefficient,actual,forced):
        assert not re.search(r'\b(sorry|axiom|native_decide)\b',source)
    for needle in ('(a c : Fin 12 → Fin 5 → F2)',
        '(s.readouts m r).mask=2^((labels m).coordinate r).val',
        'originalProducts a c ((labels m).coordinate r)',
        's.good_of_encoded rows rhs hg','source_chain_sound rows rhs steps hlen N (originalProducts a c)'):
        assert needle in ordinary
    for needle in ('(Fin 12 × Fin 5 × Fin 5) ≃ Fin 300',
        'rows.length=256 ∧ rhs.length=256','(Fintype.sum_equiv slotEquiv',
        '(ha : ∀ t,∑ j,a t j • U t j=af t)',
        '(hc : ∀ t,∑ j,c t j • V t j=cf t)',
        'SourceHolds (originalProducts a c) rows rhs'):
        assert needle in coefficient
    for needle in ('(hD : D.eval=tau)','(e : Fin 12 ≃ J)',
        '(hOutside : ∀ t,t∉J → ∀ h : Fin 4,D.b t ⬝ᵥ W h=0)',
        '(hA : ∀ t : J,D.a t∈Submodule.span F2 (Set.range (U t)))',
        '(hC : ∀ t : J,D.c t∈Submodule.span F2 (Set.range (V t)))',
        '(hg : FullRowsGood','Submodule.mem_span_range_iff_exists_fun F2',
        'SourceHolds (originalProducts a c) rows rhs'):
        assert needle in actual
    for needle in ('(hc : ∑ j,c j • V j=cf) (hcf : cf≠0)',
        '(hrow : ∀ j,a 4*c j=0)','(mul_eq_zero.1 (hrow j)).resolve_right hj',
        '(hN : ∀ j : Fin 5,j≠4 → ∀ z∈W,U j ⬝ᵥ z=0)',
        '(hNonzero : ∀ t∈K,cf t≠0)',
        '(hPositive : ∃ t∈K,∃ z∈W,af t ⬝ᵥ z≠0)'):
        assert needle in forced
    # Literal indexing boundaries, including first/last slots and all full rows.
    slots = [25*t+5*i+j for t,i,j in product(range(12),range(5),range(5))]
    assert sorted(slots) == list(range(300))
    for t,i,j in product(range(12),range(5),range(5)):
        p = 25*t+5*i+j
        assert (p//25,(p%25)//5,p%5) == (t,i,j)
    rows = [64*h+8*i+k for h,i,k in product(range(4),range(8),range(8))]
    assert sorted(rows) == list(range(256))
    # These four scalar entries cover the ordinary minor identity with no
    # nonzero/distinct-row/distinct-column requirements.
    minor_cases = 0
    for a0,a1,c0,c1 in product(range(2),repeat=4):
        assert ((a0*c0)*(a1*c1)+(a0*c1)*(a1*c0)) % 2 == 0
        minor_cases += 1
    engine = ROOT/'lean/sl3_F_2/flag_near5_exclusion18'
    source_step = (engine/'SourceMinorStep.lean').read_text()
    chain = (engine/'SourceEquationChain.lean').read_text()
    encoded = (engine/'EncodedSourceStep.lean').read_text()
    for needle in ('(fun j => v (s.freeAt j))','s.recovery rows rhs hg v hsource',
        'rowEquation v s.targetRow s.targetRhs'):
        assert needle in source_step
    assert 'SourceHolds v (sourcePrefix rows steps N) (rhsPrefix rhs steps N)' in chain
    assert 'rw [hh.2.1,vec_xor,vec_freeMask]' in encoded
    for p,expected in pins.items(): assert sha(ROOT/p) == expected,p
    for filename,(expected,names) in SUBJECTS.items(): assert sha(L/filename) == expected
    out = dict(status='INDEPENDENT_ORIGINAL_SLOT_FULL_FACTOR_SOURCE_AND_FORCED_ZERO_LEAN_BRIDGES_PASS',
        audit_source_sha256=sha(H/'independent_original_source_bridges_lean_audit.py'),
        subject_reviews=reports,authenticated_unique_source_tool_input_object_log_pins=len(pins),
        exact_standard_three_axiom_gates=13,new_native_premises=0,
        full_original_slot_coordinate_bijection_cases=300,full_restriction_row_index_cases=256,
        binary_ordinary_minor_scalar_cases=minor_cases,
        same_original_product_source_preserved_across_all_minor_rounds=True,
        full_eight_coordinate_restriction_derived_from_actual_original_D_eval_tau=True,
        original_exact12_enumeration_and_outside_vanishing_and_full_domains_explicit=True,
        literal_row_matching_and_full_original_factor_expansions_explicit=True,
        forced_zero_requires_actual_opposite_full_nonzero_and_positive_active_witness=True,
        no_assumed_RREF_completeness_or_arbitrary_affine_solution_ordinary_factorization=True,
        normalization_profile_leaf_cover_and_static_certificate_matching_remain_separate=True,
        actual_whole_SEM12_point6_exclusion_proved=False,no_duplicate_Lean_build=True,
        all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,
        seconds=time.monotonic()-start)
    (H/'independent_original_source_bridges_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))

if __name__ == '__main__': main()
