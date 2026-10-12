import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0336
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0337
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0338
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0339
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0340
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0341
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0342
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0343
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0344
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0345
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0346
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0347
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0348
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0349
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0350
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0351
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0021 (b : Nat) (hlo : 336≤b) (hhi : b<352) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h336_352 : b<344
  ·
    by_cases h336_344 : b<340
    ·
      by_cases h336_340 : b<338
      ·
        by_cases h336_338 : b<337
        ·
          have hb : b=336 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0336=true
          exact descriptor_check_0336
        ·
          have hb : b=337 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0337=true
          exact descriptor_check_0337
      ·
        by_cases h338_340 : b<339
        ·
          have hb : b=338 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0338=true
          exact descriptor_check_0338
        ·
          have hb : b=339 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0339=true
          exact descriptor_check_0339
    ·
      by_cases h340_344 : b<342
      ·
        by_cases h340_342 : b<341
        ·
          have hb : b=340 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0340=true
          exact descriptor_check_0340
        ·
          have hb : b=341 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0341=true
          exact descriptor_check_0341
      ·
        by_cases h342_344 : b<343
        ·
          have hb : b=342 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0342=true
          exact descriptor_check_0342
        ·
          have hb : b=343 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0343=true
          exact descriptor_check_0343
  ·
    by_cases h344_352 : b<348
    ·
      by_cases h344_348 : b<346
      ·
        by_cases h344_346 : b<345
        ·
          have hb : b=344 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0344=true
          exact descriptor_check_0344
        ·
          have hb : b=345 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0345=true
          exact descriptor_check_0345
      ·
        by_cases h346_348 : b<347
        ·
          have hb : b=346 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0346=true
          exact descriptor_check_0346
        ·
          have hb : b=347 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0347=true
          exact descriptor_check_0347
    ·
      by_cases h348_352 : b<350
      ·
        by_cases h348_350 : b<349
        ·
          have hb : b=348 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0348=true
          exact descriptor_check_0348
        ·
          have hb : b=349 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0349=true
          exact descriptor_check_0349
      ·
        by_cases h350_352 : b<351
        ·
          have hb : b=350 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0350=true
          exact descriptor_check_0350
        ·
          have hb : b=351 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0351=true
          exact descriptor_check_0351
#print axioms descriptor_dispatch_group_0021
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
