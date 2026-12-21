import sl3_F_2.semisimple_minimal12_outside_active_span18.OutsideBases

namespace Sl3Rank.Sl3.Sem12OutsideActive
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active
set_option maxHeartbeats 3000000

noncomputable def thirdKernel {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) : Submodule F2 V :=
  outsideFirstKernel D.swap12.swap23.swap12 x

/-- The physical outside kernel is an actual avoiding two-plane, and
the original active opposite family is nonzero on that very kernel. -/
theorem actual_sem_point6_first_outside_kernel_geometry {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    Module.finrank F2 (outsideFirstKernel D x)=2 ∧
    outsideFirstKernel D x≤radical tau (vec 8 x) ∧ vec 8 x∉outsideFirstKernel D x ∧
    ∃ t∈pointActive D x,∃ z∈outsideFirstKernel D x,D.a t ⬝ᵥ z≠0 := by
  classical
  let O : Matrix (outside D x) (Fin 8) F2 := fun t => D.a t
  have hBasis := actual_sem_point6_first_outside_basis hr D hD x hx hs hl hk
  have hrow : O.row=(fun t : outside D x => D.a t) := by
    funext t i
    rfl
  have hOrank : O.rank=6 :=
    ((Matrix.rank_eq_finrank_span_row O).trans
      (congrArg (fun f : outside D x → V => Module.finrank F2 (Submodule.span F2 (Set.range f))) hrow)).trans
        hBasis.2.2.1
  have hdim : Module.finrank F2 (outsideFirstKernel D x)=2 := by
    change Module.finrank F2 (LinearMap.ker O.mulVecLin)=2
    have hnull := LinearMap.finrank_range_add_finrank_ker O.mulVecLin
    have hV : Module.finrank F2 (Fin 8 → F2)=8 := by
      simp only [Module.finrank_fintype_fun_eq_card,Fintype.card_fin]
    rw [hV] at hnull
    change O.rank+Module.finrank F2 (LinearMap.ker O.mulVecLin)=8 at hnull
    omega
  have hp := actual_live12_selected_opposites_point_zero D hD x hx hl
  have hW := outsideFirstKernel_le_actual_radical D hD x (fun t ht => (hp t ht).2)
  have hn := actual_point_not_mem_outsideFirstKernel D hD x
    (contract1_ne_zero (by rw [actual_sem_slice_rank_four x hx hs];omega))
    (fun t ht => (hp t ht).1)
  refine ⟨hdim,hW,hn,?_⟩
  by_contra hnone
  push Not at hnone
  let N := firstMatrix D x
  have hker : outsideFirstKernel D x≤LinearMap.ker N.mulVecLin := by
    intro z hz
    change N*ᵥz=0
    funext t
    rcases Finset.mem_union.1 t.property with ho | ha
    · exact (mem_outsideFirstKernel D x z).1 hz t ho
    · exact hnone t ha z hz
  have hle := Submodule.finrank_mono hker
  have hNrank : 7≤N.rank :=
    (actual_sem_outside_active_both_ranks_ge_seven D hD x hx hs hl (by omega)).1
  have hnull := LinearMap.finrank_range_add_finrank_ker N.mulVecLin
  have hV : Module.finrank F2 (Fin 8 → F2)=8 := by
    simp only [Module.finrank_fintype_fun_eq_card,Fintype.card_fin]
  rw [hV] at hnull
  change N.rank+Module.finrank F2 (LinearMap.ker N.mulVecLin)=8 at hnull
  have hker_ge : 2≤Module.finrank F2 (LinearMap.ker N.mulVecLin) := by
    calc
      2=Module.finrank F2 (outsideFirstKernel D x) := hdim.symm
      _≤Module.finrank F2 (LinearMap.ker N.mulVecLin) := hle
  omega

/-- The two physical outside kernels are retained separately. They are
not assumed equal, and each is paired with its own original active family. -/
theorem actual_sem_point6_both_outside_kernel_geometries {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    Module.finrank F2 (outsideFirstKernel D x)=2 ∧ Module.finrank F2 (thirdKernel D x)=2 ∧
    outsideFirstKernel D x≤radical tau (vec 8 x) ∧ thirdKernel D x≤radical tau (vec 8 x) ∧
    vec 8 x∉outsideFirstKernel D x ∧ vec 8 x∉thirdKernel D x ∧
    (∃ t∈pointActive D x,∃ z∈outsideFirstKernel D x,D.a t ⬝ᵥ z≠0) ∧
    (∃ t∈pointActive D x,∃ z∈thirdKernel D x,D.c t ⬝ᵥ z≠0) := by
  have ha := actual_sem_point6_first_outside_kernel_geometry hr D hD x hx hs hl hk
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,
      tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hc := actual_sem_point6_first_outside_kernel_geometry hr E hE x hx hs hl hk
  exact ⟨ha.1,hc.1,ha.2.1,hc.2.1,ha.2.2.1,hc.2.2.1,ha.2.2.2,hc.2.2.2⟩

end Sl3Rank.Sl3.Sem12OutsideActive
#print axioms Sl3Rank.Sl3.Sem12OutsideActive.actual_sem_point6_first_outside_kernel_geometry
#print axioms Sl3Rank.Sl3.Sem12OutsideActive.actual_sem_point6_both_outside_kernel_geometries
