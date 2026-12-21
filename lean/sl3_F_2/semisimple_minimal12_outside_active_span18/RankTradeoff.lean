import sl3_F_2.semisimple_minimal12_point5_obstruction18.Main

namespace Sl3Rank.Sl3.Sem12OutsideActive
open Matrix Finset Bits PC Sem12Actual Sem12Point5
set_option maxHeartbeats 3000000

noncomputable def outsideActive {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) : Finset (Fin r) := by
  classical
  exact outside D x∪pointActive D x

def firstMatrix {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) :
    Matrix (outsideActive D x) (Fin 8) F2 := fun i => D.a i

def thirdMatrix {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) :
    Matrix (outsideActive D x) (Fin 8) F2 := fun i => D.c i

/-- This uses the complete original family and only the actual
avoiding-plane lower bound, before any point-six line classification. -/
theorem original_outside_active_first_rank_ge_seven {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hk : 5≤D.wt2 (vec 8 x))
    (hplane : ∀ U : Submodule F2 V,Module.finrank F2 U=2 →
      U≤radical tau (vec 8 x) → vec 8 x∉U → 8≤tau.rrank U ⊤ ⊤) :
    7≤(firstMatrix D x).rank := by
  classical
  by_contra hsmall
  have hsmall' : (firstMatrix D x).rank≤6 := by omega
  let M := firstMatrix D x
  let H := LinearMap.ker M.mulVecLin
  have hH : 2≤Module.finrank F2 H := by
    have hnull := LinearMap.finrank_range_add_finrank_ker M.mulVecLin
    have hdim : Module.finrank F2 (Fin 8 → F2)=8 := by
      simp only [Module.finrank_fintype_fun_eq_card,Fintype.card_fin]
    rw [hdim] at hnull
    change M.rank+Module.finrank F2 H=8 at hnull
    change M.rank≤6 at hsmall'
    omega
  have hvan (z : V) (hz : z∈H) (i : Fin r) (hi : i∈outsideActive D x) :
      D.a i ⬝ᵥ z=0 := by
    have he : M*ᵥz=0 := hz
    exact congrFun he ⟨i,hi⟩
  have hHO : H≤outsideFirstKernel D x := by
    intro z hz
    apply (mem_outsideFirstKernel D x z).2
    intro i hi
    exact hvan z hz i (Finset.mem_union_left _ hi)
  have hp := actual_live12_selected_opposites_point_zero D hD x hx hl
  have hOW := outsideFirstKernel_le_actual_radical D hD x (fun i hi => (hp i hi).2)
  have hHW : H≤radical tau (vec 8 x) := hHO.trans hOW
  have hb : ∀ y∈rank4,y<256 ∧ y≠0 := by
    intro y hy
    exact of_decide_eq_true (List.all_eq_true.1
      (show rank4.all (fun y => decide (y<256 ∧ y≠0))=true by decide) y hy)
  have hxb := hb x hx
  have hn := contract1_ne_zero (show 1≤(tau.contract1 (vec 8 x)).rank from
    le_trans (by omega) (rank_contract_ge_four _ (vec_ne_zero (by norm_num;omega) hxb.2)))
  have hnO := actual_point_not_mem_outsideFirstKernel D hD x hn (fun i hi => (hp i hi).1)
  have hnH : vec 8 x∉H := fun hm => hnO (hHO hm)
  obtain ⟨f,hf⟩ := exists_linearIndependent_of_le_finrank hH
  let g : Fin 2 → V := H.subtype ∘ f
  have hg : LinearIndependent F2 g := hf.map' H.subtype (LinearMap.ker_eq_bot.2 Subtype.val_injective)
  let U := Submodule.span F2 (Set.range g)
  have hUH : U≤H := by
    apply Submodule.span_le.2
    rintro _ ⟨i,rfl⟩
    exact (f i).property
  have hdimU : Module.finrank F2 U=2 := by
    simpa only [U,Fintype.card_fin] using finrank_span_eq_card hg
  let S := selected D x\pointActive D x
  have hcard : S.card≤7 := by
    rw [Finset.card_sdiff_of_subset (pointActive_subset_selected D x)]
    have hj : (selected D x).card=12 := hl
    have hpw : (pointActive D x).card=D.wt2 (vec 8 x) := rfl
    omega
  have hupp := Tensor3.rrank_le_card_of_vanish1 D U ⊤ ⊤ S (by
    intro i hi w hw
    by_cases hj : i∈selected D x
    · have ha : i∈pointActive D x := by
        by_contra hn
        exact hi (Finset.mem_sdiff.2 ⟨hj,hn⟩)
      exact hvan w (hUH hw) i (Finset.mem_union_right _ ha)
    · exact hvan w (hUH hw) i (Finset.mem_union_left _ (Finset.mem_sdiff.2 ⟨mem_univ _,hj⟩)))
  rw [hD] at hupp
  have hlow := hplane U hdimU (hUH.trans hHW) (fun hm => hnH (hUH hm))
  omega

