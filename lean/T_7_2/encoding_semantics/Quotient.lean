import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Data.ZMod.Basic

open Polynomial Module
open scoped BigOperators

namespace TanukiT72

noncomputable section

abbrev F2 := ZMod 2
abbrev Vec := Fin 7 → F2

def modulus : Polynomial F2 := X ^ 7
abbrev QuotientType := AdjoinRoot modulus

theorem modulus_monic : modulus.Monic := Polynomial.monic_X_pow 7
theorem modulus_degree : modulus.natDegree = 7 := by
  simp [modulus]

noncomputable def indexEquiv : Fin 7 ≃ Fin modulus.natDegree :=
  finCongr modulus_degree.symm
noncomputable def basis : Basis (Fin 7) F2 (AdjoinRoot modulus) :=
  (AdjoinRoot.powerBasisAux' modulus_monic).reindex indexEquiv.symm

theorem basis_eq_power (i : Fin 7) : basis i = AdjoinRoot.root modulus ^ i.val := by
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

/-- The nilpotent relation in the genuine polynomial quotient. -/
theorem root_power_seven : AdjoinRoot.root modulus ^ 7 = 0 := by
  have h : AdjoinRoot.mk modulus modulus = 0 := AdjoinRoot.mk_self (f := modulus)
  change AdjoinRoot.mk modulus (X ^ 7) = 0 at h
  rw [(AdjoinRoot.mk modulus).map_pow, AdjoinRoot.mk_X] at h
  exact h

/-- Basis products of degree at least seven vanish, rather than wrap around. -/
theorem basis_mul (i j : Fin 7) :
    basis i * basis j =
      if h : i.val + j.val < 7 then basis ⟨i.val + j.val, h⟩ else 0 := by
  rw [basis_eq_power, basis_eq_power, ← pow_add]
  split_ifs with h
  · rw [basis_eq_power]
  · have h7 : 7 ≤ i.val + j.val := by omega
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le h7
    rw [hm, pow_add, root_power_seven, zero_mul]

def tensor (i j k : Fin 7) : F2 := if i.val + j.val = k.val then 1 else 0

def truncatedProduct (a b : Vec) : Vec := fun k =>
  ∑ i : Fin 7, ∑ j : Fin 7, a i * b j * tensor i j k

def linearEval (u a : Vec) : F2 := ∑ i : Fin 7, u i * a i

def reconstructed {r : Nat} (u v w : Fin r → Vec) (a b : Vec) : Vec := fun k =>
  ∑ s : Fin r, linearEval (u s) a * linearEval (v s) b * w s k

def coefficientExact {r : Nat} (u v w : Fin r → Vec) : Prop :=
  ∀ i j k : Fin 7, (∑ s : Fin r, u s i * v s j * w s k) = tensor i j k

theorem basis_mul_coordinates (i j k : Fin 7) :
    coordinates (basis i * basis j) k = tensor i j k := by
  rw [basis_mul]
  split_ifs with h
  · simp [coordinates, Basis.equivFun_self, tensor, Fin.ext_iff, eq_comm]
  · have hne : i.val + j.val ≠ k.val := by
      intro he
      have hk := k.isLt
      omega
    simp [coordinates, tensor, hne]

/-- The tensor computes multiplication in the actual quotient on every input. -/
theorem quotient_multiplication (a b : Vec) :
    coordinates (fromCoordinates a * fromCoordinates b) = truncatedProduct a b := by
  ext k
  change coordinates (basis.equivFun.symm a * basis.equivFun.symm b) k = _
  simp_rw [Basis.equivFun_symm_apply, Finset.sum_mul, Finset.mul_sum,
    smul_mul_smul_comm]
  simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply,
    smul_eq_mul]
  simp_rw [basis_mul_coordinates]
  rfl

theorem coefficient_sound {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) (a b : Vec) :
    reconstructed u v w a b = truncatedProduct a b := by
  unfold coefficientExact at h
  ext k
  simp only [reconstructed, linearEval, truncatedProduct]
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  calc
    _ = ∑ j : Fin 7, a i * b j * (∑ s : Fin r, u s i * v s j * w s k) := by
      apply Finset.sum_congr rfl
      intro j _
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro s _
      ac_rfl
    _ = _ := by simp_rw [h]

theorem coefficient_complete {r : Nat} (u v w : Fin r → Vec)
    (h : ∀ a b : Vec, reconstructed u v w a b = truncatedProduct a b) :
    coefficientExact u v w := by
  intro i j k
  have hh := congrFun (h (Pi.single i 1) (Pi.single j 1)) k
  simpa [reconstructed, truncatedProduct, linearEval, Pi.single_apply,
    ite_mul, mul_ite] using hh

/-- Ordinary algorithms for the genuine quotient and coefficient identities agree. -/
theorem genuine_quotient_iff {r : Nat} (u v w : Fin r → Vec) :
    (∀ a b : Vec, reconstructed u v w a b =
      coordinates (fromCoordinates a * fromCoordinates b)) ↔ coefficientExact u v w := by
  simp_rw [quotient_multiplication]
  constructor
  · exact coefficient_complete u v w
  · intro h a b
    exact coefficient_sound u v w h a b

#print axioms root_power_seven
#print axioms basis_mul
#print axioms quotient_multiplication
#print axioms coefficient_sound
#print axioms coefficient_complete
#print axioms genuine_quotient_iff

end

end TanukiT72
