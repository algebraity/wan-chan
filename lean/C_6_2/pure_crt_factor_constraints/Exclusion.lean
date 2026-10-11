import C_6_2.pure_crt_factor_constraints.Certificate
import C_6_2.pure_crt_factor_constraints.MaskTools

open scoped BigOperators

namespace TanukiC62.PureCRT.Exclusion

open Certificate Interface MaskTools

noncomputable section
set_option maxHeartbeats 0

def family (masks : Fin 11 → Fin 64) : Fin 11 → Vec :=
  fun s => maskVector (masks s).val

/-- Each excluded first-input form kills a term on a certified restricted family. -/
theorem forbidden_first_factor (c : Fin 46) (alpha : Fin 11 → Fin 64)
    (v w : Fin 11 → Vec) (h : coefficientExact (family alpha) v w)
    (s : Fin 11) (hs : alpha s = excludedMask c) : False := by
  let columns : Fin 10 → Fin 16 := fun i => column c (alpha (s.succAbove i))
  apply WeightedCode.no_ten_column_code (patterns c) (List.ofFn columns) (by simp)
  intro a
  have inactive : ¬ linearEval (maskVector (alpha s).val) (embedded c a) = 1 := by
    rw [active_iff_dot, hs, excluded_column_zero, WeightedCode.dot_zero]
    decide
  have hbound := Contraction.contraction_rank_bound (family alpha) v w h (embedded c a)
  have hcount : Fintype.card {t : Fin 11 // linearEval (family alpha t) (embedded c a) = 1} =
      WeightedCode.weight (List.ofFn columns) a := by
    rw [CodeBridge.inactive_count _ s inactive, CodeBridge.weight_ofFn]
    apply Finset.sum_congr rfl
    intro i _
    change (if linearEval (maskVector (alpha (s.succAbove i)).val) (embedded c a) = 1
      then 1 else 0) = WeightedCode.dot a (column c (alpha (s.succAbove i)))
    simp only [active_iff_dot]
    exact CodeBridge.dot_indicator _ _
  calc
    WeightedCode.rho (patterns c) a = lower c a := (lower_pattern c a).symm
    _ ≤ (Contraction.matrix (embedded c a)).rank := lower_rank c a
    _ ≤ Fintype.card {t : Fin 11 // linearEval (family alpha t) (embedded c a) = 1} := hbound
    _ = WeightedCode.weight (List.ofFn columns) a := hcount

/-- Every first-input six-bit mask belongs to the18 permitted masks. -/
theorem first_masks_allowed (alpha : Fin 11 → Fin 64) (v w : Fin 11 → Vec)
    (h : coefficientExact (family alpha) v w) :
    ∀ s : Fin 11, (alpha s).val ∈ allowed := by
  intro s
  by_contra hn
  obtain ⟨c,hc⟩ := exclusions_complete (alpha s) hn
  exact forbidden_first_factor c alpha v w h s hc

/-- Input commutativity concerns the target and imposes no symmetry on its formula. -/
theorem swap_inputs {r : Nat} (u v w : Fin r → Vec) (h : coefficientExact u v w) :
    coefficientExact v u w := by
  unfold coefficientExact at *
  intro i j k
  calc
    (∑ s : Fin r, v s i * u s j * w s k) = ∑ s : Fin r, u s j * v s i * w s k := by
      apply Finset.sum_congr rfl
      intro s _
      rw [mul_comm (v s i) (u s j)]
    _ = tensor j i k := h j i k
    _ = tensor i j k := by simp [tensor, Nat.add_comm]

/-- The input-factor restriction holds for arbitrary actual field coefficient vectors. -/
theorem first_forms_allowed (u v w : Fin 11 → Vec) (h : coefficientExact u v w)
    (s : Fin 11) : ∃ m : Fin 64, m.val ∈ allowed ∧ u s = maskVector m.val := by
  let alpha : Fin 11 → Fin 64 := fun t => chooseMask (u t)
  have hu : family alpha = u := by
    funext t
    exact chooseMask_correct (u t)
  have hm : (alpha s).val ∈ allowed := first_masks_allowed alpha v w (by rw [hu]; exact h) s
  exact ⟨alpha s,hm,(chooseMask_correct (u s)).symm⟩

/-- Both input slots have pure CRT support independently in every ordinary rank11 formula. -/
theorem input_masks_allowed (alpha beta gamma : Fin 11 → Fin 64)
    (h : coefficientExact (family alpha) (family beta) (family gamma)) :
    ∀ s : Fin 11, (alpha s).val ∈ allowed ∧ (beta s).val ∈ allowed := by
  intro s
  exact ⟨first_masks_allowed alpha _ _ h s,
    first_masks_allowed beta _ _ (swap_inputs _ _ _ h) s⟩

#print axioms forbidden_first_factor
#print axioms first_forms_allowed
#print axioms input_masks_allowed

end

end TanukiC62.PureCRT.Exclusion
