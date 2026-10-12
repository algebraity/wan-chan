import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0032
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0033
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0034
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0035
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0036
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0037
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0038
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0039
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0040
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0041
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0042
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0043
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0044
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0045
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0046
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0047
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0002 (b : Nat) (hlo : 32≤b) (hhi : b<48) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h32_48 : b<40
  ·
    by_cases h32_40 : b<36
    ·
      by_cases h32_36 : b<34
      ·
        by_cases h32_34 : b<33
        ·
          have hb : b=32 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0032=true
          exact descriptor_check_0032
        ·
          have hb : b=33 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0033=true
          exact descriptor_check_0033
      ·
        by_cases h34_36 : b<35
        ·
          have hb : b=34 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0034=true
          exact descriptor_check_0034
        ·
          have hb : b=35 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0035=true
          exact descriptor_check_0035
    ·
      by_cases h36_40 : b<38
      ·
        by_cases h36_38 : b<37
        ·
          have hb : b=36 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0036=true
          exact descriptor_check_0036
        ·
          have hb : b=37 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0037=true
          exact descriptor_check_0037
      ·
        by_cases h38_40 : b<39
        ·
          have hb : b=38 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0038=true
          exact descriptor_check_0038
        ·
          have hb : b=39 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0039=true
          exact descriptor_check_0039
  ·
    by_cases h40_48 : b<44
    ·
      by_cases h40_44 : b<42
      ·
        by_cases h40_42 : b<41
        ·
          have hb : b=40 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0040=true
          exact descriptor_check_0040
        ·
          have hb : b=41 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0041=true
          exact descriptor_check_0041
      ·
        by_cases h42_44 : b<43
        ·
          have hb : b=42 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0042=true
          exact descriptor_check_0042
        ·
          have hb : b=43 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0043=true
          exact descriptor_check_0043
    ·
      by_cases h44_48 : b<46
      ·
        by_cases h44_46 : b<45
        ·
          have hb : b=44 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0044=true
          exact descriptor_check_0044
        ·
          have hb : b=45 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0045=true
          exact descriptor_check_0045
      ·
        by_cases h46_48 : b<47
        ·
          have hb : b=46 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0046=true
          exact descriptor_check_0046
        ·
          have hb : b=47 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0047=true
          exact descriptor_check_0047
#print axioms descriptor_dispatch_group_0002
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
