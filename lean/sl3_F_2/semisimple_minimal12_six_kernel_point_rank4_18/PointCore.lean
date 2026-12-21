import sl3_F_2.semisimple_minimal12_outside_active_span18.OutsideKernels
import sl3_F_2.centralizer_tight_clusters18.Records

namespace Sl3Rank.Sl3.Sem12KernelPoint
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active Sem12OutsideActive
set_option maxHeartbeats 3000000
abbrev V := Fin 8 → F2

theorem union_kernel_le_outside_kernel {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) :
    LinearMap.ker (firstMatrix D x).mulVecLin≤outsideFirstKernel D x := by
  classical
  intro z hz
  apply (mem_outsideFirstKernel D x z).2
  intro t ht
  exact congrFun hz ⟨t,Finset.mem_union_left _ ht⟩

/-- This contradiction retains the original outside, active and remainder
slots. It requires no nonzero, distinctness or normal-form hypothesis. -/
theorem original_regular_union_kernel_impossible {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x y : ℕ)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (hyK : vec 8 y∈LinearMap.ker (firstMatrix D x).mulVecLin)
    (hyRank : 6≤(tau.contract1 (vec 8 y)).rank)
    (hCut : 7≤D.wt1 (vec 8 y) ∨ 7≤D.wt2 (vec 8 y)) : False := by
  classical
  let R := selected D x\pointActive D x
  let A := univ.filter fun t => D.a t ⬝ᵥ vec 8 y=1
  let B := univ.filter fun t => D.b t ⬝ᵥ vec 8 y=1
  have hR : R.card=6 := by
    rw [Finset.card_sdiff_of_subset (pointActive_subset_selected D x)]
    have hJ : (selected D x).card=12 := hl
    have hK : (pointActive D x).card=6 := hk
    omega
  have hA : A⊆R := by
    intro t ht
    have h1 := (Finset.mem_filter.1 ht).2
    have hvan (hu : t∈outsideActive D x) : D.a t ⬝ᵥ vec 8 y=0 := congrFun hyK ⟨t,hu⟩
    have hj : t∈selected D x := by
      by_contra hn
      have h0 := hvan (Finset.mem_union_left _ (Finset.mem_sdiff.2 ⟨mem_univ _,hn⟩))
      exact one_ne_zero (h1.symm.trans h0)
    have hnk : t∉pointActive D x := by
      intro htK
      have h0 := hvan (Finset.mem_union_right _ htK)
      exact one_ne_zero (h1.symm.trans h0)
    exact Finset.mem_sdiff.2 ⟨hj,hnk⟩
  have hAle : D.wt1 (vec 8 y)≤6 := (Finset.card_le_card hA).trans_eq hR
  have hAfloor := hyRank.trans (hD ▸ D.rank_contract1_le_wt1 (vec 8 y))
  have hA6 : D.wt1 (vec 8 y)=6 := by omega
  have hEq : A=R := Finset.eq_of_subset_of_card_le hA (by change R.card≤D.wt1 (vec 8 y);omega)
  have hB : B⊆pointActive D x := by
    intro t ht
    have h1 := (Finset.mem_filter.1 ht).2
    by_contra hn
    by_cases hj : t∈selected D x
    · have htR : t∈R := Finset.mem_sdiff.2 ⟨hj,hn⟩
      have htInA : t∈A := hEq.symm ▸ htR
      have htA : D.a t ⬝ᵥ vec 8 y=1 := (Finset.mem_filter.1 htInA).2
      have hzero := (D.tight_slice (vec 8 y) (by rw [hD];exact tau_isSymm.contract1_symm _)
        (by rw [hD,hA6];exact hyRank) t htA (vec 8 y)
        (by rw [hD];exact mem_radical.1 (self_mem_radical tau_isSymm tau_alt _))).1
      exact one_ne_zero (h1.symm.trans hzero)
    · have hz := outside_middle_vanishes D x t (Finset.mem_sdiff.2 ⟨mem_univ _,hj⟩) _ hyW
      exact one_ne_zero (h1.symm.trans hz)
  have hBle : D.wt2 (vec 8 y)≤6 := (Finset.card_le_card hB).trans_eq hk
  rcases hCut with ha | hb <;> omega

/-- A full seven-dimensional row span in eight input coordinates gives
an actual encoded generator for its physical one-dimensional kernel. -/
theorem eight_input_rank_seven_kernel_line {n : Type*} [Fintype n]
    (N : Matrix n (Fin 8) F2) (hN : N.rank=7) :
    ∃ y : ℕ,y<256 ∧ y≠0 ∧ vec 8 y∈LinearMap.ker N.mulVecLin ∧
      LinearMap.ker N.mulVecLin=Submodule.span F2 {vec 8 y} := by
  classical
  have hdim : Module.finrank F2 (LinearMap.ker N.mulVecLin)=1 := by
    have hnull := LinearMap.finrank_range_add_finrank_ker N.mulVecLin
    have hV : Module.finrank F2 (Fin 8 → F2)=8 := by simp only [Module.finrank_fintype_fun_eq_card,Fintype.card_fin]
    rw [hV] at hnull
    change N.rank+Module.finrank F2 (LinearMap.ker N.mulVecLin)=8 at hnull
    omega
  have hn : LinearMap.ker N.mulVecLin≠⊥ := by
    intro he
    have hzdim : Module.finrank F2 (LinearMap.ker N.mulVecLin)=0 := Submodule.finrank_eq_zero.2 he
    omega
  obtain ⟨z,hz,hz0⟩ := (LinearMap.ker N.mulVecLin).ne_bot_iff.1 hn
  obtain ⟨y,hy,hye⟩ := exists_vec 8 z
  have hy256 : y<256 := by norm_num at hy;exact hy
  have hy0 : y≠0 := by intro he;apply hz0;rw [← hye,he];exact vec_zero 8
  have hyK : vec 8 y∈LinearMap.ker N.mulVecLin := by rw [hye];exact hz
  have hline : LinearMap.ker N.mulVecLin=Submodule.span F2 {vec 8 y} := by
    have hle : Submodule.span F2 {vec 8 y}≤LinearMap.ker N.mulVecLin := by
      apply Submodule.span_le.2
      intro v hv
      rw [Set.mem_singleton_iff] at hv
      subst v
      exact hyK
    exact (Submodule.eq_of_le_of_finrank_eq hle ((finrank_span_singleton (by rw [hye];exact hz0)).trans hdim.symm)).symm
  exact ⟨y,hy256,hy0,hyK,hline⟩

end Sl3Rank.Sl3.Sem12KernelPoint
#print axioms Sl3Rank.Sl3.Sem12KernelPoint.union_kernel_le_outside_kernel
#print axioms Sl3Rank.Sl3.Sem12KernelPoint.original_regular_union_kernel_impossible
#print axioms Sl3Rank.Sl3.Sem12KernelPoint.eight_input_rank_seven_kernel_line
