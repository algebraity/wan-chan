import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0160
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0161
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0162
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0163
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0164
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0165
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0166
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0167
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0168
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0169
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0170
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0171
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0172
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0173
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0174
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0175
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0010 (b : Nat) (hlo : 160≤b) (hhi : b<176) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h160_176 : b<168
  ·
    by_cases h160_168 : b<164
    ·
      by_cases h160_164 : b<162
      ·
        by_cases h160_162 : b<161
        ·
          have hb : b=160 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0160=true
          exact descriptor_check_0160
        ·
          have hb : b=161 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0161=true
          exact descriptor_check_0161
      ·
        by_cases h162_164 : b<163
        ·
          have hb : b=162 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0162=true
          exact descriptor_check_0162
        ·
          have hb : b=163 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0163=true
          exact descriptor_check_0163
    ·
      by_cases h164_168 : b<166
      ·
        by_cases h164_166 : b<165
        ·
          have hb : b=164 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0164=true
          exact descriptor_check_0164
        ·
          have hb : b=165 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0165=true
          exact descriptor_check_0165
      ·
        by_cases h166_168 : b<167
        ·
          have hb : b=166 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0166=true
          exact descriptor_check_0166
        ·
          have hb : b=167 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0167=true
          exact descriptor_check_0167
  ·
    by_cases h168_176 : b<172
    ·
      by_cases h168_172 : b<170
      ·
        by_cases h168_170 : b<169
        ·
          have hb : b=168 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0168=true
          exact descriptor_check_0168
        ·
          have hb : b=169 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0169=true
          exact descriptor_check_0169
      ·
        by_cases h170_172 : b<171
        ·
          have hb : b=170 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0170=true
          exact descriptor_check_0170
        ·
          have hb : b=171 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0171=true
          exact descriptor_check_0171
    ·
      by_cases h172_176 : b<174
      ·
        by_cases h172_174 : b<173
        ·
          have hb : b=172 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0172=true
          exact descriptor_check_0172
        ·
          have hb : b=173 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0173=true
          exact descriptor_check_0173
      ·
        by_cases h174_176 : b<175
        ·
          have hb : b=174 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0174=true
          exact descriptor_check_0174
        ·
          have hb : b=175 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0175=true
          exact descriptor_check_0175
#print axioms descriptor_dispatch_group_0010
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
