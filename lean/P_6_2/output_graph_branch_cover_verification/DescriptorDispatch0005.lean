import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0080
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0081
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0082
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0083
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0084
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0085
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0086
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0087
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0088
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0089
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0090
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0091
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0092
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0093
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0094
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0095
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0005 (b : Nat) (hlo : 80≤b) (hhi : b<96) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h80_96 : b<88
  ·
    by_cases h80_88 : b<84
    ·
      by_cases h80_84 : b<82
      ·
        by_cases h80_82 : b<81
        ·
          have hb : b=80 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0080=true
          exact descriptor_check_0080
        ·
          have hb : b=81 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0081=true
          exact descriptor_check_0081
      ·
        by_cases h82_84 : b<83
        ·
          have hb : b=82 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0082=true
          exact descriptor_check_0082
        ·
          have hb : b=83 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0083=true
          exact descriptor_check_0083
    ·
      by_cases h84_88 : b<86
      ·
        by_cases h84_86 : b<85
        ·
          have hb : b=84 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0084=true
          exact descriptor_check_0084
        ·
          have hb : b=85 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0085=true
          exact descriptor_check_0085
      ·
        by_cases h86_88 : b<87
        ·
          have hb : b=86 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0086=true
          exact descriptor_check_0086
        ·
          have hb : b=87 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0087=true
          exact descriptor_check_0087
  ·
    by_cases h88_96 : b<92
    ·
      by_cases h88_92 : b<90
      ·
        by_cases h88_90 : b<89
        ·
          have hb : b=88 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0088=true
          exact descriptor_check_0088
        ·
          have hb : b=89 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0089=true
          exact descriptor_check_0089
      ·
        by_cases h90_92 : b<91
        ·
          have hb : b=90 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0090=true
          exact descriptor_check_0090
        ·
          have hb : b=91 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0091=true
          exact descriptor_check_0091
    ·
      by_cases h92_96 : b<94
      ·
        by_cases h92_94 : b<93
        ·
          have hb : b=92 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0092=true
          exact descriptor_check_0092
        ·
          have hb : b=93 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0093=true
          exact descriptor_check_0093
      ·
        by_cases h94_96 : b<95
        ·
          have hb : b=94 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0094=true
          exact descriptor_check_0094
        ·
          have hb : b=95 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0095=true
          exact descriptor_check_0095
#print axioms descriptor_dispatch_group_0005
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
