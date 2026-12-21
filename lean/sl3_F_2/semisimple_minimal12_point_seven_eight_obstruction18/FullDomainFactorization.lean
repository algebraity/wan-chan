import Mathlib.LinearAlgebra.Matrix.ToLin

namespace Sl3Rank.Sem12FullDomainFactorization
open Matrix Finset

/-- A checked full-coordinate factorization gives the original vector's
explicit expansion in the displayed domain columns. -/
theorem expansion_of_zero_evaluations
    {K n b c : Type*} [Field K] [Fintype n] [DecidableEq n]
    [Fintype b] [Fintype c]
    (B : Matrix n b K) (L : Matrix b n K)
    (R : Matrix n c K) (C : Matrix c n K)
    (h : (1 : Matrix n n K)=B*L+R*C)
    (v : n → K) (hv : C*ᵥv=0) :
    v=B*ᵥ(L*ᵥv) := by
  calc
    v=(1 : Matrix n n K)*ᵥv := (one_mulVec v).symm
    _=(B*L+R*C)*ᵥv := by rw [h]
    _=B*ᵥ(L*ᵥv) := by
      rw [add_mulVec,←mulVec_mulVec,←mulVec_mulVec,hv,mulVec_zero,add_zero]

/-- The full original vector belongs to the span of the same full columns. -/
theorem mem_column_span_of_zero_evaluations
    {K n b c : Type*} [Field K] [Fintype n] [DecidableEq n]
    [Fintype b] [Fintype c]
    (B : Matrix n b K) (L : Matrix b n K)
    (R : Matrix n c K) (C : Matrix c n K)
    (h : (1 : Matrix n n K)=B*L+R*C)
    (v : n → K) (hv : C*ᵥv=0) :
    v∈Submodule.span K (Set.range fun j=>Bᵀ j) := by
  classical
  rw [expansion_of_zero_evaluations B L R C h v hv]
  have he : B*ᵥ(L*ᵥv)=∑ j,(L*ᵥv) j • Bᵀ j := by
    ext i
    simp [mulVec,dotProduct,Finset.sum_apply,smul_eq_mul,mul_comm]
  rw [he]
  exact Submodule.sum_mem _ (fun j _=>
    Submodule.smul_mem _ _ (Submodule.subset_span ⟨j,rfl⟩))

end Sl3Rank.Sem12FullDomainFactorization
#print axioms Sl3Rank.Sem12FullDomainFactorization.expansion_of_zero_evaluations
#print axioms Sl3Rank.Sem12FullDomainFactorization.mem_column_span_of_zero_evaluations
