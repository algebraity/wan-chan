import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0176
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0177
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0178
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0179
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0180
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0181
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0182
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0183
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0184
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0185
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0186
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0187
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0188
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0189
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0190
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0191
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_00_0011 (b : Nat) (hlo : 176≤b) (hhi : b<192) :
    directBlockCheck 0 (64*b) (min 64 (15031-64*b))=true := by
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
          exact direct_check_00_0176
        ·
          have he : b=177 := by omega
          subst b
          exact direct_check_00_0177
      ·
        by_cases h178_180 : b<179
        ·
          have he : b=178 := by omega
          subst b
          exact direct_check_00_0178
        ·
          have he : b=179 := by omega
          subst b
          exact direct_check_00_0179
    ·
      by_cases h180_184 : b<182
      ·
        by_cases h180_182 : b<181
        ·
          have he : b=180 := by omega
          subst b
          exact direct_check_00_0180
        ·
          have he : b=181 := by omega
          subst b
          exact direct_check_00_0181
      ·
        by_cases h182_184 : b<183
        ·
          have he : b=182 := by omega
          subst b
          exact direct_check_00_0182
        ·
          have he : b=183 := by omega
          subst b
          exact direct_check_00_0183
  ·
    by_cases h184_192 : b<188
    ·
      by_cases h184_188 : b<186
      ·
        by_cases h184_186 : b<185
        ·
          have he : b=184 := by omega
          subst b
          exact direct_check_00_0184
        ·
          have he : b=185 := by omega
          subst b
          exact direct_check_00_0185
      ·
        by_cases h186_188 : b<187
        ·
          have he : b=186 := by omega
          subst b
          exact direct_check_00_0186
        ·
          have he : b=187 := by omega
          subst b
          exact direct_check_00_0187
    ·
      by_cases h188_192 : b<190
      ·
        by_cases h188_190 : b<189
        ·
          have he : b=188 := by omega
          subst b
          exact direct_check_00_0188
        ·
          have he : b=189 := by omega
          subst b
          exact direct_check_00_0189
      ·
        by_cases h190_192 : b<191
        ·
          have he : b=190 := by omega
          subst b
          exact direct_check_00_0190
        ·
          have he : b=191 := by omega
          subst b
          exact direct_check_00_0191
#print axioms direct_dispatch_00_0011
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
