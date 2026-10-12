import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0000
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0001
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0002
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0003
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0004
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0005
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0006
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0007
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0008
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0009
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0010
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0011
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0012
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0013
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0014
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck10_0015
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_10_0000 (b : Nat) (hlo : 0≤b) (hhi : b<16) :
    directBlockCheck 10 (64*b) (min 64 (2788-64*b))=true := by
  by_cases h0_16 : b<8
  ·
    by_cases h0_8 : b<4
    ·
      by_cases h0_4 : b<2
      ·
        by_cases h0_2 : b<1
        ·
          have he : b=0 := by omega
          subst b
          exact direct_check_10_0000
        ·
          have he : b=1 := by omega
          subst b
          exact direct_check_10_0001
      ·
        by_cases h2_4 : b<3
        ·
          have he : b=2 := by omega
          subst b
          exact direct_check_10_0002
        ·
          have he : b=3 := by omega
          subst b
          exact direct_check_10_0003
    ·
      by_cases h4_8 : b<6
      ·
        by_cases h4_6 : b<5
        ·
          have he : b=4 := by omega
          subst b
          exact direct_check_10_0004
        ·
          have he : b=5 := by omega
          subst b
          exact direct_check_10_0005
      ·
        by_cases h6_8 : b<7
        ·
          have he : b=6 := by omega
          subst b
          exact direct_check_10_0006
        ·
          have he : b=7 := by omega
          subst b
          exact direct_check_10_0007
  ·
    by_cases h8_16 : b<12
    ·
      by_cases h8_12 : b<10
      ·
        by_cases h8_10 : b<9
        ·
          have he : b=8 := by omega
          subst b
          exact direct_check_10_0008
        ·
          have he : b=9 := by omega
          subst b
          exact direct_check_10_0009
      ·
        by_cases h10_12 : b<11
        ·
          have he : b=10 := by omega
          subst b
          exact direct_check_10_0010
        ·
          have he : b=11 := by omega
          subst b
          exact direct_check_10_0011
    ·
      by_cases h12_16 : b<14
      ·
        by_cases h12_14 : b<13
        ·
          have he : b=12 := by omega
          subst b
          exact direct_check_10_0012
        ·
          have he : b=13 := by omega
          subst b
          exact direct_check_10_0013
      ·
        by_cases h14_16 : b<15
        ·
          have he : b=14 := by omega
          subst b
          exact direct_check_10_0014
        ·
          have he : b=15 := by omega
          subst b
          exact direct_check_10_0015
#print axioms direct_dispatch_10_0000
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
