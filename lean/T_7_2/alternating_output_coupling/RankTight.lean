import T_7_2.normalized_residual_support.Minors
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.Tactic

open scoped BigOperators Matrix
namespace TanukiT72.AlternatingOutputCoupling
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem independent_columns_left_inverse {S : Type*} [Fintype S] [DecidableEq S]
    (B : Matrix (Fin 6) S F2) (hB : LinearIndependent F2 B.col) :
    ∃ L : Matrix S (Fin 6) F2, L*B = 1 := by
  classical
  have he : B.mulVecLin = Fintype.linearCombination F2 B.col := by
    apply LinearMap.ext
    intro v
    funext i
    simp only [Matrix.mulVecLin_apply, Matrix.mulVec, dotProduct,
      Fintype.linearCombination_apply, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul, Matrix.col_apply]
    apply Finset.sum_congr rfl
    intro j _
    exact mul_comm _ _
  have hi : Function.Injective B.mulVecLin := by
    rw [he]
    exact hB.fintypeLinearCombination_injective
  obtain ⟨g, hg⟩ := LinearMap.exists_leftInverse_of_injective B.mulVecLin
    (LinearMap.ker_eq_bot.mpr hi)
  refine ⟨LinearMap.toMatrix' g, ?_⟩
  have h := congrArg (fun f : (S → F2) →ₗ[F2] (S → F2) => LinearMap.toMatrix' f) hg
  have hm : LinearMap.toMatrix' B.mulVecLin = B := by
    ext i j
    simp [LinearMap.toMatrix'_apply, Matrix.mulVecLin_apply, Matrix.mulVec_single_one,
      Matrix.col_apply]
  simpa only [LinearMap.toMatrix'_comp, LinearMap.toMatrix'_id, hm] using h

theorem rank_tight_independent {S : Type*} [Fintype S]
    (B : Matrix (Fin 6) S F2) (C : Matrix S (Fin 6) F2)
    (ht : (B*C).rank = Fintype.card S) : LinearIndependent F2 B.col := by
  have h1 := Matrix.rank_mul_le_left B C
  have h2 := Matrix.rank_le_card_width B
  have hr : B.rank = Fintype.card S := by omega
  rw [linearIndependent_iff_card_eq_finrank_span]
  change Fintype.card S = Module.finrank F2 (Submodule.span F2 (Set.range B.col))
  rw [← Matrix.rank_eq_finrank_span_cols]
  exact hr.symm

theorem alternating_equal_factor_strict {S : Type*} [Fintype S]
    (B : Matrix (Fin 6) S F2) (C : Matrix S (Fin 6) F2)
    (halt : ∀ a : Residual.SmallVec, a ⬝ᵥ ((B*C) *ᵥ a) = 0)
    (hex : ∃ s : S, ∀ i : Fin 6, B i s = C s i) :
    (B*C).rank < Fintype.card S := by
  classical
  have hle := (Matrix.rank_mul_le_left B C).trans (Matrix.rank_le_card_width B)
  by_contra hn
  have ht : (B*C).rank = Fintype.card S := by omega
  obtain ⟨L,hL⟩ := independent_columns_left_inverse B (rank_tight_independent B C ht)
  obtain ⟨s0,hs0⟩ := hex
  let a : Residual.SmallVec := L s0
  have ha : a ᵥ* B = Pi.single s0 1 := by
    funext s
    have hh := congrFun (congrFun hL s0) s
    simpa only [Matrix.mul_apply, Matrix.vecMul, dotProduct, a, Matrix.one_apply,
      Pi.single_apply, eq_comm] using hh
  have hca : (C *ᵥ a) s0 = 1 := by
    calc
      _ = (a ᵥ* B) s0 := by
        simp only [Matrix.mulVec, Matrix.vecMul, dotProduct]
        apply Finset.sum_congr rfl
        intro i _
        rw [← hs0 i, mul_comm]
      _ = 1 := by rw [ha]; simp
  have hbad : a ⬝ᵥ ((B*C) *ᵥ a) = 1 := by
    rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, ha, single_one_dotProduct, hca]
  have hz := halt a
  rw [hbad] at hz
  exact one_ne_zero hz

#print axioms independent_columns_left_inverse
#print axioms rank_tight_independent
#print axioms alternating_equal_factor_strict
end
end TanukiT72.AlternatingOutputCoupling
