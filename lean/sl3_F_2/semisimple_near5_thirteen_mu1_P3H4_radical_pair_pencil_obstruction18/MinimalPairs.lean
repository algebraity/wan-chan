import sl3_F_2.minimal_pair_products18.Basic

namespace Sl3Rank.Decomp
open Matrix Finset
set_option maxHeartbeats 2200000
set_option maxRecDepth 100000
variable {ι₁ ι₂ ι₃ : Type*} [Fintype ι₁] [Fintype ι₂] [Fintype ι₃] {r : ℕ}

/-- In a minimal ordinary binary decomposition every family of full pair
products is linearly independent. This is stronger than pairwise distinctness
and follows by absorbing one term of any nonzero binary relation. -/
theorem pairColumns_linearIndependent_of_le_rank (D : Decomp ι₁ ι₂ ι₃ r)
    (hmin : r≤D.eval.rank) :
    LinearIndependent F2 (fun t => Matrix.vecMulVec (D.a t) (D.b t)) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro g hg t
  by_contra hgt
  have ht : g t=1 := by
    rcases F2.eq_zero_or_eq_one (g t) with h | h
    · exact False.elim (hgt h)
    · exact h
  let S : Finset (Fin r) := univ.filter fun u => g u=1
  have htS : t∈S := mem_filter.2 ⟨mem_univ _,ht⟩
  have hrel : ∀ i j,∑ u∈S,D.a u i*D.b u j=0 := by
    intro i j
    have hh := congrArg (fun M => M i j) hg
    simp only [Matrix.sum_apply,Matrix.smul_apply,Matrix.vecMulVec_apply,smul_eq_mul] at hh
    rw [show S=univ.filter (fun u => g u=1) from rfl,Finset.sum_filter]
    calc
      (∑ u,if g u=1 then D.a u i*D.b u j else 0)=
          ∑ u,g u*(D.a u i*D.b u j) := by
        apply Finset.sum_congr rfl
        intro u hu
        rcases F2.eq_zero_or_eq_one (g u) with h | h <;> simp [h]
      _ = 0 := hh
  have habs := Tensor3.hasRankLE_absorb (univ : Finset (Fin r)) S D.a D.b D.c
    (subset_univ _) t htS hrel
  have heval : (fun i j k => ∑ u∈(univ : Finset (Fin r)),D.a u i*D.b u j*D.c u k)=D.eval := by
    funext i j k
    simp [Decomp.eval]
  rw [heval] at habs
  have hr := Tensor3.rank_le_of_hasRankLE habs
  simp only [card_univ,Fintype.card_fin] at hr
  have htlt := t.isLt
  omega

theorem pair13Columns_linearIndependent_of_le_rank (D : Decomp ι₁ ι₂ ι₃ r)
    (hmin : r≤D.eval.rank) :
    LinearIndependent F2 (fun t => Matrix.vecMulVec (D.a t) (D.c t)) := by
  have hm : r≤D.swap23.eval.rank := by
    rw [Decomp.eval_swap23,Tensor3.rank_swap23]
    exact hmin
  exact D.swap23.pairColumns_linearIndependent_of_le_rank hm

theorem pair23Columns_linearIndependent_of_le_rank (D : Decomp ι₁ ι₂ ι₃ r)
    (hmin : r≤D.eval.rank) :
    LinearIndependent F2 (fun t => Matrix.vecMulVec (D.b t) (D.c t)) := by
  have hm : r≤D.swap12.swap23.eval.rank := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,Tensor3.rank_swap23,Tensor3.rank_swap12]
    exact hmin
  exact D.swap12.swap23.pairColumns_linearIndependent_of_le_rank hm

end Sl3Rank.Decomp
#print axioms Sl3Rank.Decomp.pairColumns_linearIndependent_of_le_rank
#print axioms Sl3Rank.Decomp.pair13Columns_linearIndependent_of_le_rank
#print axioms Sl3Rank.Decomp.pair23Columns_linearIndependent_of_le_rank
