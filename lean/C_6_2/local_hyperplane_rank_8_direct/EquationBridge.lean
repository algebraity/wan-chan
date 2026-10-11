import Mathlib.Data.Matrix.Mul
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

-- Scratch draft requested by Agent 3. No production file is edited here.
namespace TanukiC62.HyperplaneEquation
open scoped BigOperators
section FieldRelations
variable {F I R S H C : Type*} [CommSemiring F]
variable [Fintype I] [Fintype R] [Fintype S] [Fintype H] [Fintype C]

theorem left_relation_equation
    (K : Matrix R H F) (G : Matrix H C F) (T : Matrix R C F)
    (q : R → F) (hT : T = K * G)
    (hq : ∀ s, ∑ r, q r * K r s = 0) (c : C) :
    (∑ r, q r * T r c) = 0 := by
  rw [hT]
  simp only [Matrix.mul_apply]
  simp_rw [Finset.mul_sum, ← mul_assoc]
  rw [Finset.sum_comm]
  simp_rw [← Finset.sum_mul, hq]
  simp

-- These are precisely the field coefficients represented by certificate masks.
def relationCoefficient (A : I → Matrix S C F) (q : I × R → F)
    (c : C) (r : R) (s : S) : F := ∑ i, q (i,r) * A i s c

theorem expand_slice_relation
    (A : I → Matrix S C F) (M : Matrix R S F) (q : I × R → F) (c : C) :
    (∑ i, ∑ r, q (i,r) * (M * A i) r c) =
    ∑ r, ∑ s, relationCoefficient A q c r s * M r s := by
  simp only [Matrix.mul_apply, relationCoefficient]
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro r hr
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro s hs
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i hi
  ring

theorem equation_linear_combination
    (E : I → S → F) (x : S → F) (a : I → F)
    (hE : ∀ i, ∑ s, E i s * x s = 0) :
    (∑ s, (∑ i, a i * E i s) * x s) = 0 := by
  simp_rw [Finset.sum_mul, mul_assoc]
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum, hE]
  simp
end FieldRelations

section BitMasks
abbrev F2 := ZMod 2
def boolValue (b : Bool) : F2 := if b then 1 else 0

theorem boolValue_xor : ∀ a b : Bool,
    boolValue (Bool.xor a b) = boolValue a + boolValue b := by decide

def maskCoefficient (mask i : Nat) : F2 := boolValue (mask.testBit i)

theorem maskCoefficient_xor (a b i : Nat) :
    maskCoefficient (Nat.xor a b) i = maskCoefficient a i + maskCoefficient b i := by
  unfold maskCoefficient
  rw [Nat.xor_eq, Nat.testBit_xor]
  exact boolValue_xor _ _

def maskEquation {n : Nat} (mask : Nat) (x : Fin n → F2) : F2 :=
  ∑ i, maskCoefficient mask i.val * x i

theorem maskEquation_xor {n : Nat} (a b : Nat) (x : Fin n → F2) :
    maskEquation (Nat.xor a b) x = maskEquation a x + maskEquation b x := by
  unfold maskEquation
  simp_rw [maskCoefficient_xor, add_mul]
  rw [Finset.sum_add_distrib]

theorem maskEquation_zero {n : Nat} (x : Fin n → F2) :
    maskEquation 0 x = 0 := by
  simp [maskEquation, maskCoefficient, boolValue]

theorem maskEquation_fold_xor {n : Nat} (ls : List Nat) (x : Fin n → F2) :
    maskEquation (ls.foldl Nat.xor 0) x =
      (ls.map (fun m => maskEquation m x)).sum := by
  have hfold : ∀ start,
      maskEquation (ls.foldl Nat.xor start) x =
      maskEquation start x + (ls.map (fun m => maskEquation m x)).sum := by
    induction ls with
    | nil => intro start; simp
    | cons m ms ih =>
      intro start
      rw [List.foldl_cons, ih, maskEquation_xor]
      simp [List.map_cons, List.sum_cons, add_assoc]
  simpa [maskEquation_zero] using hfold 0

theorem selected_mask_equations_vanish {n : Nat} (ls : List Nat)
    (x : Fin n → F2) (hzero : ∀ m ∈ ls, maskEquation m x = 0) :
    maskEquation (ls.foldl Nat.xor 0) x = 0 := by
  rw [maskEquation_fold_xor]
  apply List.sum_eq_zero
  intro y hy
  obtain ⟨m, hm, rfl⟩ := List.mem_map.mp hy
  exact hzero m hm
end BitMasks

#print axioms left_relation_equation
#print axioms expand_slice_relation
#print axioms equation_linear_combination
#print axioms maskCoefficient_xor
#print axioms selected_mask_equations_vanish
end TanukiC62.HyperplaneEquation
