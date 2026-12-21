import sl3_F_2.rankone_group_projection_F2.LinearGroups

namespace Sl3Rank.AltThree.DoubleQuotient
open Matrix Finset
set_option maxHeartbeats 2200000
set_option maxRecDepth 100000

/-- Only the named groups receive relation rows; slots labelled none remain
completely free, including zero-AC and distinguished-product slots. -/
def partialIncidence {ι κ : Type*} [DecidableEq κ] (f : ι → Option κ) : Matrix κ ι F2 :=
  fun g t => if f t=some g then 1 else 0

theorem partialIncidence_rank {ι κ : Type*} [Fintype ι] [Fintype κ]
    [DecidableEq ι] [DecidableEq κ] (f : ι → Option κ)
    (hf : ∀ g,∃ t,f t=some g) : (partialIncidence f).rank=Fintype.card κ := by
  classical
  choose pick hp using hf
  let E : Matrix ι κ F2 := fun t g => if t=pick g then 1 else 0
  have hJE : partialIncidence f*E=1 := by
    ext g h
    change (∑ t : ι,(if f t=some g then (1:F2) else 0)*(if t=pick h then 1 else 0))=
      (if g=h then 1 else 0)
    simp [mul_ite,hp,eq_comm]
  apply le_antisymm (Matrix.rank_le_card_height _)
  have hh := Matrix.rank_mul_le_left (partialIncidence f) E
  rwa [hJE,Matrix.rank_one] at hh

/-- Disjoint nonempty zero-sum groups remove one possible span dimension
each. Unnamed slots are retained without any hypothesis. -/
theorem partial_group_span_bound {ι κ : Type*} [Fintype ι] [Fintype κ]
    [DecidableEq κ] {n : ℕ} (f : ι → Option κ) (hf : ∀ g,∃ t,f t=some g)
    (v : ι → Fin n → F2) (hz : ∀ g,∑ t∈univ.filter (fun t => f t=some g),v t=0) :
    Module.finrank F2 (Submodule.span F2 (Set.range v))+Fintype.card κ≤Fintype.card ι := by
  classical
  have hmul : GroupProjection.columns v*(partialIncidence f)ᵀ=0 := by
    ext i g
    have hh := congrFun (hz g) i
    change (∑ t : ι,v t i*(if f t=some g then 1 else 0))=0
    simpa only [Finset.sum_apply,Pi.zero_apply,Finset.sum_filter,mul_ite,mul_one,mul_zero] using hh
  have hh := Matrix.rank_add_rank_le_card_of_mul_eq_zero hmul
  rwa [Matrix.rank_transpose,partialIncidence_rank f hf,GroupProjection.columns_rank] at hh

end Sl3Rank.AltThree.DoubleQuotient
#print axioms Sl3Rank.AltThree.DoubleQuotient.partial_group_span_bound
