import C_6_2.rank_12_lower_bound.CRT
import C_6_2.rank_12_lower_bound.Transport
import C_6_2.pure_crt_factor_constraints.Exclusion
import C_6_2.rank_11_lower_bound.LowerBound

open scoped BigOperators

namespace TanukiC62.CRTCounts
open LocalGeneric CRTCoordinates
open PureCRT.MaskTools PureCRT.Interface PureCRT.Exclusion PureCRT.Certificate
open CRTTransport

noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

abbrev inDual (m : Fin 64) : Prop := m.val ∈ [21,42,63]

theorem mask_support : ∀ m : Fin 64, m.val ∈ allowed →
    (inDual m → ∀ i : Fin 4,
      D.transpose.mulVec (maskVector m.val) (secondIndex i) = 0) ∧
    (¬ inDual m → ∀ i : Fin 2,
      D.transpose.mulVec (maskVector m.val) (firstIndex i) = 0) := by decide

/-- Exact original-mask group counts, with the B lower bound supplied explicitly. -/
theorem support_counts
    (hB : ∀ {r : Nat} (u v w : Fin r → Vector 4), Exact LocalB.bTensor u v w → 9 ≤ r)
    (alpha : Fin 11 → Fin 64) (v w : Fin 11 → Vec)
    (h : coefficientExact (family alpha) v w) :
    3 ≤ Fintype.card {s : Fin 11 // inDual (alpha s)} ∧
    9 ≤ Fintype.card {s : Fin 11 // ¬ inDual (alpha s)} := by
  have allowedAlpha := first_masks_allowed alpha v w h
  let u6 : Fin 11 → Vector 6 := fun s => D.transpose.mulVec (family alpha s)
  let v6 : Fin 11 → Vector 6 := fun s => D.transpose.mulVec (v s)
  let w6 : Fin 11 → Vector 6 := fun s => C.mulVec (w s)
  have hb : Exact blockTensor u6 v6 w6 :=
    transport_exact tensor blockTensor C D inverse_coefficients (family alpha) v w h
  let ud : Fin 11 → Vector 2 := fun s i => u6 s (firstIndex i)
  let vd : Fin 11 → Vector 2 := fun s i => v6 s (firstIndex i)
  let wd : Fin 11 → Vector 2 := fun s i => w6 s (firstIndex i)
  have hd : Exact DualNumbers.dTensor ud vd wd := by
    intro i j k
    have hh := hb (firstIndex i) (firstIndex j) (firstIndex k)
    rw [first_block] at hh
    exact hh
  have hzd (s : Fin 11) (hs : ¬ inDual (alpha s)) (i : Fin 2) : ud s i = 0 :=
    (mask_support (alpha s) (allowedAlpha s)).2 hs i
  have hdd := exact_subfamily DualNumbers.dTensor ud vd wd hd
    (fun s => inDual (alpha s)) hzd
  have dcount := DualNumbers.formula_length_at_least_three _ _ _ hdd
  let ub : Fin 11 → Vector 4 := fun s i => u6 s (secondIndex i)
  let vb : Fin 11 → Vector 4 := fun s i => v6 s (secondIndex i)
  let wb : Fin 11 → Vector 4 := fun s i => w6 s (secondIndex i)
  have hlocal : Exact LocalB.bTensor ub vb wb := by
    intro i j k
    have hh := hb (secondIndex i) (secondIndex j) (secondIndex k)
    rw [second_block] at hh
    exact hh
  have hzb (s : Fin 11) (hs : ¬ ¬ inDual (alpha s)) (i : Fin 4) : ub s i = 0 :=
    (mask_support (alpha s) (allowedAlpha s)).1 (not_not.mp hs) i
  have hbb := exact_subfamily LocalB.bTensor ub vb wb hlocal
    (fun s => ¬ inDual (alpha s)) hzb
  exact ⟨dcount, hB _ _ _ hbb⟩

/-- Complementary first-factor groups exhaust precisely eleven terms. -/
theorem complement_counts (alpha : Fin 11 → Fin 64) :
    Fintype.card {s : Fin 11 // inDual (alpha s)} +
    Fintype.card {s : Fin 11 // ¬ inDual (alpha s)} = 11 := by
  rw [DualNumbers.card_as_sum, DualNumbers.card_as_sum, ← Finset.sum_add_distrib]
  have hh (s : Fin 11) :
      (if inDual (alpha s) then 1 else 0) +
      (if ¬ inDual (alpha s) then 1 else 0) = 1 := by
    by_cases hs : inDual (alpha s) <;> simp [hs]
  simp_rw [hh]
  simp

/-- No ordinary cyclic length-eleven formula survives the proved factor bounds. -/
theorem no_rank_eleven
    (hB : ∀ {r : Nat} (u v w : Fin r → Vector 4), Exact LocalB.bTensor u v w → 9 ≤ r)
    (alpha : Fin 11 → Fin 64) (v w : Fin 11 → Vec)
    (h : coefficientExact (family alpha) v w) : False := by
  have hc := support_counts hB alpha v w h
  have hs := complement_counts alpha
  omega

/-- Mask completeness removes any encoding assumption on the first factors. -/
theorem no_rank_eleven_vectors
    (hB : ∀ {r : Nat} (u v w : Fin r → Vector 4), Exact LocalB.bTensor u v w → 9 ≤ r)
    (u v w : Fin 11 → Vec) (h : coefficientExact u v w) : False := by
  let alpha : Fin 11 → Fin 64 := fun s => chooseMask (u s)
  have hu : family alpha = u := by
    funext s
    exact chooseMask_correct (u s)
  apply no_rank_eleven hB alpha v w
  rw [hu]
  exact h

/-- Conditional on the checked B bound, every ordinary formula has length≥12. -/
theorem at_least_twelve
    (hB : ∀ {r : Nat} (u v w : Fin r → Vector 4), Exact LocalB.bTensor u v w → 9 ≤ r)
    {r : Nat} (u v w : Fin r → Vec) (h : coefficientExact u v w) : 12 ≤ r := by
  have h11 := Lower11.at_least_eleven u v w h
  by_contra hn
  have hr : r = 11 := by omega
  subst r
  exact no_rank_eleven_vectors hB u v w h

#print axioms no_rank_eleven_vectors
#print axioms at_least_twelve

#print axioms support_counts
#print axioms no_rank_eleven
end
end TanukiC62.CRTCounts
