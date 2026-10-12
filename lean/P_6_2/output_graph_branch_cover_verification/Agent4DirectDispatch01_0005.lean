import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0080
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0081
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0082
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0083
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0084
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0085
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0086
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0087
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0088
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0089
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0090
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0091
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0092
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0093
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0094
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck01_0095
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_01_0005 (b : Nat) (hlo : 80≤b) (hhi : b<96) :
    directBlockCheck 1 (64*b) (min 64 (30493-64*b))=true := by
  by_cases h80_96 : b<88
  ·
    by_cases h80_88 : b<84
    ·
      by_cases h80_84 : b<82
      ·
        by_cases h80_82 : b<81
        ·
          have he : b=80 := by omega
          subst b
          exact direct_check_01_0080
        ·
          have he : b=81 := by omega
          subst b
          exact direct_check_01_0081
      ·
        by_cases h82_84 : b<83
        ·
          have he : b=82 := by omega
          subst b
          exact direct_check_01_0082
        ·
          have he : b=83 := by omega
          subst b
          exact direct_check_01_0083
    ·
      by_cases h84_88 : b<86
      ·
        by_cases h84_86 : b<85
        ·
          have he : b=84 := by omega
          subst b
          exact direct_check_01_0084
        ·
          have he : b=85 := by omega
          subst b
          exact direct_check_01_0085
      ·
        by_cases h86_88 : b<87
        ·
          have he : b=86 := by omega
          subst b
          exact direct_check_01_0086
        ·
          have he : b=87 := by omega
          subst b
          exact direct_check_01_0087
  ·
    by_cases h88_96 : b<92
    ·
      by_cases h88_92 : b<90
      ·
        by_cases h88_90 : b<89
        ·
          have he : b=88 := by omega
          subst b
          exact direct_check_01_0088
        ·
          have he : b=89 := by omega
          subst b
          exact direct_check_01_0089
      ·
        by_cases h90_92 : b<91
        ·
          have he : b=90 := by omega
          subst b
          exact direct_check_01_0090
        ·
          have he : b=91 := by omega
          subst b
          exact direct_check_01_0091
    ·
      by_cases h92_96 : b<94
      ·
        by_cases h92_94 : b<93
        ·
          have he : b=92 := by omega
          subst b
          exact direct_check_01_0092
        ·
          have he : b=93 := by omega
          subst b
          exact direct_check_01_0093
      ·
        by_cases h94_96 : b<95
        ·
          have he : b=94 := by omega
          subst b
          exact direct_check_01_0094
        ·
          have he : b=95 := by omega
          subst b
          exact direct_check_01_0095
#print axioms direct_dispatch_01_0005
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
