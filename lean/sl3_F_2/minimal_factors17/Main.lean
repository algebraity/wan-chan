import Sl3Rank.FlagFloor

namespace Sl3Rank

namespace Decomp

variable {ι₁ ι₂ ι₃ : Type*} [Fintype ι₁] [Fintype ι₂] [Fintype ι₃] {r : ℕ}

theorem nonzero_of_le_rank (D : Decomp ι₁ ι₂ ι₃ r) (hmin : r ≤ D.eval.rank)
    (t : Fin r) : D.a t ≠ 0 ∧ D.b t ≠ 0 ∧ D.c t ≠ 0 := by
  classical
  have hnot : ¬ (D.a t = 0 ∨ D.b t = 0 ∨ D.c t = 0) := by
    intro hzero
    have hle := Tensor3.rank_le_of_hasRankLE
      (Tensor3.hasRankLE_of_vanish D (Finset.univ.erase t) (by
        intro s hs
        have hst : s = t := by simpa using hs
        subst s
        exact hzero))
    have hcard : (Finset.univ.erase t).card = r - 1 := by simp
    rw [hcard] at hle
    have ht := t.isLt
    omega
  simpa only [not_or] using hnot

end Decomp

namespace Sl3

theorem rawFam_ne_zero17 (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17)
    (hD : D.eval = T) (m : Fin 3) (t : Fin 17) : rawFam D m t ≠ 0 := by
  have hmin : 17 ≤ D.eval.rank := hD ▸ rank_T_ge_17
  have hnz := D.nonzero_of_le_rank hmin t
  fin_cases m
  · exact hnz.1
  · exact hnz.2.1
  · exact hnz.2.2

end Sl3
end Sl3Rank
