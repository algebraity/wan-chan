import sl3_F_2.flag_near5_exclusion18.OneModeSeparator
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits
set_option maxHeartbeats 4000000

def separatorMatrix (mask : ℕ) (a : Fin 4 → F2) : Matrix (Fin 7) (Fin 7) F2 :=
  fun i j => separatorRow mask a j i

theorem sum_separator_eq_pair (mask : ℕ) (a : Fin 4 → F2) (b c : Fin 7 → F2) :
    (∑ j : Fin 7,(b ⬝ᵥ separatorRow mask a j)*c j)=
      b ⬝ᵥ (separatorMatrix mask a *ᵥ c) := by
  simp only [dotProduct,mulVec,separatorMatrix,Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  ring

theorem matrix_pair_zero_of_spans (H : Matrix (Fin 7) (Fin 7) F2)
    (U V : List ℕ) (b c : Fin 7 → F2)
    (h : ∀ u∈U,∀ v∈V,vec 7 u ⬝ᵥ (H*ᵥ vec 7 v)=0)
    (hb : b∈spanL 7 U) (hc : c∈spanL 7 V) : b ⬝ᵥ (H*ᵥ c)=0 := by
  apply dot_zero_of_mem_spanL U (H*ᵥ c) b _ hb
  intro u hu
  unfold spanL at hc
  induction hc using Submodule.span_induction with
  | mem v hv =>
    obtain ⟨v,hv,rfl⟩ := hv
    exact h u hu v hv
  | zero => simp
  | add v w _ _ hv hw => rw [mulVec_add,dotProduct_add,hv,hw,add_zero]
  | smul k v _ hv => rw [mulVec_smul,dotProduct_smul,hv,smul_zero]

/-- Both opposite domains may be restricted. No nonzero, independence or
basis-minimality assumptions are made about their literal spanning lists. -/
theorem two_mode_separator_impossible (mask : ℕ)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
    (T : Tensor3 (Fin 4) (Fin 7) (Fin 7)) (he : E.eval=T)
    (U V : Fin 13 → List ℕ)
    (hu : ∀ t,E.b t∈spanL 7 (U t)) (hv : ∀ t,E.c t∈spanL 7 (V t))
    (hs : ∀ t,∀ u∈U t,∀ v∈V t,
      vec 7 u ⬝ᵥ (separatorMatrix mask (E.a t)*ᵥ vec 7 v)=0)
    (ht : tensorFunctional mask T=1) : False := by
  have hz : tensorFunctional mask E.eval=0 := by
    rw [tensorFunctional_eval]
    apply sum_eq_zero
    intro t _
    rw [sum_separator_eq_pair]
    exact matrix_pair_zero_of_spans _ (U t) (V t) _ _ (hs t) (hu t) (hv t)
  rw [he,ht] at hz
  exact one_ne_zero hz
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.two_mode_separator_impossible
