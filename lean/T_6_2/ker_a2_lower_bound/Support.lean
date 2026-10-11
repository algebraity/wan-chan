import T_6_2.encoding_semantics.Quotient
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

namespace TanukiT62.RestrictionSupport
open scoped BigOperators

abbrev F2 := TanukiT62.F2

noncomputable section

theorem card_as_sum {r : Nat} (p : Fin r → Prop) [DecidablePred p] :
    Fintype.card {s : Fin r // p s} = ∑ s : Fin r, if p s then 1 else 0 := by
  rw [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter]

/-- The two coordinate columns spanning each of the seven hyperplanes in F2^3. -/
def planeBasis (h : Fin 7) (j : Fin 2) (i : Fin 3) : F2 :=
  if ((![![2,4], ![1,4], ![3,4], ![1,2], ![5,2], ![1,6], ![3,6]] h j) : Nat).testBit i.val
    then 1 else 0

def planeCoefficient (c : Fin 3 → F2) (h : Fin 7) (j : Fin 2) : F2 :=
  ∑ i : Fin 3, c i * planeBasis h j i

private theorem seven_point_count : ∀ c : Fin 3 → F2,
    (∑ h : Fin 7, if (∃ j : Fin 2, planeCoefficient c h j ≠ 0) then 1 else 0) =
      if (∃ i : Fin 3, c i ≠ 0) then 6 else 0 := by
  decide

/-- Zero forms contribute0 and every nonzero three-coordinate form contributes6. -/
theorem seven_plane_support_sum {r : Nat} (c : Fin r → Fin 3 → F2) :
    (∑ h : Fin 7, Fintype.card {s : Fin r //
      ∃ j : Fin 2, planeCoefficient (c s) h j ≠ 0}) =
    6 * Fintype.card {s : Fin r // ∃ i : Fin 3, c s i ≠ 0} := by
  classical
  simp only [card_as_sum]
  rw [Finset.sum_comm]
  simp_rw [seven_point_count]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro s _
  split_ifs <;> simp

/-- The actual plane lower bounds[7,9,9,9,9,9,9] force eleven active first forms. -/
theorem three_space_support_lower {r : Nat} (c : Fin r → Fin 3 → F2)
    (h : ∀ j : Fin 7, (if j.val = 0 then 7 else 9) ≤
      Fintype.card {s : Fin r // ∃ k : Fin 2, planeCoefficient (c s) j k ≠ 0}) :
    11 ≤ Fintype.card {s : Fin r // ∃ i : Fin 3, c s i ≠ 0} := by
  have hh := Finset.sum_le_sum (fun j (_ : j ∈ (Finset.univ : Finset (Fin 7))) => h j)
  have hsum : (∑ j : Fin 7, (if j.val = 0 then 7 else 9)) = 61 := by decide
  rw [hsum, seven_plane_support_sum] at hh
  omega

private theorem pair_point_count : ∀ c : Fin 2 → F2,
    (if c 0 ≠ 0 then 1 else 0) + (if c 1 ≠ 0 then 1 else 0) +
      (if c 0 + c 1 ≠ 0 then 1 else 0) =
    2 * (if c 0 ≠ 0 ∨ c 1 ≠ 0 then 1 else 0) := by decide

/-- Count the three nonzero contractions of a binary plane, including zero first restrictions. -/
theorem three_contraction_support_sum {r : Nat} (c : Fin r → Fin 2 → F2) :
    Fintype.card {s : Fin r // c s 0 ≠ 0} +
      Fintype.card {s : Fin r // c s 1 ≠ 0} +
      Fintype.card {s : Fin r // c s 0 + c s 1 ≠ 0} =
    2 * Fintype.card {s : Fin r // c s 0 ≠ 0 ∨ c s 1 ≠ 0} := by
  classical
  simp only [card_as_sum]
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  simp_rw [pair_point_count]
  rw [Finset.mul_sum]

/-- A contained support omitting one specified active term has strictly smaller size. -/
theorem strict_support_count {r : Nat} (p q : Fin r → Prop)
    [DecidablePred p] [DecidablePred q]
    (hsub : ∀ s, q s → p s) (s : Fin r) (hp : p s) (hq : ¬ q s) :
    Fintype.card {i : Fin r // q i} + 1 ≤ Fintype.card {i : Fin r // p i} := by
  rw [Fintype.card_subtype, Fintype.card_subtype]
  let P := Finset.univ.filter p
  let Q := Finset.univ.filter q
  have hle : Q ⊆ P := by
    intro i hi
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hsub i (Finset.mem_filter.mp hi).2⟩
  have hne : Q ≠ P := by
    intro heq
    have hs : s ∈ P := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hp⟩
    rw [← heq] at hs
    exact hq (Finset.mem_filter.mp hs).2
  have hh := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hle, hne⟩)
  change Q.card + 1 ≤ P.card
  omega

/-- One nonzero coefficient forces at least one first form active at that basis input. -/
theorem coefficient_active_exists {r : Nat}
    (u v w : Fin r → TanukiT62.Vec) (h : TanukiT62.coefficientExact u v w)
    (i j k : Fin 6) (ht : TanukiT62.tensor i j k ≠ 0) :
    ∃ s : Fin r, u s i ≠ 0 := by
  by_contra hn
  push Not at hn
  have hz : (∑ s : Fin r, u s i * v s j * w s k) = 0 := by
    apply Finset.sum_eq_zero
    intro s _
    rw [hn s]
    simp
  exact ht ((h i j k).symm.trans hz)

/-- Each strict-kernel support lower bound lifts by one term to its containing space. -/
theorem lift_support_bound {r L : Nat} (p q : Fin r → Prop)
    [DecidablePred p] [DecidablePred q]
    (hsub : ∀ s, q s → p s) (s : Fin r) (hp : p s) (hq : ¬ q s)
    (hlower : L ≤ Fintype.card {i : Fin r // q i}) :
    L + 1 ≤ Fintype.card {i : Fin r // p i} := by
  have hh := strict_support_count p q hsub s hp hq
  omega

#print axioms strict_support_count
#print axioms coefficient_active_exists
#print axioms lift_support_bound
#print axioms seven_plane_support_sum
#print axioms three_space_support_lower
#print axioms three_contraction_support_sum

end
end TanukiT62.RestrictionSupport
