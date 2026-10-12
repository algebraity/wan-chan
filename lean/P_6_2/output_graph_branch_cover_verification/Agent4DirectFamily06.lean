import P_6_2.output_graph_branch_cover_verification.Agent4DirectDispatch06_0000
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_blocks_06 (b : Nat) (hb : b<1) :
    directBlockCheck 6 (64*b) (min 64 (18-64*b))=true := by
  exact direct_dispatch_06_0000 b (by omega) (by omega)
theorem direct_family_06 (i : Nat) (hi : i<18) : directRecordCheck 6 i=true :=
  family_all_of_blocks 6 18 (by simpa only using direct_blocks_06) i hi
#print axioms direct_blocks_06
#print axioms direct_family_06
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
