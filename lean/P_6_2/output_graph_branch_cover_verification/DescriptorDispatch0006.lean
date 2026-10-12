import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0096
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0097
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0098
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0099
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0100
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0101
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0102
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0103
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0104
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0105
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0106
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0107
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0108
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0109
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0110
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0111
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0006 (b : Nat) (hlo : 96≤b) (hhi : b<112) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h96_112 : b<104
  ·
    by_cases h96_104 : b<100
    ·
      by_cases h96_100 : b<98
      ·
        by_cases h96_98 : b<97
        ·
          have hb : b=96 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0096=true
          exact descriptor_check_0096
        ·
          have hb : b=97 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0097=true
          exact descriptor_check_0097
      ·
        by_cases h98_100 : b<99
        ·
          have hb : b=98 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0098=true
          exact descriptor_check_0098
        ·
          have hb : b=99 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0099=true
          exact descriptor_check_0099
    ·
      by_cases h100_104 : b<102
      ·
        by_cases h100_102 : b<101
        ·
          have hb : b=100 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0100=true
          exact descriptor_check_0100
        ·
          have hb : b=101 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0101=true
          exact descriptor_check_0101
      ·
        by_cases h102_104 : b<103
        ·
          have hb : b=102 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0102=true
          exact descriptor_check_0102
        ·
          have hb : b=103 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0103=true
          exact descriptor_check_0103
  ·
    by_cases h104_112 : b<108
    ·
      by_cases h104_108 : b<106
      ·
        by_cases h104_106 : b<105
        ·
          have hb : b=104 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0104=true
          exact descriptor_check_0104
        ·
          have hb : b=105 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0105=true
          exact descriptor_check_0105
      ·
        by_cases h106_108 : b<107
        ·
          have hb : b=106 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0106=true
          exact descriptor_check_0106
        ·
          have hb : b=107 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0107=true
          exact descriptor_check_0107
    ·
      by_cases h108_112 : b<110
      ·
        by_cases h108_110 : b<109
        ·
          have hb : b=108 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0108=true
          exact descriptor_check_0108
        ·
          have hb : b=109 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0109=true
          exact descriptor_check_0109
      ·
        by_cases h110_112 : b<111
        ·
          have hb : b=110 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0110=true
          exact descriptor_check_0110
        ·
          have hb : b=111 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0111=true
          exact descriptor_check_0111
#print axioms descriptor_dispatch_group_0006
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
