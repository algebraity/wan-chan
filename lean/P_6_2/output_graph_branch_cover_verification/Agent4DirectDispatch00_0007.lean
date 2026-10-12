import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0112
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0113
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0114
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0115
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0116
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0117
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0118
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0119
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0120
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0121
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0122
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0123
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0124
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0125
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0126
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0127
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_00_0007 (b : Nat) (hlo : 112≤b) (hhi : b<128) :
    directBlockCheck 0 (64*b) (min 64 (15031-64*b))=true := by
  by_cases h112_128 : b<120
  ·
    by_cases h112_120 : b<116
    ·
      by_cases h112_116 : b<114
      ·
        by_cases h112_114 : b<113
        ·
          have he : b=112 := by omega
          subst b
          exact direct_check_00_0112
        ·
          have he : b=113 := by omega
          subst b
          exact direct_check_00_0113
      ·
        by_cases h114_116 : b<115
        ·
          have he : b=114 := by omega
          subst b
          exact direct_check_00_0114
        ·
          have he : b=115 := by omega
          subst b
          exact direct_check_00_0115
    ·
      by_cases h116_120 : b<118
      ·
        by_cases h116_118 : b<117
        ·
          have he : b=116 := by omega
          subst b
          exact direct_check_00_0116
        ·
          have he : b=117 := by omega
          subst b
          exact direct_check_00_0117
      ·
        by_cases h118_120 : b<119
        ·
          have he : b=118 := by omega
          subst b
          exact direct_check_00_0118
        ·
          have he : b=119 := by omega
          subst b
          exact direct_check_00_0119
  ·
    by_cases h120_128 : b<124
    ·
      by_cases h120_124 : b<122
      ·
        by_cases h120_122 : b<121
        ·
          have he : b=120 := by omega
          subst b
          exact direct_check_00_0120
        ·
          have he : b=121 := by omega
          subst b
          exact direct_check_00_0121
      ·
        by_cases h122_124 : b<123
        ·
          have he : b=122 := by omega
          subst b
          exact direct_check_00_0122
        ·
          have he : b=123 := by omega
          subst b
          exact direct_check_00_0123
    ·
      by_cases h124_128 : b<126
      ·
        by_cases h124_126 : b<125
        ·
          have he : b=124 := by omega
          subst b
          exact direct_check_00_0124
        ·
          have he : b=125 := by omega
          subst b
          exact direct_check_00_0125
      ·
        by_cases h126_128 : b<127
        ·
          have he : b=126 := by omega
          subst b
          exact direct_check_00_0126
        ·
          have he : b=127 := by omega
          subst b
          exact direct_check_00_0127
#print axioms direct_dispatch_00_0007
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
