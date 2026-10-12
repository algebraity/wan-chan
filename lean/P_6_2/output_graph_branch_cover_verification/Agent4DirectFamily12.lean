import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch12_0000
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_blocks_12 (b : Nat) (hb : b<3) :
    directBlockCheck 12 (64*b) (min 64 (191-64*b))=true := by
  exact direct_dispatch_12_0000 b (by omega) (by omega)
theorem direct_family_12 (i : Nat) (hi : i<191) : directRecordCheck 12 i=true :=
  family_all_of_blocks 12 191 (by simpa only using direct_blocks_12) i hi
#print axioms direct_blocks_12
#print axioms direct_family_12
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
