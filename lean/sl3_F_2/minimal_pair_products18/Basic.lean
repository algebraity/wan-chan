import Sl3Rank.Complement

namespace Sl3Rank.Decomp
open Matrix Finset
set_option maxHeartbeats 1000000
variable {ι₁ ι₂ ι₃ : Type*} [Fintype ι₁] [Fintype ι₂] [Fintype ι₃] {r : ℕ}

/-- A minimal binary decomposition has distinct pair products in its first two modes. -/
theorem pairColumns_injective_of_le_rank (D : Decomp ι₁ ι₂ ι₃ r)
    (hmin : r≤D.eval.rank) : Function.Injective (fun t => Matrix.vecMulVec (D.a t) (D.b t)) := by
  classical
  intro s t hpair
  by_contra hst
  have hrel : ∀ i j,∑ u∈({s,t} : Finset (Fin r)),D.a u i*D.b u j=0 := by
    intro i j
    rw [sum_pair hst]
    have heq := congrArg (fun M => M i j) hpair
    change D.a s i*D.b s j=D.a t i*D.b t j at heq
    rw [heq]
    exact F2.add_self _
  have h := Tensor3.hasRankLE_absorb (univ : Finset (Fin r)) {s,t} D.a D.b D.c
    (subset_univ _) s (by simp) hrel
  have hEval : (fun i j k => ∑ u∈(univ : Finset (Fin r)),D.a u i*D.b u j*D.c u k)=D.eval := by
    funext i j k
    simp [Decomp.eval]
  rw [hEval] at h
  have hb := Tensor3.rank_le_of_hasRankLE h
  simp only [card_univ,Fintype.card_fin] at hb
  have hs := s.isLt
  omega

theorem factors_pair_ne_of_le_rank (D : Decomp ι₁ ι₂ ι₃ r) (hmin : r≤D.eval.rank)
    {s t : Fin r} (hst : s≠t) : D.a s≠D.a t ∨ D.b s≠D.b t := by
  by_contra h
  push Not at h
  exact hst (D.pairColumns_injective_of_le_rank hmin (by change Matrix.vecMulVec (D.a s) (D.b s)=Matrix.vecMulVec (D.a t) (D.b t);rw [h.1,h.2]))

theorem factors_pair13_ne_of_le_rank (D : Decomp ι₁ ι₂ ι₃ r) (hmin : r≤D.eval.rank)
    {s t : Fin r} (hst : s≠t) : D.a s≠D.a t ∨ D.c s≠D.c t := by
  have hm : r≤D.swap23.eval.rank := by rw [Decomp.eval_swap23,Tensor3.rank_swap23];exact hmin
  exact D.swap23.factors_pair_ne_of_le_rank hm hst

theorem factors_pair23_ne_of_le_rank (D : Decomp ι₁ ι₂ ι₃ r) (hmin : r≤D.eval.rank)
    {s t : Fin r} (hst : s≠t) : D.b s≠D.b t ∨ D.c s≠D.c t := by
  have hm : r≤D.swap12.swap23.eval.rank := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,Tensor3.rank_swap23,Tensor3.rank_swap12];exact hmin
  exact D.swap12.swap23.factors_pair_ne_of_le_rank hm hst

end Sl3Rank.Decomp
#print axioms Sl3Rank.Decomp.factors_pair23_ne_of_le_rank
