import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0352
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0353
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0354
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0355
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0356
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0357
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0358
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0359
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0360
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0361
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0362
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0363
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0364
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0365
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0366
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0367
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0022 (b : Nat) (hlo : 352≤b) (hhi : b<368) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h352_368 : b<360
  ·
    by_cases h352_360 : b<356
    ·
      by_cases h352_356 : b<354
      ·
        by_cases h352_354 : b<353
        ·
          have he : b=352 := by omega
          subst b
          exact direct_check_01_0352
        ·
          have he : b=353 := by omega
          subst b
          exact direct_check_01_0353
      ·
        by_cases h354_356 : b<355
        ·
          have he : b=354 := by omega
          subst b
          exact direct_check_01_0354
        ·
          have he : b=355 := by omega
          subst b
          exact direct_check_01_0355
    ·
      by_cases h356_360 : b<358
      ·
        by_cases h356_358 : b<357
        ·
          have he : b=356 := by omega
          subst b
          exact direct_check_01_0356
        ·
          have he : b=357 := by omega
          subst b
          exact direct_check_01_0357
      ·
        by_cases h358_360 : b<359
        ·
          have he : b=358 := by omega
          subst b
          exact direct_check_01_0358
        ·
          have he : b=359 := by omega
          subst b
          exact direct_check_01_0359
  ·
    by_cases h360_368 : b<364
    ·
      by_cases h360_364 : b<362
      ·
        by_cases h360_362 : b<361
        ·
          have he : b=360 := by omega
          subst b
          exact direct_check_01_0360
        ·
          have he : b=361 := by omega
          subst b
          exact direct_check_01_0361
      ·
        by_cases h362_364 : b<363
        ·
          have he : b=362 := by omega
          subst b
          exact direct_check_01_0362
        ·
          have he : b=363 := by omega
          subst b
          exact direct_check_01_0363
    ·
      by_cases h364_368 : b<366
      ·
        by_cases h364_366 : b<365
        ·
          have he : b=364 := by omega
          subst b
          exact direct_check_01_0364
        ·
          have he : b=365 := by omega
          subst b
          exact direct_check_01_0365
      ·
        by_cases h366_368 : b<367
        ·
          have he : b=366 := by omega
          subst b
          exact direct_check_01_0366
        ·
          have he : b=367 := by omega
          subst b
          exact direct_check_01_0367
#print axioms direct_dispatch_01_0022
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
