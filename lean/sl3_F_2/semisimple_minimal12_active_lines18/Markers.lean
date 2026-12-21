import sl3_F_2.semisimple_minimal12_active_lines18.FullRanks
import sl3_F_2.semisimple_minimal12_exclusion18.SelectedNonzero

namespace Sl3Rank.Sl3.Sem12Active
open Matrix Finset Bits PC Sem12Actual Sem12Point5
set_option maxHeartbeats 3000000

noncomputable def markerSupport {k : Type*} [Fintype k] (p : k → F2) : Finset k := by
  classical
  exact univ.filter fun t => p t=1

theorem binary_rank_one_row_marker {n k : Type*} [Fintype n] [Fintype k]
    (R : Matrix n k F2) (hR : R.rank=1) :
    ∃ i : n,(fun t => R i t)≠0 ∧ ∀ t,R i t=1 ↔ R.col t≠0 := by
  classical
  obtain ⟨i,t,ht⟩ : ∃ i t,R i t=1 := by
    by_contra hn
    push Not at hn
    have hz : R=0 := by
      ext i t
      exact (F2.eq_zero_or_eq_one _).resolve_right (hn i t)
    rw [hz,Matrix.rank_zero] at hR
    omega
  have hp : (fun s => R i s)≠0 := by
    intro hz
    have hh := congrFun hz t
    rw [ht] at hh
    exact one_ne_zero hh
  have htcol : R.col t≠0 := by
    intro hz
    have hh := congrFun hz i
    change R i t=0 at hh
    rw [ht] at hh
    exact one_ne_zero hh
  refine ⟨i,hp,?_⟩
  intro s
  constructor
  · intro hs hz
    have hh := congrFun hz i
    change R i s=0 at hh
    rw [hs] at hh
    exact one_ne_zero hh
  · intro hs
    have he := binary_rank_one_columns_equal_general R (by omega) s t hs htcol
    exact (congrFun he i).trans ht

theorem binary_kernel_marker_support_ge_two {n k : Type*} [Fintype n] [Fintype k]
    (C : Matrix n k F2) (p : k → F2) (hp : p≠0) (hk : C*ᵥp=0)
    (hc : ∀ t,C.col t≠0) : 2≤(markerSupport p).card := by
  classical
  obtain ⟨t,ht⟩ : ∃ t,p t≠0 := by
    by_contra hn
    push Not at hn
    exact hp (funext hn)
  have ht1 : p t=1 := (F2.eq_zero_or_eq_one _).resolve_left ht
  have hpos : 0<(markerSupport p).card :=
    Finset.card_pos.2 ⟨t,Finset.mem_filter.2 ⟨mem_univ _,ht1⟩⟩
  by_contra hsmall
  have hcard : (markerSupport p).card=1 := by omega
  obtain ⟨s,hs⟩ := Finset.card_eq_one.1 hcard
  have hmem (u : k) : u∈markerSupport p ↔ u=s := by rw [hs,Finset.mem_singleton]
  have hs1 : p s=1 := (Finset.mem_filter.1 ((hmem s).2 rfl)).2
  have he : p=Pi.single s 1 := by
    funext u
    by_cases hu : u=s
    · subst u
      simp [hs1]
    · have hz : p u=0 := (F2.eq_zero_or_eq_one _).resolve_right
        (fun h1 => hu ((hmem u).1 (Finset.mem_filter.2 ⟨mem_univ _,h1⟩)))
      simp [hu,hz]
  apply hc s
  simpa only [he,Matrix.mulVec_single_one] using hk

theorem six_column_rank_five_kernel_eq_marker_line {n k : Type*} [Fintype n] [Fintype k]
    (C : Matrix n k F2) (p : k → F2) (hcard : Fintype.card k=6) (hC : C.rank=5)
    (hp : p≠0) (hCp : C*ᵥp=0) : LinearMap.ker C.mulVecLin=Submodule.span F2 {p} := by
  classical
  have hnull := LinearMap.finrank_range_add_finrank_ker C.mulVecLin
  rw [Module.finrank_fintype_fun_eq_card,hcard] at hnull
  change C.rank+Module.finrank F2 (LinearMap.ker C.mulVecLin)=6 at hnull
  have hdim : Module.finrank F2 (LinearMap.ker C.mulVecLin)=1 := by omega
  have hle : Submodule.span F2 {p}≤LinearMap.ker C.mulVecLin := by
    apply Submodule.span_le.2
    intro v hv
    rw [Set.mem_singleton_iff] at hv
    subst v
    exact hCp
  exact (Submodule.eq_of_le_of_finrank_eq hle ((finrank_span_singleton hp).trans hdim.symm)).symm

