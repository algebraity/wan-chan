import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck04_0000
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck04_0001
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck04_0002
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck04_0003
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck04_0004
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck04_0005
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_04_0000 (b : Nat) (hlo : 0≤b) (hhi : b<6) :
    directBlockCheck 4 (64*b) (min 64 (334-64*b))=true := by
  by_cases h0_6 : b<3
  ·
    by_cases h0_3 : b<1
    ·
      have he : b=0 := by omega
      subst b
      exact direct_check_04_0000
    ·
      by_cases h1_3 : b<2
      ·
        have he : b=1 := by omega
        subst b
        exact direct_check_04_0001
      ·
        have he : b=2 := by omega
        subst b
        exact direct_check_04_0002
  ·
    by_cases h3_6 : b<4
    ·
      have he : b=3 := by omega
      subst b
      exact direct_check_04_0003
    ·
      by_cases h4_6 : b<5
      ·
        have he : b=4 := by omega
        subst b
        exact direct_check_04_0004
      ·
        have he : b=5 := by omega
        subst b
        exact direct_check_04_0005
#print axioms direct_dispatch_04_0000
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
