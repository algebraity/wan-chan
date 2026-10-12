import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0368
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0369
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0370
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0371
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0372
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0373
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0374
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0375
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0376
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0377
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0378
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0379
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0380
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0381
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0382
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0383
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0023 (b : Nat) (hlo : 368≤b) (hhi : b<384) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h368_384 : b<376
  ·
    by_cases h368_376 : b<372
    ·
      by_cases h368_372 : b<370
      ·
        by_cases h368_370 : b<369
        ·
          have he : b=368 := by omega
          subst b
          exact direct_check_01_0368
        ·
          have he : b=369 := by omega
          subst b
          exact direct_check_01_0369
      ·
        by_cases h370_372 : b<371
        ·
          have he : b=370 := by omega
          subst b
          exact direct_check_01_0370
        ·
          have he : b=371 := by omega
          subst b
          exact direct_check_01_0371
    ·
      by_cases h372_376 : b<374
      ·
        by_cases h372_374 : b<373
        ·
          have he : b=372 := by omega
          subst b
          exact direct_check_01_0372
        ·
          have he : b=373 := by omega
          subst b
          exact direct_check_01_0373
      ·
        by_cases h374_376 : b<375
        ·
          have he : b=374 := by omega
          subst b
          exact direct_check_01_0374
        ·
          have he : b=375 := by omega
          subst b
          exact direct_check_01_0375
  ·
    by_cases h376_384 : b<380
    ·
      by_cases h376_380 : b<378
      ·
        by_cases h376_378 : b<377
        ·
          have he : b=376 := by omega
          subst b
          exact direct_check_01_0376
        ·
          have he : b=377 := by omega
          subst b
          exact direct_check_01_0377
      ·
        by_cases h378_380 : b<379
        ·
          have he : b=378 := by omega
          subst b
          exact direct_check_01_0378
        ·
          have he : b=379 := by omega
          subst b
          exact direct_check_01_0379
    ·
      by_cases h380_384 : b<382
      ·
        by_cases h380_382 : b<381
        ·
          have he : b=380 := by omega
          subst b
          exact direct_check_01_0380
        ·
          have he : b=381 := by omega
          subst b
          exact direct_check_01_0381
      ·
        by_cases h382_384 : b<383
        ·
          have he : b=382 := by omega
          subst b
          exact direct_check_01_0382
        ·
          have he : b=383 := by omega
          subst b
          exact direct_check_01_0383
#print axioms direct_dispatch_01_0023
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
