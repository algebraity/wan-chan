import sl3_F_2.semisimple_minimal12_point6_count_cover18.CompleteUniqueness
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.ForcedZeroChains

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

theorem canonical_active_nonlast_annihilates_radical (p : Fin 27) (j : Fin 5) (hj : j≠4)
    (z : Fin 8 → F2) (hz : z∈radical tau (vec 8 64)) :
    vec 8 (canonicalActiveBasis p j) ⬝ᵥ z=0 := by
  obtain ⟨w,rfl⟩:=canonical_radical_cover z hz
  rw [canonicalPoint,dotProduct_sum]
  simp only [dotProduct_smul,smul_eq_mul,canonical_active_basis_profiles,if_neg hj,
    mul_zero,Finset.sum_const_zero]

theorem canonical_positive_original_active_reindex {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r) (i : Fin 40)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ canonicalW h=bitF (canonicalProfile i t) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ canonicalW h=0)
    (f : Fin r → Fin 8 → F2)
    (hpos : ∃ t : pointActive D 64,∃ z∈radical tau (vec 8 64),f t ⬝ᵥ z≠0) :
    ∃ t : Fin 12,bitF (canonicalProfile i t) 2=1 ∧
      ∃ z∈radical tau (vec 8 64),f (e t) ⬝ᵥ z≠0 := by
  obtain ⟨t,z,hz,hn⟩:=hpos
  have hsel:=canonical_selected_eq_image D e (representativeProfiles i) hq hout
  have ht:=pointActive_subset_selected D 64 t.property
  rw [hsel] at ht
  obtain ⟨u,hu,he⟩:=Finset.mem_image.1 ht
  refine ⟨u,?_,z,hz,?_⟩
  · have hh:=hq u 2
    change D.b (e u) ⬝ᵥ vec 8 64=_ at hh
    rw [he] at hh
    exact hh.symm.trans (Finset.mem_filter.1 t.property).2
  · simpa only [he] using hn

/-- A checked original forced-zero target with the exact literal raw layout
uses the actual same-label positive witness. No extra support, positivity,
nonzero, factor-lift, or active-domain premise remains at this actual interface. -/
theorem original_forced_zero_target_complete_actual_impossible
    (s : OriginalForcedZeroChainTarget) (hg : s.good)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)
    (hp : s.profiles=canonicalProfile i)
    (hleft : s.left=canonicalLayoutLeft i a c)
    (hright : s.right=canonicalLayoutRight i a c)
    (htarget : s.target=canonicalTargetCode)
    (hc : CanonicalOriginalCompleteRawCase D e i a c) : False := by
  have hpositiveA:=canonical_positive_original_active_reindex D e i hc.raw.1 hc.raw.2.1 D.a hc.firstPositive
  have hpositiveC:=canonical_positive_original_active_reindex D e i hc.raw.1 hc.raw.2.1 D.c hc.thirdPositive
  apply s.ordinary_impossible (W := radical tau (vec 8 64)) hg (fun t => D.a (e t)) (fun t => D.c (e t))
  · rw [hp,htarget]
    exact hc.raw.2.2.2.2.2
  · rw [hleft]
    exact hc.raw.2.2.1
  · rw [hright]
    exact hc.raw.2.2.2.1
  · intro t
    exact ⟨(hc.raw.2.2.2.2.1 t).1,(hc.raw.2.2.2.2.1 t).2.2⟩
  · intro t ht j hj z hz
    have hb : bitF (canonicalProfile i t) 2=1 := by
      rw [← hp]
      exact (Finset.mem_filter.1 ht).2
    rw [hleft,canonicalLayoutLeft,if_pos hb]
    exact canonical_active_nonlast_annihilates_radical a j hj z hz
  · intro t ht j hj z hz
    have hb : bitF (canonicalProfile i t) 2=1 := by
      rw [← hp]
      exact (Finset.mem_filter.1 ht).2
    rw [hright,canonicalLayoutRight,if_pos hb]
    exact canonical_active_nonlast_annihilates_radical c j hj z hz
  · split_ifs
    · obtain ⟨t,ht,z,hz,hn⟩:=hpositiveC
      refine ⟨t,Finset.mem_filter.2 ⟨mem_univ _,?_⟩,z,hz,hn⟩
      simpa only [hp] using ht
    · obtain ⟨t,ht,z,hz,hn⟩:=hpositiveA
      refine ⟨t,Finset.mem_filter.2 ⟨mem_univ _,?_⟩,z,hz,hn⟩
      simpa only [hp] using ht

theorem original_forced_zero_target_actual_raw_impossible
    (s : OriginalForcedZeroChainTarget) (hg : s.good)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)
    (hp : s.profiles=canonicalProfile i)
    (hleft : s.left=canonicalLayoutLeft i a c)
    (hright : s.right=canonicalLayoutRight i a c)
    (htarget : s.target=canonicalTargetCode)
    (hc : CanonicalOriginalRawCase D e i a c) : False := by
  exact original_forced_zero_target_complete_actual_impossible s hg D e i a c hp hleft hright htarget
    (canonical_actual_raw_case_supplies_complete_witness hr D hD e i a c hc)

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_active_nonlast_annihilates_radical
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_positive_original_active_reindex
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_forced_zero_target_complete_actual_impossible
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_forced_zero_target_actual_raw_impossible
