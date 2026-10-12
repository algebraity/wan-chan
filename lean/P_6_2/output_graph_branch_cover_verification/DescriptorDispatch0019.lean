import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0304
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0305
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0306
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0307
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0308
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0309
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0310
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0311
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0312
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0313
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0314
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0315
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0316
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0317
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0318
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0319
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0019 (b : Nat) (hlo : 304≤b) (hhi : b<320) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h304_320 : b<312
  ·
    by_cases h304_312 : b<308
    ·
      by_cases h304_308 : b<306
      ·
        by_cases h304_306 : b<305
        ·
          have hb : b=304 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0304=true
          exact descriptor_check_0304
        ·
          have hb : b=305 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0305=true
          exact descriptor_check_0305
      ·
        by_cases h306_308 : b<307
        ·
          have hb : b=306 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0306=true
          exact descriptor_check_0306
        ·
          have hb : b=307 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0307=true
          exact descriptor_check_0307
    ·
      by_cases h308_312 : b<310
      ·
        by_cases h308_310 : b<309
        ·
          have hb : b=308 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0308=true
          exact descriptor_check_0308
        ·
          have hb : b=309 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0309=true
          exact descriptor_check_0309
      ·
        by_cases h310_312 : b<311
        ·
          have hb : b=310 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0310=true
          exact descriptor_check_0310
        ·
          have hb : b=311 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0311=true
          exact descriptor_check_0311
  ·
    by_cases h312_320 : b<316
    ·
      by_cases h312_316 : b<314
      ·
        by_cases h312_314 : b<313
        ·
          have hb : b=312 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0312=true
          exact descriptor_check_0312
        ·
          have hb : b=313 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0313=true
          exact descriptor_check_0313
      ·
        by_cases h314_316 : b<315
        ·
          have hb : b=314 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0314=true
          exact descriptor_check_0314
        ·
          have hb : b=315 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0315=true
          exact descriptor_check_0315
    ·
      by_cases h316_320 : b<318
      ·
        by_cases h316_318 : b<317
        ·
          have hb : b=316 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0316=true
          exact descriptor_check_0316
        ·
          have hb : b=317 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0317=true
          exact descriptor_check_0317
      ·
        by_cases h318_320 : b<319
        ·
          have hb : b=318 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0318=true
          exact descriptor_check_0318
        ·
          have hb : b=319 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0319=true
          exact descriptor_check_0319
#print axioms descriptor_dispatch_group_0019
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
