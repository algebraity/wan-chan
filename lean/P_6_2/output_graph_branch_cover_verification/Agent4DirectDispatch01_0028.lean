import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0448
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0449
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0450
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0451
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0452
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0453
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0454
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0455
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0456
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0457
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0458
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0459
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0460
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0461
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0462
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0463
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0028 (b : Nat) (hlo : 448≤b) (hhi : b<464) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h448_464 : b<456
  ·
    by_cases h448_456 : b<452
    ·
      by_cases h448_452 : b<450
      ·
        by_cases h448_450 : b<449
        ·
          have he : b=448 := by omega
          subst b
          exact direct_check_01_0448
        ·
          have he : b=449 := by omega
          subst b
          exact direct_check_01_0449
      ·
        by_cases h450_452 : b<451
        ·
          have he : b=450 := by omega
          subst b
          exact direct_check_01_0450
        ·
          have he : b=451 := by omega
          subst b
          exact direct_check_01_0451
    ·
      by_cases h452_456 : b<454
      ·
        by_cases h452_454 : b<453
        ·
          have he : b=452 := by omega
          subst b
          exact direct_check_01_0452
        ·
          have he : b=453 := by omega
          subst b
          exact direct_check_01_0453
      ·
        by_cases h454_456 : b<455
        ·
          have he : b=454 := by omega
          subst b
          exact direct_check_01_0454
        ·
          have he : b=455 := by omega
          subst b
          exact direct_check_01_0455
  ·
    by_cases h456_464 : b<460
    ·
      by_cases h456_460 : b<458
      ·
        by_cases h456_458 : b<457
        ·
          have he : b=456 := by omega
          subst b
          exact direct_check_01_0456
        ·
          have he : b=457 := by omega
          subst b
          exact direct_check_01_0457
      ·
        by_cases h458_460 : b<459
        ·
          have he : b=458 := by omega
          subst b
          exact direct_check_01_0458
        ·
          have he : b=459 := by omega
          subst b
          exact direct_check_01_0459
    ·
      by_cases h460_464 : b<462
      ·
        by_cases h460_462 : b<461
        ·
          have he : b=460 := by omega
          subst b
          exact direct_check_01_0460
        ·
          have he : b=461 := by omega
          subst b
          exact direct_check_01_0461
      ·
        by_cases h462_464 : b<463
        ·
          have he : b=462 := by omega
          subst b
          exact direct_check_01_0462
        ·
          have he : b=463 := by omega
          subst b
          exact direct_check_01_0463
#print axioms direct_dispatch_01_0028
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
