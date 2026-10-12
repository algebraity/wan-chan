import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateCheck12_00
namespace TanukiP62.RawSyndromeCover.Agent4CoordinateCertificates
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem coordinate_family_12 (i : Nat) (hi : i<(getRawFrame 12).coordinateMaps.size) :
    coordinateMapCheck (getRawFrame 12) (getRawFrame 12).coordinateMaps[i]! = true := by
  change i<6 at hi
  by_cases h0_6 : i<3
  ·
    by_cases h0_3 : i<1
    ·
      have he : i=0 := by omega
      subst i
      exact coordinate_map_12_000
    ·
      by_cases h1_3 : i<2
      ·
        have he : i=1 := by omega
        subst i
        exact coordinate_map_12_001
      ·
        have he : i=2 := by omega
        subst i
        exact coordinate_map_12_002
  ·
    by_cases h3_6 : i<4
    ·
      have he : i=3 := by omega
      subst i
      exact coordinate_map_12_003
    ·
      by_cases h4_6 : i<5
      ·
        have he : i=4 := by omega
        subst i
        exact coordinate_map_12_004
      ·
        have he : i=5 := by omega
        subst i
        exact coordinate_map_12_005
#print axioms coordinate_family_12
end TanukiP62.RawSyndromeCover.Agent4CoordinateCertificates
