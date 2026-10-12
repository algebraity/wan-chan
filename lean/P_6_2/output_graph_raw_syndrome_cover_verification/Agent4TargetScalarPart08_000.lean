import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.RawSyndromeCover.TargetLookup

def targetChunk08_0000 (i : Nat) : Nat :=
  if i < 32 then (if i < 16 then (if i < 8 then (if i < 4 then (if i < 2 then (if i < 1 then 75776 else 198656) else (if i < 3 then 212992 else 458752)) else (if i < 6 then (if i < 5 then 591872 else 598016) else (if i < 7 then 720896 else 1638400))) else (if i < 12 then (if i < 10 then (if i < 9 then 2686976 else 8456192) else (if i < 11 then 8585216 else 8978432)) else (if i < 14 then (if i < 13 then 16844800 else 16973824) else (if i < 15 then 17367040 else 25231360)))) else (if i < 24 then (if i < 20 then (if i < 18 then (if i < 17 then 33622016 else 33636352) else (if i < 19 then 33751040 else 33882112)) else (if i < 22 then (if i < 21 then 34144256 else 37814272) else (if i < 23 then 42008576 else 50397184))) else (if i < 28 then (if i < 26 then (if i < 25 then 100728832 else 134285312) else (if i < 27 then 134291456 else 134414336)) else (if i < 30 then (if i < 29 then 134807552 else 135331840) else (if i < 31 then 136380416 else 142671872))))) else 0

def targetChunk08_0001 (i : Nat) : Nat :=
  if i < 11 then (if i < 5 then (if i < 2 then (if i < 1 then 151060480 else 167837696) else (if i < 3 then 402718720 else (if i < 4 then 671154176 else 2147551232))) else (if i < 8 then (if i < 6 then 2147680256 else (if i < 7 then 2148073472 else 2155937792)) else (if i < 9 then 2164326400 else (if i < 10 then 2181103616 else 2281766912)))) else 0

def targetPart08_000 (i : Nat) : Nat :=
  let c := i / 32
  if c < 2 then (if c < 1 then targetChunk08_0000 (i % 32) else targetChunk08_0001 (i % 32)) else 0

end TanukiP62.RawSyndromeCover.TargetLookup
