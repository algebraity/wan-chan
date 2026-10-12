import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0272
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0273
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0274
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0275
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0276
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0277
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0278
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0279
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0280
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0281
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0282
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0283
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0284
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0285
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0286
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0287
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0017 (b : Nat) (hlo : 272≤b) (hhi : b<288) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h272_288 : b<280
  ·
    by_cases h272_280 : b<276
    ·
      by_cases h272_276 : b<274
      ·
        by_cases h272_274 : b<273
        ·
          have he : b=272 := by omega
          subst b
          exact direct_check_01_0272
        ·
          have he : b=273 := by omega
          subst b
          exact direct_check_01_0273
      ·
        by_cases h274_276 : b<275
        ·
          have he : b=274 := by omega
          subst b
          exact direct_check_01_0274
        ·
          have he : b=275 := by omega
          subst b
          exact direct_check_01_0275
    ·
      by_cases h276_280 : b<278
      ·
        by_cases h276_278 : b<277
        ·
          have he : b=276 := by omega
          subst b
          exact direct_check_01_0276
        ·
          have he : b=277 := by omega
          subst b
          exact direct_check_01_0277
      ·
        by_cases h278_280 : b<279
        ·
          have he : b=278 := by omega
          subst b
          exact direct_check_01_0278
        ·
          have he : b=279 := by omega
          subst b
          exact direct_check_01_0279
  ·
    by_cases h280_288 : b<284
    ·
      by_cases h280_284 : b<282
      ·
        by_cases h280_282 : b<281
        ·
          have he : b=280 := by omega
          subst b
          exact direct_check_01_0280
        ·
          have he : b=281 := by omega
          subst b
          exact direct_check_01_0281
      ·
        by_cases h282_284 : b<283
        ·
          have he : b=282 := by omega
          subst b
          exact direct_check_01_0282
        ·
          have he : b=283 := by omega
          subst b
          exact direct_check_01_0283
    ·
      by_cases h284_288 : b<286
      ·
        by_cases h284_286 : b<285
        ·
          have he : b=284 := by omega
          subst b
          exact direct_check_01_0284
        ·
          have he : b=285 := by omega
          subst b
          exact direct_check_01_0285
      ·
        by_cases h286_288 : b<287
        ·
          have he : b=286 := by omega
          subst b
          exact direct_check_01_0286
        ·
          have he : b=287 := by omega
          subst b
          exact direct_check_01_0287
#print axioms direct_dispatch_01_0017
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
