import P_6_2.output_graph_branch_cover_verification.FixedMaskFastAssembly
import P_6_2.output_graph_branch_cover_verification.PilotLookup
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open CommonMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def fastPilotLookup : BranchLookup := { pilotLookup with fixedMask := getFixedMaskFast }
theorem fast_fixed_lookup_exact (v : Fin 2048) :
    fastPilotLookup.fixedMask v.val=pilotLookup.fixedMask v.val := by
  exact fixed_mask_fast_eq v
def allFastPilotRowsCheck : Bool := (List.range fastPilotLookup.nodeCount).all (rowCheck fastPilotLookup)
theorem all_fast_pilot_rows_check : allFastPilotRowsCheck=true := by decide +kernel
theorem fast_pilot_row_checked (i : Nat) (hi : i<fastPilotLookup.nodeCount) :
    rowCheck fastPilotLookup i=true := by
  exact (List.all_eq_true.mp all_fast_pilot_rows_check) i (List.mem_range.mpr hi)
#print axioms fast_fixed_lookup_exact
#print axioms all_fast_pilot_rows_check
#print axioms fast_pilot_row_checked
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
