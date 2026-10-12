import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateCheck03_00
namespace TanukiP62.RawSyndromeCover.Agent4CoordinateCertificates
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem coordinate_family_03 (i : Nat) (hi : i<(getRawFrame 3).coordinateMaps.size) :
    coordinateMapCheck (getRawFrame 3) (getRawFrame 3).coordinateMaps[i]! = true := by
  change i<12 at hi
  by_cases h0_12 : i<6
  ·
    by_cases h0_6 : i<3
    ·
      by_cases h0_3 : i<1
      ·
        have he : i=0 := by omega
        subst i
        exact coordinate_map_03_000
      ·
        by_cases h1_3 : i<2
        ·
          have he : i=1 := by omega
          subst i
          exact coordinate_map_03_001
        ·
          have he : i=2 := by omega
          subst i
          exact coordinate_map_03_002
    ·
      by_cases h3_6 : i<4
      ·
        have he : i=3 := by omega
        subst i
        exact coordinate_map_03_003
      ·
        by_cases h4_6 : i<5
        ·
          have he : i=4 := by omega
          subst i
          exact coordinate_map_03_004
        ·
          have he : i=5 := by omega
          subst i
          exact coordinate_map_03_005
  ·
    by_cases h6_12 : i<9
    ·
      by_cases h6_9 : i<7
      ·
        have he : i=6 := by omega
        subst i
        exact coordinate_map_03_006
      ·
        by_cases h7_9 : i<8
        ·
          have he : i=7 := by omega
          subst i
          exact coordinate_map_03_007
        ·
          have he : i=8 := by omega
          subst i
          exact coordinate_map_03_008
    ·
      by_cases h9_12 : i<10
      ·
        have he : i=9 := by omega
        subst i
        exact coordinate_map_03_009
      ·
        by_cases h10_12 : i<11
        ·
          have he : i=10 := by omega
          subst i
          exact coordinate_map_03_010
        ·
          have he : i=11 := by omega
          subst i
          exact coordinate_map_03_011
#print axioms coordinate_family_03
end TanukiP62.RawSyndromeCover.Agent4CoordinateCertificates
