import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0256
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0257
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0258
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0259
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0260
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0261
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0262
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0263
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0264
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0265
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0266
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0267
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0268
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0269
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0270
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0271
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0016 (b : Nat) (hlo : 256≤b) (hhi : b<272) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h256_272 : b<264
  ·
    by_cases h256_264 : b<260
    ·
      by_cases h256_260 : b<258
      ·
        by_cases h256_258 : b<257
        ·
          have hb : b=256 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0256=true
          exact descriptor_check_0256
        ·
          have hb : b=257 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0257=true
          exact descriptor_check_0257
      ·
        by_cases h258_260 : b<259
        ·
          have hb : b=258 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0258=true
          exact descriptor_check_0258
        ·
          have hb : b=259 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0259=true
          exact descriptor_check_0259
    ·
      by_cases h260_264 : b<262
      ·
        by_cases h260_262 : b<261
        ·
          have hb : b=260 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0260=true
          exact descriptor_check_0260
        ·
          have hb : b=261 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0261=true
          exact descriptor_check_0261
      ·
        by_cases h262_264 : b<263
        ·
          have hb : b=262 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0262=true
          exact descriptor_check_0262
        ·
          have hb : b=263 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0263=true
          exact descriptor_check_0263
  ·
    by_cases h264_272 : b<268
    ·
      by_cases h264_268 : b<266
      ·
        by_cases h264_266 : b<265
        ·
          have hb : b=264 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0264=true
          exact descriptor_check_0264
        ·
          have hb : b=265 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0265=true
          exact descriptor_check_0265
      ·
        by_cases h266_268 : b<267
        ·
          have hb : b=266 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0266=true
          exact descriptor_check_0266
        ·
          have hb : b=267 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0267=true
          exact descriptor_check_0267
    ·
      by_cases h268_272 : b<270
      ·
        by_cases h268_270 : b<269
        ·
          have hb : b=268 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0268=true
          exact descriptor_check_0268
        ·
          have hb : b=269 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0269=true
          exact descriptor_check_0269
      ·
        by_cases h270_272 : b<271
        ·
          have hb : b=270 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0270=true
          exact descriptor_check_0270
        ·
          have hb : b=271 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0271=true
          exact descriptor_check_0271
#print axioms descriptor_dispatch_group_0016
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
