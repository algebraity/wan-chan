import P_6_3.sparse_product_minor_check.SparseMinorCheck

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

theorem nat_dot_mod_equal_sound {q p : Nat}
    (a b : Fin q → Nat) (c d : Fin p → Nat)
    (h : (∑ i : Fin q,a i*b i)%3=(∑ j : Fin p,c j*d j)%3) :
    (∑ i : Fin q,(a i : F3)*(b i : F3)) =
      ∑ j : Fin p,(c j : F3)*(d j : F3) := by
  rw [nat_dot_mod_sound a b (∑ j : Fin p,c j*d j) h]
  simp only [Nat.cast_sum,Nat.cast_mul]

def NatProductEqual {m q n : Nat}
    (a : Matrix (Fin m) (Fin q) Nat) (b : Matrix (Fin q) (Fin n) Nat)
    (c : Matrix (Fin m) (Fin n) Nat) : Prop :=
  ∀ i j,(∑ k : Fin q,a i k*b k j)%3=(c i j)%3

instance {m q n : Nat}
    (a : Matrix (Fin m) (Fin q) Nat) (b : Matrix (Fin q) (Fin n) Nat)
    (c : Matrix (Fin m) (Fin n) Nat) : Decidable (NatProductEqual a b c) := by
  unfold NatProductEqual
  infer_instance

theorem nat_product_equal_sound {m q n : Nat}
    (a : Matrix (Fin m) (Fin q) Nat) (b : Matrix (Fin q) (Fin n) Nat)
    (c : Matrix (Fin m) (Fin n) Nat) (h : NatProductEqual a b c) :
    castMatrix a * castMatrix b = castMatrix c := by
  ext i j
  exact nat_dot_mod_sound (fun k => a i k) (fun k => b k j) (c i j) (h i j)

theorem matrix_product_equal_of_nat_check {m q n : Nat}
    (a : Matrix (Fin m) (Fin q) F3) (b : Matrix (Fin q) (Fin n) F3)
    (c : Matrix (Fin m) (Fin n) F3)
    (h : NatProductEqual (natMatrix m q a) (natMatrix q n b) (natMatrix m n c)) :
    a*b=c := by
  have hh := nat_product_equal_sound (natMatrix m q a) (natMatrix q n b) (natMatrix m n c) h
  simpa only [cast_nat_matrix] using hh

def NatProductsEqual {m q p n : Nat}
    (a : Matrix (Fin m) (Fin q) Nat) (b : Matrix (Fin q) (Fin n) Nat)
    (c : Matrix (Fin m) (Fin p) Nat) (d : Matrix (Fin p) (Fin n) Nat) : Prop :=
  ∀ i j,(∑ k : Fin q,a i k*b k j)%3=(∑ l : Fin p,c i l*d l j)%3

instance {m q p n : Nat}
    (a : Matrix (Fin m) (Fin q) Nat) (b : Matrix (Fin q) (Fin n) Nat)
    (c : Matrix (Fin m) (Fin p) Nat) (d : Matrix (Fin p) (Fin n) Nat) :
    Decidable (NatProductsEqual a b c d) := by
  unfold NatProductsEqual
  infer_instance

theorem nat_products_equal_sound {m q p n : Nat}
    (a : Matrix (Fin m) (Fin q) Nat) (b : Matrix (Fin q) (Fin n) Nat)
    (c : Matrix (Fin m) (Fin p) Nat) (d : Matrix (Fin p) (Fin n) Nat)
    (h : NatProductsEqual a b c d) : castMatrix a*castMatrix b=castMatrix c*castMatrix d := by
  ext i j
  exact nat_dot_mod_equal_sound (fun k => a i k) (fun k => b k j)
    (fun l => c i l) (fun l => d l j) (h i j)

theorem matrix_products_equal_of_nat_check {m q p n : Nat}
    (a : Matrix (Fin m) (Fin q) F3) (b : Matrix (Fin q) (Fin n) F3)
    (c : Matrix (Fin m) (Fin p) F3) (d : Matrix (Fin p) (Fin n) F3)
    (h : NatProductsEqual (natMatrix m q a) (natMatrix q n b)
      (natMatrix m p c) (natMatrix p n d)) : a*b=c*d := by
  have hh := nat_products_equal_sound (natMatrix m q a) (natMatrix q n b)
    (natMatrix m p c) (natMatrix p n d) h
  simpa only [cast_nat_matrix] using hh

#print axioms nat_dot_mod_equal_sound
#print axioms nat_product_equal_sound
#print axioms matrix_product_equal_of_nat_check
#print axioms nat_products_equal_sound
#print axioms matrix_products_equal_of_nat_check
end
end TanukiP63.Support
