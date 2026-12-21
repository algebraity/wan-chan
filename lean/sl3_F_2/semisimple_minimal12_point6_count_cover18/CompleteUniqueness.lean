import sl3_F_2.semisimple_minimal12_point6_count_cover18.CompleteLayout

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def canonicalPairLine : Fin 27 → ℕ := ![1,1,1,1,1,2,2,2,2,2,3,3,3,8,8,8,9,9,9,10,10,10,11,11,11,11,11]

theorem canonical_active_basis_profiles : ∀ p : Fin 27,∀ j : Fin 5,∀ h : Fin 4,
    vec 8 (canonicalActiveBasis p j) ⬝ᵥ canonicalW h=
      if j=4 then bitF (canonicalPairLine p) h.val else 0 := by decide +kernel

def remainderDomainSeparator : Fin 27 → Fin 27 → ℕ := ![![0,16,16,8,8,8,16,8,8,8,8,16,8,8,0,8,0,8,8,8,16,8,8,8,16,8,8],![32,0,32,8,8,8,0,8,8,8,8,0,8,8,32,8,32,8,8,8,32,8,8,8,32,8,8],![48,48,0,8,8,8,48,8,8,8,8,48,8,8,48,8,48,8,8,8,0,8,8,8,0,8,8],![2,2,2,0,2,16,2,2,0,16,2,2,0,16,2,2,2,2,16,16,2,2,2,2,2,16,2],![10,10,10,10,0,10,10,16,10,10,16,10,10,10,10,16,10,16,10,10,10,0,16,16,10,10,0],![2,2,2,32,2,0,2,2,32,32,2,2,32,0,2,2,2,2,32,0,2,2,2,2,2,32,2],![32,0,32,8,8,8,0,8,8,8,8,0,8,8,32,8,32,8,8,8,32,8,8,8,32,8,8],![10,10,10,10,32,10,10,0,10,10,32,10,10,10,10,32,10,0,10,10,10,32,32,0,10,10,32],![2,2,2,0,2,16,2,2,0,16,2,2,0,16,2,2,2,2,16,16,2,2,2,2,2,16,2],![2,2,2,48,2,48,2,2,48,0,2,2,48,48,2,2,2,2,0,48,2,2,2,2,2,0,2],![10,10,10,10,48,10,10,48,10,10,0,10,10,10,10,0,10,48,10,10,10,48,0,48,10,10,48],![32,0,32,8,8,8,0,8,8,8,8,0,8,8,32,8,32,8,8,8,32,8,8,8,32,8,8],![2,2,2,0,2,16,2,2,0,16,2,2,0,16,2,2,2,2,16,16,2,2,2,2,2,16,2],![2,2,2,32,2,0,2,2,32,32,2,2,32,0,2,2,2,2,32,0,2,2,2,2,2,32,2],![0,16,16,8,8,8,16,8,8,8,8,16,8,8,0,8,0,8,8,8,16,8,8,8,16,8,8],![10,10,10,10,48,10,10,48,10,10,0,10,10,10,10,0,10,48,10,10,10,48,0,48,10,10,48],![0,16,16,8,8,8,16,8,8,8,8,16,8,8,0,8,0,8,8,8,16,8,8,8,16,8,8],![10,10,10,10,32,10,10,0,10,10,32,10,10,10,10,32,10,0,10,10,10,32,32,0,10,10,32],![2,2,2,48,2,48,2,2,48,0,2,2,48,48,2,2,2,2,0,48,2,2,2,2,2,0,2],![2,2,2,32,2,0,2,2,32,32,2,2,32,0,2,2,2,2,32,0,2,2,2,2,2,32,2],![48,48,0,8,8,8,48,8,8,8,8,48,8,8,48,8,48,8,8,8,0,8,8,8,0,8,8],![10,10,10,10,0,10,10,16,10,10,16,10,10,10,10,16,10,16,10,10,10,0,16,16,10,10,0],![10,10,10,10,48,10,10,48,10,10,0,10,10,10,10,0,10,48,10,10,10,48,0,48,10,10,48],![10,10,10,10,32,10,10,0,10,10,32,10,10,10,10,32,10,0,10,10,10,32,32,0,10,10,32],![48,48,0,8,8,8,48,8,8,8,8,48,8,8,48,8,48,8,8,8,0,8,8,8,0,8,8],![2,2,2,48,2,48,2,2,48,0,2,2,48,48,2,2,2,2,0,48,2,2,2,2,2,0,2],![10,10,10,10,0,10,10,16,10,10,16,10,10,10,10,16,10,16,10,10,10,0,16,16,10,10,0]]

