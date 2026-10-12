import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0352
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0353
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0354
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0355
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0356
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0357
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0358
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0359
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0360
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0361
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0362
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0363
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0364
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0365
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0366
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0367
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0022 (b : Nat) (hlo : 352≤b) (hhi : b<368) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h352_368 : b<360
  ·
    by_cases h352_360 : b<356
    ·
      by_cases h352_356 : b<354
      ·
        by_cases h352_354 : b<353
        ·
          have hb : b=352 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0352=true
          exact descriptor_check_0352
        ·
          have hb : b=353 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0353=true
          exact descriptor_check_0353
      ·
        by_cases h354_356 : b<355
        ·
          have hb : b=354 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0354=true
          exact descriptor_check_0354
        ·
          have hb : b=355 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0355=true
          exact descriptor_check_0355
    ·
      by_cases h356_360 : b<358
      ·
        by_cases h356_358 : b<357
        ·
          have hb : b=356 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0356=true
          exact descriptor_check_0356
        ·
          have hb : b=357 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0357=true
          exact descriptor_check_0357
      ·
        by_cases h358_360 : b<359
        ·
          have hb : b=358 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0358=true
          exact descriptor_check_0358
        ·
          have hb : b=359 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0359=true
          exact descriptor_check_0359
  ·
    by_cases h360_368 : b<364
    ·
      by_cases h360_364 : b<362
      ·
        by_cases h360_362 : b<361
        ·
          have hb : b=360 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0360=true
          exact descriptor_check_0360
        ·
          have hb : b=361 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0361=true
          exact descriptor_check_0361
      ·
        by_cases h362_364 : b<363
        ·
          have hb : b=362 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0362=true
          exact descriptor_check_0362
        ·
          have hb : b=363 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0363=true
          exact descriptor_check_0363
    ·
      by_cases h364_368 : b<366
      ·
        by_cases h364_366 : b<365
        ·
          have hb : b=364 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0364=true
          exact descriptor_check_0364
        ·
          have hb : b=365 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0365=true
          exact descriptor_check_0365
      ·
        by_cases h366_368 : b<367
        ·
          have hb : b=366 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0366=true
          exact descriptor_check_0366
        ·
          have hb : b=367 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0367=true
          exact descriptor_check_0367
#print axioms descriptor_dispatch_group_0022
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
