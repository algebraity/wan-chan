import T_6_2.local_factor_restriction.Restriction
import T_6_2.local_factor_restriction.SubsetCardinality
import Mathlib.Algebra.BigOperators.Fin

open scoped BigOperators
namespace TanukiT62.CoupledTailCardinality
open TanukiC62.LocalB
noncomputable section

theorem card_as_sum {n : Nat} (p : Fin n → Prop) [DecidablePred p] :
    Fintype.card {i : Fin n // p i} = ∑ i : Fin n, if p i then 1 else 0 := by
  rw [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter]

theorem tail_support_at_least_eight
    (alpha beta : Fin 13 → Fin 64) (w : Fin 13 → Vec)
    (h : coefficientExact (fun s => mask (alpha s).val) (fun s => mask (beta s).val) w)
    (ha : alpha 0 = 32) :
    8 ≤ Fintype.card {i : Fin 12 // (alpha i.succ).val%16≠0 ∧ (beta i.succ).val%16≠0} := by
  let p : Fin 13 → Prop := fun s => (alpha s).val%16≠0 ∧ (beta s).val%16≠0
  have hb := LocalRestriction.mask_coupled_support_at_least_eight alpha beta w h
  change 8 ≤ Fintype.card {s : Fin 13 // p s} at hb
  have h0 : ¬ p 0 := by simp [p,ha]
  rw [card_as_sum, Fin.sum_univ_succ] at hb
  simp only [if_neg h0, zero_add] at hb
  rw [card_as_sum]
  exact hb

theorem truthSet_card (alpha beta : Fin 13 → Fin 64) (b : Fin 12 → Bool)
    (hbit : ∀ i : Fin 12, b i = true ↔ (alpha i.succ).val%16≠0 ∧ (beta i.succ).val%16≠0) :
    (SubsetCardinality.trueSet b).card =
      Fintype.card {i : Fin 12 // (alpha i.succ).val%16≠0 ∧ (beta i.succ).val%16≠0} := by
  rw [Fintype.card_subtype]
  congr 1
  ext i
  simp only [SubsetCardinality.trueSet, Finset.mem_filter, Finset.mem_univ, true_and]
  exact hbit i

/-- Every five-distinct-position positive clause is a necessary consequence. -/
theorem five_subset_clauses
    (alpha beta : Fin 13 → Fin 64) (w : Fin 13 → Vec)
    (h : coefficientExact (fun s => mask (alpha s).val) (fun s => mask (beta s).val) w)
    (ha : alpha 0 = 32) (b : Fin 12 → Bool)
    (hbit : ∀ i : Fin 12, b i = true ↔ (alpha i.succ).val%16≠0 ∧ (beta i.succ).val%16≠0) :
    SubsetCardinality.allSubsetClauses b 5 := by
  apply (SubsetCardinality.twelve_five_iff_eight b).mpr
  rw [truthSet_card alpha beta b hbit]
  exact tail_support_at_least_eight alpha beta w h ha

#print axioms tail_support_at_least_eight
#print axioms five_subset_clauses
end
end TanukiT62.CoupledTailCardinality
