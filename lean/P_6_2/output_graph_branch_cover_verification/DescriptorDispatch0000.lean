import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0000
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0001
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0002
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0003
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0004
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0005
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0006
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0007
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0008
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0009
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0010
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0011
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0012
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0013
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0014
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0015
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0000 (b : Nat) (hlo : 0≤b) (hhi : b<16) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h0_16 : b<8
  ·
    by_cases h0_8 : b<4
    ·
      by_cases h0_4 : b<2
      ·
        by_cases h0_2 : b<1
        ·
          have hb : b=0 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0000=true
          exact descriptor_check_0000
        ·
          have hb : b=1 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0001=true
          exact descriptor_check_0001
      ·
        by_cases h2_4 : b<3
        ·
          have hb : b=2 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0002=true
          exact descriptor_check_0002
        ·
          have hb : b=3 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0003=true
          exact descriptor_check_0003
    ·
      by_cases h4_8 : b<6
      ·
        by_cases h4_6 : b<5
        ·
          have hb : b=4 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0004=true
          exact descriptor_check_0004
        ·
          have hb : b=5 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0005=true
          exact descriptor_check_0005
      ·
        by_cases h6_8 : b<7
        ·
          have hb : b=6 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0006=true
          exact descriptor_check_0006
        ·
          have hb : b=7 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0007=true
          exact descriptor_check_0007
  ·
    by_cases h8_16 : b<12
    ·
      by_cases h8_12 : b<10
      ·
        by_cases h8_10 : b<9
        ·
          have hb : b=8 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0008=true
          exact descriptor_check_0008
        ·
          have hb : b=9 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0009=true
          exact descriptor_check_0009
      ·
        by_cases h10_12 : b<11
        ·
          have hb : b=10 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0010=true
          exact descriptor_check_0010
        ·
          have hb : b=11 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0011=true
          exact descriptor_check_0011
    ·
      by_cases h12_16 : b<14
      ·
        by_cases h12_14 : b<13
        ·
          have hb : b=12 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0012=true
          exact descriptor_check_0012
        ·
          have hb : b=13 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0013=true
          exact descriptor_check_0013
      ·
        by_cases h14_16 : b<15
        ·
          have hb : b=14 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0014=true
          exact descriptor_check_0014
        ·
          have hb : b=15 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0015=true
          exact descriptor_check_0015
#print axioms descriptor_dispatch_group_0000
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
