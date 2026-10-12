import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0112
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0113
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0114
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0115
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0116
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0117
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0118
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0119
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0120
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0121
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0122
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0123
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0124
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0125
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0126
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0127
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0007 (b : Nat) (hlo : 112≤b) (hhi : b<128) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h112_128 : b<120
  ·
    by_cases h112_120 : b<116
    ·
      by_cases h112_116 : b<114
      ·
        by_cases h112_114 : b<113
        ·
          have hb : b=112 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0112=true
          exact descriptor_check_0112
        ·
          have hb : b=113 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0113=true
          exact descriptor_check_0113
      ·
        by_cases h114_116 : b<115
        ·
          have hb : b=114 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0114=true
          exact descriptor_check_0114
        ·
          have hb : b=115 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0115=true
          exact descriptor_check_0115
    ·
      by_cases h116_120 : b<118
      ·
        by_cases h116_118 : b<117
        ·
          have hb : b=116 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0116=true
          exact descriptor_check_0116
        ·
          have hb : b=117 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0117=true
          exact descriptor_check_0117
      ·
        by_cases h118_120 : b<119
        ·
          have hb : b=118 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0118=true
          exact descriptor_check_0118
        ·
          have hb : b=119 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0119=true
          exact descriptor_check_0119
  ·
    by_cases h120_128 : b<124
    ·
      by_cases h120_124 : b<122
      ·
        by_cases h120_122 : b<121
        ·
          have hb : b=120 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0120=true
          exact descriptor_check_0120
        ·
          have hb : b=121 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0121=true
          exact descriptor_check_0121
      ·
        by_cases h122_124 : b<123
        ·
          have hb : b=122 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0122=true
          exact descriptor_check_0122
        ·
          have hb : b=123 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0123=true
          exact descriptor_check_0123
    ·
      by_cases h124_128 : b<126
      ·
        by_cases h124_126 : b<125
        ·
          have hb : b=124 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0124=true
          exact descriptor_check_0124
        ·
          have hb : b=125 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0125=true
          exact descriptor_check_0125
      ·
        by_cases h126_128 : b<127
        ·
          have hb : b=126 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0126=true
          exact descriptor_check_0126
        ·
          have hb : b=127 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0127=true
          exact descriptor_check_0127
#print axioms descriptor_dispatch_group_0007
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
