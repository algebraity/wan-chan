import sl3_F_2.semisimple_minimal12_point6_count_cover18.OriginalRawCases

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors
open Sem12CompletionCover Sem12NineRemainderDomains
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def canonicalPairPoint : Fin 27 → ℕ := ![4,128,132,192,196,1,128,129,192,193,69,128,192,1,4,69,4,129,193,1,132,196,69,129,132,193,196]

theorem canonical_pair_points : ∀ p : Fin 27,
    (nineContexts 1 (pairContexts 1 p).domain).y=canonicalPairPoint (canonicalPairBack p) := by decide +kernel

/-- The raw source case together with the original support and positivity
witnesses needed by the common-point and forced-zero certificates. -/
structure CanonicalOriginalCompleteRawCase {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (i : Fin 40) (a c : Fin 27) : Prop where
  raw : CanonicalOriginalRawCase D e i a c
  firstRemainderSpan : Submodule.span F2 (Set.range fun t :
    ↥(selected D 64\pointActive D 64) => D.a t)=
    Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (canonicalRemainderBasis c j))
  thirdRemainderSpan : Submodule.span F2 (Set.range fun t :
    ↥(selected D 64\pointActive D 64) => D.c t)=
    Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (canonicalRemainderBasis a j))
  firstPositive : ∃ t : pointActive D 64,∃ z∈radical tau (vec 8 64),D.a t ⬝ᵥ z≠0
  thirdPositive : ∃ t : pointActive D 64,∃ z∈radical tau (vec 8 64),D.c t ⬝ᵥ z≠0
  firstOffR : ∀ t,t∉selected D 64\pointActive D 64 → D.a t ⬝ᵥ vec 8 (canonicalPairPoint a)=0
  thirdOffR : ∀ t,t∉selected D 64\pointActive D 64 → D.c t ⬝ᵥ vec 8 (canonicalPairPoint c)=0

theorem canonical_original_complete_raw_case_cover {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 40)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ canonicalW h=bitF (canonicalProfile i t) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ canonicalW h=0) :
    ∃ a c : Fin 27,CanonicalOriginalCompleteRawCase D e i a c := by
  have hl := canonical_profiles_live12 D e (representativeProfiles i) hq hout
  have hk := canonical_representative_own_six D e i hq hout
  obtain ⟨j,hj,a,c,hAa,hCc,hAr,hCr,hAn,hCn,hAv,hCv⟩ :=
    actual_sem_point6_both_original_coupled_full_domain_cover hr D hD 64 (by decide +kernel)
      (by decide +kernel) hl hk
  have hj1 := canonical_context_unique j hj
  subst j
  have ha := canonical_pair_domains a
  have hc := canonical_pair_domains c
  have hsel := canonical_selected_eq_image D e (representativeProfiles i) hq hout
  have hm (t : Fin 12) : e t∈selected D 64 := by rw [hsel];exact Finset.mem_image.2 ⟨t,mem_univ _,rfl⟩
  have heval (t : Fin 12) : D.b (e t) ⬝ᵥ vec 8 64=bitF (canonicalProfile i t) 2 := hq t 2
  refine ⟨canonicalPairBack a,canonicalPairBack c,?_,?_,?_,hAn,hCn,?_,?_⟩
  · refine ⟨hq,hout,?_,?_,?_,?_⟩
    · intro t
      by_cases ht : bitF (canonicalProfile i t) 2=1
      · have hp : e t∈pointActive D 64 := Finset.mem_filter.2 ⟨mem_univ _,(heval t).trans ht⟩
        have hh := hAa ⟨e t,hp⟩
        rw [ha.1,spanL_ofFn] at hh
        simpa only [canonicalLayoutLeft,if_pos ht] using hh
      · have hp : e t∉pointActive D 64 := fun hh => ht ((heval t).symm.trans (Finset.mem_filter.1 hh).2)
        have hh : D.a (e t)∈spanL 8 (nineContexts 1 (pairContexts 1 c).domain).basis5 := by
          rw [← hAr]
          exact Submodule.subset_span ⟨⟨e t,Finset.mem_sdiff.2 ⟨hm t,hp⟩⟩,rfl⟩
        rw [hc.2,spanL_ofFn] at hh
        simpa only [canonicalLayoutLeft,if_neg ht] using hh
    · intro t
      by_cases ht : bitF (canonicalProfile i t) 2=1
      · have hp : e t∈pointActive D 64 := Finset.mem_filter.2 ⟨mem_univ _,(heval t).trans ht⟩
        have hh := hCc ⟨e t,hp⟩
        rw [hc.1,spanL_ofFn] at hh
        simpa only [canonicalLayoutRight,if_pos ht] using hh
      · have hp : e t∉pointActive D 64 := fun hh => ht ((heval t).symm.trans (Finset.mem_filter.1 hh).2)
        have hh : D.c (e t)∈spanL 8 (nineContexts 1 (pairContexts 1 a).domain).basis5 := by
          rw [← hCr]
          exact Submodule.subset_span ⟨⟨e t,Finset.mem_sdiff.2 ⟨hm t,hp⟩⟩,rfl⟩
        rw [ha.2,spanL_ofFn] at hh
        simpa only [canonicalLayoutRight,if_neg ht] using hh
    · intro t
      exact actual_live12_original_selected_full_factors_ne_zero D hD 64 (by decide +kernel) hl (e t) (hm t)
    · have hh := canonical_original_coefficient_equations D hD e i hq hout
      rw [canonical_target_eq] at hh
      exact hh
  · rw [hc.2,spanL_ofFn] at hAr
    exact hAr
  · rw [ha.2,spanL_ofFn] at hCr
    exact hCr
  · intro t ht
    have hh := hAv t ht
    rw [canonical_pair_points] at hh
    exact hh
  · intro t ht
    have hh := hCv t ht
    rw [canonical_pair_points] at hh
    exact hh

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_pair_points
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_original_complete_raw_case_cover
