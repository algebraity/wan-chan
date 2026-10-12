import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0176
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0177
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0178
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0179
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0180
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0181
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0182
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0183
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0184
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0185
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0186
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0187
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0188
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0189
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0190
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0191
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0011 (b : Nat) (hlo : 176≤b) (hhi : b<192) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h176_192 : b<184
  ·
    by_cases h176_184 : b<180
    ·
      by_cases h176_180 : b<178
      ·
        by_cases h176_178 : b<177
        ·
          have hb : b=176 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0176=true
          exact descriptor_check_0176
        ·
          have hb : b=177 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0177=true
          exact descriptor_check_0177
      ·
        by_cases h178_180 : b<179
        ·
          have hb : b=178 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0178=true
          exact descriptor_check_0178
        ·
          have hb : b=179 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0179=true
          exact descriptor_check_0179
    ·
      by_cases h180_184 : b<182
      ·
        by_cases h180_182 : b<181
        ·
          have hb : b=180 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0180=true
          exact descriptor_check_0180
        ·
          have hb : b=181 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0181=true
          exact descriptor_check_0181
      ·
        by_cases h182_184 : b<183
        ·
          have hb : b=182 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0182=true
          exact descriptor_check_0182
        ·
          have hb : b=183 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0183=true
          exact descriptor_check_0183
  ·
    by_cases h184_192 : b<188
    ·
      by_cases h184_188 : b<186
      ·
        by_cases h184_186 : b<185
        ·
          have hb : b=184 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0184=true
          exact descriptor_check_0184
        ·
          have hb : b=185 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0185=true
          exact descriptor_check_0185
      ·
        by_cases h186_188 : b<187
        ·
          have hb : b=186 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0186=true
          exact descriptor_check_0186
        ·
          have hb : b=187 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0187=true
          exact descriptor_check_0187
    ·
      by_cases h188_192 : b<190
      ·
        by_cases h188_190 : b<189
        ·
          have hb : b=188 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0188=true
          exact descriptor_check_0188
        ·
          have hb : b=189 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0189=true
          exact descriptor_check_0189
      ·
        by_cases h190_192 : b<191
        ·
          have hb : b=190 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0190=true
          exact descriptor_check_0190
        ·
          have hb : b=191 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0191=true
          exact descriptor_check_0191
#print axioms descriptor_dispatch_group_0011
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
