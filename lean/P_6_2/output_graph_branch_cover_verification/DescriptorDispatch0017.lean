import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0272
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0273
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0274
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0275
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0276
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0277
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0278
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0279
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0280
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0281
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0282
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0283
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0284
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0285
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0286
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0287
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0017 (b : Nat) (hlo : 272≤b) (hhi : b<288) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h272_288 : b<280
  ·
    by_cases h272_280 : b<276
    ·
      by_cases h272_276 : b<274
      ·
        by_cases h272_274 : b<273
        ·
          have hb : b=272 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0272=true
          exact descriptor_check_0272
        ·
          have hb : b=273 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0273=true
          exact descriptor_check_0273
      ·
        by_cases h274_276 : b<275
        ·
          have hb : b=274 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0274=true
          exact descriptor_check_0274
        ·
          have hb : b=275 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0275=true
          exact descriptor_check_0275
    ·
      by_cases h276_280 : b<278
      ·
        by_cases h276_278 : b<277
        ·
          have hb : b=276 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0276=true
          exact descriptor_check_0276
        ·
          have hb : b=277 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0277=true
          exact descriptor_check_0277
      ·
        by_cases h278_280 : b<279
        ·
          have hb : b=278 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0278=true
          exact descriptor_check_0278
        ·
          have hb : b=279 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0279=true
          exact descriptor_check_0279
  ·
    by_cases h280_288 : b<284
    ·
      by_cases h280_284 : b<282
      ·
        by_cases h280_282 : b<281
        ·
          have hb : b=280 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0280=true
          exact descriptor_check_0280
        ·
          have hb : b=281 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0281=true
          exact descriptor_check_0281
      ·
        by_cases h282_284 : b<283
        ·
          have hb : b=282 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0282=true
          exact descriptor_check_0282
        ·
          have hb : b=283 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0283=true
          exact descriptor_check_0283
    ·
      by_cases h284_288 : b<286
      ·
        by_cases h284_286 : b<285
        ·
          have hb : b=284 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0284=true
          exact descriptor_check_0284
        ·
          have hb : b=285 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0285=true
          exact descriptor_check_0285
      ·
        by_cases h286_288 : b<287
        ·
          have hb : b=286 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0286=true
          exact descriptor_check_0286
        ·
          have hb : b=287 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0287=true
          exact descriptor_check_0287
#print axioms descriptor_dispatch_group_0017
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
