import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionFloors
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionLive
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionActivity
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000

/-- All simple actual lower bounds on any displayed full opposite domains.
The first-code index is arbitrary, and zero/dependent basis lists are allowed. -/
theorem actual_completion_basis_bounds {j : Fin 64} (C : CompletionAt j)
 (side : Bool) (B : Fin 13 → List ℕ)
 (hmem : ∀ t,(if side then C.E.b t else C.E.c t)∈spanL 7 (B t)) :
 (∀ q : Fin 7,uniformInsideFloors q≤basisCapacity7 B (vec 7 (quotientPointMasks q))) ∧
 11≤basisLiveCapacity7 B oppositeRadicalProjection ∧
 ∀ f : Fin 3,codeWeight j (activityInputs f)=6 →
   2≤basisActiveLiveCapacity B (activityProjection f)
     (fun t => incidenceFlags (activityInputs f) (firstCodes j t)) := by
 refine ⟨?_,?_,?_⟩
 · intro q
   cases side
   · exact (C.insideC_uniform_floors q).trans (third_weight_le_basis_capacity C.E B hmem _)
   · exact (C.insideB_uniform_floors q).trans (opposite_weight_le_basis_capacity C.E B hmem _)
 · cases side
   · exact C.insideC_live_ge_eleven.trans (matrixLive_le_basis_capacity C.E.c B hmem _)
   · exact C.insideB_live_ge_eleven.trans (matrixLive_le_basis_capacity C.E.b B hmem _)
 · intro f hw
   have h := C.inside_active_live_ge_two f hw
   cases side
   · exact h.2.trans (activeMatrixLive_le_basis_capacity C.E.c B hmem _ _)
   · exact h.1.trans (activeMatrixLive_le_basis_capacity C.E.b B hmem _ _)
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.actual_completion_basis_bounds
