import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.DerivedDomainConstraints

namespace Sl3Rank.Sl3.Sem12OriginalRowXor
open Matrix Finset Bits

/-- The bits select the original listed rows in their unchanged order. -/
def maskedRawXor : ℕ → List ℕ → ℕ
  | _,[]=>0
  | mask,row::rest=>(if mask.testBit 0 then row else 0) ^^^ maskedRawXor (mask/2) rest

theorem original_zero_rows_masked_xor_zero (raw : List ℕ) (v : Fin 8 → F2)
    (hraw : ∀ row∈raw,v ⬝ᵥvec 8 row=0) (mask : ℕ) :
    v ⬝ᵥvec 8 (maskedRawXor mask raw)=0 := by
  induction raw generalizing mask with
  | nil=>rw [maskedRawXor,vec_zero,dotProduct_zero]
  | cons row rest ih=>
    rw [maskedRawXor,vec_xor,dotProduct_add]
    have hfirst : v ⬝ᵥvec 8 (if mask.testBit 0 then row else 0)=0 := by
      split_ifs
      · exact hraw row (List.mem_cons_self)
      · rw [vec_zero,dotProduct_zero]
    have hrest:=ih (fun r hr=>hraw r (List.mem_cons_of_mem row hr)) (mask/2)
    rw [hfirst,hrest,zero_add]

/-- A positive checked XOR identity yields the target zero evaluation on
the same full original vector, without a rank or elimination premise. -/
theorem zero_evaluation_of_positive_original_row_xor
    (raw : List ℕ) (v : Fin 8 → F2) (hraw : ∀ row∈raw,v ⬝ᵥvec 8 row=0)
    (mask target : ℕ) (h : maskedRawXor mask raw=target) : v ⬝ᵥvec 8 target=0 := by
  rw [← h]
  exact original_zero_rows_masked_xor_zero raw v hraw mask

end Sl3Rank.Sl3.Sem12OriginalRowXor
#print axioms Sl3Rank.Sl3.Sem12OriginalRowXor.original_zero_rows_masked_xor_zero
#print axioms Sl3Rank.Sl3.Sem12OriginalRowXor.zero_evaluation_of_positive_original_row_xor
