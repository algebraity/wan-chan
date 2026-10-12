import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0320
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0321
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0322
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0323
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0324
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0325
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0326
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0327
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0328
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0329
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0330
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0331
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0332
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0333
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0334
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0335
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0020 (b : Nat) (hlo : 320≤b) (hhi : b<336) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h320_336 : b<328
  ·
    by_cases h320_328 : b<324
    ·
      by_cases h320_324 : b<322
      ·
        by_cases h320_322 : b<321
        ·
          have he : b=320 := by omega
          subst b
          exact direct_check_01_0320
        ·
          have he : b=321 := by omega
          subst b
          exact direct_check_01_0321
      ·
        by_cases h322_324 : b<323
        ·
          have he : b=322 := by omega
          subst b
          exact direct_check_01_0322
        ·
          have he : b=323 := by omega
          subst b
          exact direct_check_01_0323
    ·
      by_cases h324_328 : b<326
      ·
        by_cases h324_326 : b<325
        ·
          have he : b=324 := by omega
          subst b
          exact direct_check_01_0324
        ·
          have he : b=325 := by omega
          subst b
          exact direct_check_01_0325
      ·
        by_cases h326_328 : b<327
        ·
          have he : b=326 := by omega
          subst b
          exact direct_check_01_0326
        ·
          have he : b=327 := by omega
          subst b
          exact direct_check_01_0327
  ·
    by_cases h328_336 : b<332
    ·
      by_cases h328_332 : b<330
      ·
        by_cases h328_330 : b<329
        ·
          have he : b=328 := by omega
          subst b
          exact direct_check_01_0328
        ·
          have he : b=329 := by omega
          subst b
          exact direct_check_01_0329
      ·
        by_cases h330_332 : b<331
        ·
          have he : b=330 := by omega
          subst b
          exact direct_check_01_0330
        ·
          have he : b=331 := by omega
          subst b
          exact direct_check_01_0331
    ·
      by_cases h332_336 : b<334
      ·
        by_cases h332_334 : b<333
        ·
          have he : b=332 := by omega
          subst b
          exact direct_check_01_0332
        ·
          have he : b=333 := by omega
          subst b
          exact direct_check_01_0333
      ·
        by_cases h334_336 : b<335
        ·
          have he : b=334 := by omega
          subst b
          exact direct_check_01_0334
        ·
          have he : b=335 := by omega
          subst b
          exact direct_check_01_0335
#print axioms direct_dispatch_01_0020
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
