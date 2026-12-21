import sl3_F_2.alternating_three_rank5_F2.Main

namespace Sl3Rank.AltThree.GroupProjection
open Matrix Finset
set_option maxHeartbeats 1600000

/-- One disjoint indicator row for each group. -/
def incidence {ι κ : Type*} [DecidableEq κ] (f : ι → κ) : Matrix κ ι F2 :=
  fun g t => if f t=g then 1 else 0

theorem incidence_rank {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    (f : ι → κ) (hf : Function.Surjective f) : (incidence f).rank=Fintype.card κ := by
  classical
  let pick := Function.surjInv hf
  have hp (g : κ) : f (pick g)=g := Function.surjInv_eq hf g
  let E : Matrix ι κ F2 := fun t g => if t=pick g then 1 else 0
  have hJE : incidence f * E=1 := by
    ext g h
    change (∑ t : ι,(if f t=g then (1:F2) else 0)*(if t=pick h then 1 else 0))=(if g=h then 1 else 0)
    simp [mul_ite,hp,eq_comm]
  apply le_antisymm (Matrix.rank_le_card_height _)
  have hh := Matrix.rank_mul_le_left (incidence f) E
  rwa [hJE,Matrix.rank_one] at hh

/-- Independent group-indicator relations remove one possible span dimension
per group, even when the original product columns repeat. -/
theorem rank_le_of_group_sums_zero {ι κ γ : Type*} [Fintype ι] [Fintype κ]
    [Fintype γ] [DecidableEq κ] (f : ι → κ) (hf : Function.Surjective f)
    (F : Matrix γ ι F2) (hF : F * (incidence f)ᵀ=0) :
    F.rank+Fintype.card κ≤Fintype.card ι := by
  classical
  have hh := Matrix.rank_add_rank_le_card_of_mul_eq_zero hF
  rwa [Matrix.rank_transpose,incidence_rank f hf] at hh

end Sl3Rank.AltThree.GroupProjection
#print axioms Sl3Rank.AltThree.GroupProjection.incidence_rank
#print axioms Sl3Rank.AltThree.GroupProjection.rank_le_of_group_sums_zero
