import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0032
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0033
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0034
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0035
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0036
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0037
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0038
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0039
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0040
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0041
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0042
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0043
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_10_0002 (b : Nat) (hlo : 32≤b) (hhi : b<44) :
    directBlockCheck 10 (64*b) (min 64 (2788-64*b))=true := by
  by_cases h32_44 : b<38
  ·
    by_cases h32_38 : b<35
    ·
      by_cases h32_35 : b<33
      ·
        have he : b=32 := by omega
        subst b
        exact direct_check_10_0032
      ·
        by_cases h33_35 : b<34
        ·
          have he : b=33 := by omega
          subst b
          exact direct_check_10_0033
        ·
          have he : b=34 := by omega
          subst b
          exact direct_check_10_0034
    ·
      by_cases h35_38 : b<36
      ·
        have he : b=35 := by omega
        subst b
        exact direct_check_10_0035
      ·
        by_cases h36_38 : b<37
        ·
          have he : b=36 := by omega
          subst b
          exact direct_check_10_0036
        ·
          have he : b=37 := by omega
          subst b
          exact direct_check_10_0037
  ·
    by_cases h38_44 : b<41
    ·
      by_cases h38_41 : b<39
      ·
        have he : b=38 := by omega
        subst b
        exact direct_check_10_0038
      ·
        by_cases h39_41 : b<40
        ·
          have he : b=39 := by omega
          subst b
          exact direct_check_10_0039
        ·
          have he : b=40 := by omega
          subst b
          exact direct_check_10_0040
    ·
      by_cases h41_44 : b<42
      ·
        have he : b=41 := by omega
        subst b
        exact direct_check_10_0041
      ·
        by_cases h42_44 : b<43
        ·
          have he : b=42 := by omega
          subst b
          exact direct_check_10_0042
        ·
          have he : b=43 := by omega
          subst b
          exact direct_check_10_0043
#print axioms direct_dispatch_10_0002
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
