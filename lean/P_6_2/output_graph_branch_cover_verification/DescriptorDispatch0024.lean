import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0384
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0385
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0386
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0387
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0388
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0389
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0390
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0391
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0392
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0393
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0394
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0395
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0396
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0397
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0398
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0399
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0024 (b : Nat) (hlo : 384≤b) (hhi : b<400) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h384_400 : b<392
  ·
    by_cases h384_392 : b<388
    ·
      by_cases h384_388 : b<386
      ·
        by_cases h384_386 : b<385
        ·
          have hb : b=384 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0384=true
          exact descriptor_check_0384
        ·
          have hb : b=385 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0385=true
          exact descriptor_check_0385
      ·
        by_cases h386_388 : b<387
        ·
          have hb : b=386 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0386=true
          exact descriptor_check_0386
        ·
          have hb : b=387 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0387=true
          exact descriptor_check_0387
    ·
      by_cases h388_392 : b<390
      ·
        by_cases h388_390 : b<389
        ·
          have hb : b=388 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0388=true
          exact descriptor_check_0388
        ·
          have hb : b=389 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0389=true
          exact descriptor_check_0389
      ·
        by_cases h390_392 : b<391
        ·
          have hb : b=390 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0390=true
          exact descriptor_check_0390
        ·
          have hb : b=391 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0391=true
          exact descriptor_check_0391
  ·
    by_cases h392_400 : b<396
    ·
      by_cases h392_396 : b<394
      ·
        by_cases h392_394 : b<393
        ·
          have hb : b=392 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0392=true
          exact descriptor_check_0392
        ·
          have hb : b=393 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0393=true
          exact descriptor_check_0393
      ·
        by_cases h394_396 : b<395
        ·
          have hb : b=394 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0394=true
          exact descriptor_check_0394
        ·
          have hb : b=395 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0395=true
          exact descriptor_check_0395
    ·
      by_cases h396_400 : b<398
      ·
        by_cases h396_398 : b<397
        ·
          have hb : b=396 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0396=true
          exact descriptor_check_0396
        ·
          have hb : b=397 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0397=true
          exact descriptor_check_0397
      ·
        by_cases h398_400 : b<399
        ·
          have hb : b=398 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0398=true
          exact descriptor_check_0398
        ·
          have hb : b=399 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0399=true
          exact descriptor_check_0399
#print axioms descriptor_dispatch_group_0024
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
