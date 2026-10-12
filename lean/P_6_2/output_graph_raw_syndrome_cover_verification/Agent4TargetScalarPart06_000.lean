import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.RawSyndromeCover.TargetLookup

def targetChunk06_0000 (i : Nat) : Nat :=
  if i < 18 then (if i < 9 then (if i < 4 then (if i < 2 then (if i < 1 then 10368 else 34944) else (if i < 3 then 526464 else 532608)) else (if i < 6 then (if i < 5 then 548864 else 557184) else (if i < 7 then 565248 else (if i < 8 then 2654208 else 8421504)))) else (if i < 13 then (if i < 11 then (if i < 10 then 8423424 else 37781504) else (if i < 12 then 41975808 else 142639104)) else (if i < 15 then (if i < 14 then 2147485824 else 2147516544) else (if i < 16 then 2148016128 else (if i < 17 then 2148040704 else 2155905024))))) else 0

def targetPart06_000 (i : Nat) : Nat :=
  let c := i / 32
  if c < 1 then targetChunk06_0000 (i % 32) else 0

end TanukiP62.RawSyndromeCover.TargetLookup
