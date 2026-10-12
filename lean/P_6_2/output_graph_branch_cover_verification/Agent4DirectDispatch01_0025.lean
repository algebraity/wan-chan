import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0400
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0401
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0402
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0403
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0404
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0405
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0406
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0407
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0408
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0409
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0410
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0411
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0412
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0413
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0414
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0415
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0025 (b : Nat) (hlo : 400≤b) (hhi : b<416) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h400_416 : b<408
  ·
    by_cases h400_408 : b<404
    ·
      by_cases h400_404 : b<402
      ·
        by_cases h400_402 : b<401
        ·
          have he : b=400 := by omega
          subst b
          exact direct_check_01_0400
        ·
          have he : b=401 := by omega
          subst b
          exact direct_check_01_0401
      ·
        by_cases h402_404 : b<403
        ·
          have he : b=402 := by omega
          subst b
          exact direct_check_01_0402
        ·
          have he : b=403 := by omega
          subst b
          exact direct_check_01_0403
    ·
      by_cases h404_408 : b<406
      ·
        by_cases h404_406 : b<405
        ·
          have he : b=404 := by omega
          subst b
          exact direct_check_01_0404
        ·
          have he : b=405 := by omega
          subst b
          exact direct_check_01_0405
      ·
        by_cases h406_408 : b<407
        ·
          have he : b=406 := by omega
          subst b
          exact direct_check_01_0406
        ·
          have he : b=407 := by omega
          subst b
          exact direct_check_01_0407
  ·
    by_cases h408_416 : b<412
    ·
      by_cases h408_412 : b<410
      ·
        by_cases h408_410 : b<409
        ·
          have he : b=408 := by omega
          subst b
          exact direct_check_01_0408
        ·
          have he : b=409 := by omega
          subst b
          exact direct_check_01_0409
      ·
        by_cases h410_412 : b<411
        ·
          have he : b=410 := by omega
          subst b
          exact direct_check_01_0410
        ·
          have he : b=411 := by omega
          subst b
          exact direct_check_01_0411
    ·
      by_cases h412_416 : b<414
      ·
        by_cases h412_414 : b<413
        ·
          have he : b=412 := by omega
          subst b
          exact direct_check_01_0412
        ·
          have he : b=413 := by omega
          subst b
          exact direct_check_01_0413
      ·
        by_cases h414_416 : b<415
        ·
          have he : b=414 := by omega
          subst b
          exact direct_check_01_0414
        ·
          have he : b=415 := by omega
          subst b
          exact direct_check_01_0415
#print axioms direct_dispatch_01_0025
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
