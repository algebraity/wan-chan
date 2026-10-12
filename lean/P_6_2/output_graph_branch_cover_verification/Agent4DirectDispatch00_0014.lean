import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0224
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0225
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0226
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0227
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0228
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0229
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0230
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0231
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0232
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0233
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0234
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_00_0014 (b : Nat) (hlo : 224≤b) (hhi : b<235) :
    directBlockCheck 0 (64*b) (min 64 (15031-64*b))=true := by
  by_cases h224_235 : b<229
  ·
    by_cases h224_229 : b<226
    ·
      by_cases h224_226 : b<225
      ·
        have he : b=224 := by omega
        subst b
        exact direct_check_00_0224
      ·
        have he : b=225 := by omega
        subst b
        exact direct_check_00_0225
    ·
      by_cases h226_229 : b<227
      ·
        have he : b=226 := by omega
        subst b
        exact direct_check_00_0226
      ·
        by_cases h227_229 : b<228
        ·
          have he : b=227 := by omega
          subst b
          exact direct_check_00_0227
        ·
          have he : b=228 := by omega
          subst b
          exact direct_check_00_0228
  ·
    by_cases h229_235 : b<232
    ·
      by_cases h229_232 : b<230
      ·
        have he : b=229 := by omega
        subst b
        exact direct_check_00_0229
      ·
        by_cases h230_232 : b<231
        ·
          have he : b=230 := by omega
          subst b
          exact direct_check_00_0230
        ·
          have he : b=231 := by omega
          subst b
          exact direct_check_00_0231
    ·
      by_cases h232_235 : b<233
      ·
        have he : b=232 := by omega
        subst b
        exact direct_check_00_0232
      ·
        by_cases h233_235 : b<234
        ·
          have he : b=233 := by omega
          subst b
          exact direct_check_00_0233
        ·
          have he : b=234 := by omega
          subst b
          exact direct_check_00_0234
#print axioms direct_dispatch_00_0014
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
