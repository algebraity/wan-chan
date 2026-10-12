import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0016
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0017
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0018
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0019
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0020
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0021
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0022
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0023
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0024
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0025
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0026
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0027
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0028
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0029
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0030
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0031
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_00_0001 (b : Nat) (hlo : 16≤b) (hhi : b<32) :
    directBlockCheck 0 (64*b) (min 64 (15031-64*b))=true := by
  by_cases h16_32 : b<24
  ·
    by_cases h16_24 : b<20
    ·
      by_cases h16_20 : b<18
      ·
        by_cases h16_18 : b<17
        ·
          have he : b=16 := by omega
          subst b
          exact direct_check_00_0016
        ·
          have he : b=17 := by omega
          subst b
          exact direct_check_00_0017
      ·
        by_cases h18_20 : b<19
        ·
          have he : b=18 := by omega
          subst b
          exact direct_check_00_0018
        ·
          have he : b=19 := by omega
          subst b
          exact direct_check_00_0019
    ·
      by_cases h20_24 : b<22
      ·
        by_cases h20_22 : b<21
        ·
          have he : b=20 := by omega
          subst b
          exact direct_check_00_0020
        ·
          have he : b=21 := by omega
          subst b
          exact direct_check_00_0021
      ·
        by_cases h22_24 : b<23
        ·
          have he : b=22 := by omega
          subst b
          exact direct_check_00_0022
        ·
          have he : b=23 := by omega
          subst b
          exact direct_check_00_0023
  ·
    by_cases h24_32 : b<28
    ·
      by_cases h24_28 : b<26
      ·
        by_cases h24_26 : b<25
        ·
          have he : b=24 := by omega
          subst b
          exact direct_check_00_0024
        ·
          have he : b=25 := by omega
          subst b
          exact direct_check_00_0025
      ·
        by_cases h26_28 : b<27
        ·
          have he : b=26 := by omega
          subst b
          exact direct_check_00_0026
        ·
          have he : b=27 := by omega
          subst b
          exact direct_check_00_0027
    ·
      by_cases h28_32 : b<30
      ·
        by_cases h28_30 : b<29
        ·
          have he : b=28 := by omega
          subst b
          exact direct_check_00_0028
        ·
          have he : b=29 := by omega
          subst b
          exact direct_check_00_0029
      ·
        by_cases h30_32 : b<31
        ·
          have he : b=30 := by omega
          subst b
          exact direct_check_00_0030
        ·
          have he : b=31 := by omega
          subst b
          exact direct_check_00_0031
#print axioms direct_dispatch_00_0001
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
