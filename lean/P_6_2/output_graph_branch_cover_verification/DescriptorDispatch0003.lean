import P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0048
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0049
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0050
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0051
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0052
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0053
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0054
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0055
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0056
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0057
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0058
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0059
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0060
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0061
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0062
import P_6_2.output_graph_branch_cover_verification.DescriptorCheck0063
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem descriptor_dispatch_group_0003 (b : Nat) (hlo : 48≤b) (hhi : b<64) :
    descriptorBlockCheck (descriptorBlock b)=true := by
  by_cases h48_64 : b<56
  ·
    by_cases h48_56 : b<52
    ·
      by_cases h48_52 : b<50
      ·
        by_cases h48_50 : b<49
        ·
          have hb : b=48 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0048=true
          exact descriptor_check_0048
        ·
          have hb : b=49 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0049=true
          exact descriptor_check_0049
      ·
        by_cases h50_52 : b<51
        ·
          have hb : b=50 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0050=true
          exact descriptor_check_0050
        ·
          have hb : b=51 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0051=true
          exact descriptor_check_0051
    ·
      by_cases h52_56 : b<54
      ·
        by_cases h52_54 : b<53
        ·
          have hb : b=52 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0052=true
          exact descriptor_check_0052
        ·
          have hb : b=53 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0053=true
          exact descriptor_check_0053
      ·
        by_cases h54_56 : b<55
        ·
          have hb : b=54 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0054=true
          exact descriptor_check_0054
        ·
          have hb : b=55 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0055=true
          exact descriptor_check_0055
  ·
    by_cases h56_64 : b<60
    ·
      by_cases h56_60 : b<58
      ·
        by_cases h56_58 : b<57
        ·
          have hb : b=56 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0056=true
          exact descriptor_check_0056
        ·
          have hb : b=57 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0057=true
          exact descriptor_check_0057
      ·
        by_cases h58_60 : b<59
        ·
          have hb : b=58 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0058=true
          exact descriptor_check_0058
        ·
          have hb : b=59 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0059=true
          exact descriptor_check_0059
    ·
      by_cases h60_64 : b<62
      ·
        by_cases h60_62 : b<61
        ·
          have hb : b=60 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0060=true
          exact descriptor_check_0060
        ·
          have hb : b=61 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0061=true
          exact descriptor_check_0061
      ·
        by_cases h62_64 : b<63
        ·
          have hb : b=62 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0062=true
          exact descriptor_check_0062
        ·
          have hb : b=63 := by omega
          subst b
          change descriptorBlockCheck descriptorBlock0063=true
          exact descriptor_check_0063
#print axioms descriptor_dispatch_group_0003
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
