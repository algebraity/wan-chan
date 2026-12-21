import sl3_F_2.semisimple_minimal12_point6_count_cover18.CommonPointActual
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CompleteUniqueness
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.AugmentedMinorChains

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors Sem12CommonPoint
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def canonicalPairPointCoordinates : Fin 27 → ℕ :=
  ![2,8,10,12,14,1,8,9,12,13,7,8,12,1,2,7,2,9,13,1,10,14,7,9,10,13,14]

theorem canonical_pair_point_coordinates : ∀ a : Fin 27,
    vec 8 (canonicalPairPoint a)=
      ∑ h : Fin 4,vec 4 (canonicalPairPointCoordinates a) h • canonicalW h := by decide +kernel

theorem canonical_profile_remainder_card_six : ∀ i : Fin 40,
    (profileR (canonicalProfile i)).card=6 := by decide +kernel

/-- The actual full original decomposition supplies all six diagonal values
at the same physical common point. The support and middle-count premises are
derived from the complete raw witness and checked literal profile conditions. -/
theorem canonical_complete_common_point_original_diagonals {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)
    (hc : CanonicalOriginalCompleteRawCase D e i a c)
    (hsame : canonicalPairPoint a=canonicalPairPoint c)
    (hB : 2≤(profileMiddleSupport (canonicalProfile i) (canonicalPairPointCoordinates a)).card)
    (slots : Fin 6 → Fin 12)
    (hslots : ∀ k,bitF (canonicalProfile i (slots k)) 2=0) :
    ∀ k,(D.a (e (slots k)) ⬝ᵥ vec 8 (canonicalPairPoint a))*
      (D.c (e (slots k)) ⬝ᵥ vec 8 (canonicalPairPoint a))=1 := by
  have hR:=canonical_original_remainder_eq_profiles D e i hc.raw.1 hc.raw.2.1
  have hA : firstSupport D (vec 8 (canonicalPairPoint a))⊆representedR e (canonicalProfile i) := by
    rw [← hR]
    intro t ht
    by_contra hn
    exact one_ne_zero ((Finset.mem_filter.1 ht).2.symm.trans (hc.firstOffR t hn))
  have hC : thirdSupport D (vec 8 (canonicalPairPoint a))⊆representedR e (canonicalProfile i) := by
    rw [← hR]
    intro t ht
    by_contra hn
    have hz:=hc.thirdOffR t hn
    rw [← hsame] at hz
    exact one_ne_zero ((Finset.mem_filter.1 ht).2.symm.trans hz)
  have hcard : (representedR e (canonicalProfile i)).card=6 :=
    (representedR_card e (canonicalProfile i)).trans (canonical_profile_remainder_card_six i)
  have hb : 2≤(middleRSupport D (representedR e (canonicalProfile i))
      (vec 8 (canonicalPairPoint a))).card := by
    rw [original_middle_point_support_card D e (canonicalProfile i) canonicalW hc.raw.1
      (canonicalPairPointCoordinates a) (vec 8 (canonicalPairPoint a)) (canonical_pair_point_coordinates a)]
    exact hB
  intro k
  apply original_common_point_diagonal_value D hD (representedR e (canonicalProfile i))
    hcard (vec 8 (canonicalPairPoint a)) (canonical_pair_point_rank_four a) hA hC hb
  exact Finset.mem_image.2 ⟨slots k,Finset.mem_filter.2 ⟨mem_univ _,hslots k⟩,rfl⟩

/-- A checked augmented minor chain with exact literal metadata excludes its
actual original raw case. The six extra equations come from the actual tensor
and original supports rather than an independent matrix-completion premise. -/
theorem augmented_minor_target_actual_original_raw_impossible
    (s : OriginalAugmentedMinorChainTarget) (hg : s.good)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)
    (hp : s.profiles=canonicalProfile i)
    (hleft : s.left=canonicalLayoutLeft i a c)
    (hright : s.right=canonicalLayoutRight i a c)
    (htarget : s.target=canonicalTargetCode)
    (hpoint : s.point=canonicalPairPoint a)
    (hsame : canonicalPairPoint a=canonicalPairPoint c)
    (hB : 2≤(profileMiddleSupport (canonicalProfile i) (canonicalPairPointCoordinates a)).card)
    (hslots : ∀ k,bitF (canonicalProfile i (s.slots k)) 2=0)
    (hc : CanonicalOriginalRawCase D e i a c) : False := by
  have hcomplete:=canonical_actual_raw_case_supplies_complete_witness hr D hD e i a c hc
  have hdiag:=canonical_complete_common_point_original_diagonals D hD e i a c hcomplete hsame hB s.slots hslots
  apply s.ordinary_impossible hg (fun t => D.a (e t)) (fun t => D.c (e t))
  · rw [hp,htarget]
    exact hc.2.2.2.2.2
  · rw [hleft]
    exact hc.2.2.1
  · rw [hright]
    exact hc.2.2.2.1
  · simpa only [hpoint] using hdiag

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_pair_point_coordinates
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_profile_remainder_card_six
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_complete_common_point_original_diagonals
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.augmented_minor_target_actual_original_raw_impossible
