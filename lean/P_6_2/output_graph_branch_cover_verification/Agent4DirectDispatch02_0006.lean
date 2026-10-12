import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0096
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0097
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0098
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0099
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0100
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0101
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0102
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0103
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0104
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0105
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0106
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0107
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0108
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0109
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0110
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0111
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_02_0006 (b : Nat) (hlo : 96≤b) (hhi : b<112) :
    directBlockCheck 2 (64*b) (min 64 (16244-64*b))=true := by
  by_cases h96_112 : b<104
  ·
    by_cases h96_104 : b<100
    ·
      by_cases h96_100 : b<98
      ·
        by_cases h96_98 : b<97
        ·
          have he : b=96 := by omega
          subst b
          exact direct_check_02_0096
        ·
          have he : b=97 := by omega
          subst b
          exact direct_check_02_0097
      ·
        by_cases h98_100 : b<99
        ·
          have he : b=98 := by omega
          subst b
          exact direct_check_02_0098
        ·
          have he : b=99 := by omega
          subst b
          exact direct_check_02_0099
    ·
      by_cases h100_104 : b<102
      ·
        by_cases h100_102 : b<101
        ·
          have he : b=100 := by omega
          subst b
          exact direct_check_02_0100
        ·
          have he : b=101 := by omega
          subst b
          exact direct_check_02_0101
      ·
        by_cases h102_104 : b<103
        ·
          have he : b=102 := by omega
          subst b
          exact direct_check_02_0102
        ·
          have he : b=103 := by omega
          subst b
          exact direct_check_02_0103
  ·
    by_cases h104_112 : b<108
    ·
      by_cases h104_108 : b<106
      ·
        by_cases h104_106 : b<105
        ·
          have he : b=104 := by omega
          subst b
          exact direct_check_02_0104
        ·
          have he : b=105 := by omega
          subst b
          exact direct_check_02_0105
      ·
        by_cases h106_108 : b<107
        ·
          have he : b=106 := by omega
          subst b
          exact direct_check_02_0106
        ·
          have he : b=107 := by omega
          subst b
          exact direct_check_02_0107
    ·
      by_cases h108_112 : b<110
      ·
        by_cases h108_110 : b<109
        ·
          have he : b=108 := by omega
          subst b
          exact direct_check_02_0108
        ·
          have he : b=109 := by omega
          subst b
          exact direct_check_02_0109
      ·
        by_cases h110_112 : b<111
        ·
          have he : b=110 := by omega
          subst b
          exact direct_check_02_0110
        ·
          have he : b=111 := by omega
          subst b
          exact direct_check_02_0111
#print axioms direct_dispatch_02_0006
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
