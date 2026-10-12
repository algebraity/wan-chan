import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0064
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0065
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0066
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0067
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0068
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0069
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0070
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0071
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0072
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0073
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0074
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0075
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0076
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0077
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0078
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0079
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0004 (b : Nat) (hlo : 64≤b) (hhi : b<80) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h64_80 : b<72
  ·
    by_cases h64_72 : b<68
    ·
      by_cases h64_68 : b<66
      ·
        by_cases h64_66 : b<65
        ·
          have hb : b=64 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0064=true
          exact descriptor_check_0064
        ·
          have hb : b=65 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0065=true
          exact descriptor_check_0065
      ·
        by_cases h66_68 : b<67
        ·
          have hb : b=66 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0066=true
          exact descriptor_check_0066
        ·
          have hb : b=67 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0067=true
          exact descriptor_check_0067
    ·
      by_cases h68_72 : b<70
      ·
        by_cases h68_70 : b<69
        ·
          have hb : b=68 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0068=true
          exact descriptor_check_0068
        ·
          have hb : b=69 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0069=true
          exact descriptor_check_0069
      ·
        by_cases h70_72 : b<71
        ·
          have hb : b=70 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0070=true
          exact descriptor_check_0070
        ·
          have hb : b=71 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0071=true
          exact descriptor_check_0071
  ·
    by_cases h72_80 : b<76
    ·
      by_cases h72_76 : b<74
      ·
        by_cases h72_74 : b<73
        ·
          have hb : b=72 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0072=true
          exact descriptor_check_0072
        ·
          have hb : b=73 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0073=true
          exact descriptor_check_0073
      ·
        by_cases h74_76 : b<75
        ·
          have hb : b=74 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0074=true
          exact descriptor_check_0074
        ·
          have hb : b=75 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0075=true
          exact descriptor_check_0075
    ·
      by_cases h76_80 : b<78
      ·
        by_cases h76_78 : b<77
        ·
          have hb : b=76 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0076=true
          exact descriptor_check_0076
        ·
          have hb : b=77 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0077=true
          exact descriptor_check_0077
      ·
        by_cases h78_80 : b<79
        ·
          have hb : b=78 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0078=true
          exact descriptor_check_0078
        ·
          have hb : b=79 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0079=true
          exact descriptor_check_0079
#print axioms descriptor_dispatch_group_0004
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
