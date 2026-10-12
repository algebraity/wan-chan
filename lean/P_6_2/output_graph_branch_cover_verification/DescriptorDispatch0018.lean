import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0288
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0289
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0290
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0291
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0292
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0293
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0294
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0295
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0296
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0297
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0298
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0299
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0300
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0301
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0302
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0303
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0018 (b : Nat) (hlo : 288≤b) (hhi : b<304) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h288_304 : b<296
  ·
    by_cases h288_296 : b<292
    ·
      by_cases h288_292 : b<290
      ·
        by_cases h288_290 : b<289
        ·
          have hb : b=288 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0288=true
          exact descriptor_check_0288
        ·
          have hb : b=289 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0289=true
          exact descriptor_check_0289
      ·
        by_cases h290_292 : b<291
        ·
          have hb : b=290 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0290=true
          exact descriptor_check_0290
        ·
          have hb : b=291 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0291=true
          exact descriptor_check_0291
    ·
      by_cases h292_296 : b<294
      ·
        by_cases h292_294 : b<293
        ·
          have hb : b=292 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0292=true
          exact descriptor_check_0292
        ·
          have hb : b=293 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0293=true
          exact descriptor_check_0293
      ·
        by_cases h294_296 : b<295
        ·
          have hb : b=294 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0294=true
          exact descriptor_check_0294
        ·
          have hb : b=295 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0295=true
          exact descriptor_check_0295
  ·
    by_cases h296_304 : b<300
    ·
      by_cases h296_300 : b<298
      ·
        by_cases h296_298 : b<297
        ·
          have hb : b=296 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0296=true
          exact descriptor_check_0296
        ·
          have hb : b=297 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0297=true
          exact descriptor_check_0297
      ·
        by_cases h298_300 : b<299
        ·
          have hb : b=298 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0298=true
          exact descriptor_check_0298
        ·
          have hb : b=299 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0299=true
          exact descriptor_check_0299
    ·
      by_cases h300_304 : b<302
      ·
        by_cases h300_302 : b<301
        ·
          have hb : b=300 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0300=true
          exact descriptor_check_0300
        ·
          have hb : b=301 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0301=true
          exact descriptor_check_0301
      ·
        by_cases h302_304 : b<303
        ·
          have hb : b=302 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0302=true
          exact descriptor_check_0302
        ·
          have hb : b=303 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0303=true
          exact descriptor_check_0303
#print axioms descriptor_dispatch_group_0018
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
