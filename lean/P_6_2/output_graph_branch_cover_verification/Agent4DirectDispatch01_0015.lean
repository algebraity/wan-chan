import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0240
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0241
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0242
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0243
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0244
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0245
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0246
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0247
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0248
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0249
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0250
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0251
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0252
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0253
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0254
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0255
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0015 (b : Nat) (hlo : 240≤b) (hhi : b<256) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h240_256 : b<248
  ·
    by_cases h240_248 : b<244
    ·
      by_cases h240_244 : b<242
      ·
        by_cases h240_242 : b<241
        ·
          have he : b=240 := by omega
          subst b
          exact direct_check_01_0240
        ·
          have he : b=241 := by omega
          subst b
          exact direct_check_01_0241
      ·
        by_cases h242_244 : b<243
        ·
          have he : b=242 := by omega
          subst b
          exact direct_check_01_0242
        ·
          have he : b=243 := by omega
          subst b
          exact direct_check_01_0243
    ·
      by_cases h244_248 : b<246
      ·
        by_cases h244_246 : b<245
        ·
          have he : b=244 := by omega
          subst b
          exact direct_check_01_0244
        ·
          have he : b=245 := by omega
          subst b
          exact direct_check_01_0245
      ·
        by_cases h246_248 : b<247
        ·
          have he : b=246 := by omega
          subst b
          exact direct_check_01_0246
        ·
          have he : b=247 := by omega
          subst b
          exact direct_check_01_0247
  ·
    by_cases h248_256 : b<252
    ·
      by_cases h248_252 : b<250
      ·
        by_cases h248_250 : b<249
        ·
          have he : b=248 := by omega
          subst b
          exact direct_check_01_0248
        ·
          have he : b=249 := by omega
          subst b
          exact direct_check_01_0249
      ·
        by_cases h250_252 : b<251
        ·
          have he : b=250 := by omega
          subst b
          exact direct_check_01_0250
        ·
          have he : b=251 := by omega
          subst b
          exact direct_check_01_0251
    ·
      by_cases h252_256 : b<254
      ·
        by_cases h252_254 : b<253
        ·
          have he : b=252 := by omega
          subst b
          exact direct_check_01_0252
        ·
          have he : b=253 := by omega
          subst b
          exact direct_check_01_0253
      ·
        by_cases h254_256 : b<255
        ·
          have he : b=254 := by omega
          subst b
          exact direct_check_01_0254
        ·
          have he : b=255 := by omega
          subst b
          exact direct_check_01_0255
#print axioms direct_dispatch_01_0015
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
