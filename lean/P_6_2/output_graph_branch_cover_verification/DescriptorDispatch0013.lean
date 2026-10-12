import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0208
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0209
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0210
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0211
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0212
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0213
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0214
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0215
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0216
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0217
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0218
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0219
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0220
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0221
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0222
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0223
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0013 (b : Nat) (hlo : 208≤b) (hhi : b<224) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h208_224 : b<216
  ·
    by_cases h208_216 : b<212
    ·
      by_cases h208_212 : b<210
      ·
        by_cases h208_210 : b<209
        ·
          have hb : b=208 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0208=true
          exact descriptor_check_0208
        ·
          have hb : b=209 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0209=true
          exact descriptor_check_0209
      ·
        by_cases h210_212 : b<211
        ·
          have hb : b=210 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0210=true
          exact descriptor_check_0210
        ·
          have hb : b=211 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0211=true
          exact descriptor_check_0211
    ·
      by_cases h212_216 : b<214
      ·
        by_cases h212_214 : b<213
        ·
          have hb : b=212 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0212=true
          exact descriptor_check_0212
        ·
          have hb : b=213 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0213=true
          exact descriptor_check_0213
      ·
        by_cases h214_216 : b<215
        ·
          have hb : b=214 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0214=true
          exact descriptor_check_0214
        ·
          have hb : b=215 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0215=true
          exact descriptor_check_0215
  ·
    by_cases h216_224 : b<220
    ·
      by_cases h216_220 : b<218
      ·
        by_cases h216_218 : b<217
        ·
          have hb : b=216 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0216=true
          exact descriptor_check_0216
        ·
          have hb : b=217 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0217=true
          exact descriptor_check_0217
      ·
        by_cases h218_220 : b<219
        ·
          have hb : b=218 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0218=true
          exact descriptor_check_0218
        ·
          have hb : b=219 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0219=true
          exact descriptor_check_0219
    ·
      by_cases h220_224 : b<222
      ·
        by_cases h220_222 : b<221
        ·
          have hb : b=220 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0220=true
          exact descriptor_check_0220
        ·
          have hb : b=221 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0221=true
          exact descriptor_check_0221
      ·
        by_cases h222_224 : b<223
        ·
          have hb : b=222 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0222=true
          exact descriptor_check_0222
        ·
          have hb : b=223 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0223=true
          exact descriptor_check_0223
#print axioms descriptor_dispatch_group_0013
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
