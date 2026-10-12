import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0320
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0321
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0322
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0323
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0324
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0325
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0326
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0327
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0328
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0329
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0330
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0331
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0332
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0333
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0334
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0335
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0020 (b : Nat) (hlo : 320≤b) (hhi : b<336) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h320_336 : b<328
  ·
    by_cases h320_328 : b<324
    ·
      by_cases h320_324 : b<322
      ·
        by_cases h320_322 : b<321
        ·
          have hb : b=320 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0320=true
          exact descriptor_check_0320
        ·
          have hb : b=321 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0321=true
          exact descriptor_check_0321
      ·
        by_cases h322_324 : b<323
        ·
          have hb : b=322 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0322=true
          exact descriptor_check_0322
        ·
          have hb : b=323 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0323=true
          exact descriptor_check_0323
    ·
      by_cases h324_328 : b<326
      ·
        by_cases h324_326 : b<325
        ·
          have hb : b=324 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0324=true
          exact descriptor_check_0324
        ·
          have hb : b=325 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0325=true
          exact descriptor_check_0325
      ·
        by_cases h326_328 : b<327
        ·
          have hb : b=326 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0326=true
          exact descriptor_check_0326
        ·
          have hb : b=327 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0327=true
          exact descriptor_check_0327
  ·
    by_cases h328_336 : b<332
    ·
      by_cases h328_332 : b<330
      ·
        by_cases h328_330 : b<329
        ·
          have hb : b=328 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0328=true
          exact descriptor_check_0328
        ·
          have hb : b=329 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0329=true
          exact descriptor_check_0329
      ·
        by_cases h330_332 : b<331
        ·
          have hb : b=330 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0330=true
          exact descriptor_check_0330
        ·
          have hb : b=331 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0331=true
          exact descriptor_check_0331
    ·
      by_cases h332_336 : b<334
      ·
        by_cases h332_334 : b<333
        ·
          have hb : b=332 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0332=true
          exact descriptor_check_0332
        ·
          have hb : b=333 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0333=true
          exact descriptor_check_0333
      ·
        by_cases h334_336 : b<335
        ·
          have hb : b=334 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0334=true
          exact descriptor_check_0334
        ·
          have hb : b=335 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0335=true
          exact descriptor_check_0335
#print axioms descriptor_dispatch_group_0020
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
