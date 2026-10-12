import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch10_0000
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch10_0001
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch10_0002
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_blocks_10 (b : Nat) (hb : b<44) :
    directBlockCheck 10 (64*b) (min 64 (2788-64*b))=true := by
  by_cases h0_3 : b<16
  ·
    exact direct_dispatch_10_0000 b (by omega) (by omega)
  ·
    by_cases h1_3 : b<32
    ·
      exact direct_dispatch_10_0001 b (by omega) (by omega)
    ·
      exact direct_dispatch_10_0002 b (by omega) (by omega)
theorem direct_family_10 (i : Nat) (hi : i<2788) : directRecordCheck 10 i=true :=
  family_all_of_blocks 10 2788 (by simpa only using direct_blocks_10) i hi
#print axioms direct_blocks_10
#print axioms direct_family_10
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
