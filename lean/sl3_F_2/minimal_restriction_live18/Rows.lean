import sl3_F_2.minimal_restriction_live18.RankOne

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1200000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem basisRows_mulVec_zero_iff (W : Submodule F2 (ι → F2)) (f : ι → F2) :
    Tensor3.basisRows W *ᵥ f=0 ↔ ∀ w∈W,f ⬝ᵥ w=0 := by
  constructor
  · intro hz w hw
    rw [← Tensor3.span_basisRows W] at hw
    induction hw using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨i,rfl⟩ := hy
      have hh := congrFun hz i
      change Tensor3.basisRows W i ⬝ᵥ f=0 at hh
      rw [dotProduct_comm] at hh
      exact hh
    | zero => simp
    | add u v _ _ hu hv => rw [dotProduct_add,hu,hv,add_zero]
    | smul a u _ hu => rw [dotProduct_smul,hu,smul_zero]
  · intro h
    funext i
    change Tensor3.basisRows W i ⬝ᵥ f=0
    rw [dotProduct_comm]
    exact h _ (Module.finBasis F2 W i).2

theorem basisRows_radical {τ : Tensor3 ι ι ι} (hS : τ.IsSymm)
    (x : ι → F2) (W : Submodule F2 (ι → F2)) (hW : W≤radical τ x) :
    Tensor3.basisRows W*τ.contract1 x=0 ∧ τ.contract1 x*(Tensor3.basisRows W)ᵀ=0 := by
  have hr : τ.contract1 x*(Tensor3.basisRows W)ᵀ=0 := by
    ext i j
    change (τ.contract1 x *ᵥ Tensor3.basisRows W j) i=0
    exact congrFun (mem_radical.1 (hW (Module.finBasis F2 W j).2)) i
  have hl := congrArg Matrix.transpose hr
  rw [Matrix.transpose_mul,Matrix.transpose_transpose,hS.contract1_symm x,Matrix.transpose_zero] at hl
  exact ⟨hl,hr⟩

end Sl3Rank
#print axioms Sl3Rank.basisRows_mulVec_zero_iff
#print axioms Sl3Rank.basisRows_radical