/-- Marker words are actual original evaluation rows, not independently
chosen support masks. Their kernel equations, support bounds and parity
follow from the complete ordinary tensor identity and selected minimality. -/
theorem actual_sem_point6_original_markers {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    ∃ p q : pointActive D x → F2,p≠0 ∧ q≠0 ∧
      fullActive D D.c x*ᵥp=0 ∧ fullActive D D.a x*ᵥq=0 ∧
      (∀ t,p t=1 ↔ (restrictedActive D D.a x).col t≠0) ∧
      (∀ t,q t=1 ↔ (restrictedActive D D.c x).col t≠0) ∧
      2≤(markerSupport p).card ∧ 2≤(markerSupport q).card ∧ p ⬝ᵥ q=0 ∧
      LinearMap.ker (fullActive D D.c x).mulVecLin=Submodule.span F2 {p} ∧
      LinearMap.ker (fullActive D D.a x).mulVecLin=Submodule.span F2 {q} := by
  classical
  have hR := actual_sem_point6_active_both_rank_one hr D hD x hx hs hl hk
  obtain ⟨i,hp,hpi⟩ := binary_rank_one_row_marker (restrictedActive D D.a x) hR.1
  obtain ⟨j,hq,hqj⟩ := binary_rank_one_row_marker (restrictedActive D D.c x) hR.2
  let p : pointActive D x → F2 := fun t => restrictedActive D D.a x i t
  let q : pointActive D x → F2 := fun t => restrictedActive D D.c x j t
  let w := Tensor3.basisRows (radical tau (vec 8 x)) i
  let z := Tensor3.basisRows (radical tau (vec 8 x)) j
  have hw : w∈radical tau (vec 8 x) := (Module.finBasis F2 (radical tau (vec 8 x)) i).property
  have hz : z∈radical tau (vec 8 x) := (Module.finBasis F2 (radical tau (vec 8 x)) j).property
  have hep : (fullActive D D.a x)ᵀ*ᵥw=p := by
    funext t
    change D.a t ⬝ᵥ w=w ⬝ᵥ D.a t
    exact dotProduct_comm _ _
  have heq : (fullActive D D.c x)ᵀ*ᵥz=q := by
    funext t
    change D.c t ⬝ᵥ z=z ⬝ᵥ D.c t
    exact dotProduct_comm _ _
  have hM := actual_original_active_factorization D hD x
  have hM' : tau.contract1 (vec 8 x)=fullActive D D.c x*(fullActive D D.a x)ᵀ := by
    rw [← tau_isSymm.contract1_symm (vec 8 x),hM,Matrix.transpose_mul,Matrix.transpose_transpose]
  have hCp : fullActive D D.c x*ᵥp=0 := by
    rw [← hep,Matrix.mulVec_mulVec,← hM']
    exact mem_radical.1 hw
  have hAq : fullActive D D.a x*ᵥq=0 := by
    rw [← heq,Matrix.mulVec_mulVec,← hM]
    exact mem_radical.1 hz
  have hnon := actual_live12_original_selected_full_factors_ne_zero D hD x hx hl
  have hA (t : pointActive D x) : (fullActive D D.a x).col t≠0 :=
    (hnon t (pointActive_subset_selected D x t.property)).1
  have hC (t : pointActive D x) : (fullActive D D.c x).col t≠0 :=
    (hnon t (pointActive_subset_selected D x t.property)).2.2
  have hps := binary_kernel_marker_support_ge_two (fullActive D D.c x) p hp hCp hC
  have hqs := binary_kernel_marker_support_ge_two (fullActive D D.a x) q hq hAq hA
  have hpar : p ⬝ᵥ q=0 := by
    rw [← heq,Matrix.dotProduct_mulVec,← Matrix.mulVec_transpose,Matrix.transpose_transpose,hCp,zero_dotProduct]
  have hF := actual_sem_point6_active_both_full_rank_five hr D hD x hx hs hl hk
  have hcard : Fintype.card (pointActive D x)=6 := by rw [Fintype.card_coe];exact hk
  have hpker := six_column_rank_five_kernel_eq_marker_line (fullActive D D.c x) p hcard hF.2 hp hCp
  have hqker := six_column_rank_five_kernel_eq_marker_line (fullActive D D.a x) q hcard hF.1 hq hAq
  exact ⟨p,q,hp,hq,hCp,hAq,hpi,hqj,hps,hqs,hpar,hpker,hqker⟩

end Sl3Rank.Sl3.Sem12Active
#print axioms Sl3Rank.Sl3.Sem12Active.binary_rank_one_row_marker
#print axioms Sl3Rank.Sl3.Sem12Active.binary_kernel_marker_support_ge_two
#print axioms Sl3Rank.Sl3.Sem12Active.six_column_rank_five_kernel_eq_marker_line
#print axioms Sl3Rank.Sl3.Sem12Active.actual_sem_point6_original_markers
