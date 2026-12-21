import sl3_F_2.alternating_three_rank5_F2.Fibres

namespace Sl3Rank.AltThree
open Matrix Bits Finset
set_option maxHeartbeats 1800000
set_option maxRecDepth 100000

/-- A binary line has only one nonzero vector. -/
theorem nonzero_eq_of_dim_le_one (U : Submodule F2 V6) (hU : Module.finrank F2 U≤1)
    (a b : V6) (ha : a∈U) (hb : b∈U) (ha0 : a≠0) (hb0 : b≠0) : a=b := by
  obtain ⟨v,hv⟩ := (finrank_le_one_iff (K := F2) (V := U)).1 hU
  obtain ⟨c,hc⟩ := hv ⟨a,ha⟩
  obtain ⟨d,hd⟩ := hv ⟨b,hb⟩
  have hc' : c • (v : V6)=a := congrArg Subtype.val hc
  have hd' : d • (v : V6)=b := congrArg Subtype.val hd
  rcases F2.eq_zero_or_eq_one c with rfl | h1
  · simp only [zero_smul] at hc';exact False.elim (ha0 hc'.symm)
  · rw [h1,one_smul] at hc'
    rcases F2.eq_zero_or_eq_one d with rfl | h1
    · simp only [zero_smul] at hd';exact False.elim (hb0 hd'.symm)
    · rw [h1,one_smul] at hd';exact hc'.symm.trans hd'

def productSpan {r : ℕ} (a b : Fin r → V3) : Submodule F2 V9 :=
  Submodule.span F2 (Set.range fun t => productVector (a t) (b t))

/-- Every rank-one-spanned space containing Alt3 has dimension at least five.
No independence or distinctness is assumed for its supplied generators. -/
theorem productSpan_dim_ge_five {r : ℕ} (a b : Fin r → V3)
    (hAlt : altSpace≤productSpan a b) : 5≤Module.finrank F2 (productSpan a b) := by
  classical
  let P := productSpan a b
  have hdim : 3≤Module.finrank F2 P := by
    have h := Submodule.finrank_mono hAlt
    rw [alt_dimension] at h
    exact h
  by_contra hn
  change ¬5≤Module.finrank F2 P at hn
  have hsmall : Module.finrank F2 P≤4 := by omega
  let f := sigma.domRestrict P
  have hk : LinearMap.ker f=altSpace.comap P.subtype := by
    change (LinearMap.ker sigma).comap P.subtype=altSpace.comap P.subtype
    rw [sigma_ker]
  have hkdim : Module.finrank F2 (LinearMap.ker f)=3 := by
    rw [hk,(Submodule.comapSubtypeEquivOfLe hAlt).finrank_eq,alt_dimension]
  have hnull := LinearMap.finrank_range_add_finrank_ker f
  have himdim : Module.finrank F2 (LinearMap.range f)≤1 := by omega
  have href : ∃ t,productVector (a t) (b t)≠0 := by
    by_contra h
    push Not at h
    have hbot : P=⊥ := by
      apply Submodule.span_eq_bot.2
      rintro v ⟨t,rfl⟩
      exact h t
    rw [hbot] at hdim
    simp at hdim
  obtain ⟨t0,ht0⟩ := href
  let u := productVector (a t0) (b t0)
  let v := productVector (b t0) (a t0)
  have hmem (t : Fin r) : sigma (productVector (a t) (b t))∈LinearMap.range f :=
    ⟨⟨productVector (a t) (b t),Submodule.subset_span ⟨t,rfl⟩⟩,rfl⟩
  have hnon (t : Fin r) (ht : productVector (a t) (b t)≠0) :
      sigma (productVector (a t) (b t))≠0 := fun hh => ht (product_zero_image _ _ hh)
  have hP : P≤Submodule.span F2 {u,v} := by
    apply Submodule.span_le.2
    rintro z ⟨t,rfl⟩
    change productVector (a t) (b t)∈Submodule.span F2 {u,v}
    by_cases ht : productVector (a t) (b t)=0
    · rw [ht];exact Submodule.zero_mem _
    · have heq := nonzero_eq_of_dim_le_one (LinearMap.range f) himdim _ _ (hmem t) (hmem t0)
        (hnon t ht) (hnon t0 ht0)
      rcases product_fibre (a t) (b t) (a t0) (b t0) heq with hh | hh
      · rw [hh];exact Submodule.subset_span (by simp [u])
      · rw [hh];exact Submodule.subset_span (by simp [v])
  have hpdim : Module.finrank F2 (Submodule.span F2 ({u,v} : Set V9))≤2 := by
    have hs : ({u,v} : Set V9)=Set.range (![u,v] : Fin 2 → V9) := by
      ext z
      simp [or_comm]
    have hh := finrank_range_le_card (R := F2) (![u,v] : Fin 2 → V9)
    change Module.finrank F2 (Submodule.span F2 (Set.range (![u,v] : Fin 2 → V9)))≤2 at hh
    rwa [← hs] at hh
  have hpd := (Submodule.finrank_mono hP).trans hpdim
  omega

end Sl3Rank.AltThree
#print axioms Sl3Rank.AltThree.productSpan_dim_ge_five
