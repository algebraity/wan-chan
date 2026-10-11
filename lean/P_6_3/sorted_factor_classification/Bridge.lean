import P_6_3.sorted_factor_classification.Data
import P_6_3.compact_support_averaging_lower_bound.Averaging

open scoped BigOperators
namespace TanukiP63.SortedFactorClassification
open FactorClassCapacity Support
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def coefficientWord (h : VecIn) : Nat := ∑ j : Fin 6, (h j).val * 3^j.val

def NormalizedWord (n : Nat) : Prop :=
  n ≠ 0 ∧ ∀ i : Fin 6, (n / 3^i.val) % 3 = 2 →
    ∃ j : Fin 6, i.val < j.val ∧ (n / 3^j.val) % 3 ≠ 0

/-- Generic coefficient recovery over all729 possible input vectors. -/
theorem coefficient_word_bound : ∀ h : VecIn, coefficientWord h < 729 := by
  decide +kernel

theorem coefficient_word_recovery : ∀ h : VecIn,
    CompactSupportData.fieldVector (coefficientWord h) = h := by
  decide +kernel

theorem coefficient_word_of_code : ∀ n : Fin 729,
    coefficientWord (CompactSupportData.fieldVector n.val) = n.val := by
  decide +kernel

theorem normalized_word_of_row : ∀ h : VecIn,
    ProjectiveNormalization.normalized h → h ≠ 0 → NormalizedWord (coefficientWord h) := by
  unfold ProjectiveNormalization.normalized NormalizedWord
  decide +kernel

/-- Exact finite interfaces; data elaboration alone closes none of these. -/
def CodeLinks : Prop := ∀ i : Fin 364,
  codes i < 729 ∧ codes i = CompactSupportData.projective6Codes (originalIndex i) ∧
    codes i = SameColorSupportData.projectiveCodes (originalIndex i)

def IndexInverse : Prop := ∀ i : Fin 364, inverseOriginalIndex (originalIndex i) = i
def LookupRecovery : Prop := ∀ i : Fin 364, lookup (codes i) = i
def NormalizedLookup : Prop := ∀ n : Fin 729,
  NormalizedWord n.val → codes (lookup n.val) = n.val
def ClassLinks : Prop := ∀ i : Fin 364,
  SameColorSupportData.colors (originalIndex i) =
    if (classes i).val < 4 then (classes i).val else 4
def EvaluationIndexRecovery : Prop := ∀ i : Fin 364, 4 ≤ (classes i).val →
  i = evaluationIndex ⟨((classes i).val - 4) % 4, Nat.mod_lt _ (by decide)⟩
def LowerLinks : Prop := ∀ i : Fin 364,
  (if (classes i).val < 4 then 13 else 12) ≤ (CompactSupportData.cover (originalIndex i)).lower

theorem row_matches_digits (i : Fin 364) : digitsRow (digits i) = row i := rfl

theorem row_matches_compact (h : CodeLinks) (i : Fin 364) :
    row i = CompactSupportData.projective6 (originalIndex i) := by
  change CompactSupportData.fieldVector (codes i) =
    CompactSupportData.fieldVector (CompactSupportData.projective6Codes (originalIndex i))
  rw [(h i).2.1]

theorem row_matches_same_color (h : CodeLinks) (i : Fin 364) :
    row i = SameColorSupportData.projective (originalIndex i) := by
  change CompactSupportData.fieldVector (codes i) =
    SameColorSupportData.fieldVector (SameColorSupportData.projectiveCodes (originalIndex i))
  rw [(h i).2.2]
  rfl

theorem original_index_injective (h : IndexInverse) : Function.Injective originalIndex :=
  Function.LeftInverse.injective h

def classify (h : VecIn) : Fin 8 := classes (lookup (coefficientWord h))

theorem classifier_agrees (hc : CodeLinks) (hl : LookupRecovery) (i : Fin 364) :
    classify (row i) = classes i := by
  have hw : coefficientWord (row i) = codes i :=
    coefficient_word_of_code ⟨codes i,(hc i).1⟩
  simp only [classify,hw,hl i]

theorem normalized_row_complete (hl : NormalizedLookup)
    (h : VecIn) (hn : ProjectiveNormalization.normalized h) (hz : h ≠ 0) :
    ∃ i : Fin 364, h = row i := by
  have hb := coefficient_word_bound h
  have hw := hl ⟨coefficientWord h,hb⟩ (normalized_word_of_row h hn hz)
  refine ⟨lookup (coefficientWord h),?_⟩
  change h = CompactSupportData.fieldVector (codes (lookup (coefficientWord h)))
  rw [hw,coefficient_word_recovery h]

