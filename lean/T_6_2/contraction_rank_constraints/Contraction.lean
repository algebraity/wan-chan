import T_6_2.encoding_semantics.Quotient
import Mathlib.LinearAlgebra.Matrix.Rank

open scoped BigOperators

namespace TanukiT62.Contraction

noncomputable section

set_option maxHeartbeats 0

def matrix (a : Vec) : Matrix (Fin 6) (Fin 6) F2 := fun k j =>
  ∑ i : Fin 6, a i * tensor i j k

theorem zero_or_one : ∀ z : F2, z = 0 ∨ z = 1 := by decide

theorem contraction_entries {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) (a : Vec) (k j : Fin 6) :
    matrix a k j = ∑ s : Fin r, linearEval (u s) a * v s j * w s k := by
  unfold coefficientExact at h
  simp only [matrix, linearEval]
  simp_rw [← h, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro s _
  apply Finset.sum_congr rfl
  intro i _
  ac_rfl

/-- Every contraction has rank at most the number of active first-input forms. -/
theorem contraction_rank_bound {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) (a : Vec) :
    (matrix a).rank ≤ Fintype.card {s : Fin r // linearEval (u s) a = 1} := by
  classical
  let S := {s : Fin r // linearEval (u s) a = 1}
  let C : Matrix (Fin 6) S F2 := fun k s => w s.val k
  let B : Matrix S (Fin 6) F2 := fun s j => v s.val j
  have hf : matrix a = C * B := by
    ext k j
    rw [contraction_entries u v w h, Matrix.mul_apply]
    have he : ∀ s : Fin r,
        linearEval (u s) a * v s j * w s k =
          if linearEval (u s) a = 1 then w s k * v s j else 0 := by
      intro s
      rcases zero_or_one (linearEval (u s) a) with hz | ho
      · simp [hz]
      · simp [ho, mul_comm]
    simp_rw [he]
    rw [← Finset.sum_filter, ← Finset.sum_subtype_eq_sum_filter]
    simp [C, B, S]
  rw [hf]
  exact (Matrix.rank_mul_le_left C B).trans (Matrix.rank_le_card_width C)

/-- The contraction matrix is the matrix of quotient multiplication by a. -/
theorem mulVec_is_truncatedProduct (a b : Vec) : (matrix a).mulVec b = truncatedProduct a b := by
  ext k
  simp only [Matrix.mulVec, dotProduct, matrix, truncatedProduct]
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ac_rfl

/-- An explicitly invertible square minor is a lower-rank certificate. -/
theorem minor_rank_lower {n : Nat} (A : Matrix (Fin 6) (Fin 6) F2)
    (rows cols : Fin n → Fin 6) (N : Matrix (Fin n) (Fin n) F2)
    (h : A.submatrix rows cols * N = 1) : n ≤ A.rank := by
  have hn : n ≤ (A.submatrix rows cols).rank := by
    calc
      n = (1 : Matrix (Fin n) (Fin n) F2).rank := by simp
      _ = (A.submatrix rows cols * N).rank := congrArg Matrix.rank h.symm
      _ ≤ (A.submatrix rows cols).rank := Matrix.rank_mul_le_left _ _
  exact hn.trans (Matrix.rank_submatrix_le A rows cols)


#print axioms contraction_entries
#print axioms contraction_rank_bound
#print axioms mulVec_is_truncatedProduct
#print axioms minor_rank_lower

end

end TanukiT62.Contraction
