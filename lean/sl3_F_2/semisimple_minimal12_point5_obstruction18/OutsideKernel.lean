import sl3_F_2.semisimple_minimal12_exclusion18.Extraction

namespace Sl3Rank.Sl3.Sem12Point5
open Matrix Finset Bits
open Sem12Actual
set_option maxHeartbeats 2400000
abbrev V := Fin 8 → F2

/-- The common input kernel of the full original outside first columns. -/
noncomputable def outsideFirstKernel {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) : Submodule F2 V := by
  classical
  exact LinearMap.ker (Matrix.mulVecLin (fun i : outside D x => D.a i : Matrix (outside D x) (Fin 8) F2))

theorem mem_outsideFirstKernel {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) (z : V) :
    z∈outsideFirstKernel D x ↔ ∀ i∈outside D x,D.a i ⬝ᵥ z=0 := by
  classical
  change ((fun i : outside D x => D.a i) *ᵥ z)=0 ↔ _
  constructor
  · intro h i hi
    exact congrFun h ⟨i,hi⟩
  · intro h
    funext i
    exact h i i.property

/-- Completion-level point zeros in the other original family force this
full-column kernel to lie in the actual contraction radical. -/
theorem outsideFirstKernel_le_actual_radical {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hc : ∀ i∈selected D x,D.c i ⬝ᵥ vec 8 x=0) :
    outsideFirstKernel D x≤radical tau (vec 8 x) := by
  classical
  intro z hz
  apply mem_radical.2
  funext j
  have hf : D.eval.form z (Pi.single j 1) (vec 8 x)=0 := by
    rw [D.form_eval]
    apply Finset.sum_eq_zero
    intro t ht
    by_cases hs : t∈selected D x
    · rw [hc t hs,mul_zero]
    · have ho : t∈outside D x := Finset.mem_sdiff.2 ⟨mem_univ _,hs⟩
      rw [(mem_outsideFirstKernel D x z).1 hz t ho,zero_mul,zero_mul]
  rw [hD,tau_isSymm.form_rot,tau_isSymm.form_swap23,
    form_eq_dot_contract1,single_dotProduct,one_mul] at hf
  exact hf

/-- At most six original outside columns leave at least two input
dimensions in their common full-coordinate kernel. -/
theorem outsideFirstKernel_finrank_ge_two {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) :
    2≤Module.finrank F2 (outsideFirstKernel D x) := by
  classical
  let M : Matrix (outside D x) (Fin 8) F2 := fun i => D.a i
  have hcard := (actual_live12_original_partition hr D x hl).2.2.1
  have hrank : M.rank≤6 := (Matrix.rank_le_card_height M).trans (by simpa using hcard)
  change 2≤Module.finrank F2 (LinearMap.ker M.mulVecLin)
  have hnull := LinearMap.finrank_range_add_finrank_ker M.mulVecLin
  have hdim : Module.finrank F2 (Fin 8 → F2)=8 := by
    simp only [Module.finrank_fintype_fun_eq_card,Fintype.card_fin]
  rw [hdim] at hnull
  change M.rank+Module.finrank F2 (LinearMap.ker M.mulVecLin)=8 at hnull
  omega

theorem actual_point_not_mem_outsideFirstKernel {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hn : tau.contract1 (vec 8 x)≠0)
    (ha : ∀ i∈selected D x,D.a i ⬝ᵥ vec 8 x=0) :
    vec 8 x∉outsideFirstKernel D x := by
  classical
  intro hx
  apply hn
  ext j k
  have hf : D.eval.form (vec 8 x) (Pi.single j 1) (Pi.single k 1)=0 := by
    rw [D.form_eval]
    apply Finset.sum_eq_zero
    intro t ht
    have hz : D.a t ⬝ᵥ vec 8 x=0 := by
      by_cases hs : t∈selected D x
      · exact ha t hs
      · exact (mem_outsideFirstKernel D x _).1 hx t (Finset.mem_sdiff.2 ⟨mem_univ _,hs⟩)
    rw [hz,zero_mul,zero_mul]
  simpa only [hD,Tensor3.form,single_dotProduct,one_mul,
    Matrix.mulVec_single_one,Matrix.col_apply,Matrix.zero_apply] using hf

/-- A genuine two-plane is selected from the unknown original outside
kernel; it lies in the actual radical and avoids the actual point. -/
theorem actual_live12_exists_original_kernel_two_plane {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hl : subspaceLive D.b (radical tau (vec 8 x))=12) :
    ∃ U : Submodule F2 V,Module.finrank F2 U=2 ∧
      U≤outsideFirstKernel D x ∧ U≤radical tau (vec 8 x) ∧ vec 8 x∉U := by
  classical
  let H := outsideFirstKernel D x
  obtain ⟨f,hf⟩ := exists_linearIndependent_of_le_finrank
    (outsideFirstKernel_finrank_ge_two hr D x hl)
  let g : Fin 2 → V := H.subtype ∘ f
  have hg : LinearIndependent F2 g := hf.map' H.subtype (LinearMap.ker_eq_bot.2 Subtype.val_injective)
  let U := Submodule.span F2 (Set.range g)
  have hUH : U≤H := by
    apply Submodule.span_le.2
    rintro _ ⟨i,rfl⟩
    exact (f i).property
  have hp := actual_live12_selected_opposites_point_zero D hD x hx hl
  have hHW : H≤radical tau (vec 8 x) := outsideFirstKernel_le_actual_radical D hD x
    (fun i hi => (hp i hi).2)
  have hb : ∀ y∈rank4,y<256 ∧ y≠0 := by
    intro y hy
    exact of_decide_eq_true (List.all_eq_true.1
      (show rank4.all (fun y => decide (y<256 ∧ y≠0))=true by decide) y hy)
  have hxb := hb x hx
  have hn := contract1_ne_zero (show 1≤(tau.contract1 (vec 8 x)).rank from
    le_trans (by omega) (rank_contract_ge_four _ (vec_ne_zero (by norm_num;omega) hxb.2)))
  have hnH := actual_point_not_mem_outsideFirstKernel D hD x hn (fun i hi => (hp i hi).1)
  exact ⟨U,by simpa only [U,Fintype.card_fin] using finrank_span_eq_card hg,hUH,hUH.trans hHW,
    fun hm => hnH (hUH hm)⟩

end Sl3Rank.Sl3.Sem12Point5
#print axioms Sl3Rank.Sl3.Sem12Point5.mem_outsideFirstKernel
#print axioms Sl3Rank.Sl3.Sem12Point5.outsideFirstKernel_le_actual_radical
#print axioms Sl3Rank.Sl3.Sem12Point5.outsideFirstKernel_finrank_ge_two
#print axioms Sl3Rank.Sl3.Sem12Point5.actual_point_not_mem_outsideFirstKernel
#print axioms Sl3Rank.Sl3.Sem12Point5.actual_live12_exists_original_kernel_two_plane
