import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Main

namespace Sl3Rank.Sl3.Sem12CompletionCover
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active Sem12RemainderActual
open Sem12RemainderDomains Sem12NineRemainderDomains
set_option maxHeartbeats 3000000

/-- The common nonzero active radical profile is supplied by a full
original active column. Every other active original profile is zero or
that exact profile, with no constraint on its annihilator lift. -/
theorem actual_sem_point6_original_common_active_profile
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    ∃ t0 : pointActive D x,D.a t0 ⬝ᵥ vec 8 x=0 ∧
      (∃ z∈radical tau (vec 8 x),D.a t0 ⬝ᵥ z≠0) ∧
      ∀ t : pointActive D x,
        (∀ z∈radical tau (vec 8 x),D.a t ⬝ᵥ z=0) ∨
        (∀ z∈radical tau (vec 8 x),D.a t ⬝ᵥ z=D.a t0 ⬝ᵥ z) := by
  classical
  obtain ⟨t0,hx0,hn,hAnn⟩ := actual_sem_point6_original_active_covector hr D hD x hx hs hl hk
  let R := restrictedActive D D.a x
  have hR : R.rank=1 := (actual_sem_point6_active_both_rank_one hr D hD x hx hs hl hk).1
  have ht0 : R.col t0≠0 := by
    intro he
    have hz : Tensor3.basisRows (radical tau (vec 8 x))*ᵥD.a t0=0 :=
      (restricted_active_column_profile D D.a x t0).symm.trans he
    obtain ⟨z,hzW,haz⟩ := hn
    exact haz ((basisRows_mulVec_zero_iff _ _).1 hz z hzW)
  refine ⟨t0,hx0,hn,?_⟩
  intro t
  by_cases ht : R.col t=0
  · left
    have hz : Tensor3.basisRows (radical tau (vec 8 x))*ᵥD.a t=0 :=
      (restricted_active_column_profile D D.a x t).symm.trans ht
    exact (basisRows_mulVec_zero_iff _ _).1 hz
  · right
    have heq := binary_rank_one_columns_equal_general R (by omega) t t0 ht ht0
    apply equal_basis_profiles_equal_on_subspace
    exact (restricted_active_column_profile D D.a x t).symm.trans
      (heq.trans (restricted_active_column_profile D D.a x t0))

end Sl3Rank.Sl3.Sem12CompletionCover
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.actual_sem_point6_original_common_active_profile
