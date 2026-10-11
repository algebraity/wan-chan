import P_6_3.same_color_pair_support.PairRecordSupport
import P_6_3.pair_key_scope.PairKeyScope

namespace TanukiP63.PairKeyScope
open Support
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem ordered_required_key_member (i j : Fin 364) (hlt : i < j)
    (hc : SameColorSupportData.colors i = SameColorSupportData.colors j)
    (hcolor : SameColorSupportData.colors i < 4) :
    i.val * 364 + j.val ∈ expectedPairKeys := by
  unfold expectedPairKeys
  apply List.mem_flatMap.mpr
  refine ⟨i,List.mem_finRange i,?_⟩
  apply List.mem_map.mpr
  refine ⟨j,?_,rfl⟩
  simp only [List.mem_filter,List.mem_finRange,true_and,decide_eq_true_eq]
  exact ⟨hlt,hc,hcolor⟩

/-- A key in the actual mapped array list comes from a bounded original
record. This implication checks no key-list equality or field identity. -/
theorem original_key_member (key : Nat) (h : key ∈ originalPairKeys) :
    ∃ p : Fin 16218, (SameColorSupportData.pairs p).key = key := by
  unfold originalPairKeys at h
  rw [Array.toList_map] at h
  obtain ⟨z,hz,hkey⟩ := List.mem_map.mp h
  have ha : z ∈ SameColorSupportData.pairArray := Array.mem_toList_iff.mp hz
  obtain ⟨p,hp,hget⟩ := Array.mem_iff_getElem.mp ha
  have hb : p < 16218 := by
    change p < 16218 at hp
    exact hp
  refine ⟨⟨p,hb⟩,?_⟩
  exact (congrArg (fun z : SameColorSupportData.PairWitness => z.key) hget).trans hkey

theorem required_key_member (i j : Fin 364) (hneq : i ≠ j)
    (hc : SameColorSupportData.colors i = SameColorSupportData.colors j)
    (hcolor : SameColorSupportData.colors i < 4) : pairKey i j ∈ expectedPairKeys := by
  rcases lt_or_gt_of_ne hneq with hlt | hgt
  · have hh := ordered_required_key_member i j hlt hc hcolor
    have hv : i.val ≤ j.val := le_of_lt hlt
    simpa only [pairKey,min_eq_left hv,max_eq_right hv] using hh
  · have hcolorj : SameColorSupportData.colors j < 4 := by rw [← hc]; exact hcolor
    have hh := ordered_required_key_member j i hgt hc.symm hcolorj
    have hv : j.val ≤ i.val := le_of_lt hgt
    simpa only [pairKey,min_eq_right hv,max_eq_left hv] using hh

/-- The single actual structural key-list equality covers every requested
pair, without evaluating or trusting runtime binary lookup. -/
theorem pair_coverage_of_exact_keys (h : PairKeysComplete) : SameColorPairKeyCoverage := by
  intro i j hneq hc hcolor
  apply original_key_member
  change originalPairKeys = expectedPairKeys at h
  rw [h]
  exact required_key_member i j hneq hc hcolor

#print axioms ordered_required_key_member
#print axioms original_key_member
#print axioms required_key_member
#print axioms pair_coverage_of_exact_keys
end
end TanukiP63.PairKeyScope
