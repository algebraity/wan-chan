import sl3_F_2.minimal_restriction_live18.Strict

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1600000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Four pencil capacities cover every x-active slot by a zero set of size
at most three among the thirteen W-live slots. -/
theorem point_weight_le_twelve_of_four_pencils {r : ℕ} (f : Fin r → ι → F2)
    (x : ι → F2) (W : Submodule F2 (ι → F2)) (hx : x∈W)
    (P : Fin 4 → Submodule F2 (ι → F2)) (hP : ∀ i,P i≤W)
    (hW : subspaceLive f W=13) (hcap : ∀ i,10≤subspaceLive f (P i))
    (hcover : ∀ t,f t ⬝ᵥ x=1 → ∃ i,∀ w∈P i,f t ⬝ᵥ w=0) :
    (univ.filter fun t => f t ⬝ᵥ x=1).card≤12 := by
  classical
  let U := univ.filter fun t => ¬∀ w∈W,f t ⬝ᵥ w=0
  let V := fun i : Fin 4 => univ.filter fun t => ¬∀ w∈P i,f t ⬝ᵥ w=0
  let Z := fun i : Fin 4 => U\V i
  have hsub (i : Fin 4) : V i⊆U := by
    intro t ht
    refine mem_filter.2 ⟨mem_univ _,?_⟩
    intro hv
    exact (mem_filter.1 ht).2 (fun w hw => hv w (hP i hw))
  have hZ (i : Fin 4) : (Z i).card≤3 := by
    change (U\V i).card≤3
    rw [card_sdiff_of_subset (hsub i)]
    have hU : U.card=13 := hW
    have hV : 10≤(V i).card := hcap i
    omega
  have hactive : (univ.filter fun t => f t ⬝ᵥ x=1)⊆univ.biUnion Z := by
    intro t ht
    have ha := (mem_filter.1 ht).2
    obtain ⟨i,hi⟩ := hcover t ha
    refine mem_biUnion.2 ⟨i,mem_univ _,mem_sdiff.2 ⟨?_,?_⟩⟩
    · refine mem_filter.2 ⟨mem_univ _,?_⟩
      intro hv
      exact zero_ne_one ((hv x hx).symm.trans ha)
    · intro hv
      exact (mem_filter.1 hv).2 hi
  calc
    (univ.filter fun t => f t ⬝ᵥ x=1).card ≤ (univ.biUnion Z).card := card_le_card hactive
    _ ≤ ∑ i : Fin 4,(Z i).card := card_biUnion_le
    _ ≤ ∑ i : Fin 4,3 := sum_le_sum (fun i _ => hZ i)
    _ = 12 := by simp

end Sl3Rank
#print axioms Sl3Rank.point_weight_le_twelve_of_four_pencils
