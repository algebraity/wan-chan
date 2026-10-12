import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0288
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0289
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0290
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0291
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0292
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0293
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0294
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0295
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0296
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0297
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0298
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0299
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0300
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0301
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0302
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0303
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0018 (b : Nat) (hlo : 288≤b) (hhi : b<304) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h288_304 : b<296
  ·
    by_cases h288_296 : b<292
    ·
      by_cases h288_292 : b<290
      ·
        by_cases h288_290 : b<289
        ·
          have he : b=288 := by omega
          subst b
          exact direct_check_01_0288
        ·
          have he : b=289 := by omega
          subst b
          exact direct_check_01_0289
      ·
        by_cases h290_292 : b<291
        ·
          have he : b=290 := by omega
          subst b
          exact direct_check_01_0290
        ·
          have he : b=291 := by omega
          subst b
          exact direct_check_01_0291
    ·
      by_cases h292_296 : b<294
      ·
        by_cases h292_294 : b<293
        ·
          have he : b=292 := by omega
          subst b
          exact direct_check_01_0292
        ·
          have he : b=293 := by omega
          subst b
          exact direct_check_01_0293
      ·
        by_cases h294_296 : b<295
        ·
          have he : b=294 := by omega
          subst b
          exact direct_check_01_0294
        ·
          have he : b=295 := by omega
          subst b
          exact direct_check_01_0295
  ·
    by_cases h296_304 : b<300
    ·
      by_cases h296_300 : b<298
      ·
        by_cases h296_298 : b<297
        ·
          have he : b=296 := by omega
          subst b
          exact direct_check_01_0296
        ·
          have he : b=297 := by omega
          subst b
          exact direct_check_01_0297
      ·
        by_cases h298_300 : b<299
        ·
          have he : b=298 := by omega
          subst b
          exact direct_check_01_0298
        ·
          have he : b=299 := by omega
          subst b
          exact direct_check_01_0299
    ·
      by_cases h300_304 : b<302
      ·
        by_cases h300_302 : b<301
        ·
          have he : b=300 := by omega
          subst b
          exact direct_check_01_0300
        ·
          have he : b=301 := by omega
          subst b
          exact direct_check_01_0301
      ·
        by_cases h302_304 : b<303
        ·
          have he : b=302 := by omega
          subst b
          exact direct_check_01_0302
        ·
          have he : b=303 := by omega
          subst b
          exact direct_check_01_0303
#print axioms direct_dispatch_01_0018
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
