import Sl3Rank.Floor8

namespace Sl3Rank.Sl3

open Finset Matrix

def live3F {r : ℕ} (f : Fin r → Fin 8 → F2) (x y z : Fin 8 → F2) : ℕ :=
  (univ.filter fun t => f t ⬝ᵥ x ≠ 0 ∨ f t ⬝ᵥ y ≠ 0 ∨ f t ⬝ᵥ z ≠ 0).card

/-- The four planes avoiding z in the binary Fano geometry satisfy this identity,
including zero restrictions and repeated covectors. -/
theorem fano_live_identity {r : ℕ} (f : Fin r → Fin 8 → F2) (x y z : Fin 8 → F2) :
    wtF f z + liveF f x y + liveF f x (y + z) + liveF f y (x + z) +
      liveF f (x + y) (x + z) = 4 * live3F f x y z := by
  unfold wtF liveF live3F
  simp only [card_filter]
  rw [mul_sum, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun t _ => ?_
  simp only [dotProduct_add]
  rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ x) with hx | hx <;>
    rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ y) with hy | hy <;>
    rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ z) with hz | hz <;>
    simp [hx, hy, hz, show (1 : F2) + 1 = 0 by decide]

/-- The exact final five bounds of the 126-step prefix cannot hold at length 17. -/
theorem terminal_fano_impossible (f : Fin 17 → Fin 8 → F2)
    (h0 : 7 ≤ wtF f (Bits.vec 8 104))
    (h1 : 14 ≤ liveF f (Bits.vec 8 6) (Bits.vec 8 17))
    (h2 : 16 ≤ liveF f (Bits.vec 8 6) (Bits.vec 8 121))
    (h3 : 16 ≤ liveF f (Bits.vec 8 17) (Bits.vec 8 110))
    (h4 : 16 ≤ liveF f (Bits.vec 8 23) (Bits.vec 8 110)) : False := by
  have e121 : Bits.vec 8 17 + Bits.vec 8 104 = Bits.vec 8 121 :=
    (Bits.vec_xor 8 17 104).symm
  have e110 : Bits.vec 8 6 + Bits.vec 8 104 = Bits.vec 8 110 :=
    (Bits.vec_xor 8 6 104).symm
  have e23 : Bits.vec 8 6 + Bits.vec 8 17 = Bits.vec 8 23 :=
    (Bits.vec_xor 8 6 17).symm
  have h := fano_live_identity f (Bits.vec 8 6) (Bits.vec 8 17) (Bits.vec 8 104)
  rw [e121, e110, e23] at h
  have hl : live3F f (Bits.vec 8 6) (Bits.vec 8 17) (Bits.vec 8 104) ≤ 17 := by
    unfold live3F
    exact (card_le_card (filter_subset _ _)).trans (by simp)
  omega

end Sl3Rank.Sl3

#print axioms Sl3Rank.Sl3.fano_live_identity
#print axioms Sl3Rank.Sl3.terminal_fano_impossible
