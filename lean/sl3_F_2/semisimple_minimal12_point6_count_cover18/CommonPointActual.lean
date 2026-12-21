import sl3_F_2.semisimple_minimal12_point6_count_cover18.CommonPointRawData
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CompleteUniqueness
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.CommonPointLeaves

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors Sem12CommonPoint
set_option maxHeartbeats 100000000
set_option maxRecDepth 200000

theorem canonical_pair_point_rank_four (p : Fin 27) :
    (tau.contract1 (vec 8 (canonicalPairPoint p))).rank=4 := by
  rw [rank_contract1_vec]
  have hh : ∀ q : Fin 27,rankRows 8 (List.ofFn (contrRows (canonicalPairPoint q)))=4 := by decide +kernel
  exact hh p

theorem canonical_original_remainder_eq_profiles {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r) (i : Fin 40)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ canonicalW h=bitF (canonicalProfile i t) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ canonicalW h=0) :
    selected D 64\pointActive D 64=representedR e (canonicalProfile i) := by
  classical
  have hsel := canonical_selected_eq_image D e (representativeProfiles i) hq hout
  have heval (t : Fin 12) : D.b (e t) ⬝ᵥ vec 8 64=bitF (canonicalProfile i t) 2 := hq t 2
  ext j
  constructor
  · intro hj
    have hs:= (Finset.mem_sdiff.1 hj).1
    have hn:= (Finset.mem_sdiff.1 hj).2
    rw [hsel] at hs
    obtain ⟨t,ht,rfl⟩:=Finset.mem_image.1 hs
    apply Finset.mem_image.2
    refine ⟨t,Finset.mem_filter.2 ⟨mem_univ _,?_⟩,rfl⟩
    apply (F2.eq_zero_or_eq_one _).resolve_right
    intro h1
    exact hn (Finset.mem_filter.2 ⟨mem_univ _,(heval t).trans h1⟩)
  · intro hj
    obtain ⟨t,ht,rfl⟩:=Finset.mem_image.1 hj
    refine Finset.mem_sdiff.2 ⟨?_,?_⟩
    · rw [hsel]
      exact Finset.mem_image.2 ⟨t,mem_univ _,rfl⟩
    · intro hp
      have h1 : D.b (e t) ⬝ᵥ vec 8 64=1 := (Finset.mem_filter.1 hp).2
      have h0 : bitF (canonicalProfile i t) 2=0 := (Finset.mem_filter.1 ht).2
      exact one_ne_zero (h1.symm.trans ((heval t).trans h0))

/-- Every listed common-point case now receives its actual physical rank-four
point and both whole-original-support containments from the complete witness.
There is no rank, support or middle-count premise left at the literal leaf. -/
theorem all896_complete_original_common_point_cases_impossible (m : Fin 896)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r)
    (hc : CanonicalOriginalCompleteRawCase D e (commonPointRawKey m).1
      (commonPointRawKey m).2.1 (commonPointRawKey m).2.2) : False := by
  have hp:=common_point_raw_key_semantics m
  have hR:=canonical_original_remainder_eq_profiles D e (commonPointRawKey m).1 hc.raw.1 hc.raw.2.1
  have hA : firstSupport D (vec 8 (canonicalPairPoint (commonPointRawKey m).2.1))⊆
      representedR e (commonPointCaseLeaf m).profiles := by
    rw [hp.2.1,← hR]
    intro t ht
    by_contra hn
    have hz:=hc.firstOffR t hn
    exact one_ne_zero ((Finset.mem_filter.1 ht).2.symm.trans hz)
  have hC : thirdSupport D (vec 8 (canonicalPairPoint (commonPointRawKey m).2.1))⊆
      representedR e (commonPointCaseLeaf m).profiles := by
    rw [hp.2.1,← hR]
    intro t ht
    by_contra hn
    have hz:=hc.thirdOffR t hn
    rw [← hp.2.2.1] at hz
    exact one_ne_zero ((Finset.mem_filter.1 ht).2.symm.trans hz)
  apply all_common_point_case_original_impossible m D hD e canonicalW _
    (vec 8 (canonicalPairPoint (commonPointRawKey m).2.1)) hp.2.2.2.2 _ hA hC
  · simpa only [hp.2.1] using hc.raw.1
  · exact canonical_pair_point_rank_four _

/-- The actual raw-case interface supplies all complete same-label support
facts. All896 literal common-point cases therefore have no additional rank,
original-support, middle-count, positivity or normal-form premise. -/
theorem all896_actual_original_raw_common_point_cases_impossible (m : Fin 896)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r)
    (hc : CanonicalOriginalRawCase D e (commonPointRawKey m).1
      (commonPointRawKey m).2.1 (commonPointRawKey m).2.2) : False :=
  all896_complete_original_common_point_cases_impossible m D hD e
    (canonical_actual_raw_case_supplies_complete_witness hr D hD e (commonPointRawKey m).1
      (commonPointRawKey m).2.1 (commonPointRawKey m).2.2 hc)

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_original_remainder_eq_profiles
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.all896_complete_original_common_point_cases_impossible
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_pair_point_rank_four
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.all896_actual_original_raw_common_point_cases_impossible
