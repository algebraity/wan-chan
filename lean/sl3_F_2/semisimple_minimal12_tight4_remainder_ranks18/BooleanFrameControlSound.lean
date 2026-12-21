import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.PositiveFrameCodeSemantics
import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.BooleanFrameControlCore

namespace Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.BooleanSoundness
open Matrix Finset Bits Sl3Rank.BooleanFrameControls
set_option maxHeartbeats 10000000
set_option maxRecDepth 100000

def valueBool (b : Bool) : F2 := if b then 1 else 0

private theorem value_xor (a b : Bool) : valueBool (a ^^ b)=valueBool a+valueBool b := by
  cases a <;> cases b <;> decide +kernel

private theorem value_and (a b : Bool) : valueBool (a && b)=valueBool a*valueBool b := by
  cases a <;> cases b <;> decide +kernel

theorem boolean_dot4_value (a b : Fin 4 → Bool) :
    valueBool (dot4 a b)=∑ i : Fin 4, valueBool (a i)*valueBool (b i) := by
  simp only [dot4,value_xor,value_and,Fin.sum_univ_four,add_assoc]

private theorem representative_first_table_matches :
    Sl3Rank.BooleanFrameControls.representativeFirst=
      Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.representativeFirst := rfl

private theorem representative_third_table_matches :
    Sl3Rank.BooleanFrameControls.representativeThird=
      Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.representativeThird := rfl

private theorem shared_slot_table_matches : slotCodes=sharedSlotCodes := rfl

private theorem stabilizer_row_codes_match : ∀ s : Fin 12, ∀ k : Fin 8,
    stabilizerRows s k=(Sem12ProfileCounts.stabilizerImages s).getD k.val 0 := by
  decide +kernel

private theorem z_positions_match : ∀ i : Fin 4,
    zPositions i=(activeFrameZIndex i).val := by
  decide +kernel

private theorem actual_slice_bits_match : ∀ i j : Fin 4,
    valueBool ((sliceRows i).testBit j.val)=activeFrameSlice i j := by
  intro i j
  fin_cases i <;> fin_cases j <;> decide +kernel

theorem boolean_pair_check_sound (code partner : ℕ) (h : PairCheck code partner) :
    frameMatrix code*(frameMatrix partner)ᵀ=activeFrameSlice := by
  ext i j
  have hh := congrArg valueBool (h i j)
  rw [boolean_dot4_value] at hh
  calc
    _ = ∑ t : Fin 4, valueBool (frameBit code t i)*valueBool (frameBit partner t j) := rfl
    _ = valueBool ((sliceRows i).testBit j.val) := hh
    _ = activeFrameSlice i j := actual_slice_bits_match i j

private theorem multiply_lift_original_four (M : Matrix (Fin 8) (Fin 8) F2)
    (code : ℕ) (t : Fin 4) (k : Fin 8) :
    (M*ᵥfullFrame code t) k=
      ∑ i : Fin 4, M k (activeFrameZIndex i)*frameMatrix code i t := by
  have hcolumns : M*frameLift=(fun (k : Fin 8) (i : Fin 4) => M k (activeFrameZIndex i)) := by
    ext k i
    change (∑ j : Fin 8, M k j*(if j=activeFrameZIndex i then 1 else 0))=M k (activeFrameZIndex i)
    simp only [mul_ite,mul_one,mul_zero]
    simp
  change (M*ᵥ(frameLift*ᵥfun i => frameMatrix code i t)) k=_
  rw [Matrix.mulVec_mulVec,hcolumns]
  rfl

private theorem stabilizer_entry_bool (s : Fin 12) (k : Fin 8) (i : Fin 4) :
    Sem12ProfileCounts.stabilizerMatrix s k (activeFrameZIndex i)=
      valueBool ((stabilizerRows s k).testBit (zPositions i)) := by
  change bitF ((Sem12ProfileCounts.stabilizerImages s).getD k.val 0) (activeFrameZIndex i).val=_
  rw [← stabilizer_row_codes_match s k, ← z_positions_match i]
  rfl

