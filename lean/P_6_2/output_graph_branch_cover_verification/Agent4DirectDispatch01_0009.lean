import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0144
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0145
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0146
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0147
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0148
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0149
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0150
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0151
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0152
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0153
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0154
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0155
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0156
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0157
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0158
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0159
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0009 (b : Nat) (hlo : 144≤b) (hhi : b<160) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h144_160 : b<152
  ·
    by_cases h144_152 : b<148
    ·
      by_cases h144_148 : b<146
      ·
        by_cases h144_146 : b<145
        ·
          have he : b=144 := by omega
          subst b
          exact direct_check_01_0144
        ·
          have he : b=145 := by omega
          subst b
          exact direct_check_01_0145
      ·
        by_cases h146_148 : b<147
        ·
          have he : b=146 := by omega
          subst b
          exact direct_check_01_0146
        ·
          have he : b=147 := by omega
          subst b
          exact direct_check_01_0147
    ·
      by_cases h148_152 : b<150
      ·
        by_cases h148_150 : b<149
        ·
          have he : b=148 := by omega
          subst b
          exact direct_check_01_0148
        ·
          have he : b=149 := by omega
          subst b
          exact direct_check_01_0149
      ·
        by_cases h150_152 : b<151
        ·
          have he : b=150 := by omega
          subst b
          exact direct_check_01_0150
        ·
          have he : b=151 := by omega
          subst b
          exact direct_check_01_0151
  ·
    by_cases h152_160 : b<156
    ·
      by_cases h152_156 : b<154
      ·
        by_cases h152_154 : b<153
        ·
          have he : b=152 := by omega
          subst b
          exact direct_check_01_0152
        ·
          have he : b=153 := by omega
          subst b
          exact direct_check_01_0153
      ·
        by_cases h154_156 : b<155
        ·
          have he : b=154 := by omega
          subst b
          exact direct_check_01_0154
        ·
          have he : b=155 := by omega
          subst b
          exact direct_check_01_0155
    ·
      by_cases h156_160 : b<158
      ·
        by_cases h156_158 : b<157
        ·
          have he : b=156 := by omega
          subst b
          exact direct_check_01_0156
        ·
          have he : b=157 := by omega
          subst b
          exact direct_check_01_0157
      ·
        by_cases h158_160 : b<159
        ·
          have he : b=158 := by omega
          subst b
          exact direct_check_01_0158
        ·
          have he : b=159 := by omega
          subst b
          exact direct_check_01_0159
#print axioms direct_dispatch_01_0009
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
