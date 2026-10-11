import P_6_3.compact_support_averaging_lower_bound.FiniteInterfaces

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- A full-product column at the second-input monomial x^j is the shifted
first-input coefficient, including the exact degree bounds. -/
def sparseColumn (a : VecIn) (j : Fin 6) (k : Fin 11) : F3 :=
  if h : j.val ≤ k.val ∧ k.val-j.val < 6 then a ⟨k.val-j.val,h.2⟩ else 0

theorem productMatrix_sparse {d : Nat} (e : Fin d → VecIn)
    (a : Fin d) (j : Fin 6) (k : Fin 11) :
    productMatrix e k (a,j) = sparseColumn (e a) j k := by
  unfold productMatrix sparseColumn
  split_ifs with h
  · let ii : Fin 6 := ⟨k.val-j.val,h.2⟩
    have hi : ii.val+j.val=k.val := by dsimp [ii]; omega
    rw [Finset.sum_eq_single ii]
    · simp only [tensor,ite_eq_left hi,mul_one]
      rfl
    · intro b _ hbi
      have hb : b.val+j.val≠k.val := by
        intro hb
        apply hbi
        apply Fin.ext
        dsimp [ii]
        omega
      simp only [tensor,if_neg hb,mul_zero]
    · intro hn
      exact False.elim (hn (Finset.mem_univ ii))
  · apply Finset.sum_eq_zero
    intro b _
    have hb : b.val+j.val≠k.val := by
      intro hb
      apply h
      omega
    simp only [tensor,if_neg hb,mul_zero]

def sparseColumnNat (a : Fin 6 → Nat) (j : Fin 6) (k : Fin 11) : Nat :=
  if h : j.val ≤ k.val ∧ k.val-j.val < 6 then a ⟨k.val-j.val,h.2⟩ else 0

theorem sparse_column_nat_cast (a : Fin 6 → Nat) (j : Fin 6) (k : Fin 11) :
    sparseColumn (fun i => (a i : F3)) j k = (sparseColumnNat a j k : F3) := by
  unfold sparseColumn sparseColumnNat
  split_ifs <;> rfl

/-- Natural-number modular checking certifies an actual field dot product. -/
theorem nat_dot_mod_sound {n : Nat} (a b : Fin n → Nat) (c : Nat)
    (h : (∑ i : Fin n,a i*b i)%3=c%3) :
    (∑ i : Fin n,(a i : F3)*(b i : F3))=(c : F3) := by
  simp_rw [← Nat.cast_mul]
  rw [← Nat.cast_sum]
  exact (ZMod.natCast_eq_natCast_iff' _ _ 3).mpr h

def natMatrix (m n : Nat) (a : Matrix (Fin m) (Fin n) F3) : Matrix (Fin m) (Fin n) Nat :=
  fun i j => (a i j).val

def castMatrix {m n : Nat} (a : Matrix (Fin m) (Fin n) Nat) : Matrix (Fin m) (Fin n) F3 :=
  fun i j => (a i j : F3)

theorem cast_nat_matrix {m n : Nat} (a : Matrix (Fin m) (Fin n) F3) :
    castMatrix (natMatrix m n a) = a := by
  ext i j
  exact ZMod.natCast_zmod_val (a i j)

def NatProductIdentity {m q : Nat} (a : Matrix (Fin m) (Fin q) Nat)
    (b : Matrix (Fin q) (Fin m) Nat) : Prop :=
  ∀ i j, (∑ k : Fin q,a i k*b k j)%3 = if i=j then 1 else 0

instance {m q : Nat} (a : Matrix (Fin m) (Fin q) Nat)
    (b : Matrix (Fin q) (Fin m) Nat) : Decidable (NatProductIdentity a b) := by
  unfold NatProductIdentity
  infer_instance

theorem nat_product_identity_sound {m q : Nat}
    (a : Matrix (Fin m) (Fin q) Nat) (b : Matrix (Fin q) (Fin m) Nat)
    (h : NatProductIdentity a b) : castMatrix a * castMatrix b = 1 := by
  ext i j
  change (∑ k : Fin q,(a i k : F3)*(b k j : F3)) = (1 : Matrix (Fin m) (Fin m) F3) i j
  have hn : (∑ k : Fin q,a i k*b k j)%3 = (if i=j then 1 else 0 : Nat)%3 := by
    by_cases hij : i=j <;> simpa [hij] using h i j
  rw [nat_dot_mod_sound _ _ _ hn]
  by_cases hij : i=j <;> simp [hij,Matrix.one_apply]

/-- The checker can operate on the actual entries' natural representatives;
the generic bridge still proves the original actual field identity. -/
theorem matrix_identity_of_nat_check {m q : Nat}
    (a : Matrix (Fin m) (Fin q) F3) (b : Matrix (Fin q) (Fin m) F3)
    (h : NatProductIdentity (natMatrix m q a) (natMatrix q m b)) : a*b=1 := by
  have hh := nat_product_identity_sound (natMatrix m q a) (natMatrix q m b) h
  simpa only [cast_nat_matrix] using hh

/-- Sparse natural representatives of the actual compact product minor. -/
def sparseCompactProductNat (z : CompactSupportData.PlaneWitness) :
    Matrix (Fin z.q) (Fin z.q) Nat := fun i j =>
  (sparseColumn (compactPair z (pairColumns (z.columns j)).1)
    (pairColumns (z.columns j)).2 (z.rows i)).val

theorem sparse_compact_nat_exact (z : CompactSupportData.PlaneWitness) :
    natMatrix z.q z.q (compactProductMinor z) = sparseCompactProductNat z := by
  ext i j
  change (productMatrix (compactPair z) (z.rows i) (pairColumns (z.columns j))).val = _
  rw [productMatrix_sparse]
  rfl

/-- This decidable predicate performs natural-number dot products followed
by reduction modulo three. Its data are still the actual immutable witness. -/
def CompactPlaneNatValid (z : CompactSupportData.PlaneWitness) : Prop :=
  NatProductIdentity (natMatrix 2 2 (Matrix.of z.inputInverse))
    (natMatrix 2 2 (compactInputMinor z)) ∧
  NatProductIdentity (sparseCompactProductNat z)
    (natMatrix z.q z.q (Matrix.of z.inverse))

instance (z : CompactSupportData.PlaneWitness) : Decidable (CompactPlaneNatValid z) := by
  unfold CompactPlaneNatValid
  infer_instance

theorem compact_plane_valid_of_nat_check (z : CompactSupportData.PlaneWitness)
    (hz : CompactPlaneNatValid z) : CompactPlaneValid z := by
  constructor
  · exact matrix_identity_of_nat_check _ _ hz.1
  · apply matrix_identity_of_nat_check
    rw [sparse_compact_nat_exact]
    exact hz.2

#print axioms productMatrix_sparse
#print axioms sparse_column_nat_cast
#print axioms nat_dot_mod_sound
#print axioms nat_product_identity_sound
#print axioms matrix_identity_of_nat_check
#print axioms sparse_compact_nat_exact
#print axioms compact_plane_valid_of_nat_check
end
end TanukiP63.Support
