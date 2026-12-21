import T_7_2.rank_16_lower_bound.Injectivity

open scoped BigOperators
namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem pair_nonzero : ∀ c : Coordinates 2, c ≠ 0 ↔ c 0 ≠ 0 ∨ c 1 ≠ 0 := by decide
theorem changed_pair_nonzero : ∀ a b : F2,
    (a ≠ 0 ∨ a + b ≠ 0) ↔ (a ≠ 0 ∨ b ≠ 0) := by decide
theorem pair_point_count : ∀ a b : F2,
    (if a ≠ 0 then 1 else 0) + (if b ≠ 0 then 1 else 0) +
      (if a + b ≠ 0 then 1 else 0) = 2 * (if a ≠ 0 ∨ b ≠ 0 then 1 else 0) := by decide

theorem linear_eval_add (u a b : Vec) : linearEval u (a + b) = linearEval u a + linearEval u b := by
  simp [linearEval, mul_add, Finset.sum_add_distrib]

theorem plane_point_average {r bound : Nat} (B : Fin 2 → Vec) (u : Fin r → Vec)
    (lower : Fin 3 → Nat)
    (h0 : lower 0 ≤ Fintype.card {s : Fin r // linearEval (u s) (B 0) ≠ 0})
    (h1 : lower 1 ≤ Fintype.card {s : Fin r // linearEval (u s) (B 1) ≠ 0})
    (h2 : lower 2 ≤ Fintype.card {s : Fin r // linearEval (u s) (B 0 + B 1) ≠ 0})
    (hb : 2 * (bound - 1) < lower 0 + lower 1 + lower 2) : bound ≤ basisSupport B u := by
  classical
  have hs' : Fintype.card {s : Fin r // linearEval (u s) (B 0) ≠ 0} +
      Fintype.card {s : Fin r // linearEval (u s) (B 1) ≠ 0} +
      Fintype.card {s : Fin r // linearEval (u s) (B 0 + B 1) ≠ 0} = 2 * basisSupport B u := by
    simp only [basisSupport, coordinateSupport, card_as_sum]
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro s _
    simp only [linear_eval_add, pair_nonzero, formCoordinates]
    exact pair_point_count _ _
  have hl := Nat.add_le_add (Nat.add_le_add h0 h1) h2
  rw [hs'] at hl
  by_contra hn
  have hx : basisSupport B u ≤ bound - 1 := by omega
  have hm := Nat.mul_le_mul_left 2 hx
  omega

theorem slice_entries {n r : Nat} (R : Matrix (Fin n) (Fin 7) F2)
    (J : Matrix (Fin 7) (Fin n) F2) (a : Vec) (u v w : Fin r → Vec)
    (h : coefficientExact u v w) (k j : Fin n) :
    (R * Contraction.matrix a * J) k j = ∑ s : Fin r, linearEval (u s) a *
      (J.transpose.mulVec (v s)) j * (R.mulVec (w s)) k := by
  change (∑ p : Fin 7, (∑ o : Fin 7, R k o * Contraction.matrix a o p) * J p j) =
    ∑ s : Fin r, linearEval (u s) a * (∑ p : Fin 7, J p j * v s p) *
      (∑ o : Fin 7, R k o * w s o)
  simp_rw [Contraction.contraction_entries u v w h]
  simp only [Finset.sum_mul, Finset.mul_sum]
  conv_lhs =>
    rw [Finset.sum_comm]
    arg 2
    ext o
    rw [Finset.sum_comm]
  conv_lhs =>
    rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro s _
  apply Finset.sum_congr rfl
  intro p _
  apply Finset.sum_congr rfl
  intro o _
  ac_rfl

theorem square_zero_plane {n r : Nat} (B : Fin 2 → Vec)
    (R : Matrix (Fin n) (Fin 7) F2) (J : Matrix (Fin 7) (Fin n) F2)
    (N : Matrix (Fin n) (Fin n) F2) (hN : N * N = 0)
    (h0 : R * Contraction.matrix (B 0) * J = 1)
    (h1 : R * Contraction.matrix (B 1) * J = N)
    (u v w : Fin r → Vec) (h : coefficientExact u v w) :
    n + N.rank ≤ basisSupport B u := by
  have ha : ∀ k j : Fin n, (∑ s : Fin r, linearEval (u s) (B 0) *
      (J.transpose.mulVec (v s)) j * (R.mulVec (w s)) k) =
      (1 : Matrix (Fin n) (Fin n) F2) k j := by
    intro k j
    rw [← slice_entries R J _ _ _ _ h, h0]
  have hb : ∀ k j : Fin n, (∑ s : Fin r,
      (linearEval (u s) (B 0) + linearEval (u s) (B 1)) *
      (J.transpose.mulVec (v s)) j * (R.mulVec (w s)) k) = (1 + N) k j := by
    intro k j
    simp_rw [add_mul]
    rw [Finset.sum_add_distrib, ha, ← slice_entries R J _ _ _ _ h, h1]
    rfl
  have hp := TanukiT62.SquareZeroPencil.pencil_active_bound N hN
    (fun s => linearEval (u s) (B 0))
    (fun s => linearEval (u s) (B 0) + linearEval (u s) (B 1))
    (fun s => J.transpose.mulVec (v s)) (fun s => R.mulVec (w s)) ha hb
  simpa only [changed_pair_nonzero, basisSupport, coordinateSupport, pair_nonzero,
    formCoordinates] using hp

theorem reduced_minor_lower {n t : Nat} (N : Matrix (Fin n) (Fin n) F2)
    (rows cols : Fin t → Fin n) (inv : Matrix (Fin t) (Fin t) F2)
    (hi : N.submatrix rows cols * inv = 1) : t ≤ N.rank := by
  have ht : t ≤ (N.submatrix rows cols).rank := by
    calc
      t = (1 : Matrix (Fin t) (Fin t) F2).rank := by simp
      _ = (N.submatrix rows cols * inv).rank := congrArg Matrix.rank hi.symm
      _ ≤ (N.submatrix rows cols).rank := Matrix.rank_mul_le_left _ _
  exact ht.trans (Matrix.rank_submatrix_le N rows cols)

#print axioms plane_point_average
#print axioms slice_entries
#print axioms square_zero_plane
#print axioms reduced_minor_lower
end
end TanukiT72.InternalRank16
