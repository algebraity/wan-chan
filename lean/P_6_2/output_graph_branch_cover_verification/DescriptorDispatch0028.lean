import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0448
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0449
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0450
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0451
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0452
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0453
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0454
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0455
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0456
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0457
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0458
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0459
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0460
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0461
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0462
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0463
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0028 (b : Nat) (hlo : 448≤b) (hhi : b<464) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h448_464 : b<456
  ·
    by_cases h448_456 : b<452
    ·
      by_cases h448_452 : b<450
      ·
        by_cases h448_450 : b<449
        ·
          have hb : b=448 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0448=true
          exact descriptor_check_0448
        ·
          have hb : b=449 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0449=true
          exact descriptor_check_0449
      ·
        by_cases h450_452 : b<451
        ·
          have hb : b=450 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0450=true
          exact descriptor_check_0450
        ·
          have hb : b=451 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0451=true
          exact descriptor_check_0451
    ·
      by_cases h452_456 : b<454
      ·
        by_cases h452_454 : b<453
        ·
          have hb : b=452 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0452=true
          exact descriptor_check_0452
        ·
          have hb : b=453 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0453=true
          exact descriptor_check_0453
      ·
        by_cases h454_456 : b<455
        ·
          have hb : b=454 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0454=true
          exact descriptor_check_0454
        ·
          have hb : b=455 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0455=true
          exact descriptor_check_0455
  ·
    by_cases h456_464 : b<460
    ·
      by_cases h456_460 : b<458
      ·
        by_cases h456_458 : b<457
        ·
          have hb : b=456 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0456=true
          exact descriptor_check_0456
        ·
          have hb : b=457 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0457=true
          exact descriptor_check_0457
      ·
        by_cases h458_460 : b<459
        ·
          have hb : b=458 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0458=true
          exact descriptor_check_0458
        ·
          have hb : b=459 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0459=true
          exact descriptor_check_0459
    ·
      by_cases h460_464 : b<462
      ·
        by_cases h460_462 : b<461
        ·
          have hb : b=460 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0460=true
          exact descriptor_check_0460
        ·
          have hb : b=461 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0461=true
          exact descriptor_check_0461
      ·
        by_cases h462_464 : b<463
        ·
          have hb : b=462 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0462=true
          exact descriptor_check_0462
        ·
          have hb : b=463 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0463=true
          exact descriptor_check_0463
#print axioms descriptor_dispatch_group_0028
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