def remainderDomainSeparationBasis : Fin 27 → Fin 27 → Fin 5 := ![![0,3,3,2,2,2,3,2,2,2,2,3,2,2,0,2,0,2,2,2,3,2,2,2,3,2,2],![3,0,3,2,2,2,0,2,2,2,2,0,2,2,3,2,3,2,2,2,3,2,2,2,3,2,2],![3,3,0,2,2,2,3,2,2,2,2,3,2,2,3,2,3,2,2,2,0,2,2,2,0,2,2],![1,1,1,0,2,3,1,2,0,3,2,1,0,3,1,2,1,2,3,3,1,2,2,2,1,3,2],![1,1,1,2,0,2,1,3,2,2,3,1,2,2,1,3,1,3,2,2,1,0,3,3,1,2,0],![1,1,1,3,2,0,1,2,3,3,2,1,3,0,1,2,1,2,3,0,1,2,2,2,1,3,2],![3,0,3,2,2,2,0,2,2,2,2,0,2,2,3,2,3,2,2,2,3,2,2,2,3,2,2],![1,1,1,2,3,2,1,0,2,2,3,1,2,2,1,3,1,0,2,2,1,3,3,0,1,2,3],![1,1,1,0,2,3,1,2,0,3,2,1,0,3,1,2,1,2,3,3,1,2,2,2,1,3,2],![1,1,1,3,2,3,1,2,3,0,2,1,3,3,1,2,1,2,0,3,1,2,2,2,1,0,2],![1,1,1,2,3,2,1,3,2,2,0,1,2,2,1,0,1,3,2,2,1,3,0,3,1,2,3],![3,0,3,2,2,2,0,2,2,2,2,0,2,2,3,2,3,2,2,2,3,2,2,2,3,2,2],![1,1,1,0,2,3,1,2,0,3,2,1,0,3,1,2,1,2,3,3,1,2,2,2,1,3,2],![1,1,1,3,2,0,1,2,3,3,2,1,3,0,1,2,1,2,3,0,1,2,2,2,1,3,2],![0,3,3,2,2,2,3,2,2,2,2,3,2,2,0,2,0,2,2,2,3,2,2,2,3,2,2],![1,1,1,2,3,2,1,3,2,2,0,1,2,2,1,0,1,3,2,2,1,3,0,3,1,2,3],![0,3,3,2,2,2,3,2,2,2,2,3,2,2,0,2,0,2,2,2,3,2,2,2,3,2,2],![1,1,1,2,3,2,1,0,2,2,3,1,2,2,1,3,1,0,2,2,1,3,3,0,1,2,3],![1,1,1,3,2,3,1,2,3,0,2,1,3,3,1,2,1,2,0,3,1,2,2,2,1,0,2],![1,1,1,3,2,0,1,2,3,3,2,1,3,0,1,2,1,2,3,0,1,2,2,2,1,3,2],![3,3,0,2,2,2,3,2,2,2,2,3,2,2,3,2,3,2,2,2,0,2,2,2,0,2,2],![1,1,1,2,0,2,1,3,2,2,3,1,2,2,1,3,1,3,2,2,1,0,3,3,1,2,0],![1,1,1,2,3,2,1,3,2,2,0,1,2,2,1,0,1,3,2,2,1,3,0,3,1,2,3],![1,1,1,2,3,2,1,0,2,2,3,1,2,2,1,3,1,0,2,2,1,3,3,0,1,2,3],![3,3,0,2,2,2,3,2,2,2,2,3,2,2,3,2,3,2,2,2,0,2,2,2,0,2,2],![1,1,1,3,2,3,1,2,3,0,2,1,3,3,1,2,1,2,0,3,1,2,2,2,1,0,2],![1,1,1,2,0,2,1,3,2,2,3,1,2,2,1,3,1,3,2,2,1,0,3,3,1,2,0]]

theorem canonical_remainder_separators : ∀ p q : Fin 27,
    canonicalPairPoint p≠canonicalPairPoint q →
    (∀ j : Fin 5,vec 8 (canonicalRemainderBasis p j) ⬝ᵥ vec 8 (remainderDomainSeparator p q)=0) ∧
    vec 8 (canonicalRemainderBasis q (remainderDomainSeparationBasis p q)) ⬝ᵥ
      vec 8 (remainderDomainSeparator p q)=1 := by decide +kernel

theorem canonical_coupled_labels_injective : ∀ p q : Fin 27,
    (∀ h : Fin 4,bitF (canonicalPairLine p) h.val=bitF (canonicalPairLine q) h.val) →
      canonicalPairPoint p=canonicalPairPoint q → p=q := by decide +kernel

