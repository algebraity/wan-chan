import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Generic
import sl3_F_2.semisimple_minimal12_active_lines18.ActualCore

namespace Sl3Rank.Sl3.Sem12RemainderActual
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active
set_option maxHeartbeats 2400000
abbrev V := Fin 8 → F2

theorem equal_basis_profiles_equal_on_subspace (W : Submodule F2 V) (f g : V)
    (h : Tensor3.basisRows W*ᵥf=Tensor3.basisRows W*ᵥg) :
    ∀ z∈W,f ⬝ᵥ z=g ⬝ᵥ z := by
  have hz : Tensor3.basisRows W*ᵥ(f-g)=0 := by rw [Matrix.mulVec_sub,h,sub_self]
  have hvan := (basisRows_mulVec_zero_iff W (f-g)).1 hz
  intro z hzW
  have hh := hvan z hzW
  rw [sub_dotProduct] at hh
  exact sub_eq_zero.1 hh

theorem restricted_active_column_profile {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (f : Fin r → V) (x : ℕ) (t : pointActive D x) :
    (restrictedActive D f x).col t=Tensor3.basisRows (radical tau (vec 8 x))*ᵥf t := by
  funext i
  rfl

/-- A nonzero original active full covector supplies the common radical
kernel. No quotient lift or catalogue covector is substituted. -/
theorem actual_sem_point6_original_active_covector {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    ∃ t0 : pointActive D x,D.a t0 ⬝ᵥ vec 8 x=0 ∧
      (∃ z∈radical tau (vec 8 x),D.a t0 ⬝ᵥ z≠0) ∧
      ∀ t : pointActive D x,∀ z∈radical tau (vec 8 x),D.a t0 ⬝ᵥ z=0 → D.a t ⬝ᵥ z=0 := by
  classical
  let R := restrictedActive D D.a x
  have hR : R.rank=1 := (actual_sem_point6_active_both_rank_one hr D hD x hx hs hl hk).1
  obtain ⟨t0,ht0⟩ : ∃ t : pointActive D x,R.col t≠0 := by
    by_contra hn
    push Not at hn
    have hz : R=0 := by ext i t;exact congrFun (hn t) i
    rw [hz,Matrix.rank_zero] at hR
    omega
  have hp := actual_live12_selected_opposites_point_zero D hD x hx hl
  refine ⟨t0,(hp t0 (pointActive_subset_selected D x t0.property)).1,?_,?_⟩
  · by_contra hn
    push Not at hn
    have hz := (basisRows_mulVec_zero_iff (radical tau (vec 8 x)) (D.a t0)).2 hn
    exact ht0 ((restricted_active_column_profile D D.a x t0).trans hz)
  · intro t z hzW haz
    by_cases ht : R.col t=0
    · have he : Tensor3.basisRows (radical tau (vec 8 x))*ᵥD.a t=0 :=
        (restricted_active_column_profile D D.a x t).symm.trans ht
      exact (basisRows_mulVec_zero_iff _ _).1 he z hzW
    · have heq := binary_rank_one_columns_equal_general R (by omega) t t0 ht ht0
      have he : Tensor3.basisRows (radical tau (vec 8 x))*ᵥD.a t=
          Tensor3.basisRows (radical tau (vec 8 x))*ᵥD.a t0 :=
        (restricted_active_column_profile D D.a x t).symm.trans
          (heq.trans (restricted_active_column_profile D D.a x t0))
      exact (equal_basis_profiles_equal_on_subspace _ _ _ he z hzW).trans haz

end Sl3Rank.Sl3.Sem12RemainderActual
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.equal_basis_profiles_equal_on_subspace
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.restricted_active_column_profile
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.actual_sem_point6_original_active_covector
