import T_7_2.normalized_residual_support.Contraction
import T_7_2.normalized_residual_support.Data
import Mathlib.Tactic.FinCases

namespace TanukiT72.ResidualContraction
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def inputMask (m : Nat) : Residual.SmallVec := fun i => if m.testBit i.val then 1 else 0
def outputMask (m : Nat) : Vec := fun i => if m.testBit i.val then 1 else 0
def rows7 (c : ContractionData.RawMinorWitness) : Fin c.threshold → Fin 7 :=
  fun i => ⟨c.rows[i.val]! % 7, Nat.mod_lt _ (by decide)⟩
def rows6 (c : ContractionData.RawMinorWitness) : Fin c.threshold → Fin 6 :=
  fun i => ⟨c.rows[i.val]! % 6, Nat.mod_lt _ (by decide)⟩
def columns6 (c : ContractionData.RawMinorWitness) : Fin c.threshold → Fin 6 :=
  fun i => ⟨c.columns[i.val]! % 6, Nat.mod_lt _ (by decide)⟩
def inverse (c : ContractionData.RawMinorWitness) :
    Matrix (Fin c.threshold) (Fin c.threshold) F2 :=
  fun i j => if c.inverseRows[i.val]!.testBit j.val then 1 else 0
def inputWitness (m : Fin 63) := ResidualContractionData.getInput (m.val + 1)
def outputWitness (m : Fin 127) := ResidualContractionData.getOutput (m.val + 1)

theorem input_minor_inverse : ∀ m : Fin 63,
    (matrix (inputMask (m.val + 1))).submatrix (rows7 (inputWitness m))
      (columns6 (inputWitness m)) * inverse (inputWitness m) = 1 := by
  intro m
  fin_cases m <;> decide +kernel

theorem output_minor_inverse : ∀ m : Fin 127,
    (outputMatrix (outputMask (m.val + 1))).submatrix (rows6 (outputWitness m))
      (columns6 (outputWitness m)) * inverse (outputWitness m) = 1 := by
  intro m
  fin_cases m <;> decide +kernel

def leastSet (m : Nat) : Nat := (List.range 6).findIdx (fun i => m.testBit i)
def delta (m : Nat) : Bool :=
  Bool.xor (Bool.xor (Bool.xor (Bool.xor (Bool.xor
    (m.testBit 0) (m.testBit 3)) (m.testBit 4)) (m.testBit 5))
      (m.testBit 4 && m.testBit 5)) (m.testBit 2 && m.testBit 5)
def outputLower (m : Nat) : Nat :=
  if m.testBit 6 then 5 + (if delta m then 1 else 0) else m.log2 + 1

theorem input_threshold : ∀ m : Fin 63,
    (inputWitness m).threshold = min 6 (7 - leastSet (m.val + 1)) := by decide +kernel

theorem output_threshold : ∀ m : Fin 127,
    (outputWitness m).threshold = outputLower (m.val + 1) := by decide +kernel

theorem first_support {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) (m : Fin 63) :
    min 6 (7 - leastSet (m.val + 1)) ≤
      Fintype.card {s : Fin r // Residual.linearEval (u s) (inputMask (m.val + 1)) = 1} := by
  rw [← input_threshold m]
  exact (minor_rank_lower _ _ _ _ (input_minor_inverse m)).trans
    (contraction_rank_bound u v w h (inputMask (m.val + 1)))

theorem second_support {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) (m : Fin 63) :
    min 6 (7 - leastSet (m.val + 1)) ≤
      Fintype.card {s : Fin r // Residual.linearEval (v s) (inputMask (m.val + 1)) = 1} :=
  first_support v u w (Residual.swap_inputs u v w h) m

theorem output_support {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) (m : Fin 127) :
    outputLower (m.val + 1) ≤
      Fintype.card {s : Fin r // TanukiT72.linearEval (outputMask (m.val + 1)) (w s) = 1} := by
  rw [← output_threshold m]
  exact (minor_rank_lower _ _ _ _ (output_minor_inverse m)).trans
    (output_rank_bound u v w h (outputMask (m.val + 1)))

#print axioms input_minor_inverse
#print axioms output_minor_inverse
#print axioms input_threshold
#print axioms output_threshold
#print axioms first_support
#print axioms second_support
#print axioms output_support
end
end TanukiT72.ResidualContraction
