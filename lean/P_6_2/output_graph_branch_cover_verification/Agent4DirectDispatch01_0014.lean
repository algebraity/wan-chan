import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0224
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0225
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0226
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0227
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0228
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0229
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0230
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0231
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0232
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0233
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0234
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0235
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0236
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0237
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0238
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0239
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0014 (b : Nat) (hlo : 224≤b) (hhi : b<240) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h224_240 : b<232
  ·
    by_cases h224_232 : b<228
    ·
      by_cases h224_228 : b<226
      ·
        by_cases h224_226 : b<225
        ·
          have he : b=224 := by omega
          subst b
          exact direct_check_01_0224
        ·
          have he : b=225 := by omega
          subst b
          exact direct_check_01_0225
      ·
        by_cases h226_228 : b<227
        ·
          have he : b=226 := by omega
          subst b
          exact direct_check_01_0226
        ·
          have he : b=227 := by omega
          subst b
          exact direct_check_01_0227
    ·
      by_cases h228_232 : b<230
      ·
        by_cases h228_230 : b<229
        ·
          have he : b=228 := by omega
          subst b
          exact direct_check_01_0228
        ·
          have he : b=229 := by omega
          subst b
          exact direct_check_01_0229
      ·
        by_cases h230_232 : b<231
        ·
          have he : b=230 := by omega
          subst b
          exact direct_check_01_0230
        ·
          have he : b=231 := by omega
          subst b
          exact direct_check_01_0231
  ·
    by_cases h232_240 : b<236
    ·
      by_cases h232_236 : b<234
      ·
        by_cases h232_234 : b<233
        ·
          have he : b=232 := by omega
          subst b
          exact direct_check_01_0232
        ·
          have he : b=233 := by omega
          subst b
          exact direct_check_01_0233
      ·
        by_cases h234_236 : b<235
        ·
          have he : b=234 := by omega
          subst b
          exact direct_check_01_0234
        ·
          have he : b=235 := by omega
          subst b
          exact direct_check_01_0235
    ·
      by_cases h236_240 : b<238
      ·
        by_cases h236_238 : b<237
        ·
          have he : b=236 := by omega
          subst b
          exact direct_check_01_0236
        ·
          have he : b=237 := by omega
          subst b
          exact direct_check_01_0237
      ·
        by_cases h238_240 : b<239
        ·
          have he : b=238 := by omega
          subst b
          exact direct_check_01_0238
        ·
          have he : b=239 := by omega
          subst b
          exact direct_check_01_0239
#print axioms direct_dispatch_01_0014
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
