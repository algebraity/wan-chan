import P_6_2.output_graph_raw_syndrome_cover_verification.Checks

namespace TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation
open HeavyShapeCover OutputGraphBranchCover.MaskSets OutputGraphBranchCover.BitMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure SwapStep where
  delta : Nat
  keep : Nat
  low : Nat
  high : Nat
  columns : Array Nat
  deriving Inhabited, Repr

def stepWord (s : SwapStep) (w : Nat) : Nat :=
  (w &&& s.keep) ||| ((w &&& s.low) <<< s.delta) ||| ((w &&& s.high) >>> s.delta)

def stepSource (s : SwapStep) (p : Nat) : Nat := rawAction s.columns p

def MaskCase (s : SwapStep) (p : Nat) : Prop :=
  (s.keep.testBit p=true ∧ (s.low <<< s.delta).testBit p=false ∧
    (s.high >>> s.delta).testBit p=false ∧ stepSource s p=p) ∨
  (s.keep.testBit p=false ∧ (s.low <<< s.delta).testBit p=true ∧
    (s.high >>> s.delta).testBit p=false ∧ s.delta≤p ∧ stepSource s p=p-s.delta) ∨
  (s.keep.testBit p=false ∧ (s.low <<< s.delta).testBit p=false ∧
    (s.high >>> s.delta).testBit p=true ∧ stepSource s p=s.delta+p)

instance (s : SwapStep) (p : Nat) : Decidable (MaskCase s p) := by
  unfold MaskCase
  infer_instance

structure StepFacts (s : SwapStep) : Prop where
  bounded : ∀ p,p < 32 → stepSource s p < 32
  masks : ∀ p,p < 32 → MaskCase s p

def stepCheck (s : SwapStep) : Bool :=
  (List.range 32).all (fun p => decide (stepSource s p < 32 ∧ MaskCase s p))

theorem step_check_sound (s : SwapStep) (h : stepCheck s=true) : StepFacts s := by
  have hh (p : Nat) (hp : p < 32) : stepSource s p < 32 ∧ MaskCase s p := by
    exact of_decide_eq_true (List.all_eq_true.mp h p (List.mem_range.mpr hp))
  exact ⟨fun p hp => (hh p hp).1,fun p hp => (hh p hp).2⟩

theorem masked_shift_left_bit (w m d p : Nat) :
    ((w &&& m) <<< d).testBit p= (w.testBit (p-d) && (m <<< d).testBit p) := by
  simp only [Nat.testBit_shiftLeft,Nat.testBit_and,Bool.and_assoc,Bool.and_left_comm]

theorem masked_shift_right_bit (w m d p : Nat) :
    ((w &&& m) >>> d).testBit p= (w.testBit (d+p) && (m >>> d).testBit p) := by
  simp only [Nat.testBit_shiftRight,Nat.testBit_and]

theorem step_word_bit (s : SwapStep) (h : StepFacts s) (w p : Nat) (hp : p < 32) :
    (stepWord s w).testBit p=w.testBit (stepSource s p) := by
  rcases h.masks p hp with hk|hl|hh
  · rw [stepWord,Nat.testBit_or,Nat.testBit_or,Nat.testBit_and,
      masked_shift_left_bit,masked_shift_right_bit,hk.1,hk.2.1,hk.2.2.1,hk.2.2.2]
    simp only [Bool.and_true,Bool.and_false,Bool.or_false]
  · rw [stepWord,Nat.testBit_or,Nat.testBit_or,Nat.testBit_and,
      masked_shift_left_bit,masked_shift_right_bit,hl.1,hl.2.1,hl.2.2.1,hl.2.2.2.2]
    simp only [Bool.and_true,Bool.and_false,Bool.or_false,Bool.false_or]
  · rw [stepWord,Nat.testBit_or,Nat.testBit_or,Nat.testBit_and,
      masked_shift_left_bit,masked_shift_right_bit,hh.1,hh.2.1,hh.2.2.1,hh.2.2.2]
    simp only [Bool.and_true,Bool.and_false,Bool.or_false,Bool.false_or]

def wordRun : List SwapStep → Nat → Nat
  | [],w => w
  | s::ss,w => wordRun ss (stepWord s w)

def sourceRun : List SwapStep → Nat → Nat
  | [],p => p
  | s::ss,p => stepSource s (sourceRun ss p)

