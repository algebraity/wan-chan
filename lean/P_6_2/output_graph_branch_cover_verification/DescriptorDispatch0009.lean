import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0144
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0145
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0146
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0147
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0148
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0149
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0150
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0151
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0152
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0153
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0154
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0155
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0156
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0157
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0158
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0159
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0009 (b : Nat) (hlo : 144≤b) (hhi : b<160) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h144_160 : b<152
  ·
    by_cases h144_152 : b<148
    ·
      by_cases h144_148 : b<146
      ·
        by_cases h144_146 : b<145
        ·
          have hb : b=144 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0144=true
          exact descriptor_check_0144
        ·
          have hb : b=145 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0145=true
          exact descriptor_check_0145
      ·
        by_cases h146_148 : b<147
        ·
          have hb : b=146 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0146=true
          exact descriptor_check_0146
        ·
          have hb : b=147 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0147=true
          exact descriptor_check_0147
    ·
      by_cases h148_152 : b<150
      ·
        by_cases h148_150 : b<149
        ·
          have hb : b=148 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0148=true
          exact descriptor_check_0148
        ·
          have hb : b=149 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0149=true
          exact descriptor_check_0149
      ·
        by_cases h150_152 : b<151
        ·
          have hb : b=150 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0150=true
          exact descriptor_check_0150
        ·
          have hb : b=151 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0151=true
          exact descriptor_check_0151
  ·
    by_cases h152_160 : b<156
    ·
      by_cases h152_156 : b<154
      ·
        by_cases h152_154 : b<153
        ·
          have hb : b=152 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0152=true
          exact descriptor_check_0152
        ·
          have hb : b=153 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0153=true
          exact descriptor_check_0153
      ·
        by_cases h154_156 : b<155
        ·
          have hb : b=154 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0154=true
          exact descriptor_check_0154
        ·
          have hb : b=155 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0155=true
          exact descriptor_check_0155
    ·
      by_cases h156_160 : b<158
      ·
        by_cases h156_158 : b<157
        ·
          have hb : b=156 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0156=true
          exact descriptor_check_0156
        ·
          have hb : b=157 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0157=true
          exact descriptor_check_0157
      ·
        by_cases h158_160 : b<159
        ·
          have hb : b=158 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0158=true
          exact descriptor_check_0158
        ·
          have hb : b=159 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0159=true
          exact descriptor_check_0159
#print axioms descriptor_dispatch_group_0009
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
