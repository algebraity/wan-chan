import T_6_2.all_nonzero_contraction_weights.Data

namespace TanukiT62.AllContractionWeights
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

def minorRows (m : Fin 63) (i : Fin (width m)) : Fin 6 :=
  ⟨(least m).val+i.val, by
    have hd := (least m).isLt
    have hi : i.val < 6-(least m).val := i.isLt
    omega⟩
def minorCols (m : Fin 63) (i : Fin (width m)) : Fin 6 :=
  ⟨i.val, by
    have hi : i.val < 6-(least m).val := i.isLt
    omega⟩
def minorInverse (m : Fin 63) : Matrix (Fin (width m)) (Fin (width m)) F2 :=
  fun i j => if (inverseColumns m (minorCols m j)).testBit i.val then 1 else 0

theorem minor_checked : ∀ m : Fin 63,
    (Contraction.matrix (mask (inputMask m))).submatrix (minorRows m) (minorCols m) *
      minorInverse m = 1 := by
  intro m
  fin_cases m <;> decide +kernel

theorem rank_lower (m : Fin 63) : width m ≤ (Contraction.matrix (mask (inputMask m))).rank :=
  Contraction.minor_rank_lower _ _ _ _ (minor_checked m)

#print axioms minor_checked
#print axioms rank_lower
end
end TanukiT62.AllContractionWeights
