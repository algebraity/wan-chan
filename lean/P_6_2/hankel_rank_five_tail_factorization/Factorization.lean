import P_6_2.encoding_semantics.Polynomial
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Dimension.Free

open scoped BigOperators
namespace TanukiP62.HankelTail
noncomputable section
set_option maxHeartbeats 400000

/-- A matrix of rank at most five factors through five unconstrained
coordinates, including zero-padding for every smaller rank. -/
theorem factorization_of_rank_le_five (M : Matrix (Fin 25) (Fin 13) F2) (hr : M.rank ≤ 5) :
    ∃ B : Matrix (Fin 25) (Fin 5) F2, ∃ Z : Matrix (Fin 5) (Fin 13) F2, M = B*Z := by
  let S := LinearMap.range M.mulVecLin
  let t := Module.finrank F2 S
  have ht : t ≤ 5 := hr
  let b := Module.finBasis F2 S
  let col : Fin 13 → S := fun s => ⟨M.col s,⟨Pi.single s 1,by simp⟩⟩
  let B0 : Matrix (Fin 25) (Fin (t+(5-t))) F2 := fun i d =>
    Fin.addCases (fun a => (b a).val i) (fun _ => 0) d
  let Z0 : Matrix (Fin (t+(5-t))) (Fin 13) F2 := fun d s =>
    Fin.addCases (fun a => b.repr (col s) a) (fun _ => 0) d
  have hm : B0*Z0 = M := by
    ext i s
    rw [Matrix.mul_apply]
    simp only [B0,Z0]
    rw [Fin.sum_univ_add (a := t) (b := 5-t)]
    simp only [Fin.addCases_left,Fin.addCases_right,zero_mul,Finset.sum_const_zero,add_zero]
    have hh := congrArg (fun v : S => v.val i) (b.sum_repr (col s))
    have hh' : (∑ a : Fin t, b.repr (col s) a * (b a).val i) = M i s := by
      simpa only [Submodule.coe_sum,Submodule.coe_smul,Finset.sum_apply,Pi.smul_apply,
        smul_eq_mul,col,Matrix.col_apply] using hh
    rw [← hh']
    apply Finset.sum_congr rfl
    intro a _
    exact mul_comm _ _
  have hdim : t+(5-t) = 5 := Nat.add_sub_of_le ht
  let e : Fin 5 ≃ Fin (t+(5-t)) := finCongr hdim.symm
  refine ⟨B0.submatrix id e,Z0.submatrix e id,?_⟩
  rw [Matrix.submatrix_mul_equiv,hm,Matrix.submatrix_id_id]

#print axioms factorization_of_rank_le_five
end
end TanukiP62.HankelTail