/-- Both opposite full original I-union-K families have rank at least
seven for every actual SEM center whenever the selected point weight is >=5. -/
theorem actual_sem_outside_active_both_ranks_ge_seven {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hk : 5≤D.wt2 (vec 8 x)) :
    7≤(firstMatrix D x).rank ∧ 7≤(thirdMatrix D x).rank := by
  have hb : ∀ y∈rank4,y<256 := by
    intro y hy
    exact of_decide_eq_true (List.all_eq_true.1
      (show rank4.all (fun y => decide (y<256))=true by decide) y hy)
  obtain ⟨i,hi⟩ := actual_sem_contexts_cover ⟨x,hb x hx⟩ hx hs
  change (semContexts i).x=x at hi
  have hplane : ∀ U : Submodule F2 V,Module.finrank F2 U=2 →
      U≤radical tau (vec 8 x) → vec 8 x∉U → 8≤tau.rrank U ⊤ ⊤ := by
    rw [← hi]
    exact (semContexts i).every_actual_avoiding_two_plane_lower8 (sem_contexts_ready i)
  have ha := original_outside_active_first_rank_ge_seven D hD x hx hl hk hplane
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,
      tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hc := original_outside_active_first_rank_ge_seven E hE x hx hl hk hplane
  exact ⟨ha,hc⟩

theorem actual_sem_outside_active_both_full_spans_ge_seven {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hk : 5≤D.wt2 (vec 8 x)) :
    7≤Module.finrank F2 (Submodule.span F2 (Set.range fun i : outsideActive D x => D.a i)) ∧
    7≤Module.finrank F2 (Submodule.span F2 (Set.range fun i : outsideActive D x => D.c i)) := by
  have hh := actual_sem_outside_active_both_ranks_ge_seven D hD x hx hs hl hk
  have ha : (firstMatrix D x).row=(fun i : outsideActive D x => D.a i) := by
    funext i j
    rfl
  have hc : (thirdMatrix D x).row=(fun i : outsideActive D x => D.c i) := by
    funext i j
    rfl
  have hA := (Matrix.rank_eq_finrank_span_row (firstMatrix D x)).trans
    (congrArg (fun f : outsideActive D x → V =>
      Module.finrank F2 (Submodule.span F2 (Set.range f))) ha)
  have hC := (Matrix.rank_eq_finrank_span_row (thirdMatrix D x)).trans
    (congrArg (fun f : outsideActive D x → V =>
      Module.finrank F2 (Submodule.span F2 (Set.range f))) hc)
  exact ⟨hh.1.trans_eq hA,hh.2.trans_eq hC⟩

end Sl3Rank.Sl3.Sem12OutsideActive
#print axioms Sl3Rank.Sl3.Sem12OutsideActive.original_outside_active_first_rank_ge_seven
#print axioms Sl3Rank.Sl3.Sem12OutsideActive.actual_sem_outside_active_both_ranks_ge_seven
#print axioms Sl3Rank.Sl3.Sem12OutsideActive.actual_sem_outside_active_both_full_spans_ge_seven
