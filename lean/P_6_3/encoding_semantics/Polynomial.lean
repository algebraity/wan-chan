import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

open Polynomial Module
open scoped BigOperators
namespace TanukiP63
noncomputable section
set_option maxHeartbeats 0

abbrev F3 := ZMod 3
abbrev VecIn := Fin 6 → F3
abbrev VecOut := Fin 11 → F3
abbrev InputPoly := Polynomial.degreeLT F3 6
abbrev OutputPoly := Polynomial.degreeLT F3 11

def inputCoordinates : InputPoly ≃ₗ[F3] VecIn := Polynomial.degreeLTEquiv F3 6
def outputCoordinates : OutputPoly ≃ₗ[F3] VecOut := Polynomial.degreeLTEquiv F3 11

def inputPolynomial (a : VecIn) : Polynomial F3 := (inputCoordinates.symm a).val
def outputPolynomial (c : VecOut) : Polynomial F3 := (outputCoordinates.symm c).val

theorem inputPolynomial_eq_sum (a : VecIn) :
    inputPolynomial a = ∑ i : Fin 6, Polynomial.monomial i.val (a i) := rfl

theorem outputPolynomial_eq_sum (c : VecOut) :
    outputPolynomial c = ∑ k : Fin 11, Polynomial.monomial k.val (c k) := rfl

theorem inputPolynomial_injective : Function.Injective inputPolynomial := by
  intro a b h
  apply inputCoordinates.symm.injective
  exact Subtype.ext h

theorem outputPolynomial_injective : Function.Injective outputPolynomial := by
  intro a b h
  apply outputCoordinates.symm.injective
  exact Subtype.ext h

theorem product_mem_output (a b : VecIn) :
    inputPolynomial a * inputPolynomial b ∈ Polynomial.degreeLT F3 11 := by
  rw [inputPolynomial_eq_sum,inputPolynomial_eq_sum]
  simp_rw [Finset.sum_mul,Finset.mul_sum,Polynomial.monomial_mul_monomial]
  apply Submodule.sum_mem
  intro i _
  apply Submodule.sum_mem
  intro j _
  exact Polynomial.monomial_coe_mem_degreeLT ⟨i.val+j.val,by omega⟩ (a i*b j)

def actualProduct (a b : InputPoly) : OutputPoly :=
  ⟨a.val*b.val, by
    have ha : inputPolynomial (inputCoordinates a) = a.val :=
      congrArg Subtype.val (inputCoordinates.symm_apply_apply a)
    have hb : inputPolynomial (inputCoordinates b) = b.val :=
      congrArg Subtype.val (inputCoordinates.symm_apply_apply b)
    rw [← ha,← hb]
    exact product_mem_output _ _⟩

theorem actualProduct_add_left (a a' b : InputPoly) :
    actualProduct (a+a') b = actualProduct a b + actualProduct a' b := by
  apply Subtype.ext
  exact add_mul _ _ _

theorem actualProduct_add_right (a b b' : InputPoly) :
    actualProduct a (b+b') = actualProduct a b + actualProduct a b' := by
  apply Subtype.ext
  exact mul_add _ _ _

theorem actualProduct_smul_left (t : F3) (a b : InputPoly) :
    actualProduct (t • a) b = t • actualProduct a b := by
  apply Subtype.ext
  exact smul_mul_assoc _ _ _

theorem actualProduct_smul_right (t : F3) (a b : InputPoly) :
    actualProduct a (t • b) = t • actualProduct a b := by
  apply Subtype.ext
  exact mul_smul_comm _ _ _

def tensor (i j : Fin 6) (k : Fin 11) : F3 := if i.val+j.val=k.val then 1 else 0

def fullProduct (a b : VecIn) : VecOut := fun k =>
  ∑ i : Fin 6, ∑ j : Fin 6, a i*b j*tensor i j k

def linearEval (u a : VecIn) : F3 := ∑ i : Fin 6, u i*a i

def outputEval (h c : VecOut) : F3 := ∑ k : Fin 11, h k*c k

def reconstructed {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (a b : VecIn) : VecOut := fun k =>
  ∑ s : Fin r, linearEval (u s) a*linearEval (v s) b*w s k

def coefficientExact {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut) : Prop :=
  ∀ (i j : Fin 6) (k : Fin 11), (∑ s : Fin r, u s i*v s j*w s k)=tensor i j k

theorem polynomial_multiplication (a b : VecIn) :
    outputCoordinates ⟨inputPolynomial a*inputPolynomial b,product_mem_output a b⟩ = fullProduct a b := by
  ext k
  change (inputPolynomial a*inputPolynomial b).coeff k.val = _
  rw [inputPolynomial_eq_sum,inputPolynomial_eq_sum]
  simp_rw [Finset.sum_mul,Finset.mul_sum,Polynomial.monomial_mul_monomial,
    Polynomial.finsetSum_coeff,Polynomial.coeff_monomial]
  simp [fullProduct,tensor,mul_ite,eq_comm]

theorem fullProduct_polynomial (a b : VecIn) :
    outputPolynomial (fullProduct a b) = inputPolynomial a*inputPolynomial b := by
  rw [← polynomial_multiplication]
  exact congrArg Subtype.val (outputCoordinates.symm_apply_apply _)

theorem coefficient_sound {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (h : coefficientExact u v w) (a b : VecIn) :
    reconstructed u v w a b = fullProduct a b := by
  unfold coefficientExact at h
  ext k
  simp only [reconstructed,linearEval,fullProduct]
  simp_rw [Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  calc
    _ = ∑ j : Fin 6, a i*b j*(∑ s : Fin r,u s i*v s j*w s k) := by
      apply Finset.sum_congr rfl
      intro j _
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro s _
      ac_rfl
    _ = _ := by simp_rw [h]

theorem coefficient_complete {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (h : ∀ a b : VecIn, reconstructed u v w a b=fullProduct a b) : coefficientExact u v w := by
  intro i j k
  have hh := congrFun (h (Pi.single i 1) (Pi.single j 1)) k
  simpa [reconstructed,fullProduct,linearEval,Pi.single_apply,ite_mul,mul_ite] using hh

theorem genuine_polynomial_iff {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut) :
    (∀ a b : VecIn, outputPolynomial (reconstructed u v w a b)=inputPolynomial a*inputPolynomial b) ↔
      coefficientExact u v w := by
  constructor
  · intro h
    apply coefficient_complete
    intro a b
    apply outputPolynomial_injective
    exact (h a b).trans (fullProduct_polynomial a b).symm
  · intro h a b
    rw [coefficient_sound _ _ _ h,fullProduct_polynomial]

#print axioms product_mem_output
#print axioms polynomial_multiplication
#print axioms fullProduct_polynomial
#print axioms coefficient_sound
#print axioms coefficient_complete
#print axioms genuine_polynomial_iff
end
end TanukiP63
