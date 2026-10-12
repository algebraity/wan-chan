import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateCheck07_00
namespace TanukiP62.RawSyndromeCover.Agent4CoordinateCertificates
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem coordinate_family_07 (i : Nat) (hi : i<(getRawFrame 7).coordinateMaps.size) :
    coordinateMapCheck (getRawFrame 7) (getRawFrame 7).coordinateMaps[i]! = true := by
  change i<24 at hi
  by_cases h0_24 : i<12
  ·
    by_cases h0_12 : i<6
    ·
      by_cases h0_6 : i<3
      ·
        by_cases h0_3 : i<1
        ·
          have he : i=0 := by omega
          subst i
          exact coordinate_map_07_000
        ·
          by_cases h1_3 : i<2
          ·
            have he : i=1 := by omega
            subst i
            exact coordinate_map_07_001
          ·
            have he : i=2 := by omega
            subst i
            exact coordinate_map_07_002
      ·
        by_cases h3_6 : i<4
        ·
          have he : i=3 := by omega
          subst i
          exact coordinate_map_07_003
        ·
          by_cases h4_6 : i<5
          ·
            have he : i=4 := by omega
            subst i
            exact coordinate_map_07_004
          ·
            have he : i=5 := by omega
            subst i
            exact coordinate_map_07_005
    ·
      by_cases h6_12 : i<9
      ·
        by_cases h6_9 : i<7
        ·
          have he : i=6 := by omega
          subst i
          exact coordinate_map_07_006
        ·
          by_cases h7_9 : i<8
          ·
            have he : i=7 := by omega
            subst i
            exact coordinate_map_07_007
          ·
            have he : i=8 := by omega
            subst i
            exact coordinate_map_07_008
      ·
        by_cases h9_12 : i<10
        ·
          have he : i=9 := by omega
          subst i
          exact coordinate_map_07_009
        ·
          by_cases h10_12 : i<11
          ·
            have he : i=10 := by omega
            subst i
            exact coordinate_map_07_010
          ·
            have he : i=11 := by omega
            subst i
            exact coordinate_map_07_011
  ·
    by_cases h12_24 : i<18
    ·
      by_cases h12_18 : i<15
      ·
        by_cases h12_15 : i<13
        ·
          have he : i=12 := by omega
          subst i
          exact coordinate_map_07_012
        ·
          by_cases h13_15 : i<14
          ·
            have he : i=13 := by omega
            subst i
            exact coordinate_map_07_013
          ·
            have he : i=14 := by omega
            subst i
            exact coordinate_map_07_014
      ·
        by_cases h15_18 : i<16
        ·
          have he : i=15 := by omega
          subst i
          exact coordinate_map_07_015
        ·
          by_cases h16_18 : i<17
          ·
            have he : i=16 := by omega
            subst i
            exact coordinate_map_07_016
          ·
            have he : i=17 := by omega
            subst i
            exact coordinate_map_07_017
    ·
      by_cases h18_24 : i<21
      ·
        by_cases h18_21 : i<19
        ·
          have he : i=18 := by omega
          subst i
          exact coordinate_map_07_018
        ·
          by_cases h19_21 : i<20
          ·
            have he : i=19 := by omega
            subst i
            exact coordinate_map_07_019
          ·
            have he : i=20 := by omega
            subst i
            exact coordinate_map_07_020
      ·
        by_cases h21_24 : i<22
        ·
          have he : i=21 := by omega
          subst i
          exact coordinate_map_07_021
        ·
          by_cases h22_24 : i<23
          ·
            have he : i=22 := by omega
            subst i
            exact coordinate_map_07_022
          ·
            have he : i=23 := by omega
            subst i
            exact coordinate_map_07_023
#print axioms coordinate_family_07
end TanukiP62.RawSyndromeCover.Agent4CoordinateCertificates
