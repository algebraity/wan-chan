import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.QuadraticImage

namespace Sl3Rank.AltThree.Sem12TightFour
open Matrix Finset Bits
set_option maxHeartbeats 3000000

def coefficientEvaluationCodes : Fin 6 → Fin 3 → ℕ :=
  ![![1,0,0],![2,0,0],![4,0,0],![3,1,2],![5,1,4],![6,2,4]]

theorem sigma_coefficients_from_points_checked : ∀ a b : Fin 8,∀ j : Fin 6,
    sigma (productVector (vec 3 a.val) (vec 3 b.val)) j=
      ∑ p : Fin 3,((vec 3 a.val ⬝ᵥvec 3 (coefficientEvaluationCodes j p))*
        (vec 3 b.val ⬝ᵥvec 3 (coefficientEvaluationCodes j p))) := by
  decide +kernel

/-- Homogeneous quadratic square and cross coefficients are separately
recovered from six original point-evaluation patterns. -/
theorem sigma_coefficients_from_points (a b : V3) (j : Fin 6) :
    sigma (productVector a b) j=
      ∑ p : Fin 3,((a ⬝ᵥvec 3 (coefficientEvaluationCodes j p))*
        (b ⬝ᵥvec 3 (coefficientEvaluationCodes j p))) := by
  obtain ⟨i,hi,rfl⟩:=Sl3.exists_vec 3 a
  obtain ⟨k,hk,rfl⟩:=Sl3.exists_vec 3 b
  exact sigma_coefficients_from_points_checked ⟨i,hi⟩ ⟨k,hk⟩ j

/-- Every full original output coordinate participates in the formal
coefficient relation; no output quotient or replacement factor is used. -/
theorem formal_quadratic_relation_of_original_diagonal
    {r m : ℕ} (a b : Fin r → V3) (C : Matrix (Fin m) (Fin r) F2)
    (hdiag : ∀ z : V3,∀ k : Fin m,
      ∑ t : Fin r,((a t ⬝ᵥz)*(b t ⬝ᵥz))*C k t=0) :
    quadraticColumns a b*Cᵀ=0 := by
  ext j k
  change (∑ t : Fin r,sigma (productVector (a t) (b t)) j*C k t)=0
  simp_rw [sigma_coefficients_from_points,Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_eq_zero (fun p _=>hdiag _ k)

theorem eight_full_columns_rank_le_six_of_original_diagonal
    {m : ℕ} (a b : Fin 8 → V3) (C : Matrix (Fin m) (Fin 8) F2)
    (hAlt : altSpace≤productSpan a b)
    (hdiag : ∀ z : V3,∀ k : Fin m,
      ∑ t : Fin 8,((a t ⬝ᵥz)*(b t ⬝ᵥz))*C k t=0) : C.rank≤6 :=
  eight_full_columns_rank_le_six a b C hAlt
    (formal_quadratic_relation_of_original_diagonal a b C hdiag)

end Sl3Rank.AltThree.Sem12TightFour
#print axioms Sl3Rank.AltThree.Sem12TightFour.sigma_coefficients_from_points_checked
#print axioms Sl3Rank.AltThree.Sem12TightFour.sigma_coefficients_from_points
#print axioms Sl3Rank.AltThree.Sem12TightFour.formal_quadratic_relation_of_original_diagonal
#print axioms Sl3Rank.AltThree.Sem12TightFour.eight_full_columns_rank_le_six_of_original_diagonal
