import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.RawSyndromeCover.TargetLookup

def targetChunk07_0000 (i : Nat) : Nat :=
  if i < 13 then (if i < 6 then (if i < 3 then (if i < 1 then 458752 else (if i < 2 then 720896 else 1638400)) else (if i < 4 then 2686976 else (if i < 5 then 8585216 else 8978432))) else (if i < 9 then (if i < 7 then 25231360 else (if i < 8 then 37814272 else 42008576)) else (if i < 11 then (if i < 10 then 142671872 else 2147680256) else (if i < 12 then 2148073472 else 2155937792)))) else 0

def targetPart07_000 (i : Nat) : Nat :=
  let c := i / 32
  if c < 1 then targetChunk07_0000 (i % 32) else 0

end TanukiP62.RawSyndromeCover.TargetLookup
