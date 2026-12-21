import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainChecks
import sl3_F_2.flag_middle_ten_final_mode_reduction18.Geometry
import sl3_F_2.flag_middle_ten_final_mode_reduction18.CaseData
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionFloors
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionLive
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionActivity
namespace Sl3Rank.BinaryMinor.FinalModes
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem projection_geometry : ofRows 7 liveRows=oppositeRadicalProjection ∧
 ∀ f : Fin 3,ofRows 7 (activityRows f)=activityProjection f := by decide +kernel

theorem actual_capacity_lower_bounds (c : Fin 2) (C : CompletionAt (caseIds c))
 (side : Bool) (ix : Fin 13 → Fin 2226)
 (hmem : ∀ t,(if side then C.E.b t else C.E.c t)∈spanL 7 (domains (ix t)).basisMasks) :
 (∀ q : Fin 7,uniformInsideFloors q≤boolSlotCount (fun t => pointStats (ix t) q)) ∧
 11≤boolSlotCount (fun t => liveStats (ix t)) ∧
 ∀ f : Fin 3,2≤boolSlotCount (fun t => activeFlags c f t && activityStats (ix t) f) := by
 have hp (q : Fin 7) : uniformInsideFloors q≤
     basisCapacity7 (fun t => (domains (ix t)).basisMasks) (vec 7 (pointMasks q)) := by
   cases side
   · exact (C.insideC_uniform_floors q).trans (third_weight_le_basis_capacity C.E _ hmem _)
   · exact (C.insideB_uniform_floors q).trans (opposite_weight_le_basis_capacity C.E _ hmem _)
 have hl : 11≤basisLiveCapacity7 (fun t => (domains (ix t)).basisMasks) (ofRows 7 liveRows) := by
   rw [projection_geometry.1]
   cases side
   · exact C.insideC_live_ge_eleven.trans (matrixLive_le_basis_capacity C.E.c _ hmem _)
   · exact C.insideB_live_ge_eleven.trans (matrixLive_le_basis_capacity C.E.b _ hmem _)
 have ha (f : Fin 3) : 2≤basisActiveLiveCapacity (fun t => (domains (ix t)).basisMasks)
     (ofRows 7 (activityRows f)) (activeFlags c f) := by
   have hw : codeWeight (caseIds c) (activityInputs f)=6 := (flag_geometry c f).2.2.2
   have hb := C.inside_active_live_ge_two f hw
   rw [projection_geometry.2 f]
   cases side
   · exact hb.2.trans (activeMatrixLive_le_basis_capacity C.E.c _ hmem _ _)
   · exact hb.1.trans (activeMatrixLive_le_basis_capacity C.E.b _ hmem _ _)
 refine ⟨?_,?_,?_⟩
 · intro q
   have hh := hp q
   rwa [point_capacity_cached ix q] at hh
 · rwa [live_capacity_cached ix] at hl
 · intro f
   simpa only [activity_capacity_cached ix f (activeFlags c f)] using ha f

theorem actual_simple_impossible (c : Fin 2) (C : CompletionAt (caseIds c))
 (side : Bool) (ix : Fin 13 → Fin 2226)
 (hmem : ∀ t,(if side then C.E.b t else C.E.c t)∈spanL 7 (domains (ix t)).basisMasks)
 (w : Fin 11) (hs : simple c ix w) : False := by
 have hb := actual_capacity_lower_bounds c C side ix hmem
 unfold simple at hs
 split_ifs at hs with h h7
 · exact Nat.not_lt_of_ge (hb.1 ⟨w.val,h⟩) hs
 · exact Nat.not_lt_of_ge hb.2.1 hs
 · exact Nat.not_lt_of_ge (hb.2.2 ⟨w.val-8,by omega⟩) hs
end Sl3Rank.BinaryMinor.FinalModes
#print axioms Sl3Rank.BinaryMinor.FinalModes.actual_capacity_lower_bounds
#print axioms Sl3Rank.BinaryMinor.FinalModes.actual_simple_impossible
