import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0160
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0161
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0162
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0163
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0164
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0165
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0166
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0167
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0168
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0169
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0170
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0171
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0172
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0173
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0174
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck02_0175
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_02_0010 (b : Nat) (hlo : 160≤b) (hhi : b<176) :
    directBlockCheck 2 (64*b) (min 64 (16244-64*b))=true := by
  by_cases h160_176 : b<168
  ·
    by_cases h160_168 : b<164
    ·
      by_cases h160_164 : b<162
      ·
        by_cases h160_162 : b<161
        ·
          have he : b=160 := by omega
          subst b
          exact direct_check_02_0160
        ·
          have he : b=161 := by omega
          subst b
          exact direct_check_02_0161
      ·
        by_cases h162_164 : b<163
        ·
          have he : b=162 := by omega
          subst b
          exact direct_check_02_0162
        ·
          have he : b=163 := by omega
          subst b
          exact direct_check_02_0163
    ·
      by_cases h164_168 : b<166
      ·
        by_cases h164_166 : b<165
        ·
          have he : b=164 := by omega
          subst b
          exact direct_check_02_0164
        ·
          have he : b=165 := by omega
          subst b
          exact direct_check_02_0165
      ·
        by_cases h166_168 : b<167
        ·
          have he : b=166 := by omega
          subst b
          exact direct_check_02_0166
        ·
          have he : b=167 := by omega
          subst b
          exact direct_check_02_0167
  ·
    by_cases h168_176 : b<172
    ·
      by_cases h168_172 : b<170
      ·
        by_cases h168_170 : b<169
        ·
          have he : b=168 := by omega
          subst b
          exact direct_check_02_0168
        ·
          have he : b=169 := by omega
          subst b
          exact direct_check_02_0169
      ·
        by_cases h170_172 : b<171
        ·
          have he : b=170 := by omega
          subst b
          exact direct_check_02_0170
        ·
          have he : b=171 := by omega
          subst b
          exact direct_check_02_0171
    ·
      by_cases h172_176 : b<174
      ·
        by_cases h172_174 : b<173
        ·
          have he : b=172 := by omega
          subst b
          exact direct_check_02_0172
        ·
          have he : b=173 := by omega
          subst b
          exact direct_check_02_0173
      ·
        by_cases h174_176 : b<175
        ·
          have he : b=174 := by omega
          subst b
          exact direct_check_02_0174
        ·
          have he : b=175 := by omega
          subst b
          exact direct_check_02_0175
#print axioms direct_dispatch_02_0010
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
