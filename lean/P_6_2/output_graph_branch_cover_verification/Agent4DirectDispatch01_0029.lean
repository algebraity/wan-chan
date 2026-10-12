import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0464
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0465
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0466
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0467
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0468
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0469
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0470
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0471
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0472
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0473
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0474
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0475
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0476
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0029 (b : Nat) (hlo : 464≤b) (hhi : b<477) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h464_477 : b<470
  ·
    by_cases h464_470 : b<467
    ·
      by_cases h464_467 : b<465
      ·
        have he : b=464 := by omega
        subst b
        exact direct_check_01_0464
      ·
        by_cases h465_467 : b<466
        ·
          have he : b=465 := by omega
          subst b
          exact direct_check_01_0465
        ·
          have he : b=466 := by omega
          subst b
          exact direct_check_01_0466
    ·
      by_cases h467_470 : b<468
      ·
        have he : b=467 := by omega
        subst b
        exact direct_check_01_0467
      ·
        by_cases h468_470 : b<469
        ·
          have he : b=468 := by omega
          subst b
          exact direct_check_01_0468
        ·
          have he : b=469 := by omega
          subst b
          exact direct_check_01_0469
  ·
    by_cases h470_477 : b<473
    ·
      by_cases h470_473 : b<471
      ·
        have he : b=470 := by omega
        subst b
        exact direct_check_01_0470
      ·
        by_cases h471_473 : b<472
        ·
          have he : b=471 := by omega
          subst b
          exact direct_check_01_0471
        ·
          have he : b=472 := by omega
          subst b
          exact direct_check_01_0472
    ·
      by_cases h473_477 : b<475
      ·
        by_cases h473_475 : b<474
        ·
          have he : b=473 := by omega
          subst b
          exact direct_check_01_0473
        ·
          have he : b=474 := by omega
          subst b
          exact direct_check_01_0474
      ·
        by_cases h475_477 : b<476
        ·
          have he : b=475 := by omega
          subst b
          exact direct_check_01_0475
        ·
          have he : b=476 := by omega
          subst b
          exact direct_check_01_0476
#print axioms direct_dispatch_01_0029
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
