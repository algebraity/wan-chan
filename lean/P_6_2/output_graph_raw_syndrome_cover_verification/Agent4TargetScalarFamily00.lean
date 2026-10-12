import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_000
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_001
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_002
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_003
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_004
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_005
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_006
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_007
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_008
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_009
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_010
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_011
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_012
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_013
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_014
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_015
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_016
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_017
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_018
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_019
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_020
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_021
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_022
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_023
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_024
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_025
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_026
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_027
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_028
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart00_029

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.RawSyndromeCover.TargetLookup

def fastFamily00 (i : Nat) : Nat :=
  let p := i / 512
  if p < 30 then (if p < 15 then (if p < 7 then (if p < 3 then (if p < 1 then targetPart00_000 (i % 512) else (if p < 2 then targetPart00_001 (i % 512) else targetPart00_002 (i % 512))) else (if p < 5 then (if p < 4 then targetPart00_003 (i % 512) else targetPart00_004 (i % 512)) else (if p < 6 then targetPart00_005 (i % 512) else targetPart00_006 (i % 512)))) else (if p < 11 then (if p < 9 then (if p < 8 then targetPart00_007 (i % 512) else targetPart00_008 (i % 512)) else (if p < 10 then targetPart00_009 (i % 512) else targetPart00_010 (i % 512))) else (if p < 13 then (if p < 12 then targetPart00_011 (i % 512) else targetPart00_012 (i % 512)) else (if p < 14 then targetPart00_013 (i % 512) else targetPart00_014 (i % 512))))) else (if p < 22 then (if p < 18 then (if p < 16 then targetPart00_015 (i % 512) else (if p < 17 then targetPart00_016 (i % 512) else targetPart00_017 (i % 512))) else (if p < 20 then (if p < 19 then targetPart00_018 (i % 512) else targetPart00_019 (i % 512)) else (if p < 21 then targetPart00_020 (i % 512) else targetPart00_021 (i % 512)))) else (if p < 26 then (if p < 24 then (if p < 23 then targetPart00_022 (i % 512) else targetPart00_023 (i % 512)) else (if p < 25 then targetPart00_024 (i % 512) else targetPart00_025 (i % 512))) else (if p < 28 then (if p < 27 then targetPart00_026 (i % 512) else targetPart00_027 (i % 512)) else (if p < 29 then targetPart00_028 (i % 512) else targetPart00_029 (i % 512)))))) else 0

end TanukiP62.RawSyndromeCover.TargetLookup
