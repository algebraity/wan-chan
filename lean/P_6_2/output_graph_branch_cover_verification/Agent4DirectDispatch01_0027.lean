import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0432
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0433
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0434
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0435
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0436
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0437
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0438
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0439
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0440
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0441
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0442
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0443
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0444
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0445
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0446
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0447
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0027 (b : Nat) (hlo : 432≤b) (hhi : b<448) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h432_448 : b<440
  ·
    by_cases h432_440 : b<436
    ·
      by_cases h432_436 : b<434
      ·
        by_cases h432_434 : b<433
        ·
          have he : b=432 := by omega
          subst b
          exact direct_check_01_0432
        ·
          have he : b=433 := by omega
          subst b
          exact direct_check_01_0433
      ·
        by_cases h434_436 : b<435
        ·
          have he : b=434 := by omega
          subst b
          exact direct_check_01_0434
        ·
          have he : b=435 := by omega
          subst b
          exact direct_check_01_0435
    ·
      by_cases h436_440 : b<438
      ·
        by_cases h436_438 : b<437
        ·
          have he : b=436 := by omega
          subst b
          exact direct_check_01_0436
        ·
          have he : b=437 := by omega
          subst b
          exact direct_check_01_0437
      ·
        by_cases h438_440 : b<439
        ·
          have he : b=438 := by omega
          subst b
          exact direct_check_01_0438
        ·
          have he : b=439 := by omega
          subst b
          exact direct_check_01_0439
  ·
    by_cases h440_448 : b<444
    ·
      by_cases h440_444 : b<442
      ·
        by_cases h440_442 : b<441
        ·
          have he : b=440 := by omega
          subst b
          exact direct_check_01_0440
        ·
          have he : b=441 := by omega
          subst b
          exact direct_check_01_0441
      ·
        by_cases h442_444 : b<443
        ·
          have he : b=442 := by omega
          subst b
          exact direct_check_01_0442
        ·
          have he : b=443 := by omega
          subst b
          exact direct_check_01_0443
    ·
      by_cases h444_448 : b<446
      ·
        by_cases h444_446 : b<445
        ·
          have he : b=444 := by omega
          subst b
          exact direct_check_01_0444
        ·
          have he : b=445 := by omega
          subst b
          exact direct_check_01_0445
      ·
        by_cases h446_448 : b<447
        ·
          have he : b=446 := by omega
          subst b
          exact direct_check_01_0446
        ·
          have he : b=447 := by omega
          subst b
          exact direct_check_01_0447
#print axioms direct_dispatch_01_0027
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
