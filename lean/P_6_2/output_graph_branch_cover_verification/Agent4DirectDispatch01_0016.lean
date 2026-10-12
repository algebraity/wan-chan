import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0256
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0257
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0258
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0259
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0260
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0261
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0262
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0263
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0264
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0265
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0266
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0267
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0268
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0269
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0270
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0271
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0016 (b : Nat) (hlo : 256≤b) (hhi : b<272) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h256_272 : b<264
  ·
    by_cases h256_264 : b<260
    ·
      by_cases h256_260 : b<258
      ·
        by_cases h256_258 : b<257
        ·
          have he : b=256 := by omega
          subst b
          exact direct_check_01_0256
        ·
          have he : b=257 := by omega
          subst b
          exact direct_check_01_0257
      ·
        by_cases h258_260 : b<259
        ·
          have he : b=258 := by omega
          subst b
          exact direct_check_01_0258
        ·
          have he : b=259 := by omega
          subst b
          exact direct_check_01_0259
    ·
      by_cases h260_264 : b<262
      ·
        by_cases h260_262 : b<261
        ·
          have he : b=260 := by omega
          subst b
          exact direct_check_01_0260
        ·
          have he : b=261 := by omega
          subst b
          exact direct_check_01_0261
      ·
        by_cases h262_264 : b<263
        ·
          have he : b=262 := by omega
          subst b
          exact direct_check_01_0262
        ·
          have he : b=263 := by omega
          subst b
          exact direct_check_01_0263
  ·
    by_cases h264_272 : b<268
    ·
      by_cases h264_268 : b<266
      ·
        by_cases h264_266 : b<265
        ·
          have he : b=264 := by omega
          subst b
          exact direct_check_01_0264
        ·
          have he : b=265 := by omega
          subst b
          exact direct_check_01_0265
      ·
        by_cases h266_268 : b<267
        ·
          have he : b=266 := by omega
          subst b
          exact direct_check_01_0266
        ·
          have he : b=267 := by omega
          subst b
          exact direct_check_01_0267
    ·
      by_cases h268_272 : b<270
      ·
        by_cases h268_270 : b<269
        ·
          have he : b=268 := by omega
          subst b
          exact direct_check_01_0268
        ·
          have he : b=269 := by omega
          subst b
          exact direct_check_01_0269
      ·
        by_cases h270_272 : b<271
        ·
          have he : b=270 := by omega
          subst b
          exact direct_check_01_0270
        ·
          have he : b=271 := by omega
          subst b
          exact direct_check_01_0271
#print axioms direct_dispatch_01_0016
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
