import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch03_0000
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch03_0001
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch03_0002
import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch03_0003
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_blocks_03 (b : Nat) (hb : b<53) :
    directBlockCheck 3 (64*b) (min 64 (3363-64*b))=true := by
  by_cases h0_4 : b<32
  ·
    by_cases h0_2 : b<16
    ·
      exact direct_dispatch_03_0000 b (by omega) (by omega)
    ·
      exact direct_dispatch_03_0001 b (by omega) (by omega)
  ·
    by_cases h2_4 : b<48
    ·
      exact direct_dispatch_03_0002 b (by omega) (by omega)
    ·
      exact direct_dispatch_03_0003 b (by omega) (by omega)
theorem direct_family_03 (i : Nat) (hi : i<3363) : directRecordCheck 3 i=true :=
  family_all_of_blocks 3 3363 (by simpa only using direct_blocks_03) i hi
#print axioms direct_blocks_03
#print axioms direct_family_03
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
