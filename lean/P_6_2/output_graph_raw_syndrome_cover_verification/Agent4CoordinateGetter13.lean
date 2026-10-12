import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateCheck13_00
namespace TanukiP62.RawSyndromeCover.Agent4CoordinateCertificates
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem coordinate_family_13 (i : Nat) (hi : i<(getRawFrame 13).coordinateMaps.size) :
    coordinateMapCheck (getRawFrame 13) (getRawFrame 13).coordinateMaps[i]! = true := by
  change i<4 at hi
  by_cases h0_4 : i<2
  ·
    by_cases h0_2 : i<1
    ·
      have he : i=0 := by omega
      subst i
      exact coordinate_map_13_000
    ·
      have he : i=1 := by omega
      subst i
      exact coordinate_map_13_001
  ·
    by_cases h2_4 : i<3
    ·
      have he : i=2 := by omega
      subst i
      exact coordinate_map_13_002
    ·
      have he : i=3 := by omega
      subst i
      exact coordinate_map_13_003
#print axioms coordinate_family_13
end TanukiP62.RawSyndromeCover.Agent4CoordinateCertificates
