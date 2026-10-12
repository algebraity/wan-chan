import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck09_0016
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck09_0017
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck09_0018
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck09_0019
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck09_0020
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck09_0021
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck09_0022
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck09_0023
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_09_0001 (b : Nat) (hlo : 16≤b) (hhi : b<24) :
    directBlockCheck 9 (64*b) (min 64 (1520-64*b))=true := by
  by_cases h16_24 : b<20
  ·
    by_cases h16_20 : b<18
    ·
      by_cases h16_18 : b<17
      ·
        have he : b=16 := by omega
        subst b
        exact direct_check_09_0016
      ·
        have he : b=17 := by omega
        subst b
        exact direct_check_09_0017
    ·
      by_cases h18_20 : b<19
      ·
        have he : b=18 := by omega
        subst b
        exact direct_check_09_0018
      ·
        have he : b=19 := by omega
        subst b
        exact direct_check_09_0019
  ·
    by_cases h20_24 : b<22
    ·
      by_cases h20_22 : b<21
      ·
        have he : b=20 := by omega
        subst b
        exact direct_check_09_0020
      ·
        have he : b=21 := by omega
        subst b
        exact direct_check_09_0021
    ·
      by_cases h22_24 : b<23
      ·
        have he : b=22 := by omega
        subst b
        exact direct_check_09_0022
      ·
        have he : b=23 := by omega
        subst b
        exact direct_check_09_0023
#print axioms direct_dispatch_09_0001
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
