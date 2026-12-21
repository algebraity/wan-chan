import T_7_2.normalized_residual_support.Core

open scoped BigOperators
namespace TanukiT72.ResidualContraction
noncomputable section
set_option maxHeartbeats 0

def matrix (a : Residual.SmallVec) : Matrix (Fin 7) (Fin 6) F2 := fun k j =>
  ∑ i : Fin 6, a i * Residual.tensor i j k

theorem contraction_entries {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) (a : Residual.SmallVec) (k : Fin 7) (j : Fin 6) :
    matrix a k j = ∑ s : Fin r, Residual.linearEval (u s) a * v s j * w s k := by
  unfold Residual.coefficientExact at h
  simp only [matrix, Residual.linearEval]
  simp_rw [← h, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro s _
  apply Finset.sum_congr rfl
  intro i _
  ac_rfl

theorem contraction_rank_bound {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) (a : Residual.SmallVec) :
    (matrix a).rank ≤ Fintype.card {s : Fin r // Residual.linearEval (u s) a = 1} := by
  classical
  let S := {s : Fin r // Residual.linearEval (u s) a = 1}
  let C : Matrix (Fin 7) S F2 := fun k s => w s.val k
  let B : Matrix S (Fin 6) F2 := fun s j => v s.val j
  have hf : matrix a = C * B := by
    ext k j
    rw [contraction_entries u v w h, Matrix.mul_apply]
    have he : ∀ s : Fin r,
        Residual.linearEval (u s) a * v s j * w s k =
          if Residual.linearEval (u s) a = 1 then w s k * v s j else 0 := by
      intro s
      rcases Contraction.zero_or_one (Residual.linearEval (u s) a) with hz | ho
      · simp [hz]
      · simp [ho, mul_comm]
    simp_rw [he]
    rw [← Finset.sum_filter, ← Finset.sum_subtype_eq_sum_filter]
    simp [C, B, S]
  rw [hf]
  exact (Matrix.rank_mul_le_left C B).trans (Matrix.rank_le_card_width C)

def outputMatrix (q : Vec) : Matrix (Fin 6) (Fin 6) F2 := fun i j =>
  ∑ k : Fin 7, q k * Residual.tensor i j k

theorem output_entries {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) (q : Vec) (i j : Fin 6) :
    outputMatrix q i j = ∑ s : Fin r, TanukiT72.linearEval q (w s) * u s i * v s j := by
  unfold Residual.coefficientExact at h
  simp only [outputMatrix, TanukiT72.linearEval]
  simp_rw [← h, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro s _
  apply Finset.sum_congr rfl
  intro k _
  ac_rfl

theorem output_rank_bound {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) (q : Vec) :
    (outputMatrix q).rank ≤ Fintype.card {s : Fin r // TanukiT72.linearEval q (w s) = 1} := by
  classical
  let S := {s : Fin r // TanukiT72.linearEval q (w s) = 1}
  let C : Matrix (Fin 6) S F2 := fun i s => u s.val i
  let B : Matrix S (Fin 6) F2 := fun s j => v s.val j
  have hf : outputMatrix q = C * B := by
    ext i j
    rw [output_entries u v w h, Matrix.mul_apply]
    have he : ∀ s : Fin r,
        TanukiT72.linearEval q (w s) * u s i * v s j =
          if TanukiT72.linearEval q (w s) = 1 then u s i * v s j else 0 := by
      intro s
      rcases Contraction.zero_or_one (TanukiT72.linearEval q (w s)) with hz | ho
      · simp [hz]
      · simp [ho]
    simp_rw [he]
    rw [← Finset.sum_filter, ← Finset.sum_subtype_eq_sum_filter]
    simp [C, B, S]
  rw [hf]
  exact (Matrix.rank_mul_le_left C B).trans (Matrix.rank_le_card_width C)

theorem minor_rank_lower {nr nc n : Nat} (A : Matrix (Fin nr) (Fin nc) F2)
    (rows : Fin n → Fin nr) (cols : Fin n → Fin nc) (N : Matrix (Fin n) (Fin n) F2)
    (h : A.submatrix rows cols * N = 1) : n ≤ A.rank := by
  have hn : n ≤ (A.submatrix rows cols).rank := by
    calc
      n = (1 : Matrix (Fin n) (Fin n) F2).rank := by simp
      _ = (A.submatrix rows cols * N).rank := congrArg Matrix.rank h.symm
      _ ≤ (A.submatrix rows cols).rank := Matrix.rank_mul_le_left _ _
  exact hn.trans (Matrix.rank_submatrix_le A rows cols)

#print axioms contraction_entries
#print axioms contraction_rank_bound
#print axioms output_entries
#print axioms output_rank_bound
#print axioms minor_rank_lower
end
end TanukiT72.ResidualContraction