theorem trit_rows_complete (hl : NormalizedLookup) (u : Ternary.InputTrits)
    (hn : ∀ s, ProjectiveNormalization.normalized (fun j => Ternary.read (u s j)))
    (hz : ∀ s, (fun j => Ternary.read (u s j)) ≠ 0) :
    ∀ s, ∃ i, (fun j => Ternary.read (u s j)) = digitsRow (digits i) := by
  intro s
  obtain ⟨i,hi⟩ := normalized_row_complete hl _ (hn s) (hz s)
  exact ⟨i,hi.trans (row_matches_digits i).symm⟩

theorem evaluation_classes_unique (h : EvaluationIndexRecovery)
    (i j : Fin 364) (hc : classes i = classes j) (hi : 4 ≤ (classes i).val) : i = j := by
  have hj : 4 ≤ (classes j).val := by rw [← hc]; exact hi
  rw [h i hi,h j hj]
  congr 1
  apply Fin.ext
  change ((classes i).val - 4) % 4 = ((classes j).val - 4) % 4
  exact congrArg (fun c : Fin 8 => (c.val - 4) % 4) hc

theorem kernel_support_transfer (hl : LowerLinks) (u : Fin 14 → VecIn)
    (hb : ∀ i : Fin 364, (CompactSupportData.cover i).lower ≤ count u (CompactSupportData.kernels6 i)) :
    ∀ i : Fin 364, (if (classes i).val < 4 then 13 else 12) ≤ count u (kernels i) := by
  intro i
  exact (hl i).trans (hb (originalIndex i))

theorem kernel_annihilation_transfer (hc : CodeLinks)
    (hz : ∀ i : Fin 364, ∀ a : Fin 5,
      linearEval (CompactSupportData.projective6 i) (CompactSupportData.kernels6 i a) = 0) :
    ∀ i a, linearEval (row i) (kernels i a) = 0 := by
  intro i a
  rw [row_matches_compact hc i]
  exact hz (originalIndex i) a

theorem same_color_pair_transfer (hc : CodeLinks) (hi : IndexInverse) (hcolors : ClassLinks)
    (u : Fin 14 → VecIn)
    (hp : ∀ i j : Fin 364, i ≠ j → SameColorSupportData.colors i = SameColorSupportData.colors j →
      SameColorSupportData.colors i < 4 → ∃ e : Fin 4 → VecIn,
        13 ≤ count u e ∧
          (∀ a, linearEval (SameColorSupportData.projective i) (e a) = 0) ∧
          (∀ a, linearEval (SameColorSupportData.projective j) (e a) = 0)) :
    ∀ i j : Fin 364, i ≠ j → classes i = classes j → (classes i).val < 4 →
      ∃ e : Fin 4 → VecIn, 13 ≤ count u e ∧
        (∀ a, linearEval (row i) (e a) = 0) ∧
        (∀ a, linearEval (row j) (e a) = 0) := by
  intro i j hij hclass hcolor
  have hcolorj : (classes j).val < 4 := by rw [← hclass]; exact hcolor
  have hcoli : SameColorSupportData.colors (originalIndex i) = (classes i).val := by
    simpa only [if_pos hcolor] using hcolors i
  have hcolj : SameColorSupportData.colors (originalIndex j) = (classes j).val := by
    simpa only [if_pos hcolorj] using hcolors j
  have hneq : originalIndex i ≠ originalIndex j := fun h => hij (original_index_injective hi h)
  obtain ⟨e,hb,he1,he2⟩ := hp (originalIndex i) (originalIndex j) hneq
    (by rw [hcoli,hcolj,hclass]) (by rw [hcoli]; exact hcolor)
  refine ⟨e,hb,?_,?_⟩
  · intro a
    rw [row_matches_same_color hc i]
    exact he1 a
  · intro a
    rw [row_matches_same_color hc j]
    exact he2 a

#print axioms coefficient_word_bound
#print axioms coefficient_word_recovery
#print axioms coefficient_word_of_code
#print axioms normalized_word_of_row
#print axioms row_matches_digits
#print axioms normalized_row_complete
#print axioms classifier_agrees
#print axioms trit_rows_complete
#print axioms evaluation_classes_unique
#print axioms kernel_support_transfer
#print axioms kernel_annihilation_transfer
#print axioms same_color_pair_transfer
end
end TanukiP63.SortedFactorClassification
