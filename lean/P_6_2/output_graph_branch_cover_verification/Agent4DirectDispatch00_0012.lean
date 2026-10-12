import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0192
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0193
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0194
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0195
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0196
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0197
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0198
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0199
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0200
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0201
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0202
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0203
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0204
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0205
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0206
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck00_0207
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_00_0012 (b : Nat) (hlo : 192≤b) (hhi : b<208) :
    directBlockCheck 0 (64*b) (min 64 (15031-64*b))=true := by
  by_cases h192_208 : b<200
  ·
    by_cases h192_200 : b<196
    ·
      by_cases h192_196 : b<194
      ·
        by_cases h192_194 : b<193
        ·
          have he : b=192 := by omega
          subst b
          exact direct_check_00_0192
        ·
          have he : b=193 := by omega
          subst b
          exact direct_check_00_0193
      ·
        by_cases h194_196 : b<195
        ·
          have he : b=194 := by omega
          subst b
          exact direct_check_00_0194
        ·
          have he : b=195 := by omega
          subst b
          exact direct_check_00_0195
    ·
      by_cases h196_200 : b<198
      ·
        by_cases h196_198 : b<197
        ·
          have he : b=196 := by omega
          subst b
          exact direct_check_00_0196
        ·
          have he : b=197 := by omega
          subst b
          exact direct_check_00_0197
      ·
        by_cases h198_200 : b<199
        ·
          have he : b=198 := by omega
          subst b
          exact direct_check_00_0198
        ·
          have he : b=199 := by omega
          subst b
          exact direct_check_00_0199
  ·
    by_cases h200_208 : b<204
    ·
      by_cases h200_204 : b<202
      ·
        by_cases h200_202 : b<201
        ·
          have he : b=200 := by omega
          subst b
          exact direct_check_00_0200
        ·
          have he : b=201 := by omega
          subst b
          exact direct_check_00_0201
      ·
        by_cases h202_204 : b<203
        ·
          have he : b=202 := by omega
          subst b
          exact direct_check_00_0202
        ·
          have he : b=203 := by omega
          subst b
          exact direct_check_00_0203
    ·
      by_cases h204_208 : b<206
      ·
        by_cases h204_206 : b<205
        ·
          have he : b=204 := by omega
          subst b
          exact direct_check_00_0204
        ·
          have he : b=205 := by omega
          subst b
          exact direct_check_00_0205
      ·
        by_cases h206_208 : b<207
        ·
          have he : b=206 := by omega
          subst b
          exact direct_check_00_0206
        ·
          have he : b=207 := by omega
          subst b
          exact direct_check_00_0207
#print axioms direct_dispatch_00_0012
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