theorem span_full_covector_point_zero (U : Fin 5 → Fin 8 → F2)
    (y v : Fin 8 → F2) (hU : ∀ j,U j ⬝ᵥ y=0)
    (hv : v∈Submodule.span F2 (Set.range U)) : v ⬝ᵥ y=0 := by
  classical
  obtain ⟨c,hc⟩ := (Submodule.mem_span_range_iff_exists_fun F2).1 hv
  rw [← hc,sum_dotProduct]
  simp only [smul_dotProduct,smul_eq_mul,hU,mul_zero,Finset.sum_const_zero]

theorem remainder_span_inclusion_identifies_point (p q : Fin 27)
    (hsub : Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (canonicalRemainderBasis q j))≤
      Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (canonicalRemainderBasis p j))) :
    canonicalPairPoint p=canonicalPairPoint q := by
  by_contra hn
  have hs:=canonical_remainder_separators p q hn
  have hm:=hsub (Submodule.subset_span ⟨remainderDomainSeparationBasis p q,rfl⟩)
  have hz:=span_full_covector_point_zero _ _ _ hs.1 hm
  exact one_ne_zero (hs.2.symm.trans hz)

theorem active_domain_profile_scalar (p : Fin 27) (v : Fin 8 → F2)
    (hv : v∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (canonicalActiveBasis p j))) :
    ∃ c : F2,∀ h : Fin 4,v ⬝ᵥ canonicalW h=c*bitF (canonicalPairLine p) h.val := by
  classical
  obtain ⟨c,hc⟩ := (Submodule.mem_span_range_iff_exists_fun F2).1 hv
  refine ⟨c 4,?_⟩
  intro h
  rw [← hc,sum_dotProduct]
  simp only [smul_dotProduct,smul_eq_mul]
  calc
    (∑ j,c j*(vec 8 (canonicalActiveBasis p j) ⬝ᵥ canonicalW h))=
        c 4*(vec 8 (canonicalActiveBasis p 4) ⬝ᵥ canonicalW h) := by
      apply Finset.sum_eq_single 4
      · intro j hj hj4
        rw [canonical_active_basis_profiles,if_neg hj4,mul_zero]
      · simp
    _=c 4*bitF (canonicalPairLine p) h.val := by rw [canonical_active_basis_profiles,if_pos rfl]

theorem positive_active_domain_identifies_line (p : Fin 27) (v : Fin 8 → F2)
    (hv : v∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (canonicalActiveBasis p j)))
    (hpos : ∃ z∈radical tau (vec 8 64),v ⬝ᵥ z≠0) :
    ∀ h : Fin 4,v ⬝ᵥ canonicalW h=bitF (canonicalPairLine p) h.val := by
  obtain ⟨c,hc⟩:=active_domain_profile_scalar p v hv
  have hc1 : c=1 := (F2.eq_zero_or_eq_one c).resolve_left (by
    intro hc0
    obtain ⟨z,hz,hn⟩:=hpos
    obtain ⟨w,rfl⟩:=canonical_radical_cover z hz
    apply hn
    rw [canonicalPoint,dotProduct_sum]
    simp only [dotProduct_smul,smul_eq_mul,hc,hc0,zero_mul,mul_zero,Finset.sum_const_zero])
  intro h
  simpa only [hc1,one_mul] using hc h

theorem canonical_raw_active_domains {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (i : Fin 40) (a c : Fin 27) (hc : CanonicalOriginalRawCase D e i a c)
    (t : pointActive D 64) :
    D.a t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (canonicalActiveBasis a j)) ∧
    D.c t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (canonicalActiveBasis c j)) := by
  classical
  have hsel:=canonical_selected_eq_image D e (representativeProfiles i) hc.1 hc.2.1
  have ht:=pointActive_subset_selected D 64 t.property
  rw [hsel] at ht
  obtain ⟨u,hu,he⟩:=Finset.mem_image.1 ht
  have hb : bitF (canonicalProfile i u) 2=1 := by
    have hh:=hc.1 u 2
    change D.b (e u) ⬝ᵥ vec 8 64=_ at hh
    rw [he] at hh
    exact hh.symm.trans (Finset.mem_filter.1 t.property).2
  constructor
  · simpa only [canonicalLayoutLeft,if_pos hb,he] using hc.2.2.1 u
  · simpa only [canonicalLayoutRight,if_pos hb,he] using hc.2.2.2.1 u

