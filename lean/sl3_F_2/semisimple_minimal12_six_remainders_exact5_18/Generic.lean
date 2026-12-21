import sl3_F_2.semisimple_minimal12_six_remainder_domains18.GenericImage
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Generic

namespace Sl3Rank.Sem12ExactRemainder
open Matrix Finset Sem12RemainderImage
set_option maxHeartbeats 2500000

/-- A single full linear form cannot kill all nonzero vectors of a
subspace having dimension at least two. -/
theorem exists_nonzero_in_subspace_and_linear_kernel
    (H : Submodule F2 (Fin 8 → F2)) (hH : 2≤Module.finrank F2 H)
    (f : (Fin 8 → F2) →ₗ[F2] F2) :
    ∃ y∈H,y≠0 ∧ f y=0 := by
  classical
  let g := f.comp H.subtype
  have hrange : Module.finrank F2 (LinearMap.range g)≤1 := by
    simpa only [Module.finrank_self] using Submodule.finrank_le (LinearMap.range g)
  have hnull := LinearMap.finrank_range_add_finrank_ker g
  have hker : 1≤Module.finrank F2 (LinearMap.ker g) := by omega
  have hn : LinearMap.ker g≠⊥ := by
    intro he
    have hz := Submodule.finrank_eq_zero.2 he
    omega
  obtain ⟨y,hy,hy0⟩ := (LinearMap.ker g).ne_bot_iff.1 hn
  refine ⟨y,y.property,?_,hy⟩
  intro hz
  apply hy0
  exact Subtype.ext hz

/-- The full point image is generated only by the original supplied
slots when all other original first columns vanish. -/
theorem original_point_row_span_le
    {n : Type*} [Fintype n] [DecidableEq n] {r : ℕ}
    (D : Decomp n n n r) (R : Finset (Fin r)) (y : n → F2)
    (hvan : ∀ t,t∉R → D.a t ⬝ᵥ y=0) :
    Submodule.span F2 (Set.range (D.eval.contract1 y).row)≤
      Submodule.span F2 (Set.range fun t : R => D.c t) := by
  classical
  apply Submodule.span_le.2
  rintro _ ⟨i,rfl⟩
  rw [← Matrix.single_one_vecMul i,← fullOutput_eq_vecMul,fullOutput_eval]
  apply Submodule.sum_mem
  intro t ht
  by_cases hR : t∈R
  · exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨t,hR⟩,rfl⟩)
  · rw [hvan t hR,zero_mul,zero_smul]
    exact Submodule.zero_mem _

/-- A covector in S that does not annihilate a kernel point supplies a
strictly additional direction beyond the complete point row image. -/
theorem rank_add_one_le_of_row_span_and_separator
    {n : Type*} [Fintype n] [DecidableEq n]
    (M : Matrix n n F2) (y : n → F2) (S : Submodule F2 (n → F2))
    (hMy : M*ᵥy=0)
    (hspan : Submodule.span F2 (Set.range M.row)≤S)
    (hseparator : ∃ d∈S,d ⬝ᵥ y=1) :
    M.rank+1≤Module.finrank F2 S := by
  classical
  let P := Submodule.span F2 (Set.range M.row)
  have hAnn : P≤LinearMap.ker (Sem12Remainder.dotForm y) := by
    apply Submodule.span_le.2
    rintro _ ⟨i,rfl⟩
    change y ⬝ᵥ M.row i=0
    rw [dotProduct_comm]
    exact congrFun hMy i
  have hne : P≠S := by
    obtain ⟨d,hd,hdy⟩ := hseparator
    intro he
    have hz : y ⬝ᵥ d=0 := hAnn (he.symm ▸ hd)
    rw [dotProduct_comm,hdy] at hz
    exact one_ne_zero hz
  have hlt := Submodule.finrank_lt_finrank_of_lt (lt_of_le_of_ne hspan hne)
  rw [Matrix.rank_eq_finrank_span_row M]
  exact hlt

end Sl3Rank.Sem12ExactRemainder
#print axioms Sl3Rank.Sem12ExactRemainder.exists_nonzero_in_subspace_and_linear_kernel
#print axioms Sl3Rank.Sem12ExactRemainder.original_point_row_span_le
#print axioms Sl3Rank.Sem12ExactRemainder.rank_add_one_le_of_row_span_and_separator
