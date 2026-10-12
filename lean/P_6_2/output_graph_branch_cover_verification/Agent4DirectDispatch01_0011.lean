import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0176
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0177
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0178
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0179
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0180
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0181
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0182
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0183
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0184
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0185
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0186
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0187
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0188
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0189
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0190
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0191
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0011 (b : Nat) (hlo : 176≤b) (hhi : b<192) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h176_192 : b<184
  ·
    by_cases h176_184 : b<180
    ·
      by_cases h176_180 : b<178
      ·
        by_cases h176_178 : b<177
        ·
          have he : b=176 := by omega
          subst b
          exact direct_check_01_0176
        ·
          have he : b=177 := by omega
          subst b
          exact direct_check_01_0177
      ·
        by_cases h178_180 : b<179
        ·
          have he : b=178 := by omega
          subst b
          exact direct_check_01_0178
        ·
          have he : b=179 := by omega
          subst b
          exact direct_check_01_0179
    ·
      by_cases h180_184 : b<182
      ·
        by_cases h180_182 : b<181
        ·
          have he : b=180 := by omega
          subst b
          exact direct_check_01_0180
        ·
          have he : b=181 := by omega
          subst b
          exact direct_check_01_0181
      ·
        by_cases h182_184 : b<183
        ·
          have he : b=182 := by omega
          subst b
          exact direct_check_01_0182
        ·
          have he : b=183 := by omega
          subst b
          exact direct_check_01_0183
  ·
    by_cases h184_192 : b<188
    ·
      by_cases h184_188 : b<186
      ·
        by_cases h184_186 : b<185
        ·
          have he : b=184 := by omega
          subst b
          exact direct_check_01_0184
        ·
          have he : b=185 := by omega
          subst b
          exact direct_check_01_0185
      ·
        by_cases h186_188 : b<187
        ·
          have he : b=186 := by omega
          subst b
          exact direct_check_01_0186
        ·
          have he : b=187 := by omega
          subst b
          exact direct_check_01_0187
    ·
      by_cases h188_192 : b<190
      ·
        by_cases h188_190 : b<189
        ·
          have he : b=188 := by omega
          subst b
          exact direct_check_01_0188
        ·
          have he : b=189 := by omega
          subst b
          exact direct_check_01_0189
      ·
        by_cases h190_192 : b<191
        ·
          have he : b=190 := by omega
          subst b
          exact direct_check_01_0190
        ·
          have he : b=191 := by omega
          subst b
          exact direct_check_01_0191
#print axioms direct_dispatch_01_0011
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
