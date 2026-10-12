import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0208
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0209
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0210
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0211
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0212
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0213
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0214
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0215
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0216
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0217
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0218
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0219
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0220
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0221
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0222
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0223
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0013 (b : Nat) (hlo : 208≤b) (hhi : b<224) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h208_224 : b<216
  ·
    by_cases h208_216 : b<212
    ·
      by_cases h208_212 : b<210
      ·
        by_cases h208_210 : b<209
        ·
          have he : b=208 := by omega
          subst b
          exact direct_check_01_0208
        ·
          have he : b=209 := by omega
          subst b
          exact direct_check_01_0209
      ·
        by_cases h210_212 : b<211
        ·
          have he : b=210 := by omega
          subst b
          exact direct_check_01_0210
        ·
          have he : b=211 := by omega
          subst b
          exact direct_check_01_0211
    ·
      by_cases h212_216 : b<214
      ·
        by_cases h212_214 : b<213
        ·
          have he : b=212 := by omega
          subst b
          exact direct_check_01_0212
        ·
          have he : b=213 := by omega
          subst b
          exact direct_check_01_0213
      ·
        by_cases h214_216 : b<215
        ·
          have he : b=214 := by omega
          subst b
          exact direct_check_01_0214
        ·
          have he : b=215 := by omega
          subst b
          exact direct_check_01_0215
  ·
    by_cases h216_224 : b<220
    ·
      by_cases h216_220 : b<218
      ·
        by_cases h216_218 : b<217
        ·
          have he : b=216 := by omega
          subst b
          exact direct_check_01_0216
        ·
          have he : b=217 := by omega
          subst b
          exact direct_check_01_0217
      ·
        by_cases h218_220 : b<219
        ·
          have he : b=218 := by omega
          subst b
          exact direct_check_01_0218
        ·
          have he : b=219 := by omega
          subst b
          exact direct_check_01_0219
    ·
      by_cases h220_224 : b<222
      ·
        by_cases h220_222 : b<221
        ·
          have he : b=220 := by omega
          subst b
          exact direct_check_01_0220
        ·
          have he : b=221 := by omega
          subst b
          exact direct_check_01_0221
      ·
        by_cases h222_224 : b<223
        ·
          have he : b=222 := by omega
          subst b
          exact direct_check_01_0222
        ·
          have he : b=223 := by omega
          subst b
          exact direct_check_01_0223
#print axioms direct_dispatch_01_0013
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