private theorem stabilized_frame_entry_bool (s : Fin 12) (code : ℕ) (t : Fin 4) (k : Fin 8) :
    (Sem12ProfileCounts.stabilizerMatrix s*ᵥfullFrame code t) k=
      valueBool (dot4 (fun i => (stabilizerRows s k).testBit (zPositions i))
        (fun i => frameBit code t i)) := by
  rw [multiply_lift_original_four,boolean_dot4_value]
  apply Finset.sum_congr rfl
  intro i _hi
  rw [stabilizer_entry_bool]
  rfl

private theorem full_frame_choice (flag : Bool) (code partner : ℕ) (t : Fin 4) :
    (if flag then fullFrame partner else fullFrame code) t=
      fullFrame (if flag then partner else code) t := by
  cases flag <;> rfl

theorem boolean_normalization_check_sound (code partner w : ℕ)
    (h : NormalizationCheck code partner w) :
    NormalizesPair (fullFrame code) (fullFrame partner) w := by
  intro t
  constructor
  · ext k
    change (Sem12ProfileCounts.stabilizerMatrix (symmetryIndex w)*ᵥ
      ((if swapFlag w then fullFrame partner else fullFrame code)
        (slotCodes (permutationIndex w) t))) k=_
    rw [full_frame_choice,stabilized_frame_entry_bool]
    exact congrArg valueBool (h t k).1
  · ext k
    change (Sem12ProfileCounts.stabilizerMatrix (symmetryIndex w)*ᵥ
      ((if swapFlag w then fullFrame code else fullFrame partner)
        (slotCodes (permutationIndex w) t))) k=_
    rw [full_frame_choice,stabilized_frame_entry_bool]
    exact congrArg valueBool (h t k).2

theorem boolean_witness_check_sound (code kernel partner w : ℕ)
    (h : WitnessCheck code kernel partner w) : FrameCodeControl code kernel partner w := by
  unfold WitnessCheck at h
  unfold FrameCodeControl
  by_cases hk : kernel=0
  · rw [if_pos hk] at h ⊢
    rcases h with ⟨hw0,hwb,hpartner,hpair,hnormal⟩
    exact ⟨hw0,hwb,hpartner,boolean_pair_check_sound code partner hpair,
      boolean_normalization_check_sound code partner w hnormal⟩
  · rw [if_neg hk] at h ⊢
    rcases h with ⟨hk0,hk16,hrows⟩
    refine ⟨hk16,vec_ne_zero hk16 (Nat.ne_of_gt hk0),?_⟩
    ext i
    have hh := congrArg valueBool (hrows i)
    rw [boolean_dot4_value] at hh
    exact hh

/-- The complete bounded Boolean finite gate remains an explicit premise. -/
theorem actual_canonical_tight4_frame_cover_of_boolean_cover {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hw : D.wt2 (vec 8 64)=4)
    (hcover : ∀ code : Fin 65536, ∃ kernel partner w,
      WitnessCheck code.val kernel partner w) :
    ∃ e : Fin 4 ≃ tightActive D, ∃ w : ℕ,
      NormalizesPair (fun t => D.a (e t)) (fun t => D.c (e t)) w := by
  apply actual_canonical_tight4_frame_cover_of_positive_code_cover D hD hw
  intro code
  obtain ⟨kernel,partner,w,h⟩ := hcover code
  exact ⟨kernel,partner,w,boolean_witness_check_sound _ _ _ _ h⟩

end Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.BooleanSoundness
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.BooleanSoundness.boolean_dot4_value
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.BooleanSoundness.boolean_pair_check_sound
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.BooleanSoundness.boolean_normalization_check_sound
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.BooleanSoundness.boolean_witness_check_sound
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.BooleanSoundness.actual_canonical_tight4_frame_cover_of_boolean_cover
