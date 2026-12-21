import sl3_F_2.semisimple_minimal12_six_remainders_exact5_18.Generic
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Main

namespace Sl3Rank.Sl3.Sem12ExactRemainderActual
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active Sem12RemainderActual
open Sem12RemainderDomains Sem12ExactRemainder
set_option maxHeartbeats 3000000

/-- A physical witness is obtained directly from the actual original
outside kernel and active covector. No regular-tight or outside-rank-six
theorem, chosen catalogue plane, or prescribed full lift is required. -/
theorem actual_sem_point6_third_remainder_exact_five_with_physical_witness
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    ∃ y : Fin 8 → F2,y≠0 ∧ y∈radical tau (vec 8 x) ∧ y≠vec 8 x ∧
      (∀ t,t∉selected D x\pointActive D x → D.a t ⬝ᵥ y=0) ∧
      (tau.contract1 y).rank=4 ∧
      Module.finrank F2 (Submodule.span F2
        (Set.range fun t : ↥(selected D x\pointActive D x) => D.c t))=5 := by
  classical
  obtain ⟨t0,hx0,hn,hAnn⟩ := actual_sem_point6_original_active_covector hr D hD x hx hs hl hk
  obtain ⟨y,hy,hy0,hay⟩ := exists_nonzero_in_subspace_and_linear_kernel
    (outsideFirstKernel D x) (outsideFirstKernel_finrank_ge_two hr D x hl)
    (Sem12Remainder.dotForm (D.a t0))
  have hay0 : D.a t0 ⬝ᵥ y=0 := hay
  have hp := actual_live12_selected_opposites_point_zero D hD x hx hl
  have hyW : y∈radical tau (vec 8 x) :=
    outsideFirstKernel_le_actual_radical D hD x (fun t ht => (hp t ht).2) hy
  have hMx : tau.contract1 (vec 8 x)≠0 := contract1_ne_zero
    (by rw [actual_sem_slice_rank_four x hx hs];omega)
  have hyx : y≠vec 8 x := by
    intro he
    apply actual_point_not_mem_outsideFirstKernel D hD x hMx (fun t ht => (hp t ht).1)
    rwa [he] at hy
  have hvan : ∀ t,t∉selected D x\pointActive D x → D.a t ⬝ᵥ y=0 := by
    intro t ht
    by_cases hj : t∈selected D x
    · have htK : t∈pointActive D x := by
        by_contra hnK
        exact ht (Finset.mem_sdiff.2 ⟨hj,hnK⟩)
      exact hAnn ⟨t,htK⟩ y hyW hay0
    · exact (mem_outsideFirstKernel D x y).1 hy t (Finset.mem_sdiff.2 ⟨mem_univ _,hj⟩)
  let S := Submodule.span F2 (Set.range fun t : ↥(selected D x\pointActive D x) => D.c t)
  have hrows : Submodule.span F2 (Set.range (tau.contract1 y).row)≤S := by
    rw [← hD]
    exact original_point_row_span_le D (selected D x\pointActive D x) y hvan
  have hcontains := actual_sem_point6_third_remainder_contains_actual_image hr D hD x hx hs hl hk
  obtain ⟨d,hd,hdy⟩ := actual_sem_image_separates_other_radical_point x hx hs y hyW hy0 hyx
  have hsep : ∃ d∈S,d ⬝ᵥ y=1 := ⟨d,hcontains hd,hdy⟩
  have hMy : tau.contract1 y*ᵥy=0 := mem_radical.1 (self_mem_radical tau_isSymm tau_alt y)
  have hlow := rank_add_one_le_of_row_span_and_separator (tau.contract1 y) y S hMy hrows hsep
  have hfour := rank_contract_ge_four y hy0
  have hupp := actual_sem_point6_third_remainder_full_span_le_five hr D hD x hx hs hl hk
  change Module.finrank F2 S≤5 at hupp
  have hS : Module.finrank F2 S=5 := by omega
  have hpoint : (tau.contract1 y).rank=4 := by omega
  exact ⟨y,hy0,hyW,hyx,hvan,hpoint,hS⟩

/-- Both full original remainder matrices have rank exactly five.
Their witness points, kernels and full columns remain separate. -/
theorem actual_sem_point6_both_full_remainder_matrix_ranks_exact_five
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    (remainderFull D D.a x).rank=5 ∧ (remainderFull D D.c x).rank=5 := by
  obtain ⟨y,hy0,hyW,hyx,hyvan,hypoint,hc⟩ :=
    actual_sem_point6_third_remainder_exact_five_with_physical_witness hr D hD x hx hs hl hk
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  obtain ⟨z,hz0,hzW,hzx,hzvan,hzpoint,ha⟩ :=
    actual_sem_point6_third_remainder_exact_five_with_physical_witness hr E hE x hx hs hl hk
  rw [remainderFull_rank_eq_span,remainderFull_rank_eq_span]
  exact ⟨ha,hc⟩

end Sl3Rank.Sl3.Sem12ExactRemainderActual
#print axioms Sl3Rank.Sl3.Sem12ExactRemainderActual.actual_sem_point6_third_remainder_exact_five_with_physical_witness
#print axioms Sl3Rank.Sl3.Sem12ExactRemainderActual.actual_sem_point6_both_full_remainder_matrix_ranks_exact_five
