import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0032
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0033
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0034
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0035
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0036
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0037
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0038
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0039
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0040
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0041
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0042
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0043
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0044
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0045
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0046
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0047
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_02_0002 (b : Nat) (hlo : 32≤b) (hhi : b<48) :
    directBlockCheck 2 (64*b) (min 64 (16244-64*b))=true := by
  by_cases h32_48 : b<40
  ·
    by_cases h32_40 : b<36
    ·
      by_cases h32_36 : b<34
      ·
        by_cases h32_34 : b<33
        ·
          have he : b=32 := by omega
          subst b
          exact direct_check_02_0032
        ·
          have he : b=33 := by omega
          subst b
          exact direct_check_02_0033
      ·
        by_cases h34_36 : b<35
        ·
          have he : b=34 := by omega
          subst b
          exact direct_check_02_0034
        ·
          have he : b=35 := by omega
          subst b
          exact direct_check_02_0035
    ·
      by_cases h36_40 : b<38
      ·
        by_cases h36_38 : b<37
        ·
          have he : b=36 := by omega
          subst b
          exact direct_check_02_0036
        ·
          have he : b=37 := by omega
          subst b
          exact direct_check_02_0037
      ·
        by_cases h38_40 : b<39
        ·
          have he : b=38 := by omega
          subst b
          exact direct_check_02_0038
        ·
          have he : b=39 := by omega
          subst b
          exact direct_check_02_0039
  ·
    by_cases h40_48 : b<44
    ·
      by_cases h40_44 : b<42
      ·
        by_cases h40_42 : b<41
        ·
          have he : b=40 := by omega
          subst b
          exact direct_check_02_0040
        ·
          have he : b=41 := by omega
          subst b
          exact direct_check_02_0041
      ·
        by_cases h42_44 : b<43
        ·
          have he : b=42 := by omega
          subst b
          exact direct_check_02_0042
        ·
          have he : b=43 := by omega
          subst b
          exact direct_check_02_0043
    ·
      by_cases h44_48 : b<46
      ·
        by_cases h44_46 : b<45
        ·
          have he : b=44 := by omega
          subst b
          exact direct_check_02_0044
        ·
          have he : b=45 := by omega
          subst b
          exact direct_check_02_0045
      ·
        by_cases h46_48 : b<47
        ·
          have he : b=46 := by omega
          subst b
          exact direct_check_02_0046
        ·
          have he : b=47 := by omega
          subst b
          exact direct_check_02_0047
#print axioms direct_dispatch_02_0002
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
