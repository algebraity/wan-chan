import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart10_000
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart10_001
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart10_002
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart10_003
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart10_004
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart10_005

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.RawSyndromeCover.TargetLookup

def fastFamily10 (i : Nat) : Nat :=
  let p := i / 512
  if p < 6 then (if p < 3 then (if p < 1 then targetPart10_000 (i % 512) else (if p < 2 then targetPart10_001 (i % 512) else targetPart10_002 (i % 512))) else (if p < 4 then targetPart10_003 (i % 512) else (if p < 5 then targetPart10_004 (i % 512) else targetPart10_005 (i % 512)))) else 0

end TanukiP62.RawSyndromeCover.TargetLookup
