import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch04_0000
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_blocks_04 (b : Nat) (hb : b<6) :
    directBlockCheck 4 (64*b) (min 64 (334-64*b))=true := by
  exact direct_dispatch_04_0000 b (by omega) (by omega)
theorem direct_family_04 (i : Nat) (hi : i<334) : directRecordCheck 4 i=true :=
  family_all_of_blocks 4 334 (by simpa only using direct_blocks_04) i hi
#print axioms direct_blocks_04
#print axioms direct_family_04
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
