import T_7_2.ordinary_pair_transformations.BasisChanges

namespace TanukiT72.PairTransformations
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem independent_cols_iff_rank_two (B : Matrix (Fin 7) (Fin 2) F2) :
    LinearIndependent F2 B.col ↔ B.rank = 2 := by
  rw [linearIndependent_iff_card_eq_finrank_span, Matrix.rank_eq_finrank_span_cols]
  simp only [Fintype.card_fin, eq_comm]
  rfl

theorem rank_two_of_independent (B C : Matrix (Fin 7) (Fin 2) F2)
    (hB : LinearIndependent F2 B.col) (hC : LinearIndependent F2 C.col) :
    (B*C.transpose).rank = 2 := by
  obtain ⟨L,hL⟩ := column_left_inverse B hB
  obtain ⟨R,hR⟩ := column_left_inverse C hC
  have hRt : C.transpose*R.transpose = 1 := by
    simpa only [Matrix.transpose_mul, Matrix.transpose_one] using congrArg Matrix.transpose hR
  have hI : (L*(B*C.transpose))*R.transpose = 1 := by
    calc
      _ = (L*B)*(C.transpose*R.transpose) := by simp only [Matrix.mul_assoc]
      _ = 1 := by rw [hL,hRt]; simp
  have hlo := (Matrix.rank_mul_le_left (L*(B*C.transpose)) R.transpose).trans
    (Matrix.rank_mul_le_right L (B*C.transpose))
  rw [hI] at hlo
  have hhi := (Matrix.rank_mul_le_left B C.transpose).trans (Matrix.rank_le_width B)
  have hi : (1 : Matrix (Fin 2) (Fin 2) F2).rank = 2 := by simp
  rw [hi] at hlo
  omega

theorem dependent_rank_lt_two (B C : Matrix (Fin 7) (Fin 2) F2)
    (h : ¬ LinearIndependent F2 B.col ∨ ¬ LinearIndependent F2 C.col) :
    (B*C.transpose).rank < 2 := by
  rcases h with h | h
  · have hn : B.rank ≠ 2 := fun hh => h ((independent_cols_iff_rank_two B).mpr hh)
    have hhi := Matrix.rank_le_width B
    have hr := Matrix.rank_mul_le_left B C.transpose
    omega
  · have hn : C.rank ≠ 2 := fun hh => h ((independent_cols_iff_rank_two C).mpr hh)
    have hhi := Matrix.rank_le_width C
    have hr := Matrix.rank_mul_le_right B C.transpose
    rw [Matrix.rank_transpose] at hr
    omega

theorem dependent_pair_shortening (slot : Slot) (a : Vec)
    (B C : Matrix (Fin 7) (Fin 2) F2)
    (h : ¬ LinearIndependent F2 B.col ∨ ¬ LinearIndependent F2 C.col) :
    ∃ new : List (Vec × Vec), new.length < 2 ∧
      Equivalent (fixedGroup slot a (columnPairs B C)) (fixedGroup slot a new) := by
  obtain ⟨new,hlen,he⟩ := fixed_group_compression slot a (columnPairs B C)
  have hr : (pairMatrix (columnPairs B C)).rank < 2 := by
    rw [column_pairs_matrix]
    exact dependent_rank_lt_two B C h
  exact ⟨new, by omega, he⟩

#print axioms rank_two_of_independent
#print axioms dependent_rank_lt_two
#print axioms dependent_pair_shortening
end
end TanukiT72.PairTransformations
