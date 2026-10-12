import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0464
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0465
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0466
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0467
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0468
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0469
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0470
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0471
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0472
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0473
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0474
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0475
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0476
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0477
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0478
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0479
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0029 (b : Nat) (hlo : 464≤b) (hhi : b<480) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h464_480 : b<472
  ·
    by_cases h464_472 : b<468
    ·
      by_cases h464_468 : b<466
      ·
        by_cases h464_466 : b<465
        ·
          have hb : b=464 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0464=true
          exact descriptor_check_0464
        ·
          have hb : b=465 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0465=true
          exact descriptor_check_0465
      ·
        by_cases h466_468 : b<467
        ·
          have hb : b=466 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0466=true
          exact descriptor_check_0466
        ·
          have hb : b=467 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0467=true
          exact descriptor_check_0467
    ·
      by_cases h468_472 : b<470
      ·
        by_cases h468_470 : b<469
        ·
          have hb : b=468 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0468=true
          exact descriptor_check_0468
        ·
          have hb : b=469 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0469=true
          exact descriptor_check_0469
      ·
        by_cases h470_472 : b<471
        ·
          have hb : b=470 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0470=true
          exact descriptor_check_0470
        ·
          have hb : b=471 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0471=true
          exact descriptor_check_0471
  ·
    by_cases h472_480 : b<476
    ·
      by_cases h472_476 : b<474
      ·
        by_cases h472_474 : b<473
        ·
          have hb : b=472 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0472=true
          exact descriptor_check_0472
        ·
          have hb : b=473 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0473=true
          exact descriptor_check_0473
      ·
        by_cases h474_476 : b<475
        ·
          have hb : b=474 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0474=true
          exact descriptor_check_0474
        ·
          have hb : b=475 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0475=true
          exact descriptor_check_0475
    ·
      by_cases h476_480 : b<478
      ·
        by_cases h476_478 : b<477
        ·
          have hb : b=476 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0476=true
          exact descriptor_check_0476
        ·
          have hb : b=477 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0477=true
          exact descriptor_check_0477
      ·
        by_cases h478_480 : b<479
        ·
          have hb : b=478 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0478=true
          exact descriptor_check_0478
        ·
          have hb : b=479 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0479=true
          exact descriptor_check_0479
#print axioms descriptor_dispatch_group_0029
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
