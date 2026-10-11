import T_6_2.unit_first_form_normalization.Unit
import Mathlib.Tactic.FinCases

open scoped BigOperators
namespace TanukiT62.Transport48
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

abbrev PackedMatrix := Fin 6 → Nat

def bitNat (m i : Nat) : Nat := if m.testBit i then 1 else 0

def unpack (a : PackedMatrix) : Matrix (Fin 6) (Fin 6) F2 :=
  fun p i => (bitNat (a i) p.val : F2)

def coefficientNat (p q h : PackedMatrix) (i j k : Fin 6) : Nat :=
  ∑ a : Fin 6, ∑ b : Fin 6,
    if hs : a.val + b.val < 6 then
      bitNat (p i) a.val * bitNat (q j) b.val *
        bitNat (h ⟨a.val + b.val, hs⟩) k.val
    else 0

def tensorNat (i j k : Fin 6) : Nat := if i.val + j.val = k.val then 1 else 0

theorem sparse_tensor_sum (h : Matrix (Fin 6) (Fin 6) F2) (a b k : Fin 6) :
    (∑ o : Fin 6, h k o * tensor a b o) =
      if hs : a.val + b.val < 6 then h k ⟨a.val + b.val, hs⟩ else 0 := by
  fin_cases a <;> fin_cases b <;> simp [tensor, Fin.sum_univ_succ]

theorem coefficientNat_cast (p q h : PackedMatrix) (i j k : Fin 6) :
    (coefficientNat p q h i j k : F2) =
      ∑ a : Fin 6, ∑ b : Fin 6, ∑ o : Fin 6,
        unpack p a i * unpack q b j * unpack h k o * tensor a b o := by
  unfold coefficientNat
  rw [Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro a _
  rw [Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro b _
  simp_rw [mul_assoc, ← Finset.mul_sum, sparse_tensor_sum]
  split_ifs <;> simp [unpack, Nat.cast_mul]

theorem parity_coefficient_identity (p q h : PackedMatrix)
    (hp : ∀ i j k : Fin 6, coefficientNat p q h i j k % 2 = tensorNat i j k) :
    ∀ i j k : Fin 6,
      (∑ a : Fin 6, ∑ b : Fin 6, ∑ o : Fin 6,
        unpack p a i * unpack q b j * unpack h k o * tensor a b o) = tensor i j k := by
  intro i j k
  rw [← coefficientNat_cast, ← ZMod.natCast_mod (coefficientNat p q h i j k) 2,
    hp i j k]
  simp [tensorNat, tensor]

/-- The two input covector lists and the output list remain independent. -/
theorem transport_exact {r : Nat}
    (D E C : Matrix (Fin 6) (Fin 6) F2)
    (hc : ∀ i j k : Fin 6,
      (∑ p : Fin 6, ∑ q : Fin 6, ∑ o : Fin 6,
        D p i * E q j * C k o * tensor p q o) = tensor i j k)
    (u v w : Fin r → Vec) (h : coefficientExact u v w) :
    coefficientExact (fun s => D.transpose.mulVec (u s))
      (fun s => E.transpose.mulVec (v s)) (fun s => C.mulVec (w s)) := by
  intro i j k
  change (∑ s : Fin r,
    (∑ p : Fin 6, D p i * u s p) *
      (∑ q : Fin 6, E q j * v s q) * (∑ o : Fin 6, C k o * w s o)) = _
  rw [← hc i j k]
  simp only [Finset.sum_mul, Finset.mul_sum]
  conv_rhs =>
    rw [Finset.sum_comm]
    arg 2
    ext q
    rw [Finset.sum_comm]
  conv_rhs => rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro o _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro q _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  rw [← h p q o, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro s _
  ac_rfl

#print axioms coefficientNat_cast
#print axioms parity_coefficient_identity
#print axioms transport_exact
end
end TanukiT62.Transport48
