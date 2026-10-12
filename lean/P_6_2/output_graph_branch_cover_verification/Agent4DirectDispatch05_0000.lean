import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck05_0000
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck05_0001
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck05_0002
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck05_0003
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_05_0000 (b : Nat) (hlo : 0≤b) (hhi : b<4) :
    directBlockCheck 5 (64*b) (min 64 (195-64*b))=true := by
  by_cases h0_4 : b<2
  ·
    by_cases h0_2 : b<1
    ·
      have he : b=0 := by omega
      subst b
      exact direct_check_05_0000
    ·
      have he : b=1 := by omega
      subst b
      exact direct_check_05_0001
  ·
    by_cases h2_4 : b<3
    ·
      have he : b=2 := by omega
      subst b
      exact direct_check_05_0002
    ·
      have he : b=3 := by omega
      subst b
      exact direct_check_05_0003
#print axioms direct_dispatch_05_0000
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
