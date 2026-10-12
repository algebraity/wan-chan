import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0368
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0369
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0370
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0371
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0372
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0373
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0374
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0375
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0376
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0377
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0378
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0379
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0380
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0381
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0382
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0383
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0023 (b : Nat) (hlo : 368≤b) (hhi : b<384) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h368_384 : b<376
  ·
    by_cases h368_376 : b<372
    ·
      by_cases h368_372 : b<370
      ·
        by_cases h368_370 : b<369
        ·
          have hb : b=368 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0368=true
          exact descriptor_check_0368
        ·
          have hb : b=369 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0369=true
          exact descriptor_check_0369
      ·
        by_cases h370_372 : b<371
        ·
          have hb : b=370 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0370=true
          exact descriptor_check_0370
        ·
          have hb : b=371 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0371=true
          exact descriptor_check_0371
    ·
      by_cases h372_376 : b<374
      ·
        by_cases h372_374 : b<373
        ·
          have hb : b=372 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0372=true
          exact descriptor_check_0372
        ·
          have hb : b=373 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0373=true
          exact descriptor_check_0373
      ·
        by_cases h374_376 : b<375
        ·
          have hb : b=374 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0374=true
          exact descriptor_check_0374
        ·
          have hb : b=375 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0375=true
          exact descriptor_check_0375
  ·
    by_cases h376_384 : b<380
    ·
      by_cases h376_380 : b<378
      ·
        by_cases h376_378 : b<377
        ·
          have hb : b=376 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0376=true
          exact descriptor_check_0376
        ·
          have hb : b=377 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0377=true
          exact descriptor_check_0377
      ·
        by_cases h378_380 : b<379
        ·
          have hb : b=378 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0378=true
          exact descriptor_check_0378
        ·
          have hb : b=379 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0379=true
          exact descriptor_check_0379
    ·
      by_cases h380_384 : b<382
      ·
        by_cases h380_382 : b<381
        ·
          have hb : b=380 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0380=true
          exact descriptor_check_0380
        ·
          have hb : b=381 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0381=true
          exact descriptor_check_0381
      ·
        by_cases h382_384 : b<383
        ·
          have hb : b=382 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0382=true
          exact descriptor_check_0382
        ·
          have hb : b=383 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0383=true
          exact descriptor_check_0383
#print axioms descriptor_dispatch_group_0023
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
