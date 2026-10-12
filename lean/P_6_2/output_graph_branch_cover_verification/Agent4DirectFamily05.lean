import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch05_0000
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_blocks_05 (b : Nat) (hb : b<4) :
    directBlockCheck 5 (64*b) (min 64 (195-64*b))=true := by
  exact direct_dispatch_05_0000 b (by omega) (by omega)
theorem direct_family_05 (i : Nat) (hi : i<195) : directRecordCheck 5 i=true :=
  family_all_of_blocks 5 195 (by simpa only using direct_blocks_05) i hi
#print axioms direct_blocks_05
#print axioms direct_family_05
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
