import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Data.ZMod.Basic

open Polynomial Module
open scoped BigOperators

namespace TanukiC62

noncomputable section

abbrev F2 := ZMod 2
abbrev Vec := Fin 6 → F2

def modulus : Polynomial F2 := X ^ 6 - 1
abbrev QuotientType := AdjoinRoot modulus

theorem modulus_monic : modulus.Monic := Polynomial.monic_X_pow_sub_one (by decide)
theorem modulus_degree : modulus.natDegree = 6 := by
  simpa [modulus] using (Polynomial.natDegree_X_pow_sub_C (R := F2) (n := 6) (r := 1))

noncomputable def indexEquiv : Fin 6 ≃ Fin modulus.natDegree := finCongr modulus_degree.symm
noncomputable def basis : Basis (Fin 6) F2 (AdjoinRoot modulus) :=
  (AdjoinRoot.powerBasisAux' modulus_monic).reindex indexEquiv.symm

theorem basis_eq_power (i : Fin 6) : basis i = AdjoinRoot.root modulus ^ i.val := by
  simp only [basis, Basis.reindex_apply, Equiv.symm_symm,
    AdjoinRoot.powerBasisAux', Basis.coe_ofEquivFun, LinearEquiv.coe_symm_mk]
  rw [Finset.sum_eq_single (indexEquiv i)]
  · rw [Pi.single_eq_same, monomial_one_right_eq_X_pow,
      (AdjoinRoot.mk modulus).map_pow, AdjoinRoot.mk_X]
    rfl
  · intro j _ hj
    rw [← monomial_zero_right _, Pi.single_eq_of_ne hj]
  · intro h
    exact False.elim (h (Finset.mem_univ _))

noncomputable def coordinates : AdjoinRoot modulus ≃ₗ[F2] Vec := basis.equivFun
noncomputable def fromCoordinates : Vec ≃ₗ[F2] (AdjoinRoot modulus) := coordinates.symm

/-- The quotient relation is proved in the actual polynomial quotient. -/
theorem root_power_six : AdjoinRoot.root modulus ^ 6 = 1 := by
  have h : AdjoinRoot.mk modulus modulus = 0 := (AdjoinRoot.mk_self (f := modulus))
  simp only [modulus, map_sub, map_pow, AdjoinRoot.mk_X, map_one] at h
  exact sub_eq_zero.mp h

/-- Multiplication of the six genuine quotient basis elements is cyclic. -/
theorem basis_mul (i j : Fin 6) :
    basis i * basis j = basis ⟨(i.val + j.val) % 6, Nat.mod_lt _ (by decide)⟩ := by
  simp only [basis_eq_power]
  rw [← pow_add]
  exact pow_eq_pow_mod _ root_power_six

def tensor (i j k : Fin 6) : F2 := if (i.val + j.val) % 6 = k.val then 1 else 0

def convolution (a b : Vec) : Vec := fun k =>
  ∑ i : Fin 6, ∑ j : Fin 6, a i * b j * tensor i j k

def linearEval (u a : Vec) : F2 := ∑ i : Fin 6, u i * a i

def reconstructed {r : Nat} (u v w : Fin r → Vec) (a b : Vec) : Vec := fun k =>
  ∑ s : Fin r, linearEval (u s) a * linearEval (v s) b * w s k

def coefficientExact {r : Nat} (u v w : Fin r → Vec) : Prop :=
  ∀ i j k : Fin 6, (∑ s : Fin r, u s i * v s j * w s k) = tensor i j k

/-- All coefficient vectors multiply exactly as in the actual quotient. -/
theorem quotient_multiplication (a b : Vec) :
    coordinates (fromCoordinates a * fromCoordinates b) = convolution a b := by
  ext k
  change basis.equivFun (basis.equivFun.symm a * basis.equivFun.symm b) k = _
  simp_rw [Basis.equivFun_symm_apply, Finset.sum_mul, Finset.mul_sum,
    smul_mul_smul_comm, basis_mul]
  simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply,
    RingHom.id_apply, Basis.equivFun_self, smul_eq_mul]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  simp [convolution, tensor, Fin.ext_iff]

/-- Coefficient identities imply the ordinary bilinear algorithm on every input. -/
theorem coefficient_sound {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) (a b : Vec) :
    reconstructed u v w a b = convolution a b := by
  unfold coefficientExact at h
  ext k
  simp only [reconstructed, linearEval, convolution]
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  calc
    _ = ∑ j : Fin 6, a i * b j * (∑ s : Fin r, u s i * v s j * w s k) := by
      apply Finset.sum_congr rfl
      intro j _
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro s _
      ac_rfl
    _ = _ := by simp_rw [h]


/-- Ordinary bilinear agreement on all inputs implies every tensor equation. -/
theorem coefficient_complete {r : Nat} (u v w : Fin r → Vec)
    (h : ∀ a b : Vec, reconstructed u v w a b = convolution a b) :
    coefficientExact u v w := by
  intro i j k
  have hh := congrFun (h (Pi.single i 1) (Pi.single j 1)) k
  simpa [reconstructed, convolution, linearEval, Pi.single_apply,
    ite_mul, mul_ite] using hh


#print axioms root_power_six
#print axioms basis_mul
#print axioms quotient_multiplication
#print axioms coefficient_sound
#print axioms coefficient_complete

end

end TanukiC62
