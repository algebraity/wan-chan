import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0400
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0401
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0402
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0403
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0404
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0405
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0406
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0407
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0408
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0409
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0410
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0411
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0412
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0413
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0414
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0415
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0025 (b : Nat) (hlo : 400≤b) (hhi : b<416) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h400_416 : b<408
  ·
    by_cases h400_408 : b<404
    ·
      by_cases h400_404 : b<402
      ·
        by_cases h400_402 : b<401
        ·
          have hb : b=400 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0400=true
          exact descriptor_check_0400
        ·
          have hb : b=401 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0401=true
          exact descriptor_check_0401
      ·
        by_cases h402_404 : b<403
        ·
          have hb : b=402 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0402=true
          exact descriptor_check_0402
        ·
          have hb : b=403 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0403=true
          exact descriptor_check_0403
    ·
      by_cases h404_408 : b<406
      ·
        by_cases h404_406 : b<405
        ·
          have hb : b=404 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0404=true
          exact descriptor_check_0404
        ·
          have hb : b=405 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0405=true
          exact descriptor_check_0405
      ·
        by_cases h406_408 : b<407
        ·
          have hb : b=406 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0406=true
          exact descriptor_check_0406
        ·
          have hb : b=407 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0407=true
          exact descriptor_check_0407
  ·
    by_cases h408_416 : b<412
    ·
      by_cases h408_412 : b<410
      ·
        by_cases h408_410 : b<409
        ·
          have hb : b=408 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0408=true
          exact descriptor_check_0408
        ·
          have hb : b=409 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0409=true
          exact descriptor_check_0409
      ·
        by_cases h410_412 : b<411
        ·
          have hb : b=410 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0410=true
          exact descriptor_check_0410
        ·
          have hb : b=411 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0411=true
          exact descriptor_check_0411
    ·
      by_cases h412_416 : b<414
      ·
        by_cases h412_414 : b<413
        ·
          have hb : b=412 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0412=true
          exact descriptor_check_0412
        ·
          have hb : b=413 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0413=true
          exact descriptor_check_0413
      ·
        by_cases h414_416 : b<415
        ·
          have hb : b=414 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0414=true
          exact descriptor_check_0414
        ·
          have hb : b=415 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0415=true
          exact descriptor_check_0415
#print axioms descriptor_dispatch_group_0025
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
