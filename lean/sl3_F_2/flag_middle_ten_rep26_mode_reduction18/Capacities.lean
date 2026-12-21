import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainChecks
import sl3_F_2.flag_near5_exclusion18.CompletionCapacities
namespace Sl3Rank.BinaryMinor.Rep26
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem projection_geometry : ofRows 7 liveRows=oppositeRadicalProjection := by decide +kernel

theorem actual_capacity_lower_bounds (C : CompletionAt 26) (side : Bool) (a b c : Fin 7)
 (hmem : ∀ t,(if side then C.E.b t else C.E.c t)∈spanL 7 (modeBasis a b c t)) :
 (∀ q : Fin 7,uniformInsideFloors q≤boolSlotCount
 (fun t => pointStat (domainBasis (slotIndex a b c t)) q)) ∧
 11≤boolSlotCount (fun t => liveStat (domainBasis (slotIndex a b c t))) := by
 have h := actual_completion_basis_bounds C side (modeBasis a b c) hmem
 constructor
 · intro q
   have hh := h.1 q
   unfold modeBasis at hh
   rwa [point_capacity_cached] at hh
 · have hh := h.2.1
   rw [← projection_geometry] at hh
   unfold modeBasis at hh
   rwa [live_capacity_cached] at hh

theorem actual_simple_impossible (C : CompletionAt 26) (side : Bool) (a b c : Fin 7)
 (hmem : ∀ t,(if side then C.E.b t else C.E.c t)∈spanL 7 (modeBasis a b c t))
 (w : Fin 8) (hs : simple a b c w) : False := by
 have hb := actual_capacity_lower_bounds C side a b c hmem
 unfold simple at hs
 split_ifs at hs with h
 · exact Nat.not_lt_of_ge (hb.1 ⟨w.val,h⟩) hs
 · exact Nat.not_lt_of_ge hb.2 hs
end Sl3Rank.BinaryMinor.Rep26
#print axioms Sl3Rank.BinaryMinor.Rep26.actual_simple_impossible
