import T_7_2.normalized_residual_support.Minors
import T_7_2.encoding_semantics.BooleanField
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.List.OfFn
import Mathlib.Algebra.BigOperators.Fin

open scoped BigOperators
namespace TanukiT72.ResidualEvaluation
noncomputable section
set_option maxHeartbeats 0

def selectedIndices (n m : Nat) : List (Fin n) :=
  (List.ofFn (fun i : Fin n => i)).filter (fun i => m.testBit i.val)
def selectedBits {n : Nat} (b : Fin n → Bool) (m : Nat) : List Bool :=
  (selectedIndices n m).map b
def parity {n : Nat} (b : Fin n → Bool) (m : Nat) : Bool :=
  (selectedBits b m).foldl Bool.xor false

theorem filter_sum {A : Type*} (xs : List A) (p : A → Bool) (f : A → F2) :
    ((xs.filter p).map f).sum = (xs.map (fun i => if p i then f i else 0)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => cases hp : p x <;> simp [hp, ih]

theorem parity_field {n : Nat} (b : Fin n → Bool) (m : Nat) :
    BooleanField.value (parity b m) =
      ∑ i : Fin n, BooleanField.value (b i) * (if m.testBit i.val then 1 else 0) := by
  unfold parity selectedBits selectedIndices
  rw [BooleanField.fold_is_sum]
  simp only [BooleanField.value, Bool.false_eq_true, ↓reduceIte, zero_add, List.map_map]
  rw [filter_sum, List.map_ofFn, Fin.sum_ofFn]
  apply Finset.sum_congr rfl
  intro i _
  cases hm : m.testBit i.val <;> simp [hm, BooleanField.value]

theorem value_one_iff : ∀ b : Bool, BooleanField.value b = 1 ↔ b = true := by decide

theorem input_parity_exact (w : Fin 128) (m : Fin 63) :
    parity (fun i : Fin 6 => w.val.testBit i.val) (m.val + 1) = true ↔
      Residual.linearEval (Residual.projected (Masks.mask w))
        (ResidualContraction.inputMask (m.val + 1)) = 1 := by
  rw [← value_one_iff, parity_field]
  rfl

theorem output_parity_exact (w : Fin 128) (m : Fin 127) :
    parity (fun i : Fin 7 => w.val.testBit i.val) (m.val + 1) = true ↔
      TanukiT72.linearEval (ResidualContraction.outputMask (m.val + 1)) (Masks.mask w) = 1 := by
  rw [← value_one_iff, parity_field]
  unfold TanukiT72.linearEval ResidualContraction.outputMask Masks.mask
  simp only [BooleanField.value, mul_comm]

theorem input_indices_nonempty : ∀ m : Fin 63, selectedIndices 6 (m.val + 1) ≠ [] := by
  decide +kernel
theorem output_indices_nonempty : ∀ m : Fin 127, selectedIndices 7 (m.val + 1) ≠ [] := by
  decide +kernel

theorem selected_bits_nonempty {n : Nat} (b : Fin n → Bool) (m : Nat)
    (h : selectedIndices n m ≠ []) : selectedBits b m ≠ [] := by
  intro hn
  exact h (List.map_eq_nil_iff.mp hn)

#print axioms parity_field
#print axioms input_parity_exact
#print axioms output_parity_exact
#print axioms input_indices_nonempty
#print axioms output_indices_nonempty
end
end TanukiT72.ResidualEvaluation
