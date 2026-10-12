import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0240
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0241
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0242
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0243
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0244
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0245
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0246
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0247
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0248
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0249
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0250
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0251
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0252
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0253
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_02_0015 (b : Nat) (hlo : 240≤b) (hhi : b<254) :
    directBlockCheck 2 (64*b) (min 64 (16244-64*b))=true := by
  by_cases h240_254 : b<247
  ·
    by_cases h240_247 : b<243
    ·
      by_cases h240_243 : b<241
      ·
        have he : b=240 := by omega
        subst b
        exact direct_check_02_0240
      ·
        by_cases h241_243 : b<242
        ·
          have he : b=241 := by omega
          subst b
          exact direct_check_02_0241
        ·
          have he : b=242 := by omega
          subst b
          exact direct_check_02_0242
    ·
      by_cases h243_247 : b<245
      ·
        by_cases h243_245 : b<244
        ·
          have he : b=243 := by omega
          subst b
          exact direct_check_02_0243
        ·
          have he : b=244 := by omega
          subst b
          exact direct_check_02_0244
      ·
        by_cases h245_247 : b<246
        ·
          have he : b=245 := by omega
          subst b
          exact direct_check_02_0245
        ·
          have he : b=246 := by omega
          subst b
          exact direct_check_02_0246
  ·
    by_cases h247_254 : b<250
    ·
      by_cases h247_250 : b<248
      ·
        have he : b=247 := by omega
        subst b
        exact direct_check_02_0247
      ·
        by_cases h248_250 : b<249
        ·
          have he : b=248 := by omega
          subst b
          exact direct_check_02_0248
        ·
          have he : b=249 := by omega
          subst b
          exact direct_check_02_0249
    ·
      by_cases h250_254 : b<252
      ·
        by_cases h250_252 : b<251
        ·
          have he : b=250 := by omega
          subst b
          exact direct_check_02_0250
        ·
          have he : b=251 := by omega
          subst b
          exact direct_check_02_0251
      ·
        by_cases h252_254 : b<253
        ·
          have he : b=252 := by omega
          subst b
          exact direct_check_02_0252
        ·
          have he : b=253 := by omega
          subst b
          exact direct_check_02_0253
#print axioms direct_dispatch_02_0015
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
