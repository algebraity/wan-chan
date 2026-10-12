import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart06_000

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.RawSyndromeCover.TargetLookup

def fastFamily06 (i : Nat) : Nat :=
  let p := i / 512
  if p < 1 then targetPart06_000 (i % 512) else 0

end TanukiP62.RawSyndromeCover.TargetLookup
