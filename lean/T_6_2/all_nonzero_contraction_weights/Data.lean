import T_6_2.unit_first_form_normalization.Unit
import T_6_2.monomial_slot_weights.Weights

namespace TanukiT62.AllContractionWeights
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

def inputMask (m : Fin 63) : Fin 64 := ⟨m.val+1, by have hh := m.isLt; omega⟩
def least : Fin 63 → Fin 6 := ![0,1,0,2,0,1,0,3,0,1,0,2,0,1,0,4,0,1,0,2,0,1,0,3,0,1,0,2,0,1,0,5,0,1,0,2,0,1,0,3,0,1,0,2,0,1,0,4,0,1,0,2,0,1,0,3,0,1,0,2,0,1,0]
def highest : Fin 63 → Fin 6 := ![0,1,1,2,2,2,2,3,3,3,3,3,3,3,3,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5]
def width (m : Fin 63) : Nat := 6-(least m).val
def reversed : Fin 63 → Fin 63 := ![31,15,47,7,39,23,55,3,35,19,51,11,43,27,59,1,33,17,49,9,41,25,57,5,37,21,53,13,45,29,61,0,32,16,48,8,40,24,56,4,36,20,52,12,44,28,60,2,34,18,50,10,42,26,58,6,38,22,54,14,46,30,62]
def inverseColumns : Fin 63 → Fin 6 → Nat := ![![1,2,4,8,16,32],![1,2,4,8,16,0],![63,62,60,56,48,32],![1,2,4,8,0,0],![21,42,20,40,16,32],![31,30,28,24,16,0],![27,54,44,24,48,32],![1,2,4,0,0,0],![9,18,36,8,16,32],![21,10,20,8,16,0],![23,46,28,56,48,32],![15,14,12,8,0,0],![29,58,52,40,16,32],![27,22,12,24,16,0],![51,38,12,24,48,32],![1,2,0,0,0,0],![17,34,4,8,16,32],![9,18,4,8,16,0],![47,30,60,56,48,32],![5,10,4,8,0,0],![5,10,20,40,16,32],![23,14,28,24,16,0],![11,22,44,24,48,32],![7,6,4,0,0,0],![25,50,36,8,16,32],![29,26,20,8,16,0],![7,14,28,56,48,32],![11,6,12,8,0,0],![13,26,52,40,16,32],![19,6,12,24,16,0],![35,6,12,24,48,32],![1,0,0,0,0,0],![33,2,4,8,16,32],![17,2,4,8,16,0],![31,62,60,56,48,32],![9,2,4,8,0,0],![53,42,20,40,16,32],![15,30,28,24,16,0],![59,54,44,24,48,32],![5,2,4,0,0,0],![41,18,36,8,16,32],![5,10,20,8,16,0],![55,46,28,56,48,32],![7,14,12,8,0,0],![61,58,52,40,16,32],![11,22,12,24,16,0],![19,38,12,24,48,32],![3,2,0,0,0,0],![49,34,4,8,16,32],![25,18,4,8,16,0],![15,30,60,56,48,32],![13,10,4,8,0,0],![37,10,20,40,16,32],![7,14,28,24,16,0],![43,22,44,24,48,32],![3,6,4,0,0,0],![57,50,36,8,16,32],![13,26,20,8,16,0],![39,14,28,56,48,32],![3,6,12,8,0,0],![45,26,52,40,16,32],![3,6,12,24,16,0],![3,6,12,24,48,32]]

theorem inputMask_nonzero : ∀ m : Fin 63, inputMask m ≠ 0 := by decide

theorem inputMask_exhaustive : ∀ a : Fin 64, a ≠ 0 → ∃ m : Fin 63, inputMask m = a := by decide

theorem least_correct : ∀ m : Fin 63,
    mask (inputMask m) (least m) = 1 ∧
      ∀ i : Fin 6, i.val < (least m).val → mask (inputMask m) i = 0 := by decide +kernel

theorem highest_correct : ∀ m : Fin 63,
    mask (inputMask m) (highest m) = 1 ∧
      ∀ i : Fin 6, (highest m).val < i.val → mask (inputMask m) i = 0 := by decide +kernel

theorem reversal_coordinates : ∀ (m : Fin 63) (i : Fin 6),
    mask (inputMask (reversed m)) i = mask (inputMask m) (MonomialWeights.rev i) := by decide +kernel

theorem reversal_width : ∀ m : Fin 63, width (reversed m) = (highest m).val+1 := by decide

#print axioms inputMask_exhaustive
#print axioms least_correct
#print axioms highest_correct
#print axioms reversal_coordinates
end
end TanukiT62.AllContractionWeights
