import P_6_3.sparse_product_minor_check.SparseMinorCheck
import P_6_3.compact_support_averaging_lower_bound.Transport

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem fullProduct_sparse_convolution (a b : VecIn) (k : Fin 11) :
    fullProduct a b k = ∑ i : Fin 6,a i*sparseColumn b i k := by
  unfold fullProduct
  apply Finset.sum_congr rfl
  intro i _
  have hh := productMatrix_sparse (fun _ : Fin 1 => b) 0 i k
  change (∑ j : Fin 6,b j*tensor j i k)=sparseColumn b i k at hh
  calc
    (∑ j : Fin 6,a i*b j*tensor i j k) = a i*(∑ j : Fin 6,b j*tensor j i k) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      simp only [tensor,Nat.add_comm i.val j.val]
      ring
    _ = _ := by rw [hh]

def productDegree (i j : Fin 6) : Fin 11 := ⟨i.val+j.val,by omega⟩

theorem matrix_mulVec_single {m n : Nat} (p : Matrix (Fin m) (Fin n) F3)
    (i : Fin n) (k : Fin m) : (p.mulVec (Pi.single i 1)) k=p k i := by
  simp [Matrix.mulVec,dotProduct,Pi.single_apply,mul_ite]

theorem fullProduct_single (i j : Fin 6) :
    fullProduct (Pi.single i 1) (Pi.single j 1)=Pi.single (productDegree i j) 1 := by
  ext k
  unfold fullProduct
  calc
    _ = tensor i j k := by
      rw [Finset.sum_eq_single i]
      · rw [Finset.sum_eq_single j]
        · simp
        · intro b _ hb
          simp [Pi.single_apply,hb,Ne.symm hb]
        · intro hn
          exact False.elim (hn (Finset.mem_univ j))
      · intro a _ ha
        simp [Pi.single_apply,ha,Ne.symm ha]
      · intro hn
        exact False.elim (hn (Finset.mem_univ i))
    _ = _ := by simp [tensor,Pi.single_apply,productDegree,Fin.ext_iff,eq_comm]

def NatProductTransport (p : Matrix (Fin 6) (Fin 6) F3)
    (q : Matrix (Fin 11) (Fin 11) F3) : Prop :=
  ∀ i j : Fin 6,∀ k : Fin 11,
    (∑ a : Fin 6,(p a i).val*sparseColumnNat (fun b => (p b j).val) a k)%3 =
      (q k (productDegree i j)).val%3

instance (p : Matrix (Fin 6) (Fin 6) F3)
    (q : Matrix (Fin 11) (Fin 11) F3) : Decidable (NatProductTransport p q) := by
  unfold NatProductTransport
  infer_instance

theorem nat_product_transport_sound (p : Matrix (Fin 6) (Fin 6) F3)
    (q : Matrix (Fin 11) (Fin 11) F3) (h : NatProductTransport p q) :
    ProductTransport p q := by
  intro i j
  ext k
  rw [fullProduct_sparse_convolution]
  simp only [matrix_mulVec_single]
  have hcolumn : p.mulVec (Pi.single j 1) = fun b => p b j := by
    funext b
    exact matrix_mulVec_single p j b
  rw [hcolumn]
  have hh := nat_dot_mod_sound (fun a => (p a i).val)
    (fun a => sparseColumnNat (fun b => (p b j).val) a k)
    (q k (productDegree i j)).val (h i j k)
  have hf : (∑ a : Fin 6,p a i*sparseColumn (fun b => p b j) a k)=q k (productDegree i j) := by
    simpa only [← sparse_column_nat_cast,ZMod.natCast_zmod_val] using hh
  rw [hf,fullProduct_single,matrix_mulVec_single]

#print axioms fullProduct_sparse_convolution
#print axioms fullProduct_single
#print axioms nat_product_transport_sound
end
end TanukiP63.Support
