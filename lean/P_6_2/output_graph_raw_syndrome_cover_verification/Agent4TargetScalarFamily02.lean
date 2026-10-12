import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_000
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_001
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_002
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_003
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_004
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_005
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_006
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_007
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_008
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_009
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_010
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_011
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_012
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_013
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_014
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_015
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_016
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_017
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_018
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_019
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_020
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_021
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_022
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_023
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_024
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_025
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_026
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_027
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_028
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_029
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_030
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart02_031

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.RawSyndromeCover.TargetLookup

def fastFamily02 (i : Nat) : Nat :=
  let p := i / 512
  if p < 32 then (if p < 16 then (if p < 8 then (if p < 4 then (if p < 2 then (if p < 1 then targetPart02_000 (i % 512) else targetPart02_001 (i % 512)) else (if p < 3 then targetPart02_002 (i % 512) else targetPart02_003 (i % 512))) else (if p < 6 then (if p < 5 then targetPart02_004 (i % 512) else targetPart02_005 (i % 512)) else (if p < 7 then targetPart02_006 (i % 512) else targetPart02_007 (i % 512)))) else (if p < 12 then (if p < 10 then (if p < 9 then targetPart02_008 (i % 512) else targetPart02_009 (i % 512)) else (if p < 11 then targetPart02_010 (i % 512) else targetPart02_011 (i % 512))) else (if p < 14 then (if p < 13 then targetPart02_012 (i % 512) else targetPart02_013 (i % 512)) else (if p < 15 then targetPart02_014 (i % 512) else targetPart02_015 (i % 512))))) else (if p < 24 then (if p < 20 then (if p < 18 then (if p < 17 then targetPart02_016 (i % 512) else targetPart02_017 (i % 512)) else (if p < 19 then targetPart02_018 (i % 512) else targetPart02_019 (i % 512))) else (if p < 22 then (if p < 21 then targetPart02_020 (i % 512) else targetPart02_021 (i % 512)) else (if p < 23 then targetPart02_022 (i % 512) else targetPart02_023 (i % 512)))) else (if p < 28 then (if p < 26 then (if p < 25 then targetPart02_024 (i % 512) else targetPart02_025 (i % 512)) else (if p < 27 then targetPart02_026 (i % 512) else targetPart02_027 (i % 512))) else (if p < 30 then (if p < 29 then targetPart02_028 (i % 512) else targetPart02_029 (i % 512)) else (if p < 31 then targetPart02_030 (i % 512) else targetPart02_031 (i % 512)))))) else 0

end TanukiP62.RawSyndromeCover.TargetLookup
