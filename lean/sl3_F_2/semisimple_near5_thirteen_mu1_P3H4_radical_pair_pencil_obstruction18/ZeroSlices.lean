import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.MinimalPairs

namespace Sl3Rank.Decomp
open Matrix Finset
set_option maxHeartbeats 2200000
set_option maxRecDepth 100000
variable {ι₁ ι₂ ι₃ : Type*} [Fintype ι₁] [Fintype ι₂] [Fintype ι₃] {r : ℕ}

/-- A zero contraction of a minimal ordinary decomposition makes each
original third factor vanish at that input. No individual term is replaced. -/
theorem third_factors_vanish_of_zero_contraction_of_minimal (D : Decomp ι₁ ι₂ ι₃ r)
    (hmin : r≤D.eval.rank) (z : ι₃ → F2) (hz : D.eval.contract3 z=0) :
    ∀ t,D.c t ⬝ᵥ z=0 := by
  have hsum := D.contract3_eval z
  rw [hz] at hsum
  exact (Fintype.linearIndependent_iff.1 (D.pairColumns_linearIndependent_of_le_rank hmin))
    (fun t => D.c t ⬝ᵥ z) hsum.symm

theorem first_factors_vanish_of_zero_contraction_of_minimal (D : Decomp ι₁ ι₂ ι₃ r)
    (hmin : r≤D.eval.rank) (x : ι₁ → F2) (hx : D.eval.contract1 x=0) :
    ∀ t,D.a t ⬝ᵥ x=0 := by
  have hsum := D.contract1_eval x
  rw [hx] at hsum
  exact (Fintype.linearIndependent_iff.1 (D.pair23Columns_linearIndependent_of_le_rank hmin))
    (fun t => D.a t ⬝ᵥ x) hsum.symm

theorem second_factors_vanish_of_zero_contraction_of_minimal (D : Decomp ι₁ ι₂ ι₃ r)
    (hmin : r≤D.eval.rank) (y : ι₂ → F2) (hy : D.eval.contract2 y=0) :
    ∀ t,D.b t ⬝ᵥ y=0 := by
  have hm : r≤D.swap12.eval.rank := by
    rw [Decomp.eval_swap12,Tensor3.rank_swap12]
    exact hmin
  have hz : D.swap12.eval.contract1 y=0 := by
    rw [Decomp.eval_swap12]
    exact hy
  exact D.swap12.first_factors_vanish_of_zero_contraction_of_minimal hm y hz

end Sl3Rank.Decomp
#print axioms Sl3Rank.Decomp.third_factors_vanish_of_zero_contraction_of_minimal
#print axioms Sl3Rank.Decomp.first_factors_vanish_of_zero_contraction_of_minimal
#print axioms Sl3Rank.Decomp.second_factors_vanish_of_zero_contraction_of_minimal