theorem canonical_raw_remainder_span_bounds {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (i : Fin 40) (a c : Fin 27) (hc : CanonicalOriginalRawCase D e i a c) :
    Submodule.span F2 (Set.range fun t : ↥(selected D 64\pointActive D 64) => D.a t)≤
      Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (canonicalRemainderBasis c j)) ∧
    Submodule.span F2 (Set.range fun t : ↥(selected D 64\pointActive D 64) => D.c t)≤
      Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (canonicalRemainderBasis a j)) := by
  classical
  have hsel:=canonical_selected_eq_image D e (representativeProfiles i) hc.1 hc.2.1
  have hh (t : ↥(selected D 64\pointActive D 64)) :
      D.a t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (canonicalRemainderBasis c j)) ∧
      D.c t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (canonicalRemainderBasis a j)) := by
    have ht : (t : Fin r)∈Finset.image e univ := by
      simpa only [hsel] using (Finset.mem_sdiff.1 t.property).1
    have hn:=(Finset.mem_sdiff.1 t.property).2
    obtain ⟨u,hu,he⟩:=Finset.mem_image.1 ht
    have hb : ¬bitF (canonicalProfile i u) 2=1 := by
      intro h1
      apply hn
      apply Finset.mem_filter.2
      refine ⟨mem_univ _,?_⟩
      have hp:=hc.1 u 2
      change D.b (e u) ⬝ᵥ vec 8 64=_ at hp
      rw [he] at hp
      exact hp.trans h1
    constructor
    · simpa only [canonicalLayoutLeft,if_neg hb,he] using hc.2.2.1 u
    · simpa only [canonicalLayoutRight,if_neg hb,he] using hc.2.2.2.1 u
  constructor
  · apply Submodule.span_le.2
    rintro v ⟨t,rfl⟩
    exact (hh t).1
  · apply Submodule.span_le.2
    rintro v ⟨t,rfl⟩
    exact (hh t).2

theorem canonical_complete_choices_unique_of_raw {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (i : Fin 40) (a c a' c' : Fin 27)
    (hc : CanonicalOriginalRawCase D e i a c)
    (hcomplete : CanonicalOriginalCompleteRawCase D e i a' c') : a=a' ∧ c=c' := by
  have hspan:=canonical_raw_remainder_span_bounds D e i a c hc
  have hpa : canonicalPairPoint a=canonicalPairPoint a' := by
    apply remainder_span_inclusion_identifies_point
    rw [← hcomplete.thirdRemainderSpan]
    exact hspan.2
  have hpc : canonicalPairPoint c=canonicalPairPoint c' := by
    apply remainder_span_inclusion_identifies_point
    rw [← hcomplete.firstRemainderSpan]
    exact hspan.1
  constructor
  · apply canonical_coupled_labels_injective a a' _ hpa
    obtain ⟨t,z,hz,hn⟩:=hcomplete.firstPositive
    have h1:=positive_active_domain_identifies_line a (D.a t)
      (canonical_raw_active_domains D e i a c hc t).1 ⟨z,hz,hn⟩
    have h2:=positive_active_domain_identifies_line a' (D.a t)
      (canonical_raw_active_domains D e i a' c' hcomplete.raw t).1 ⟨z,hz,hn⟩
    intro h
    exact (h1 h).symm.trans (h2 h)
  · apply canonical_coupled_labels_injective c c' _ hpc
    obtain ⟨t,z,hz,hn⟩:=hcomplete.thirdPositive
    have h1:=positive_active_domain_identifies_line c (D.c t)
      (canonical_raw_active_domains D e i a c hc t).2 ⟨z,hz,hn⟩
    have h2:=positive_active_domain_identifies_line c' (D.c t)
      (canonical_raw_active_domains D e i a' c' hcomplete.raw t).2 ⟨z,hz,hn⟩
    intro h
    exact (h1 h).symm.trans (h2 h)

/-- An actual raw-case witness forces the complete original supports,
positive active witnesses and exact remainder spans for the SAME literal pair.
No extra outside-support or positivity premise is needed at the actual leaf. -/
theorem canonical_actual_raw_case_supplies_complete_witness {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)
    (hc : CanonicalOriginalRawCase D e i a c) :
    CanonicalOriginalCompleteRawCase D e i a c := by
  obtain ⟨a',c',hcomplete⟩:=canonical_original_complete_raw_case_cover hr D hD e i hc.1 hc.2.1
  obtain ⟨ha,hc⟩:=canonical_complete_choices_unique_of_raw D e i a c a' c' hc hcomplete
  subst a'
  subst c'
  exact hcomplete

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_active_basis_profiles
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_coupled_labels_injective
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.span_full_covector_point_zero
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.active_domain_profile_scalar
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.positive_active_domain_identifies_line
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_raw_active_domains
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_raw_remainder_span_bounds
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_complete_choices_unique_of_raw
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_actual_raw_case_supplies_complete_witness
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_remainder_separators
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.remainder_span_inclusion_identifies_point
