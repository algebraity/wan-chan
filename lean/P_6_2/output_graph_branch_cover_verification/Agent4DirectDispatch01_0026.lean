import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0416
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0417
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0418
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0419
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0420
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0421
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0422
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0423
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0424
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0425
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0426
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0427
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0428
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0429
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0430
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0431
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0026 (b : Nat) (hlo : 416≤b) (hhi : b<432) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h416_432 : b<424
  ·
    by_cases h416_424 : b<420
    ·
      by_cases h416_420 : b<418
      ·
        by_cases h416_418 : b<417
        ·
          have he : b=416 := by omega
          subst b
          exact direct_check_01_0416
        ·
          have he : b=417 := by omega
          subst b
          exact direct_check_01_0417
      ·
        by_cases h418_420 : b<419
        ·
          have he : b=418 := by omega
          subst b
          exact direct_check_01_0418
        ·
          have he : b=419 := by omega
          subst b
          exact direct_check_01_0419
    ·
      by_cases h420_424 : b<422
      ·
        by_cases h420_422 : b<421
        ·
          have he : b=420 := by omega
          subst b
          exact direct_check_01_0420
        ·
          have he : b=421 := by omega
          subst b
          exact direct_check_01_0421
      ·
        by_cases h422_424 : b<423
        ·
          have he : b=422 := by omega
          subst b
          exact direct_check_01_0422
        ·
          have he : b=423 := by omega
          subst b
          exact direct_check_01_0423
  ·
    by_cases h424_432 : b<428
    ·
      by_cases h424_428 : b<426
      ·
        by_cases h424_426 : b<425
        ·
          have he : b=424 := by omega
          subst b
          exact direct_check_01_0424
        ·
          have he : b=425 := by omega
          subst b
          exact direct_check_01_0425
      ·
        by_cases h426_428 : b<427
        ·
          have he : b=426 := by omega
          subst b
          exact direct_check_01_0426
        ·
          have he : b=427 := by omega
          subst b
          exact direct_check_01_0427
    ·
      by_cases h428_432 : b<430
      ·
        by_cases h428_430 : b<429
        ·
          have he : b=428 := by omega
          subst b
          exact direct_check_01_0428
        ·
          have he : b=429 := by omega
          subst b
          exact direct_check_01_0429
      ·
        by_cases h430_432 : b<431
        ·
          have he : b=430 := by omega
          subst b
          exact direct_check_01_0430
        ·
          have he : b=431 := by omega
          subst b
          exact direct_check_01_0431
#print axioms direct_dispatch_01_0026
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