def evalWord (ss : List SwapStep) (w : Nat) : Nat :=
  (wordRun ss (w &&& (2^32-1))) &&& (2^32-1)

theorem source_run_bounded (ss : List SwapStep) (h : ∀ s ∈ ss,StepFacts s)
    (p : Nat) (hp : p < 32) : sourceRun ss p < 32 := by
  induction ss with
  | nil => exact hp
  | cons s ss ih =>
    exact (h s (by simp)).bounded _ (ih (fun t ht => h t (by simp [ht])))

theorem word_run_bit (ss : List SwapStep) (h : ∀ s ∈ ss,StepFacts s)
    (w p : Nat) (hp : p < 32) : (wordRun ss w).testBit p=w.testBit (sourceRun ss p) := by
  induction ss generalizing w with
  | nil => rfl
  | cons s ss ih =>
    change (wordRun ss (stepWord s w)).testBit p=w.testBit (stepSource s (sourceRun ss p))
    have hs : ∀ t ∈ ss,StepFacts t := fun t ht => h t (by simp [ht])
    rw [ih hs,step_word_bit s (h s (by simp)) w _ (source_run_bounded ss hs p hp)]

theorem eval_word_bit (ss : List SwapStep) (h : ∀ s ∈ ss,StepFacts s)
    (w p : Nat) (hp : p < 32) : (evalWord ss w).testBit p=w.testBit (sourceRun ss p) := by
  rw [evalWord,Nat.testBit_and,Nat.testBit_two_pow_sub_one]
  simp only [hp,decide_true,Bool.and_true]
  rw [word_run_bit ss h (w &&& (2^32-1)) p hp,Nat.testBit_and,Nat.testBit_two_pow_sub_one]
  simp only [source_run_bounded ss h p hp,decide_true,Bool.and_true]

theorem eval_word_outside (ss : List SwapStep) (w p : Nat) (hp : 32≤p) :
    (evalWord ss w).testBit p=false := by
  rw [evalWord,Nat.testBit_and,Nat.testBit_two_pow_sub_one]
  simp only [show ¬p < 32 by omega,decide_false,Bool.and_false]

/-- This equality is for arbitrary natural singleton words. The separately
checked finite action and two inverse identities justify the image operation. -/
theorem eval_word_image (columns : Array Nat) (ss : List SwapStep)
    (hs : ∀ s ∈ ss,StepFacts s)
    (hb : ∀ p,p < 32 → rawAction columns p < 32)
    (hl : ∀ p,p < 32 → rawAction columns (sourceRun ss p)=p)
    (hr : ∀ p,p < 32 → sourceRun ss (rawAction columns p)=p) (w : Nat) :
    evalWord ss w=imageWord columns w := by
  apply Nat.eq_of_testBit_eq
  intro p
  apply Bool.eq_iff_iff.mpr
  change (evalWord ss w).testBit p=true ↔ (imageWord columns w).testBit p=true
  by_cases hp : p < 32
  · rw [eval_word_bit ss hs w p hp]
    change w.testBit (sourceRun ss p)=true ↔ mem (imageWord columns w) p
    rw [imageWord,child_mem,List.mem_map]
    constructor
    · intro hw
      refine ⟨sourceRun ss p,?_,hl p hp⟩
      simp only [pointList,List.mem_filter,List.mem_range]
      exact ⟨source_run_bounded ss hs p hp,hw⟩
    · rintro ⟨q,hq,hqp⟩
      have hq' : q < 32 ∧ w.testBit q=true := by
        simpa only [pointList,List.mem_filter,List.mem_range] using hq
      have he : sourceRun ss p=q := by rw [← hqp];exact hr q hq'.1
      rw [he]
      exact hq'.2
  · rw [eval_word_outside ss w p (by omega)]
    change false=true ↔ mem (imageWord columns w) p
    rw [imageWord,child_mem,List.mem_map]
    constructor
    · intro h;exact Bool.noConfusion h
    · rintro ⟨q,hq,hqp⟩
      have hq' : q < 32 := List.mem_range.mp (List.mem_filter.mp hq).1
      have hbp := hb q hq'
      rw [hqp] at hbp
      exact False.elim (hp hbp)

#print axioms eval_word_image
#print axioms step_check_sound
end TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation
