import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Checks

namespace Sl3Rank.Sl3.Sem12KernelPoint
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active Sem12OutsideActive CommonPlanes
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem all_actual_rank4_contractions (x : ℕ) (hx : x∈rank4) :
    (tau.contract1 (vec 8 x)).rank=4 := by
  rw [rank_contract1_vec]
  exact of_decide_eq_true (List.all_eq_true.1
    (show rank4.all (fun x => decide (rankRows 8 (List.ofFn (contrRows x))=4))=true by decide +kernel) x hx)

/-- Every nonzero physical point in the original outside-plus-active
first kernel has actual contraction rank four. -/
theorem actual_sem_point6_first_union_kernel_point_rank_four {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6)
    (y : ℕ) (hy : y<256) (hy0 : y≠0)
    (hyK : vec 8 y∈LinearMap.ker (firstMatrix D x).mulVecLin) :
    y∈rank4 ∧ (tau.contract1 (vec 8 y)).rank=4 := by
  have hgeom := actual_sem_point6_first_outside_kernel_geometry hr D hD x hx hs hl hk
  have hyW := hgeom.2.1 (union_kernel_le_outside_kernel D x hyK)
  have hyr : y∈rank4 := by
    by_contra hreg
    have hb : ∀ a∈rank4,a<256 := by
      intro a ha
      exact of_decide_eq_true (List.all_eq_true.1
        (show rank4.all (fun a => decide (a<256))=true by decide) a ha)
    obtain ⟨i,hi⟩ := actual_sem_contexts_cover ⟨x,hb x hx⟩ hx hs
    have hky : kernel8 (semContexts i).x y=true := by
      rw [hi]
      exact kernel8_complete x y hyW
    obtain ⟨j,hj⟩ := regular_contexts_cover i ⟨y,hy⟩ hy0 hreg hky
    let p := regularContexts i j
    have hp : p.ready=true := regular_contexts_ready i j
    have hcut := p.threshold_pair hp (show r≤19 by omega) D hD y y hj hj
    exact original_regular_union_kernel_impossible D hD x y hl hk hyW hyK (p.facts hp hj).1 hcut
  exact ⟨hyr,all_actual_rank4_contractions y hyr⟩

/-- The actual original outside-plus-active kernel is a line generated
by an actual rank-four physical point, without any normal-form premise. -/
theorem actual_sem_point6_first_unique_kernel_line {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    ∃ y : ℕ,y<256 ∧ y≠0 ∧ y∈rank4 ∧ (tau.contract1 (vec 8 y)).rank=4 ∧
      LinearMap.ker (firstMatrix D x).mulVecLin=Submodule.span F2 {vec 8 y} ∧
      vec 8 y∈outsideFirstKernel D x ∧ vec 8 y∈radical tau (vec 8 x) ∧ y≠x := by
  classical
  let N := firstMatrix D x
  have hb := actual_sem_point6_first_outside_basis hr D hD x hx hs hl hk
  have hN : N.rank=7 := by
    calc
      N.rank=Module.finrank F2 (factorSpan D.a (outsideActive D x)) :=
        Matrix.rank_eq_finrank_span_row N
      _=7 := hb.2.2.2.1
  obtain ⟨y,hy256,hy0,hyK,hline⟩ := eight_input_rank_seven_kernel_line N hN
  have hp := actual_sem_point6_first_union_kernel_point_rank_four hr D hD x hx hs hl hk y hy256 hy0 hyK
  have hgeom := actual_sem_point6_first_outside_kernel_geometry hr D hD x hx hs hl hk
  have hyo : vec 8 y∈outsideFirstKernel D x := union_kernel_le_outside_kernel D x hyK
  refine ⟨y,hy256,hy0,hp.1,hp.2,hline,hyo,hgeom.2.1 hyo,?_⟩
  intro he
  subst y
  exact hgeom.2.2.1 hyo

/-- The two original opposite families each yield their own rank-four
kernel line. No equality between their points or planes is imposed. -/
theorem actual_sem_point6_both_unique_kernel_lines {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    (∃ y : ℕ,y<256 ∧ y≠0 ∧ y∈rank4 ∧ (tau.contract1 (vec 8 y)).rank=4 ∧
      LinearMap.ker (firstMatrix D x).mulVecLin=Submodule.span F2 {vec 8 y} ∧
      vec 8 y∈outsideFirstKernel D x ∧ vec 8 y∈radical tau (vec 8 x) ∧ y≠x) ∧
    (∃ z : ℕ,z<256 ∧ z≠0 ∧ z∈rank4 ∧ (tau.contract1 (vec 8 z)).rank=4 ∧
      LinearMap.ker (thirdMatrix D x).mulVecLin=Submodule.span F2 {vec 8 z} ∧
      vec 8 z∈thirdKernel D x ∧ vec 8 z∈radical tau (vec 8 x) ∧ z≠x) := by
  have ha := actual_sem_point6_first_unique_kernel_line hr D hD x hx hs hl hk
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hc := actual_sem_point6_first_unique_kernel_line hr E hE x hx hs hl hk
  exact ⟨ha,hc⟩

end Sl3Rank.Sl3.Sem12KernelPoint
#print axioms Sl3Rank.Sl3.Sem12KernelPoint.all_actual_rank4_contractions
#print axioms Sl3Rank.Sl3.Sem12KernelPoint.actual_sem_point6_first_union_kernel_point_rank_four
#print axioms Sl3Rank.Sl3.Sem12KernelPoint.actual_sem_point6_first_unique_kernel_line
#print axioms Sl3Rank.Sl3.Sem12KernelPoint.actual_sem_point6_both_unique_kernel_lines
