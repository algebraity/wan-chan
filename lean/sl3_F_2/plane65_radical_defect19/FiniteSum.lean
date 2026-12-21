import sl3_F_2.plane65_radical_defect19.Matrix

namespace Sl3Rank
open Matrix
set_option maxHeartbeats 400000

def columnMatrix {K n t : Type*} (S : Finset t) (b : t → n → K) : Matrix n S K :=
  fun i s => b s i

theorem columnMatrix_mul_transpose {K n t : Type*} [CommSemiring K]
    (S : Finset t) (b c : t → n → K) :
    columnMatrix S b * (columnMatrix S c)ᵀ = ∑ s∈S, vecMulVec (b s) (c s) := by
  classical
  ext i j
  simp only [Matrix.mul_apply,Matrix.transpose_apply,columnMatrix,
    Matrix.sum_apply,Matrix.vecMulVec_apply]
  exact Finset.sum_coe_sort S (fun s => b s i*c s j)

theorem sum_radical_defect {K n t k : Type*} [Field K]
    [Fintype n] [Fintype k] [DecidableEq n]
    (S : Finset t) (b c : t → n → K) (L : Matrix k n K)
    (hleft : L * (∑ s∈S,vecMulVec (b s) (c s))=0)
    (hright : (∑ s∈S,vecMulVec (b s) (c s))*Lᵀ=0) :
    (∑ s∈S,vecMulVec (b s) (c s)).rank + (L*columnMatrix S b).rank +
      (L*columnMatrix S c).rank ≤ S.card := by
  classical
  have h := matrix_radical_defect (columnMatrix S b) (columnMatrix S c) L
    (by simpa only [columnMatrix_mul_transpose] using hleft)
    (by simpa only [columnMatrix_mul_transpose] using hright)
  simpa only [columnMatrix_mul_transpose,Fintype.card_coe] using h

end Sl3Rank
#print axioms Sl3Rank.sum_radical_defect
