import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0064
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0065
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0066
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0067
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0068
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0069
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0070
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0071
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0072
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0073
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0074
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0075
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0076
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0077
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0078
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0079
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_00_0004 (b : Nat) (hlo : 64≤b) (hhi : b<80) :
    directBlockCheck 0 (64*b) (min 64 (15031-64*b))=true := by
  by_cases h64_80 : b<72
  ·
    by_cases h64_72 : b<68
    ·
      by_cases h64_68 : b<66
      ·
        by_cases h64_66 : b<65
        ·
          have he : b=64 := by omega
          subst b
          exact direct_check_00_0064
        ·
          have he : b=65 := by omega
          subst b
          exact direct_check_00_0065
      ·
        by_cases h66_68 : b<67
        ·
          have he : b=66 := by omega
          subst b
          exact direct_check_00_0066
        ·
          have he : b=67 := by omega
          subst b
          exact direct_check_00_0067
    ·
      by_cases h68_72 : b<70
      ·
        by_cases h68_70 : b<69
        ·
          have he : b=68 := by omega
          subst b
          exact direct_check_00_0068
        ·
          have he : b=69 := by omega
          subst b
          exact direct_check_00_0069
      ·
        by_cases h70_72 : b<71
        ·
          have he : b=70 := by omega
          subst b
          exact direct_check_00_0070
        ·
          have he : b=71 := by omega
          subst b
          exact direct_check_00_0071
  ·
    by_cases h72_80 : b<76
    ·
      by_cases h72_76 : b<74
      ·
        by_cases h72_74 : b<73
        ·
          have he : b=72 := by omega
          subst b
          exact direct_check_00_0072
        ·
          have he : b=73 := by omega
          subst b
          exact direct_check_00_0073
      ·
        by_cases h74_76 : b<75
        ·
          have he : b=74 := by omega
          subst b
          exact direct_check_00_0074
        ·
          have he : b=75 := by omega
          subst b
          exact direct_check_00_0075
    ·
      by_cases h76_80 : b<78
      ·
        by_cases h76_78 : b<77
        ·
          have he : b=76 := by omega
          subst b
          exact direct_check_00_0076
        ·
          have he : b=77 := by omega
          subst b
          exact direct_check_00_0077
      ·
        by_cases h78_80 : b<79
        ·
          have he : b=78 := by omega
          subst b
          exact direct_check_00_0078
        ·
          have he : b=79 := by omega
          subst b
          exact direct_check_00_0079
#print axioms direct_dispatch_00_0004
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
