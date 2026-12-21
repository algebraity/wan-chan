import Sl3Rank.Tensor

namespace Sl3Rank.Sem12RemainderImage
open Matrix Finset
set_option maxHeartbeats 2000000

/-- The full covector in the third argument; no quotient or restricted
third coordinates are used. -/
def fullOutput {n : Type*} [Fintype n] [DecidableEq n]
    (T : Tensor3 n n n) (u v : n → F2) : n → F2 :=
  fun k => T.form u v (Pi.single k 1)

theorem fullOutput_eq_vecMul {n : Type*} [Fintype n] [DecidableEq n]
    (T : Tensor3 n n n) (u v : n → F2) :
    fullOutput T u v = v ᵥ* T.contract1 u := by
  ext k
  simp only [fullOutput,Tensor3.form,Matrix.mulVec_single_one]
  rfl

theorem fullOutput_eval {n : Type*} [Fintype n] [DecidableEq n] {r : ℕ}
    (D : Decomp n n n r) (u v : n → F2) :
    fullOutput D.eval u v = ∑ t,((D.a t ⬝ᵥ u)*(D.b t ⬝ᵥ v)) • D.c t := by
  ext k
  simp only [fullOutput,D.form_eval,dotProduct_single,mul_one,
    Finset.sum_apply,Pi.smul_apply,smul_eq_mul]

/-- The original full output lies in the original remainder span whenever
the original outside middle columns and active first columns vanish. -/
theorem original_output_mem_remainder
    {n : Type*} [Fintype n] [DecidableEq n] {r : ℕ}
    (D : Decomp n n n r) (J K : Finset (Fin r))
    (u v : n → F2)
    (hOutside : ∀ t,t∉J → D.b t ⬝ᵥ v=0)
    (hActive : ∀ t∈K,D.a t ⬝ᵥ u=0) :
    fullOutput D.eval u v ∈
      Submodule.span F2 (Set.range fun t : ↥(SDiff.sdiff J K) => D.c t) := by
  classical
  rw [fullOutput_eval]
  apply Submodule.sum_mem
  intro t ht
  by_cases hj : t∈J
  · by_cases hk : t∈K
    · rw [hActive t hk,zero_mul,zero_smul]
      exact Submodule.zero_mem _
    · exact Submodule.smul_mem _ _ (Submodule.subset_span
        ⟨⟨t,Finset.mem_sdiff.2 ⟨hj,hk⟩⟩,rfl⟩)
  · rw [hOutside t hj,mul_zero,zero_smul]
    exact Submodule.zero_mem _

end Sl3Rank.Sem12RemainderImage
#print axioms Sl3Rank.Sem12RemainderImage.fullOutput_eq_vecMul
#print axioms Sl3Rank.Sem12RemainderImage.fullOutput_eval
#print axioms Sl3Rank.Sem12RemainderImage.original_output_mem_remainder
