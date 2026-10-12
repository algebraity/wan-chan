import P_6_2.encoding_semantics.Polynomial
import Mathlib.Data.Matrix.Mul

open scoped BigOperators
namespace TanukiP62.OutputQuotientSupport
noncomputable section
set_option maxHeartbeats 0

def castMatrix {m n : Nat} (a : Matrix (Fin m) (Fin n) Nat) : Matrix (Fin m) (Fin n) F2 :=
  fun i j => (a i j : F2)

def NatProductIdentity {m q : Nat} (a : Matrix (Fin m) (Fin q) Nat)
    (b : Matrix (Fin q) (Fin m) Nat) : Prop :=
  ∀ i j, (∑ k : Fin q,a i k*b k j)%2 = if i=j then 1 else 0

instance {m q : Nat} (a : Matrix (Fin m) (Fin q) Nat)
    (b : Matrix (Fin q) (Fin m) Nat) : Decidable (NatProductIdentity a b) := by
  unfold NatProductIdentity
  infer_instance

theorem nat_dot_mod_sound {n : Nat} (a b : Fin n → Nat) (c : Nat)
    (h : (∑ i : Fin n,a i*b i)%2=c%2) :
    (∑ i : Fin n,(a i : F2)*(b i : F2))=(c : F2) := by
  simp_rw [← Nat.cast_mul]
  rw [← Nat.cast_sum]
  exact (ZMod.natCast_eq_natCast_iff' _ _ 2).mpr h

theorem nat_product_identity_sound {m q : Nat}
    (a : Matrix (Fin m) (Fin q) Nat) (b : Matrix (Fin q) (Fin m) Nat)
    (h : NatProductIdentity a b) : castMatrix a * castMatrix b = 1 := by
  ext i j
  change (∑ k : Fin q,(a i k : F2)*(b k j : F2)) = (1 : Matrix (Fin m) (Fin m) F2) i j
  have hn : (∑ k : Fin q,a i k*b k j)%2 = (if i=j then 1 else 0 : Nat)%2 := by
    by_cases hij : i=j <;> simpa [hij] using h i j
  rw [nat_dot_mod_sound _ _ _ hn]
  by_cases hij : i=j <;> simp [hij,Matrix.one_apply]

#print axioms nat_product_identity_sound
end
end TanukiP62.OutputQuotientSupport
