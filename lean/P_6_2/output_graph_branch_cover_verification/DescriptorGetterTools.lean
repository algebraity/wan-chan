import P_6_2.output_graph_branch_cover_verification.ConcreteNumeric
import P_6_2.output_graph_branch_cover_verification.FiberGetterAssembly
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem descriptor_default_checked : descriptorCoverNat (default : RawBranchDescriptor)=true := by decide +kernel

theorem descriptor_block_getter (ds : Array RawBranchDescriptor)
    (hc : descriptorBlockCheck ds=true) (r : Nat) :
    descriptorCoverNat (ds.getD r default)=true := by
  by_cases hr : r<ds.size
  · have hmem : ds[r] ∈ ds.toList := Array.getElem_mem_toList hr
    rw [←Array.getElem_eq_getD (xs:=ds) (i:=r) (h:=hr) default]
    exact descriptor_block_checks ds hc ds[r] hmem
  · rw [getD_fallback_checked ds r default (by omega)]
    exact descriptor_default_checked

#print axioms descriptor_default_checked
#print axioms descriptor_block_getter
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
