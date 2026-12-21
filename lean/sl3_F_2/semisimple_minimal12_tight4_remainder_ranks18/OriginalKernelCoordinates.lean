import Mathlib.LinearAlgebra.Matrix.Rank

namespace Sl3Rank.OriginalKernelCoordinates
open Matrix

variable {K : Type*} [Field K] {m n p k : ℕ}

theorem original_rows_factor_through_supplied_kernel
    (Z : Matrix (Fin m) (Fin n) K) (P : Matrix (Fin n) (Fin p) K)
    (Q : Matrix (Fin p) (Fin n) K) (S : Matrix (Fin n) (Fin k) K)
    (R : Matrix (Fin k) (Fin n) K)
    (hI : (1 : Matrix (Fin n) (Fin n) K)=P*Q+S*R) (hZP : Z*P=0) :
    Z=(Z*S)*R := by
  calc
    Z=Z*1 := (Matrix.mul_one Z).symm
    _=Z*(P*Q+S*R) := by rw [hI]
    _=(Z*P)*Q+(Z*S)*R := by simp only [Matrix.mul_add,Matrix.mul_assoc]
    _=(Z*S)*R := by rw [hZP,Matrix.zero_mul,zero_add]

theorem original_kernel_coordinates_have_exact_column_rank
    (Z : Matrix (Fin m) (Fin n) K) (P : Matrix (Fin n) (Fin p) K)
    (Q : Matrix (Fin p) (Fin n) K) (S : Matrix (Fin n) (Fin k) K)
    (R : Matrix (Fin k) (Fin n) K)
    (hI : (1 : Matrix (Fin n) (Fin n) K)=P*Q+S*R)
    (hZP : Z*P=0) (hZ : Z.rank=k) :
    Z=(Z*S)*R ∧ (Z*S).rank=k := by
  have hf:=original_rows_factor_through_supplied_kernel Z P Q S R hI hZP
  refine ⟨hf,?_⟩
  have hl : k≤(Z*S).rank := by
    calc
      k=Z.rank := hZ.symm
      _=((Z*S)*R).rank := congrArg Matrix.rank hf
      _≤(Z*S).rank := Matrix.rank_mul_le_left _ _
  exact Nat.le_antisymm (Matrix.rank_le_width (Z*S)) hl

theorem same_original_kernel_equations_iff_supplied_coordinates
    (Z : Matrix (Fin m) (Fin n) K) (P : Matrix (Fin n) (Fin p) K)
    (Q : Matrix (Fin p) (Fin n) K) (S : Matrix (Fin n) (Fin k) K)
    (R : Matrix (Fin k) (Fin n) K)
    (hI : (1 : Matrix (Fin n) (Fin n) K)=P*Q+S*R) (hRP : R*P=0) :
    Z*P=0 ↔ ∃ L : Matrix (Fin m) (Fin k) K,Z=L*R := by
  constructor
  · intro hZP
    exact ⟨Z*S,original_rows_factor_through_supplied_kernel Z P Q S R hI hZP⟩
  · rintro ⟨L,rfl⟩
    rw [Matrix.mul_assoc,hRP,Matrix.mul_zero]

theorem supplied_original_kernel_coordinates_unique
    (Z : Matrix (Fin m) (Fin n) K) (L : Matrix (Fin m) (Fin k) K)
    (R : Matrix (Fin k) (Fin n) K) (S : Matrix (Fin n) (Fin k) K)
    (hRS : R*S=1) (hZ : Z=L*R) : L=Z*S := by
  rw [hZ,Matrix.mul_assoc,hRS,Matrix.mul_one]

end Sl3Rank.OriginalKernelCoordinates
#print axioms Sl3Rank.OriginalKernelCoordinates.original_rows_factor_through_supplied_kernel
#print axioms Sl3Rank.OriginalKernelCoordinates.original_kernel_coordinates_have_exact_column_rank
#print axioms Sl3Rank.OriginalKernelCoordinates.same_original_kernel_equations_iff_supplied_coordinates
#print axioms Sl3Rank.OriginalKernelCoordinates.supplied_original_kernel_coordinates_unique
