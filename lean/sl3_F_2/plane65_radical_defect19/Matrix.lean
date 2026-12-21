import sl3_F_2.plane65_radical_defect19.Linear

namespace Sl3Rank
open Matrix LinearMap Module
set_option maxHeartbeats 400000

/-- Two-sided annihilation of a restricted matrix removes the ranks of both
restricted factor families from the number of columns in a factorization. -/
theorem matrix_radical_defect {K n m k : Type*} [Field K]
    [Fintype n] [Fintype m] [Fintype k] [DecidableEq n] [DecidableEq m]
    (B C : Matrix n m K) (L : Matrix k n K)
    (hleft : L * (B * Cᵀ) = 0) (hright : (B * Cᵀ) * Lᵀ = 0) :
    (B * Cᵀ).rank + (L * B).rank + (L * C).rank ≤ Fintype.card m := by
  have hBR : (L * B).mulVecLin.comp Cᵀ.mulVecLin = 0 := by
    rw [← Matrix.mulVecLin_mul,Matrix.mul_assoc,hleft]
    simp
  have hBCR : B.mulVecLin.comp (L * C)ᵀ.mulVecLin = 0 := by
    rw [← Matrix.mulVecLin_mul,Matrix.transpose_mul,← Matrix.mul_assoc,hright]
    simp
  have hsub : range (L * C)ᵀ.mulVecLin ≤ range Cᵀ.mulVecLin := by
    rw [Matrix.transpose_mul,Matrix.mulVecLin_mul]
    exact LinearMap.range_comp_le_range Lᵀ.mulVecLin Cᵀ.mulVecLin
  have h := linear_radical_defect B.mulVecLin Cᵀ.mulVecLin
    (L * B).mulVecLin (L * C)ᵀ.mulVecLin hBR hBCR hsub
  rw [← Matrix.mulVecLin_mul] at h
  change (B * Cᵀ).rank + (L * B).rank + (L * C)ᵀ.rank ≤ finrank K (m → K) at h
  simpa only [Matrix.rank_transpose,Module.finrank_pi,Module.finrank_self,mul_one] using h

end Sl3Rank
#print axioms Sl3Rank.matrix_radical_defect
