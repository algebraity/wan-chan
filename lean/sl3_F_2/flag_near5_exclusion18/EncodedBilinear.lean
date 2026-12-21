import sl3_F_2.flag_near5_exclusion18.EncodedDomainStatistics
import sl3_F_2.flag_near5_exclusion18.TwoModeSeparator
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits Sl3.FlagFour.Finite.Leaves
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def mulVecCode7 (rows : Fin 7 → ℕ) (v : ℕ) : ℕ :=
 packBits 7 (fun i => dotBool 7 (rows ⟨i%7,by omega⟩) v)

theorem mulVecCode7_vec (rows : Fin 7 → ℕ) (v : ℕ) :
 vec 7 (mulVecCode7 rows v)=ofRows 7 rows*ᵥ vec 7 v := by
 funext i
 unfold vec mulVecCode7 bitF
 rw [testBit_packBits]
 simp only [decide_eq_true i.isLt,Bool.true_and,Nat.mod_eq_of_lt i.isLt]
 exact dotBool_value 7 (rows i) v

def bilinearCode7 (rows : Fin 7 → ℕ) (u v : ℕ) : Bool :=
 dotBool 7 u (mulVecCode7 rows v)

theorem bilinearCode7_zero (rows : Fin 7 → ℕ) (u v : ℕ) :
 bilinearCode7 rows u v=false ↔ vec 7 u ⬝ᵥ (ofRows 7 rows*ᵥ vec 7 v)=0 := by
 rw [bilinearCode7,dotBool_zero,mulVecCode7_vec]

/-- A checked literal row matrix can be reused for every full basis pair
appearing in a separator table, with no Boolean or field premise omitted. -/
theorem bilinearCode7_separator_zero (rows : Fin 7 → ℕ) (mask q u v : ℕ)
 (hr : ofRows 7 rows=separatorMatrix mask (vec 4 q))
 (hz : bilinearCode7 rows u v=false) :
 vec 7 u ⬝ᵥ (separatorMatrix mask (vec 4 q)*ᵥ vec 7 v)=0 := by
 rw [← hr]
 exact (bilinearCode7_zero rows u v).1 hz
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.mulVecCode7_vec
#print axioms Sl3Rank.BinaryMinor.bilinearCode7_separator_zero
