import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch09_0000
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch09_0001
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_blocks_09 (b : Nat) (hb : b<24) :
    directBlockCheck 9 (64*b) (min 64 (1520-64*b))=true := by
  by_cases h0_2 : b<16
  ·
    exact direct_dispatch_09_0000 b (by omega) (by omega)
  ·
    exact direct_dispatch_09_0001 b (by omega) (by omega)
theorem direct_family_09 (i : Nat) (hi : i<1520) : directRecordCheck 9 i=true :=
  family_all_of_blocks 9 1520 (by simpa only using direct_blocks_09) i hi
#print axioms direct_blocks_09
#print axioms direct_family_09
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
