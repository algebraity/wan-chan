import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0240
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0241
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0242
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0243
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0244
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0245
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0246
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0247
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0248
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0249
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0250
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0251
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0252
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0253
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0254
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0255
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0015 (b : Nat) (hlo : 240≤b) (hhi : b<256) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h240_256 : b<248
  ·
    by_cases h240_248 : b<244
    ·
      by_cases h240_244 : b<242
      ·
        by_cases h240_242 : b<241
        ·
          have hb : b=240 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0240=true
          exact descriptor_check_0240
        ·
          have hb : b=241 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0241=true
          exact descriptor_check_0241
      ·
        by_cases h242_244 : b<243
        ·
          have hb : b=242 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0242=true
          exact descriptor_check_0242
        ·
          have hb : b=243 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0243=true
          exact descriptor_check_0243
    ·
      by_cases h244_248 : b<246
      ·
        by_cases h244_246 : b<245
        ·
          have hb : b=244 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0244=true
          exact descriptor_check_0244
        ·
          have hb : b=245 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0245=true
          exact descriptor_check_0245
      ·
        by_cases h246_248 : b<247
        ·
          have hb : b=246 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0246=true
          exact descriptor_check_0246
        ·
          have hb : b=247 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0247=true
          exact descriptor_check_0247
  ·
    by_cases h248_256 : b<252
    ·
      by_cases h248_252 : b<250
      ·
        by_cases h248_250 : b<249
        ·
          have hb : b=248 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0248=true
          exact descriptor_check_0248
        ·
          have hb : b=249 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0249=true
          exact descriptor_check_0249
      ·
        by_cases h250_252 : b<251
        ·
          have hb : b=250 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0250=true
          exact descriptor_check_0250
        ·
          have hb : b=251 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0251=true
          exact descriptor_check_0251
    ·
      by_cases h252_256 : b<254
      ·
        by_cases h252_254 : b<253
        ·
          have hb : b=252 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0252=true
          exact descriptor_check_0252
        ·
          have hb : b=253 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0253=true
          exact descriptor_check_0253
      ·
        by_cases h254_256 : b<255
        ·
          have hb : b=254 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0254=true
          exact descriptor_check_0254
        ·
          have hb : b=255 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0255=true
          exact descriptor_check_0255
#print axioms descriptor_dispatch_group_0015
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
