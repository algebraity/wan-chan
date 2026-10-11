import T_6_2.all_nonzero_contraction_weights.Data
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.List.OfFn
import Mathlib.Algebra.BigOperators.Fin

open scoped BigOperators
namespace TanukiT62.AllContractionEvaluation
open UnitFirstForm AllContractionWeights
noncomputable section
set_option maxHeartbeats 0

def value (b : Bool) : F2 := if b then 1 else 0

theorem xor_is_addition : ∀ a b : Bool, value (Bool.xor a b) = value a + value b := by decide

theorem value_one_iff : ∀ b : Bool, value b = 1 ↔ b = true := by decide

theorem fold_is_sum (xs : List Bool) (start : Bool) :
    value (xs.foldl Bool.xor start) = value start + (xs.map value).sum := by
  induction xs generalizing start with
  | nil => simp only [List.foldl_nil,List.map_nil,List.sum_nil,add_zero]
  | cons x xs ih =>
    rw [List.foldl_cons,ih,xor_is_addition]
    simp [List.map_cons,List.sum_cons,add_assoc]

def selectedIndices (a : Fin 64) : List (Fin 6) :=
  (List.ofFn (fun i : Fin 6 => i)).filter (fun i => a.val.testBit i.val)

def selectedBits (b : Fin 6 → Bool) (a : Fin 64) : List Bool := (selectedIndices a).map b

def parity (b : Fin 6 → Bool) (a : Fin 64) : Bool := (selectedBits b a).foldl Bool.xor false

def wordBits (w : Fin 64) : Fin 6 → Bool := fun i => w.val.testBit i.val

theorem filter_sum {A : Type*} (xs : List A) (p : A → Bool) (f : A → F2) :
    ((xs.filter p).map f).sum = (xs.map (fun i => if p i then f i else 0)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => cases hp : p x <;> simp [hp,ih]

theorem parity_field (b : Fin 6 → Bool) (a : Fin 64) :
    value (parity b a) = linearEval (fun i => value (b i)) (mask a) := by
  unfold parity selectedBits selectedIndices
  rw [fold_is_sum]
  simp only [value, Bool.false_eq_true, ↓reduceIte, zero_add, List.map_map]
  rw [filter_sum, List.map_ofFn, Fin.sum_ofFn]
  unfold linearEval
  apply Finset.sum_congr rfl
  intro i _
  cases ha : a.val.testBit i.val <;> simp [mask,ha,value]

theorem parity_mask (w a : Fin 64) :
    value (parity (wordBits w) a) = linearEval (mask w) (mask a) :=
  parity_field (wordBits w) a

theorem parity_exact (w a : Fin 64) :
    parity (wordBits w) a = true ↔ linearEval (mask w) (mask a) = 1 := by
  rw [← parity_mask]
  exact (value_one_iff _).symm

theorem selected_indices_nonempty : ∀ a : Fin 64, a ≠ 0 → selectedIndices a ≠ [] := by decide

theorem selected_bits_nonempty (b : Fin 6 → Bool) (a : Fin 64) (ha : a ≠ 0) :
    selectedBits b a ≠ [] := by
  intro h
  exact selected_indices_nonempty a ha (List.map_eq_nil_iff.mp h)

#print axioms parity_field
#print axioms parity_exact
#print axioms selected_indices_nonempty
end
end TanukiT62.AllContractionEvaluation
