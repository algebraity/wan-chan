import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0416
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0417
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0418
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0419
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0420
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0421
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0422
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0423
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0424
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0425
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0426
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0427
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0428
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0429
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0430
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0431
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0026 (b : Nat) (hlo : 416≤b) (hhi : b<432) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h416_432 : b<424
  ·
    by_cases h416_424 : b<420
    ·
      by_cases h416_420 : b<418
      ·
        by_cases h416_418 : b<417
        ·
          have hb : b=416 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0416=true
          exact descriptor_check_0416
        ·
          have hb : b=417 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0417=true
          exact descriptor_check_0417
      ·
        by_cases h418_420 : b<419
        ·
          have hb : b=418 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0418=true
          exact descriptor_check_0418
        ·
          have hb : b=419 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0419=true
          exact descriptor_check_0419
    ·
      by_cases h420_424 : b<422
      ·
        by_cases h420_422 : b<421
        ·
          have hb : b=420 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0420=true
          exact descriptor_check_0420
        ·
          have hb : b=421 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0421=true
          exact descriptor_check_0421
      ·
        by_cases h422_424 : b<423
        ·
          have hb : b=422 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0422=true
          exact descriptor_check_0422
        ·
          have hb : b=423 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0423=true
          exact descriptor_check_0423
  ·
    by_cases h424_432 : b<428
    ·
      by_cases h424_428 : b<426
      ·
        by_cases h424_426 : b<425
        ·
          have hb : b=424 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0424=true
          exact descriptor_check_0424
        ·
          have hb : b=425 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0425=true
          exact descriptor_check_0425
      ·
        by_cases h426_428 : b<427
        ·
          have hb : b=426 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0426=true
          exact descriptor_check_0426
        ·
          have hb : b=427 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0427=true
          exact descriptor_check_0427
    ·
      by_cases h428_432 : b<430
      ·
        by_cases h428_430 : b<429
        ·
          have hb : b=428 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0428=true
          exact descriptor_check_0428
        ·
          have hb : b=429 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0429=true
          exact descriptor_check_0429
      ·
        by_cases h430_432 : b<431
        ·
          have hb : b=430 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0430=true
          exact descriptor_check_0430
        ·
          have hb : b=431 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0431=true
          exact descriptor_check_0431
#print axioms descriptor_dispatch_group_0026
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
