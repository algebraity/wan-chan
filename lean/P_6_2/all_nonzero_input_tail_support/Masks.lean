import P_6_2.nonzero_input_contraction_weights.Tail

open scoped BigOperators
namespace TanukiP62.AllInputTail
open InputContraction ThreeEvaluation Binary BooleanField
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def lowIndex : Fin 63 → Fin 6 := ![0,1,0,2,0,1,0,3,0,1,0,2,0,1,0,4,0,1,0,2,0,1,0,3,0,1,0,2,0,1,0,5,0,1,0,2,0,1,0,3,0,1,0,2,0,1,0,4,0,1,0,2,0,1,0,3,0,1,0,2,0,1,0]
def previous : Fin 63 → Fin 63 := ![0,0,1,0,3,3,5,0,7,7,9,7,11,11,13,0,15,15,17,15,19,19,21,15,23,23,25,23,27,27,29,0,31,31,33,31,35,35,37,31,39,39,41,39,43,43,45,31,47,47,49,47,51,51,53,47,55,55,57,55,59,59,61]
def nonsingleton : Fin 57 → Fin 63 := ![2,4,5,6,8,9,10,11,12,13,14,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62]
def auxiliaryIndex : Fin 63 → Fin 57 := ![0,0,0,0,1,2,3,0,4,5,6,7,8,9,10,0,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,0,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56]

def singleton (a : Fin 63) : Bool := decide (a.val + 1 = 2 ^ (lowIndex a).val)
def bitNat (mask coordinate : Nat) : Nat := (mask / 2 ^ coordinate) % 2
def point (a : Fin 63) : VecIn := fun i => (bitNat (a.val + 1) i.val : F2)
def prefixCount (a : Fin 63) : Nat :=
  bitNat (a.val+1) 0 + bitNat (a.val+1) 5 + (∑ i : Fin 6, bitNat (a.val+1) i.val) % 2

theorem point_nonzero : ∀ a : Fin 63, point a ≠ 0 := by
  unfold point bitNat
  decide +kernel

theorem singleton_point : ∀ a : Fin 63, singleton a = true → point a = Pi.single (lowIndex a) 1 := by
  unfold singleton point bitNat lowIndex
  decide +kernel

theorem previous_lt : ∀ a : Fin 63, singleton a = false → (previous a).val < a.val := by
  unfold singleton previous lowIndex
  decide +kernel

theorem point_step : ∀ a : Fin 63, singleton a = false →
    point a = point (previous a) + Pi.single (lowIndex a) 1 := by
  unfold singleton point bitNat lowIndex previous
  decide +kernel

theorem nonsingleton_false : ∀ g : Fin 57, singleton (nonsingleton g) = false := by
  unfold singleton lowIndex nonsingleton
  decide +kernel

theorem index_nonsingleton : ∀ g : Fin 57, auxiliaryIndex (nonsingleton g) = g := by
  unfold auxiliaryIndex nonsingleton
  decide +kernel

theorem nonsingleton_index : ∀ a : Fin 63, singleton a = false → nonsingleton (auxiliaryIndex a) = a := by
  unfold singleton lowIndex auxiliaryIndex nonsingleton
  decide +kernel

theorem prefix_count_exact : ∀ a : Fin 63, InputContraction.prefixActivity (point a) = prefixCount a := by
  unfold InputContraction.prefixActivity prefixCount point bitNat linearEval selected
  decide +kernel

theorem prefix_count_le (a : Fin 63) : prefixCount a ≤ 3 := by
  rw [← prefix_count_exact]
  exact InputContraction.prefix_activity_le _

#print axioms point_nonzero
#print axioms singleton_point
#print axioms previous_lt
#print axioms point_step
#print axioms prefix_count_exact
end
end TanukiP62.AllInputTail
