import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart09_000
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart09_001
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart09_002

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.RawSyndromeCover.TargetLookup

def fastFamily09 (i : Nat) : Nat :=
  let p := i / 512
  if p < 3 then (if p < 1 then targetPart09_000 (i % 512) else (if p < 2 then targetPart09_001 (i % 512) else targetPart09_002 (i % 512))) else 0

end TanukiP62.RawSyndromeCover.TargetLookup
