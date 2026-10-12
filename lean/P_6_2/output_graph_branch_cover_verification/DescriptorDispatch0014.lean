import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0224
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0225
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0226
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0227
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0228
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0229
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0230
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0231
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0232
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0233
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0234
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0235
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0236
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0237
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0238
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0239
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0014 (b : Nat) (hlo : 224≤b) (hhi : b<240) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h224_240 : b<232
  ·
    by_cases h224_232 : b<228
    ·
      by_cases h224_228 : b<226
      ·
        by_cases h224_226 : b<225
        ·
          have hb : b=224 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0224=true
          exact descriptor_check_0224
        ·
          have hb : b=225 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0225=true
          exact descriptor_check_0225
      ·
        by_cases h226_228 : b<227
        ·
          have hb : b=226 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0226=true
          exact descriptor_check_0226
        ·
          have hb : b=227 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0227=true
          exact descriptor_check_0227
    ·
      by_cases h228_232 : b<230
      ·
        by_cases h228_230 : b<229
        ·
          have hb : b=228 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0228=true
          exact descriptor_check_0228
        ·
          have hb : b=229 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0229=true
          exact descriptor_check_0229
      ·
        by_cases h230_232 : b<231
        ·
          have hb : b=230 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0230=true
          exact descriptor_check_0230
        ·
          have hb : b=231 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0231=true
          exact descriptor_check_0231
  ·
    by_cases h232_240 : b<236
    ·
      by_cases h232_236 : b<234
      ·
        by_cases h232_234 : b<233
        ·
          have hb : b=232 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0232=true
          exact descriptor_check_0232
        ·
          have hb : b=233 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0233=true
          exact descriptor_check_0233
      ·
        by_cases h234_236 : b<235
        ·
          have hb : b=234 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0234=true
          exact descriptor_check_0234
        ·
          have hb : b=235 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0235=true
          exact descriptor_check_0235
    ·
      by_cases h236_240 : b<238
      ·
        by_cases h236_238 : b<237
        ·
          have hb : b=236 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0236=true
          exact descriptor_check_0236
        ·
          have hb : b=237 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0237=true
          exact descriptor_check_0237
      ·
        by_cases h238_240 : b<239
        ·
          have hb : b=238 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0238=true
          exact descriptor_check_0238
        ·
          have hb : b=239 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0239=true
          exact descriptor_check_0239
#print axioms descriptor_dispatch_group_0014
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
