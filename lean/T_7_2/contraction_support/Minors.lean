import T_7_2.contraction_support.Data
import Mathlib.Tactic.FinCases

namespace TanukiT72.Contraction
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def mask (m : Nat) : Vec := fun i => if m.testBit i.val then 1 else 0

def minorRows (c : ContractionData.RawMinorWitness) : Fin c.threshold → Fin 7 :=
  fun i => ⟨c.rows[i.val]!.mod 7, Nat.mod_lt _ (by decide)⟩
def minorColumns (c : ContractionData.RawMinorWitness) : Fin c.threshold → Fin 7 :=
  fun i => ⟨c.columns[i.val]!.mod 7, Nat.mod_lt _ (by decide)⟩
def minorInverse (c : ContractionData.RawMinorWitness) :
    Matrix (Fin c.threshold) (Fin c.threshold) F2 :=
  fun i j => if c.inverseRows[i.val]!.testBit j.val then 1 else 0

def inputWitness (m : Fin 127) := ContractionData.getInput (m.val + 1)
def outputWitness (m : Fin 127) := ContractionData.getOutput (m.val + 1)

theorem input_minor_inverse : ∀ m : Fin 127,
    (matrix (mask (m.val + 1))).submatrix (minorRows (inputWitness m))
      (minorColumns (inputWitness m)) * minorInverse (inputWitness m) = 1 := by
  intro m
  fin_cases m <;> decide +kernel

theorem output_minor_inverse : ∀ m : Fin 127,
    (outputMatrix (mask (m.val + 1))).submatrix (minorRows (outputWitness m))
      (minorColumns (outputWitness m)) * minorInverse (outputWitness m) = 1 := by
  intro m
  fin_cases m <;> decide +kernel

def leastSet (m : Nat) : Nat := (List.range 7).findIdx (fun i => m.testBit i)
def highestSet (m : Nat) : Nat := m.log2

theorem input_threshold : ∀ m : Fin 127,
    (inputWitness m).threshold = 7 - leastSet (m.val + 1) := by decide +kernel

theorem output_threshold : ∀ m : Fin 127,
    (outputWitness m).threshold = highestSet (m.val + 1) + 1 := by decide +kernel

theorem first_support {r : Nat} (u v w : Fin r → Vec) (h : coefficientExact u v w)
    (m : Fin 127) :
    7 - leastSet (m.val + 1) ≤
      Fintype.card {s : Fin r // linearEval (u s) (mask (m.val + 1)) = 1} := by
  rw [← input_threshold m]
  exact (minor_rank_lower _ _ _ _ (input_minor_inverse m)).trans
    (contraction_rank_bound u v w h (mask (m.val + 1)))

theorem second_support {r : Nat} (u v w : Fin r → Vec) (h : coefficientExact u v w)
    (m : Fin 127) :
    7 - leastSet (m.val + 1) ≤
      Fintype.card {s : Fin r // linearEval (v s) (mask (m.val + 1)) = 1} :=
  first_support v u w (swap_inputs u v w h) m

theorem output_support {r : Nat} (u v w : Fin r → Vec) (h : coefficientExact u v w)
    (m : Fin 127) :
    highestSet (m.val + 1) + 1 ≤
      Fintype.card {s : Fin r // linearEval (mask (m.val + 1)) (w s) = 1} := by
  rw [← output_threshold m]
  exact (minor_rank_lower _ _ _ _ (output_minor_inverse m)).trans
    (output_rank_bound u v w h (mask (m.val + 1)))

#print axioms input_minor_inverse
#print axioms output_minor_inverse
#print axioms input_threshold
#print axioms output_threshold
#print axioms first_support
#print axioms second_support
#print axioms output_support
end
end TanukiT72.Contraction
