import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0304
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0305
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0306
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0307
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0308
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0309
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0310
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0311
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0312
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0313
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0314
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0315
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0316
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0317
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0318
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0319
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0019 (b : Nat) (hlo : 304≤b) (hhi : b<320) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h304_320 : b<312
  ·
    by_cases h304_312 : b<308
    ·
      by_cases h304_308 : b<306
      ·
        by_cases h304_306 : b<305
        ·
          have he : b=304 := by omega
          subst b
          exact direct_check_01_0304
        ·
          have he : b=305 := by omega
          subst b
          exact direct_check_01_0305
      ·
        by_cases h306_308 : b<307
        ·
          have he : b=306 := by omega
          subst b
          exact direct_check_01_0306
        ·
          have he : b=307 := by omega
          subst b
          exact direct_check_01_0307
    ·
      by_cases h308_312 : b<310
      ·
        by_cases h308_310 : b<309
        ·
          have he : b=308 := by omega
          subst b
          exact direct_check_01_0308
        ·
          have he : b=309 := by omega
          subst b
          exact direct_check_01_0309
      ·
        by_cases h310_312 : b<311
        ·
          have he : b=310 := by omega
          subst b
          exact direct_check_01_0310
        ·
          have he : b=311 := by omega
          subst b
          exact direct_check_01_0311
  ·
    by_cases h312_320 : b<316
    ·
      by_cases h312_316 : b<314
      ·
        by_cases h312_314 : b<313
        ·
          have he : b=312 := by omega
          subst b
          exact direct_check_01_0312
        ·
          have he : b=313 := by omega
          subst b
          exact direct_check_01_0313
      ·
        by_cases h314_316 : b<315
        ·
          have he : b=314 := by omega
          subst b
          exact direct_check_01_0314
        ·
          have he : b=315 := by omega
          subst b
          exact direct_check_01_0315
    ·
      by_cases h316_320 : b<318
      ·
        by_cases h316_318 : b<317
        ·
          have he : b=316 := by omega
          subst b
          exact direct_check_01_0316
        ·
          have he : b=317 := by omega
          subst b
          exact direct_check_01_0317
      ·
        by_cases h318_320 : b<319
        ·
          have he : b=318 := by omega
          subst b
          exact direct_check_01_0318
        ·
          have he : b=319 := by omega
          subst b
          exact direct_check_01_0319
#print axioms direct_dispatch_01_0019
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
