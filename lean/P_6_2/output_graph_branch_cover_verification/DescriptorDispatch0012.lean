import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0192
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0193
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0194
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0195
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0196
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0197
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0198
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0199
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0200
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0201
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0202
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0203
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0204
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0205
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0206
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0207
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0012 (b : Nat) (hlo : 192≤b) (hhi : b<208) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h192_208 : b<200
  ·
    by_cases h192_200 : b<196
    ·
      by_cases h192_196 : b<194
      ·
        by_cases h192_194 : b<193
        ·
          have hb : b=192 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0192=true
          exact descriptor_check_0192
        ·
          have hb : b=193 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0193=true
          exact descriptor_check_0193
      ·
        by_cases h194_196 : b<195
        ·
          have hb : b=194 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0194=true
          exact descriptor_check_0194
        ·
          have hb : b=195 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0195=true
          exact descriptor_check_0195
    ·
      by_cases h196_200 : b<198
      ·
        by_cases h196_198 : b<197
        ·
          have hb : b=196 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0196=true
          exact descriptor_check_0196
        ·
          have hb : b=197 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0197=true
          exact descriptor_check_0197
      ·
        by_cases h198_200 : b<199
        ·
          have hb : b=198 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0198=true
          exact descriptor_check_0198
        ·
          have hb : b=199 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0199=true
          exact descriptor_check_0199
  ·
    by_cases h200_208 : b<204
    ·
      by_cases h200_204 : b<202
      ·
        by_cases h200_202 : b<201
        ·
          have hb : b=200 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0200=true
          exact descriptor_check_0200
        ·
          have hb : b=201 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0201=true
          exact descriptor_check_0201
      ·
        by_cases h202_204 : b<203
        ·
          have hb : b=202 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0202=true
          exact descriptor_check_0202
        ·
          have hb : b=203 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0203=true
          exact descriptor_check_0203
    ·
      by_cases h204_208 : b<206
      ·
        by_cases h204_206 : b<205
        ·
          have hb : b=204 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0204=true
          exact descriptor_check_0204
        ·
          have hb : b=205 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0205=true
          exact descriptor_check_0205
      ·
        by_cases h206_208 : b<207
        ·
          have hb : b=206 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0206=true
          exact descriptor_check_0206
        ·
          have hb : b=207 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0207=true
          exact descriptor_check_0207
#print axioms descriptor_dispatch_group_0012
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
