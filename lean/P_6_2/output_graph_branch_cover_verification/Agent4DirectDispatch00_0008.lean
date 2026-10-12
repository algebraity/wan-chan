import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0128
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0129
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0130
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0131
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0132
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0133
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0134
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0135
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0136
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0137
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0138
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0139
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0140
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0141
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0142
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0143
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_00_0008 (b : Nat) (hlo : 128≤b) (hhi : b<144) :
    directBlockCheck 0 (64*b) (min 64 (15031-64*b))=true := by
  by_cases h128_144 : b<136
  ·
    by_cases h128_136 : b<132
    ·
      by_cases h128_132 : b<130
      ·
        by_cases h128_130 : b<129
        ·
          have he : b=128 := by omega
          subst b
          exact direct_check_00_0128
        ·
          have he : b=129 := by omega
          subst b
          exact direct_check_00_0129
      ·
        by_cases h130_132 : b<131
        ·
          have he : b=130 := by omega
          subst b
          exact direct_check_00_0130
        ·
          have he : b=131 := by omega
          subst b
          exact direct_check_00_0131
    ·
      by_cases h132_136 : b<134
      ·
        by_cases h132_134 : b<133
        ·
          have he : b=132 := by omega
          subst b
          exact direct_check_00_0132
        ·
          have he : b=133 := by omega
          subst b
          exact direct_check_00_0133
      ·
        by_cases h134_136 : b<135
        ·
          have he : b=134 := by omega
          subst b
          exact direct_check_00_0134
        ·
          have he : b=135 := by omega
          subst b
          exact direct_check_00_0135
  ·
    by_cases h136_144 : b<140
    ·
      by_cases h136_140 : b<138
      ·
        by_cases h136_138 : b<137
        ·
          have he : b=136 := by omega
          subst b
          exact direct_check_00_0136
        ·
          have he : b=137 := by omega
          subst b
          exact direct_check_00_0137
      ·
        by_cases h138_140 : b<139
        ·
          have he : b=138 := by omega
          subst b
          exact direct_check_00_0138
        ·
          have he : b=139 := by omega
          subst b
          exact direct_check_00_0139
    ·
      by_cases h140_144 : b<142
      ·
        by_cases h140_142 : b<141
        ·
          have he : b=140 := by omega
          subst b
          exact direct_check_00_0140
        ·
          have he : b=141 := by omega
          subst b
          exact direct_check_00_0141
      ·
        by_cases h142_144 : b<143
        ·
          have he : b=142 := by omega
          subst b
          exact direct_check_00_0142
        ·
          have he : b=143 := by omega
          subst b
          exact direct_check_00_0143
#print axioms direct_dispatch_00_0008
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
