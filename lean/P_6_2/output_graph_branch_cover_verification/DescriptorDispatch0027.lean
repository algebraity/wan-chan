import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0432
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0433
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0434
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0435
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0436
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0437
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0438
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0439
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0440
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0441
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0442
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0443
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0444
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0445
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0446
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0447
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0027 (b : Nat) (hlo : 432≤b) (hhi : b<448) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h432_448 : b<440
  ·
    by_cases h432_440 : b<436
    ·
      by_cases h432_436 : b<434
      ·
        by_cases h432_434 : b<433
        ·
          have hb : b=432 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0432=true
          exact descriptor_check_0432
        ·
          have hb : b=433 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0433=true
          exact descriptor_check_0433
      ·
        by_cases h434_436 : b<435
        ·
          have hb : b=434 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0434=true
          exact descriptor_check_0434
        ·
          have hb : b=435 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0435=true
          exact descriptor_check_0435
    ·
      by_cases h436_440 : b<438
      ·
        by_cases h436_438 : b<437
        ·
          have hb : b=436 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0436=true
          exact descriptor_check_0436
        ·
          have hb : b=437 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0437=true
          exact descriptor_check_0437
      ·
        by_cases h438_440 : b<439
        ·
          have hb : b=438 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0438=true
          exact descriptor_check_0438
        ·
          have hb : b=439 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0439=true
          exact descriptor_check_0439
  ·
    by_cases h440_448 : b<444
    ·
      by_cases h440_444 : b<442
      ·
        by_cases h440_442 : b<441
        ·
          have hb : b=440 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0440=true
          exact descriptor_check_0440
        ·
          have hb : b=441 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0441=true
          exact descriptor_check_0441
      ·
        by_cases h442_444 : b<443
        ·
          have hb : b=442 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0442=true
          exact descriptor_check_0442
        ·
          have hb : b=443 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0443=true
          exact descriptor_check_0443
    ·
      by_cases h444_448 : b<446
      ·
        by_cases h444_446 : b<445
        ·
          have hb : b=444 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0444=true
          exact descriptor_check_0444
        ·
          have hb : b=445 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0445=true
          exact descriptor_check_0445
      ·
        by_cases h446_448 : b<447
        ·
          have hb : b=446 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0446=true
          exact descriptor_check_0446
        ·
          have hb : b=447 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0447=true
          exact descriptor_check_0447
#print axioms descriptor_dispatch_group_0027
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
