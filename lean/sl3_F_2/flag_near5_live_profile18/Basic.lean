import sl3_F_2.radical_live_pairs19.Pairs
import sl3_F_2.minimal_restriction_live18.Main

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1200000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Active first-family slots and a radical-live family are disjoint when
that family vanishes on the active slots. -/
theorem live_add_weight_le_of_active_vanish {r : ℕ} (D : Decomp ι ι ι r)
    (x : ι → F2) (f : Fin r → ι → F2) (W : Submodule F2 (ι → F2))
    (hv : ∀ t,D.a t ⬝ᵥ x=1 → ∀ w∈W,f t ⬝ᵥ w=0) :
    subspaceLive f W+D.wt1 x≤r := by
  classical
  let U := univ.filter fun t => ¬∀ w∈W,f t ⬝ᵥ w=0
  let I := univ.filter fun t => D.a t ⬝ᵥ x=1
  have hd : Disjoint U I := by
    rw [disjoint_left]
    intro t hu hi
    exact (mem_filter.1 hu).2 (hv t (mem_filter.1 hi).2)
  have hh : (U∪I).card≤r := by simpa using card_le_univ (U∪I)
  rw [card_union_of_disjoint hd] at hh
  exact hh

theorem point_weight_le_live {r : ℕ} (f : Fin r → ι → F2) (x : ι → F2)
    (W : Submodule F2 (ι → F2)) (hx : x∈W) :
    (univ.filter fun t => f t ⬝ᵥ x=1).card≤subspaceLive f W := by
  classical
  apply card_le_card
  intro t ht
  refine mem_filter.2 ⟨mem_univ _,?_⟩
  intro hv
  have h0 := hv x hx
  have h1 := (mem_filter.1 ht).2
  exact zero_ne_one (h0.symm.trans h1)

end Sl3Rank
#print axioms Sl3Rank.live_add_weight_le_of_active_vanish
#print axioms Sl3Rank.point_weight_le_live
