import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Fin
import Mathlib.Tactic

namespace TanukiT62.SubsetCardinality

def falseSet {n : Nat} (b : Fin n → Bool) : Finset (Fin n) := Finset.univ.filter (fun i => b i = false)
def trueSet {n : Nat} (b : Fin n → Bool) : Finset (Fin n) := Finset.univ.filter (fun i => b i = true)
def allSubsetClauses {n : Nat} (b : Fin n → Bool) (m : Nat) : Prop :=
  ∀ s : Finset (Fin n), s.card = m → ∃ i ∈ s, b i = true

/-- Every m-position positive clause holds exactly when fewer than m bits are false. -/
theorem clauses_iff_false_card {n m : Nat} (b : Fin n → Bool) :
    allSubsetClauses b m ↔ (falseSet b).card < m := by
  classical
  constructor
  · intro h
    by_contra hn
    have hm : m ≤ (falseSet b).card := by omega
    obtain ⟨s,hs,hcard⟩ := Finset.exists_subset_card_eq hm
    obtain ⟨i,hi,htrue⟩ := h s hcard
    have hfalse := (Finset.mem_filter.mp (hs hi)).2
    rw [htrue] at hfalse
    contradiction
  · intro h s hs
    by_contra hn
    push_neg at hn
    have hsub : s ⊆ falseSet b := by
      intro i hi
      have hb : b i = false := by
        cases hbi : b i <;> simp_all
      simp [falseSet,hb]
    have hc := Finset.card_le_card hsub
    omega

theorem true_false_partition {n : Nat} (b : Fin n → Bool) :
    (trueSet b).card + (falseSet b).card = n := by
  have hf : (Finset.univ.filter (fun i : Fin n => ¬ b i = true)) = falseSet b := by
    ext i
    cases h : b i <;> simp [falseSet,h]
  have hp := Finset.card_filter_add_card_filter_not (s:=Finset.univ) (fun i : Fin n => b i = true)
  rw [hf] at hp
  simpa only [trueSet,Finset.card_univ,Fintype.card_fin] using hp

theorem thirteen_six_iff_eight (b : Fin 13 → Bool) :
    allSubsetClauses b 6 ↔ 8 ≤ (trueSet b).card := by
  rw [clauses_iff_false_card]
  have hp := true_false_partition b
  omega

theorem twelve_five_iff_eight (b : Fin 12 → Bool) :
    allSubsetClauses b 5 ↔ 8 ≤ (trueSet b).card := by
  rw [clauses_iff_false_card]
  have hp := true_false_partition b
  omega

#print axioms clauses_iff_false_card
#print axioms thirteen_six_iff_eight
#print axioms twelve_five_iff_eight
end TanukiT62.SubsetCardinality
