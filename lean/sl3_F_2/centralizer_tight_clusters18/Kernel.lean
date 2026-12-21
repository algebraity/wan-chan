import Sl3Rank.LowerBound
import sl3_F_2.pencil_capacity18.Records

namespace Sl3Rank.Sl3
open Bits Matrix Sl3Rank.Sat
set_option maxHeartbeats 400000

/-- Executable parity check for membership in the ACTUAL contraction radical. -/
def kernel8 (x y : ℕ) : Bool := decide
  (∀ i : Fin 8, xorList (((List.range 8).filter (fun j => y.testBit j)).map
    (fun j => (contrRows x i).testBit j)) = false)

theorem kernel8_sound (x y : ℕ) (h : kernel8 x y = true) :
    vec 8 y ∈ radical tau (vec 8 x) := by
  have hf := of_decide_eq_true h
  rw [mem_radical,contract1_vec]
  funext i
  have hb := xorList_select 8 y (fun j => (contrRows x i).testBit j)
  rw [hf i] at hb
  change (∑ j : Fin 8, bitF (contrRows x i) j * bitF y j) = 0
  change (0 : F2) = ∑ j : Fin 8, bitF y j * bitF (contrRows x i) j at hb
  simpa only [mul_comm] using hb.symm

theorem plane_le_radical_of_kernel8 (x a b : ℕ)
    (ha : kernel8 x a = true) (hb : kernel8 x b = true) :
    plane (vec 8 a) (vec 8 b) ≤ radical tau (vec 8 x) := by
  apply Submodule.span_le.2
  intro v hv
  rcases hv with rfl | hv
  · exact kernel8_sound x a ha
  · rw [Set.mem_singleton_iff] at hv
    subst v
    exact kernel8_sound x b hb

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.kernel8_sound
