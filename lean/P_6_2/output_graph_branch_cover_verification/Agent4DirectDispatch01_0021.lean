import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0336
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0337
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0338
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0339
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0340
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0341
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0342
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0343
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0344
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0345
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0346
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0347
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0348
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0349
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0350
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0351
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0021 (b : Nat) (hlo : 336≤b) (hhi : b<352) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h336_352 : b<344
  ·
    by_cases h336_344 : b<340
    ·
      by_cases h336_340 : b<338
      ·
        by_cases h336_338 : b<337
        ·
          have he : b=336 := by omega
          subst b
          exact direct_check_01_0336
        ·
          have he : b=337 := by omega
          subst b
          exact direct_check_01_0337
      ·
        by_cases h338_340 : b<339
        ·
          have he : b=338 := by omega
          subst b
          exact direct_check_01_0338
        ·
          have he : b=339 := by omega
          subst b
          exact direct_check_01_0339
    ·
      by_cases h340_344 : b<342
      ·
        by_cases h340_342 : b<341
        ·
          have he : b=340 := by omega
          subst b
          exact direct_check_01_0340
        ·
          have he : b=341 := by omega
          subst b
          exact direct_check_01_0341
      ·
        by_cases h342_344 : b<343
        ·
          have he : b=342 := by omega
          subst b
          exact direct_check_01_0342
        ·
          have he : b=343 := by omega
          subst b
          exact direct_check_01_0343
  ·
    by_cases h344_352 : b<348
    ·
      by_cases h344_348 : b<346
      ·
        by_cases h344_346 : b<345
        ·
          have he : b=344 := by omega
          subst b
          exact direct_check_01_0344
        ·
          have he : b=345 := by omega
          subst b
          exact direct_check_01_0345
      ·
        by_cases h346_348 : b<347
        ·
          have he : b=346 := by omega
          subst b
          exact direct_check_01_0346
        ·
          have he : b=347 := by omega
          subst b
          exact direct_check_01_0347
    ·
      by_cases h348_352 : b<350
      ·
        by_cases h348_350 : b<349
        ·
          have he : b=348 := by omega
          subst b
          exact direct_check_01_0348
        ·
          have he : b=349 := by omega
          subst b
          exact direct_check_01_0349
      ·
        by_cases h350_352 : b<351
        ·
          have he : b=350 := by omega
          subst b
          exact direct_check_01_0350
        ·
          have he : b=351 := by omega
          subst b
          exact direct_check_01_0351
#print axioms direct_dispatch_01_0021
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
