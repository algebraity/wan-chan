import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch08_0000
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_blocks_08 (b : Nat) (hb : b<1) :
    directBlockCheck 8 (64*b) (min 64 (43-64*b))=true := by
  exact direct_dispatch_08_0000 b (by omega) (by omega)
theorem direct_family_08 (i : Nat) (hi : i<43) : directRecordCheck 8 i=true :=
  family_all_of_blocks 8 43 (by simpa only using direct_blocks_08) i hi
#print axioms direct_blocks_08
#print axioms direct_family_08
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
