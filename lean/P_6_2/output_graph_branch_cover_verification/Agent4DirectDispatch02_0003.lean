import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0048
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0049
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0050
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0051
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0052
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0053
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0054
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0055
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0056
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0057
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0058
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0059
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0060
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0061
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0062
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0063
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_02_0003 (b : Nat) (hlo : 48≤b) (hhi : b<64) :
    directBlockCheck 2 (64*b) (min 64 (16244-64*b))=true := by
  by_cases h48_64 : b<56
  ·
    by_cases h48_56 : b<52
    ·
      by_cases h48_52 : b<50
      ·
        by_cases h48_50 : b<49
        ·
          have he : b=48 := by omega
          subst b
          exact direct_check_02_0048
        ·
          have he : b=49 := by omega
          subst b
          exact direct_check_02_0049
      ·
        by_cases h50_52 : b<51
        ·
          have he : b=50 := by omega
          subst b
          exact direct_check_02_0050
        ·
          have he : b=51 := by omega
          subst b
          exact direct_check_02_0051
    ·
      by_cases h52_56 : b<54
      ·
        by_cases h52_54 : b<53
        ·
          have he : b=52 := by omega
          subst b
          exact direct_check_02_0052
        ·
          have he : b=53 := by omega
          subst b
          exact direct_check_02_0053
      ·
        by_cases h54_56 : b<55
        ·
          have he : b=54 := by omega
          subst b
          exact direct_check_02_0054
        ·
          have he : b=55 := by omega
          subst b
          exact direct_check_02_0055
  ·
    by_cases h56_64 : b<60
    ·
      by_cases h56_60 : b<58
      ·
        by_cases h56_58 : b<57
        ·
          have he : b=56 := by omega
          subst b
          exact direct_check_02_0056
        ·
          have he : b=57 := by omega
          subst b
          exact direct_check_02_0057
      ·
        by_cases h58_60 : b<59
        ·
          have he : b=58 := by omega
          subst b
          exact direct_check_02_0058
        ·
          have he : b=59 := by omega
          subst b
          exact direct_check_02_0059
    ·
      by_cases h60_64 : b<62
      ·
        by_cases h60_62 : b<61
        ·
          have he : b=60 := by omega
          subst b
          exact direct_check_02_0060
        ·
          have he : b=61 := by omega
          subst b
          exact direct_check_02_0061
      ·
        by_cases h62_64 : b<63
        ·
          have he : b=62 := by omega
          subst b
          exact direct_check_02_0062
        ·
          have he : b=63 := by omega
          subst b
          exact direct_check_02_0063
#print axioms direct_dispatch_02_0003
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
