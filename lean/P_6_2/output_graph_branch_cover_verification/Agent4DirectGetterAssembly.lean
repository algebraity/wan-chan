import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily00
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily01
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily02
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily03
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily04
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily05
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily06
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily07
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily08
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily09
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily10
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily11
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily12
import P_6_2.output_graph_branch_cover_verification.Agent4DirectFamily13
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open RawSyndromeCover.CertificateData
theorem direct_getter_all (family : Nat) (hf : family<14) (i : Nat)
    (hi : i<targetLengths[family]!) : directRecordCheck family i=true := by
  by_cases h0_14 : family<7
  ·
    by_cases h0_7 : family<3
    ·
      by_cases h0_3 : family<1
      ·
        have he : family=0 := by omega
        subst family
        change i<15031 at hi
        exact direct_family_00 i hi
      ·
        by_cases h1_3 : family<2
        ·
          have he : family=1 := by omega
          subst family
          change i<30493 at hi
          exact direct_family_01 i hi
        ·
          have he : family=2 := by omega
          subst family
          change i<16244 at hi
          exact direct_family_02 i hi
    ·
      by_cases h3_7 : family<5
      ·
        by_cases h3_5 : family<4
        ·
          have he : family=3 := by omega
          subst family
          change i<3363 at hi
          exact direct_family_03 i hi
        ·
          have he : family=4 := by omega
          subst family
          change i<334 at hi
          exact direct_family_04 i hi
      ·
        by_cases h5_7 : family<6
        ·
          have he : family=5 := by omega
          subst family
          change i<195 at hi
          exact direct_family_05 i hi
        ·
          have he : family=6 := by omega
          subst family
          change i<18 at hi
          exact direct_family_06 i hi
  ·
    by_cases h7_14 : family<10
    ·
      by_cases h7_10 : family<8
      ·
        have he : family=7 := by omega
        subst family
        change i<13 at hi
        exact direct_family_07 i hi
      ·
        by_cases h8_10 : family<9
        ·
          have he : family=8 := by omega
          subst family
          change i<43 at hi
          exact direct_family_08 i hi
        ·
          have he : family=9 := by omega
          subst family
          change i<1520 at hi
          exact direct_family_09 i hi
    ·
      by_cases h10_14 : family<12
      ·
        by_cases h10_12 : family<11
        ·
          have he : family=10 := by omega
          subst family
          change i<2788 at hi
          exact direct_family_10 i hi
        ·
          have he : family=11 := by omega
          subst family
          change i<1228 at hi
          exact direct_family_11 i hi
      ·
        by_cases h12_14 : family<13
        ·
          have he : family=12 := by omega
          subst family
          change i<191 at hi
          exact direct_family_12 i hi
        ·
          have he : family=13 := by omega
          subst family
          change i<63 at hi
          exact direct_family_13 i hi
#print axioms direct_getter_all
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
