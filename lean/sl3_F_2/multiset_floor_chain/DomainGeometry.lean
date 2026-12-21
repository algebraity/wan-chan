import sl3_F_2.domain_macwilliams.Main
import Sl3Rank.Finite

namespace Sl3Rank.Sl3
open Finset Bits

noncomputable def domainEquiv8 : Fin 256 ≃ (Fin 8 → F2) :=
  Equiv.ofBijective (fun n => vec 8 n) (by
    constructor
    · intro x y h
      exact Fin.ext (vec_injective_lt x.2 y.2 h)
    · intro y
      obtain ⟨n,hn,h⟩ := exists_vec 8 y
      exact ⟨⟨n,hn⟩,h⟩)

theorem domain_filter_card (p : (Fin 8 → F2) → Prop) [DecidablePred p] :
    (univ.filter p).card = (univ.filter fun n : Fin 256 => p (vec 8 n)).card := by
  simp only [card_filter]
  exact (Equiv.sum_comp domainEquiv8 (fun y => if p y then (1 : ℕ) else 0)).symm

/-- A finite pointwise lower-weight table bounds every full-domain prefix.
The numeric inputs are bijective with the actual256 binary vectors. -/
theorem domain_prefix_from_numeric {r : ℕ}
    (f : Fin r → Fin 8 → F2) (S : Finset (Fin r)) (low : Fin 256 → ℕ)
    (prefixBound : ℕ → ℤ)
    (hpoint : ∀ n, low n ≤ (suppY f S (vec 8 n)).card)
    (hcount : ∀ k ≤ S.card,
      ((univ.filter fun n : Fin 256 => low n ≤ k).card : ℤ) ≤ prefixBound k) :
    ∀ k ≤ S.card,
      ((univ.filter fun y : Fin 8 → F2 => (suppY f S y).card ≤ k).card : ℤ) ≤ prefixBound k := by
  intro k hk
  rw [domain_filter_card]
  have hsub : (univ.filter fun n : Fin 256 => (suppY f S (vec 8 n)).card ≤ k) ⊆
      (univ.filter fun n : Fin 256 => low n ≤ k) := by
    intro n hn
    exact mem_filter.2 ⟨mem_univ _,(hpoint n).trans (mem_filter.1 hn).2⟩
  exact (Int.ofNat_le.2 (card_le_card hsub)).trans (hcount k hk)

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.domain_prefix_from_numeric
