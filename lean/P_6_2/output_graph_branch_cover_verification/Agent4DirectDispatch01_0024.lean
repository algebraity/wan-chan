import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0384
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0385
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0386
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0387
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0388
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0389
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0390
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0391
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0392
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0393
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0394
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0395
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0396
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0397
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0398
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0399
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0024 (b : Nat) (hlo : 384≤b) (hhi : b<400) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h384_400 : b<392
  ·
    by_cases h384_392 : b<388
    ·
      by_cases h384_388 : b<386
      ·
        by_cases h384_386 : b<385
        ·
          have he : b=384 := by omega
          subst b
          exact direct_check_01_0384
        ·
          have he : b=385 := by omega
          subst b
          exact direct_check_01_0385
      ·
        by_cases h386_388 : b<387
        ·
          have he : b=386 := by omega
          subst b
          exact direct_check_01_0386
        ·
          have he : b=387 := by omega
          subst b
          exact direct_check_01_0387
    ·
      by_cases h388_392 : b<390
      ·
        by_cases h388_390 : b<389
        ·
          have he : b=388 := by omega
          subst b
          exact direct_check_01_0388
        ·
          have he : b=389 := by omega
          subst b
          exact direct_check_01_0389
      ·
        by_cases h390_392 : b<391
        ·
          have he : b=390 := by omega
          subst b
          exact direct_check_01_0390
        ·
          have he : b=391 := by omega
          subst b
          exact direct_check_01_0391
  ·
    by_cases h392_400 : b<396
    ·
      by_cases h392_396 : b<394
      ·
        by_cases h392_394 : b<393
        ·
          have he : b=392 := by omega
          subst b
          exact direct_check_01_0392
        ·
          have he : b=393 := by omega
          subst b
          exact direct_check_01_0393
      ·
        by_cases h394_396 : b<395
        ·
          have he : b=394 := by omega
          subst b
          exact direct_check_01_0394
        ·
          have he : b=395 := by omega
          subst b
          exact direct_check_01_0395
    ·
      by_cases h396_400 : b<398
      ·
        by_cases h396_398 : b<397
        ·
          have he : b=396 := by omega
          subst b
          exact direct_check_01_0396
        ·
          have he : b=397 := by omega
          subst b
          exact direct_check_01_0397
      ·
        by_cases h398_400 : b<399
        ·
          have he : b=398 := by omega
          subst b
          exact direct_check_01_0398
        ·
          have he : b=399 := by omega
          subst b
          exact direct_check_01_0399
#print axioms direct_dispatch_01_0024
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
