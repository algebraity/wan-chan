import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch11_0000
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch11_0001
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_blocks_11 (b : Nat) (hb : b<20) :
    directBlockCheck 11 (64*b) (min 64 (1228-64*b))=true := by
  by_cases h0_2 : b<16
  ·
    exact direct_dispatch_11_0000 b (by omega) (by omega)
  ·
    exact direct_dispatch_11_0001 b (by omega) (by omega)
theorem direct_family_11 (i : Nat) (hi : i<1228) : directRecordCheck 11 i=true :=
  family_all_of_blocks 11 1228 (by simpa only using direct_blocks_11) i hi
#print axioms direct_blocks_11
#print axioms direct_family_11
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
