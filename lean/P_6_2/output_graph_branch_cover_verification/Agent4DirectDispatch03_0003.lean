import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck03_0048
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck03_0049
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck03_0050
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck03_0051
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck03_0052
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_03_0003 (b : Nat) (hlo : 48≤b) (hhi : b<53) :
    directBlockCheck 3 (64*b) (min 64 (3363-64*b))=true := by
  by_cases h48_53 : b<50
  ·
    by_cases h48_50 : b<49
    ·
      have he : b=48 := by omega
      subst b
      exact direct_check_03_0048
    ·
      have he : b=49 := by omega
      subst b
      exact direct_check_03_0049
  ·
    by_cases h50_53 : b<51
    ·
      have he : b=50 := by omega
      subst b
      exact direct_check_03_0050
    ·
      by_cases h51_53 : b<52
      ·
        have he : b=51 := by omega
        subst b
        exact direct_check_03_0051
      ·
        have he : b=52 := by omega
        subst b
        exact direct_check_03_0052
#print axioms direct_dispatch_03_0003
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
