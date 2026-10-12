import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0016
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0017
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0018
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0019
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0020
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0021
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0022
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0023
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0024
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0025
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0026
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0027
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0028
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0029
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0030
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0031
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0001 (b : Nat) (hlo : 16≤b) (hhi : b<32) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h16_32 : b<24
  ·
    by_cases h16_24 : b<20
    ·
      by_cases h16_20 : b<18
      ·
        by_cases h16_18 : b<17
        ·
          have hb : b=16 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0016=true
          exact descriptor_check_0016
        ·
          have hb : b=17 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0017=true
          exact descriptor_check_0017
      ·
        by_cases h18_20 : b<19
        ·
          have hb : b=18 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0018=true
          exact descriptor_check_0018
        ·
          have hb : b=19 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0019=true
          exact descriptor_check_0019
    ·
      by_cases h20_24 : b<22
      ·
        by_cases h20_22 : b<21
        ·
          have hb : b=20 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0020=true
          exact descriptor_check_0020
        ·
          have hb : b=21 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0021=true
          exact descriptor_check_0021
      ·
        by_cases h22_24 : b<23
        ·
          have hb : b=22 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0022=true
          exact descriptor_check_0022
        ·
          have hb : b=23 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0023=true
          exact descriptor_check_0023
  ·
    by_cases h24_32 : b<28
    ·
      by_cases h24_28 : b<26
      ·
        by_cases h24_26 : b<25
        ·
          have hb : b=24 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0024=true
          exact descriptor_check_0024
        ·
          have hb : b=25 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0025=true
          exact descriptor_check_0025
      ·
        by_cases h26_28 : b<27
        ·
          have hb : b=26 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0026=true
          exact descriptor_check_0026
        ·
          have hb : b=27 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0027=true
          exact descriptor_check_0027
    ·
      by_cases h28_32 : b<30
      ·
        by_cases h28_30 : b<29
        ·
          have hb : b=28 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0028=true
          exact descriptor_check_0028
        ·
          have hb : b=29 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0029=true
          exact descriptor_check_0029
      ·
        by_cases h30_32 : b<31
        ·
          have hb : b=30 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0030=true
          exact descriptor_check_0030
        ·
          have hb : b=31 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0031=true
          exact descriptor_check_0031
#print axioms descriptor_dispatch_group_0001
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
