import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart03_000
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart03_001
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart03_002
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart03_003
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart03_004
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart03_005
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart03_006

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.RawSyndromeCover.TargetLookup

def fastFamily03 (i : Nat) : Nat :=
  let p := i / 512
  if p < 7 then (if p < 3 then (if p < 1 then targetPart03_000 (i % 512) else (if p < 2 then targetPart03_001 (i % 512) else targetPart03_002 (i % 512))) else (if p < 5 then (if p < 4 then targetPart03_003 (i % 512) else targetPart03_004 (i % 512)) else (if p < 6 then targetPart03_005 (i % 512) else targetPart03_006 (i % 512)))) else 0

end TanukiP62.RawSyndromeCover.TargetLookup
