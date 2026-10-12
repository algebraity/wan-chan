import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck11_0016
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck11_0017
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck11_0018
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck11_0019
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_11_0001 (b : Nat) (hlo : 16≤b) (hhi : b<20) :
    directBlockCheck 11 (64*b) (min 64 (1228-64*b))=true := by
  by_cases h16_20 : b<18
  ·
    by_cases h16_18 : b<17
    ·
      have he : b=16 := by omega
      subst b
      exact direct_check_11_0016
    ·
      have he : b=17 := by omega
      subst b
      exact direct_check_11_0017
  ·
    by_cases h18_20 : b<19
    ·
      have he : b=18 := by omega
      subst b
      exact direct_check_11_0018
    ·
      have he : b=19 := by omega
      subst b
      exact direct_check_11_0019
#print axioms direct_dispatch_11_0001
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
