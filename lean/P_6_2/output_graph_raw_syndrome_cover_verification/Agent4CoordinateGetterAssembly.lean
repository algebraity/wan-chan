import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter00
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter01
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter02
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter03
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter04
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter05
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter06
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter07
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter08
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter09
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter10
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter11
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter12
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateGetter13
namespace TanukiP62.RawSyndromeCover.Agent4CoordinateCertificates
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem coordinate_getter_all (family : Nat) (hf : family<14) (i : Nat)
    (hi : i<(getRawFrame family).coordinateMaps.size) :
    coordinateMapCheck (getRawFrame family) (getRawFrame family).coordinateMaps[i]! = true := by
  by_cases h0_14 : family<7
  ·
    by_cases h0_7 : family<3
    ·
      by_cases h0_3 : family<1
      ·
        have he : family=0 := by omega
        subst family
        exact coordinate_family_00 i hi
      ·
        by_cases h1_3 : family<2
        ·
          have he : family=1 := by omega
          subst family
          exact coordinate_family_01 i hi
        ·
          have he : family=2 := by omega
          subst family
          exact coordinate_family_02 i hi
    ·
      by_cases h3_7 : family<5
      ·
        by_cases h3_5 : family<4
        ·
          have he : family=3 := by omega
          subst family
          exact coordinate_family_03 i hi
        ·
          have he : family=4 := by omega
          subst family
          exact coordinate_family_04 i hi
      ·
        by_cases h5_7 : family<6
        ·
          have he : family=5 := by omega
          subst family
          exact coordinate_family_05 i hi
        ·
          have he : family=6 := by omega
          subst family
          exact coordinate_family_06 i hi
  ·
    by_cases h7_14 : family<10
    ·
      by_cases h7_10 : family<8
      ·
        have he : family=7 := by omega
        subst family
        exact coordinate_family_07 i hi
      ·
        by_cases h8_10 : family<9
        ·
          have he : family=8 := by omega
          subst family
          exact coordinate_family_08 i hi
        ·
          have he : family=9 := by omega
          subst family
          exact coordinate_family_09 i hi
    ·
      by_cases h10_14 : family<12
      ·
        by_cases h10_12 : family<11
        ·
          have he : family=10 := by omega
          subst family
          exact coordinate_family_10 i hi
        ·
          have he : family=11 := by omega
          subst family
          exact coordinate_family_11 i hi
      ·
        by_cases h12_14 : family<13
        ·
          have he : family=12 := by omega
          subst family
          exact coordinate_family_12 i hi
        ·
          have he : family=13 := by omega
          subst family
          exact coordinate_family_13 i hi
#print axioms coordinate_getter_all
end TanukiP62.RawSyndromeCover.Agent4CoordinateCertificates
