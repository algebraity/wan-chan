import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0128
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0129
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0130
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0131
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0132
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0133
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0134
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0135
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0136
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0137
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0138
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0139
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0140
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0141
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0142
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0143
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0008 (b : Nat) (hlo : 128≤b) (hhi : b<144) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h128_144 : b<136
  ·
    by_cases h128_136 : b<132
    ·
      by_cases h128_132 : b<130
      ·
        by_cases h128_130 : b<129
        ·
          have hb : b=128 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0128=true
          exact descriptor_check_0128
        ·
          have hb : b=129 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0129=true
          exact descriptor_check_0129
      ·
        by_cases h130_132 : b<131
        ·
          have hb : b=130 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0130=true
          exact descriptor_check_0130
        ·
          have hb : b=131 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0131=true
          exact descriptor_check_0131
    ·
      by_cases h132_136 : b<134
      ·
        by_cases h132_134 : b<133
        ·
          have hb : b=132 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0132=true
          exact descriptor_check_0132
        ·
          have hb : b=133 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0133=true
          exact descriptor_check_0133
      ·
        by_cases h134_136 : b<135
        ·
          have hb : b=134 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0134=true
          exact descriptor_check_0134
        ·
          have hb : b=135 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0135=true
          exact descriptor_check_0135
  ·
    by_cases h136_144 : b<140
    ·
      by_cases h136_140 : b<138
      ·
        by_cases h136_138 : b<137
        ·
          have hb : b=136 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0136=true
          exact descriptor_check_0136
        ·
          have hb : b=137 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0137=true
          exact descriptor_check_0137
      ·
        by_cases h138_140 : b<139
        ·
          have hb : b=138 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0138=true
          exact descriptor_check_0138
        ·
          have hb : b=139 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0139=true
          exact descriptor_check_0139
    ·
      by_cases h140_144 : b<142
      ·
        by_cases h140_142 : b<141
        ·
          have hb : b=140 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0140=true
          exact descriptor_check_0140
        ·
          have hb : b=141 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0141=true
          exact descriptor_check_0141
      ·
        by_cases h142_144 : b<143
        ·
          have hb : b=142 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0142=true
          exact descriptor_check_0142
        ·
          have hb : b=143 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0143=true
          exact descriptor_check_0143
#print axioms descriptor_dispatch_group_0008
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
