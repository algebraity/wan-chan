import P_6_3.encoding_semantics.Complete
import Mathlib.LinearAlgebra.Matrix.Rank

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

/-- Active positions of the independently chosen first input functionals on
an explicit input list. Zero/repeated factors are retained throughout. -/
def Active {r d : Nat} (u : Fin r → VecIn) (e : Fin d → VecIn) (s : Fin r) : Prop :=
  ∃ a : Fin d,linearEval (u s) (e a)≠0

def activeSet {r d : Nat} (u : Fin r → VecIn) (e : Fin d → VecIn) : Finset (Fin r) := by
  classical
  exact Finset.univ.filter (Active u e)

def count {r d : Nat} (u : Fin r → VecIn) (e : Fin d → VecIn) : Nat := (activeSet u e).card

def productMatrix {d : Nat} (e : Fin d → VecIn) : Matrix (Fin 11) (Fin d × Fin 6) F3 :=
  fun k aj => ∑ i : Fin 6,e aj.1 i*tensor i aj.2 k

def outputMatrix {r : Nat} (w : Fin r → VecOut) : Matrix (Fin 11) (Fin r) F3 := fun k s => w s k

def factorMatrix {r d : Nat} (u v : Fin r → VecIn) (e : Fin d → VecIn) : Matrix (Fin r) (Fin d × Fin 6) F3 :=
  fun s aj => linearEval (u s) (e aj.1)*v s aj.2

theorem eval_single (v : VecIn) (j : Fin 6) : linearEval v (Pi.single j 1)=v j := by
  simp [linearEval,Pi.single_apply,mul_ite]

theorem productMatrix_entry {d : Nat} (e : Fin d → VecIn) (k : Fin 11) (a : Fin d) (j : Fin 6) :
    productMatrix e k (a,j)=fullProduct (e a) (Pi.single j 1) k := by
  simp [productMatrix,fullProduct,Pi.single_apply,ite_mul,mul_ite]

theorem formula_factorization {r d : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : coefficientExact u v w) (e : Fin d → VecIn) :
    productMatrix e=outputMatrix w*factorMatrix u v e := by
  ext k aj
  rw [productMatrix_entry]
  have hh := congrFun (coefficient_sound u v w he (e aj.1) (Pi.single aj.2 1)) k
  calc
    _ = ∑ s : Fin r,linearEval (u s) (e aj.1)*linearEval (v s) (Pi.single aj.2 1)*w s k := hh.symm
    _ = _ := by
      simp only [Matrix.mul_apply,outputMatrix,factorMatrix,eval_single]
      apply Finset.sum_congr rfl
      intro s _
      ring

theorem factor_row_support {r d : Nat} (u v : Fin r → VecIn) (e : Fin d → VecIn) :
    Function.support (factorMatrix u v e).row ⊆ activeSet u e := by
  classical
  intro s hs
  by_contra hz
  apply hs
  funext aj
  have hn : ¬Active u e s := by simpa [activeSet] using hz
  have hv : linearEval (u s) (e aj.1)=0 := by
    by_contra h
    exact hn ⟨aj.1,h⟩
  simp only [factorMatrix,Matrix.row,hv,zero_mul,Pi.zero_apply]

/-- Restricted multiplication columns lie in outputs of active positions.
This connects the actual full-polynomial matrix to support, not to a
heuristic rank computed from selected Boolean coordinates. -/
theorem product_rank_le_support {r d : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : coefficientExact u v w) (e : Fin d → VecIn) :
    (productMatrix e).rank≤count u e := by
  rw [formula_factorization u v w he e]
  exact (Matrix.rank_mul_le_right _ _).trans
    (Matrix.rank_le_card_of_support_subset _ _ (factor_row_support u v e))

/-- An explicit right inverse of an actual product minor suffices; correctness
of the algorithm that found the inverse is never assumed. -/
theorem inverse_minor_support {r d q : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : coefficientExact u v w) (e : Fin d → VecIn) (rows : Fin q → Fin 11)
    (cols : Fin q → Fin d × Fin 6) (inv : Matrix (Fin q) (Fin q) F3)
    (hi : (productMatrix e).submatrix rows cols*inv=1) : q≤count u e := by
  have hh := Matrix.rank_mul_le_left ((productMatrix e).submatrix rows cols) inv
  rw [hi,Matrix.rank_one,Fintype.card_fin] at hh
  exact hh.trans ((Matrix.rank_submatrix_le _ _ _).trans (product_rank_le_support u v w he e))

def pointMatrix (a : VecIn) : Matrix (Fin 11) (Fin 6) F3 := fun k j => ∑ i : Fin 6,a i*tensor i j k

theorem point_mulVec (a b : VecIn) : (pointMatrix a).mulVec b=fullProduct a b := by
  ext k
  change (∑ j : Fin 6,(∑ i : Fin 6,a i*tensor i j k)*b j)=∑ i : Fin 6,∑ j : Fin 6,a i*b j*tensor i j k
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem point_injective (a : VecIn) (ha : a≠0) : Function.Injective (pointMatrix a).mulVec := by
  intro b c hh
  have hap : inputPolynomial a≠0 := by
    intro hz
    apply ha
    apply inputPolynomial_injective
    simpa [inputPolynomial_eq_sum] using hz
  rw [point_mulVec,point_mulVec] at hh
  have hp := congrArg outputPolynomial hh
  rw [fullProduct_polynomial,fullProduct_polynomial] at hp
  exact inputPolynomial_injective (mul_left_cancel₀ hap hp)

theorem point_rank (a : VecIn) (ha : a≠0) : (pointMatrix a).rank=6 := by
  unfold Matrix.rank
  rw [LinearMap.finrank_range_of_inj (point_injective a ha)]
  simp [Module.finrank_fintype_fun_eq_card]

theorem point_support {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : coefficientExact u v w) (a : VecIn) (ha : a≠0) :
    6≤count u (fun _ : Fin 1 => a) := by
  let e : Fin 1 → VecIn := fun _ => a
  have hm : (productMatrix e).submatrix id (fun j => (0,j))=pointMatrix a := by
    ext k j
    rfl
  have hh := Matrix.rank_submatrix_le (productMatrix e) id (fun j => (0,j))
  rw [hm,point_rank a ha] at hh
  exact hh.trans (product_rank_le_support u v w he e)

#print axioms formula_factorization
#print axioms product_rank_le_support
#print axioms inverse_minor_support
#print axioms point_injective
#print axioms point_support
end
end TanukiP63.Support
