import C_6_2.encoding_semantics.Quotient
import Mathlib.LinearAlgebra.Matrix.Rank

open scoped BigOperators

namespace TanukiC62.LocalGeneric

noncomputable section

set_option maxHeartbeats 0

abbrev Vector (n : Nat) := Fin n → F2
abbrev Tensor (na nb nc : Nat) := Fin na → Fin nb → Fin nc → F2

def evaluate {n : Nat} (u a : Vector n) : F2 := ∑ i : Fin n, u i * a i

def Exact {na nb nc r : Nat} (t : Tensor na nb nc)
    (u : Fin r → Vector na) (v : Fin r → Vector nb) (w : Fin r → Vector nc) : Prop :=
  ∀ i j k, (∑ s : Fin r, u s i * v s j * w s k) = t i j k

def matrix {na nb nc : Nat} (t : Tensor na nb nc) (a : Vector na) :
    Matrix (Fin nc) (Fin nb) F2 := fun k j => ∑ i : Fin na, a i * t i j k

theorem zero_or_one : ∀ z : F2, z = 0 ∨ z = 1 := by decide

theorem entries {na nb nc r : Nat} (t : Tensor na nb nc)
    (u : Fin r → Vector na) (v : Fin r → Vector nb) (w : Fin r → Vector nc)
    (h : Exact t u v w) (a : Vector na) (k : Fin nc) (j : Fin nb) :
    matrix t a k j = ∑ s : Fin r, evaluate (u s) a * v s j * w s k := by
  unfold Exact at h
  simp only [matrix, evaluate]
  simp_rw [← h, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro s _
  apply Finset.sum_congr rfl
  intro i _
  ac_rfl

theorem active_rank_bound {na nb nc r : Nat} (t : Tensor na nb nc)
    (u : Fin r → Vector na) (v : Fin r → Vector nb) (w : Fin r → Vector nc)
    (h : Exact t u v w) (a : Vector na) :
    (matrix t a).rank ≤ Fintype.card {s : Fin r // evaluate (u s) a = 1} := by
  classical
  let S := {s : Fin r // evaluate (u s) a = 1}
  let C : Matrix (Fin nc) S F2 := fun k s => w s.val k
  let B : Matrix S (Fin nb) F2 := fun s j => v s.val j
  have hf : matrix t a = C * B := by
    ext k j
    rw [entries t u v w h, Matrix.mul_apply]
    have he : ∀ s : Fin r,
        evaluate (u s) a * v s j * w s k =
          if evaluate (u s) a = 1 then w s k * v s j else 0 := by
      intro s
      rcases zero_or_one (evaluate (u s) a) with hz | ho
      · simp [hz]
      · simp [ho, mul_comm]
    simp_rw [he]
    rw [← Finset.sum_filter, ← Finset.sum_subtype_eq_sum_filter]
    simp [C, B, S]
  rw [hf]
  exact (Matrix.rank_mul_le_left C B).trans (Matrix.rank_le_card_width C)

theorem minor_lower {nb nc n : Nat} (A : Matrix (Fin nc) (Fin nb) F2)
    (rows : Fin n → Fin nc) (cols : Fin n → Fin nb)
    (N : Matrix (Fin n) (Fin n) F2) (h : A.submatrix rows cols * N = 1) : n ≤ A.rank := by
  have hn : n ≤ (A.submatrix rows cols).rank := by
    calc
      n = (1 : Matrix (Fin n) (Fin n) F2).rank := by simp
      _ = (A.submatrix rows cols * N).rank := congrArg Matrix.rank h.symm
      _ ≤ (A.submatrix rows cols).rank := Matrix.rank_mul_le_left _ _
  exact hn.trans (Matrix.rank_submatrix_le A rows cols)

#print axioms active_rank_bound
#print axioms minor_lower

end

end TanukiC62.LocalGeneric
