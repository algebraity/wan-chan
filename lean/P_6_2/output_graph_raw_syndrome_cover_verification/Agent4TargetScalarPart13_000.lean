import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.RawSyndromeCover.TargetLookup

def targetChunk13_0000 (i : Nat) : Nat :=
  if i < 32 then (if i < 16 then (if i < 8 then (if i < 4 then (if i < 2 then (if i < 1 then 70912 else 71936) else (if i < 3 then 76032 else 83200)) else (if i < 6 then (if i < 5 then 84224 else 99584) else (if i < 7 then 100608 else 328960))) else (if i < 12 then (if i < 10 then (if i < 9 then 329984 else 332032) else (if i < 11 then 336128 else 344320)) else (if i < 14 then (if i < 13 then 360704 else 592128) else (if i < 15 then 598272 else 606464)))) else (if i < 24 then (if i < 20 then (if i < 18 then (if i < 17 then 622848 else 4276480) else (if i < 19 then 4292864 else 8487168)) else (if i < 22 then (if i < 21 then 16844032 else 16845056) else (if i < 23 then 16859392 else 16875776))) else (if i < 28 then (if i < 26 then (if i < 25 then 33621248 else 33622272) else (if i < 27 then 33636608 else 33652992)) else (if i < 30 then (if i < 29 then 67175680 else 67176704) else (if i < 31 then 67178752 else 67182848))))) else 0

def targetChunk13_0001 (i : Nat) : Nat :=
  if i < 31 then (if i < 15 then (if i < 7 then (if i < 3 then (if i < 1 then 67191040 else (if i < 2 then 67207424 else 83951872)) else (if i < 5 then (if i < 4 then 100729088 else 134284544) else (if i < 6 then 134285568 else 134287616))) else (if i < 11 then (if i < 9 then (if i < 8 then 134291712 else 134299904) else (if i < 10 then 134316288 else 151060736)) else (if i < 13 then (if i < 12 then 167837952 else 335610112) else (if i < 14 then 402718976 else 671154432)))) else (if i < 23 then (if i < 19 then (if i < 17 then (if i < 16 then 1073808640 else 1073809664) else (if i < 18 then 1073824000 else 1073840384)) else (if i < 21 then (if i < 20 then 1090584832 else 1107362048) else (if i < 22 then 1140916480 else 1208025344))) else (if i < 27 then (if i < 25 then (if i < 24 then 2147550464 else 2147551488) else (if i < 26 then 2147565824 else 2147582208)) else (if i < 29 then (if i < 28 then 2164326656 else 2181103872) else (if i < 30 then 2214658304 else 2281767168))))) else 0

def targetPart13_000 (i : Nat) : Nat :=
  let c := i / 32
  if c < 2 then (if c < 1 then targetChunk13_0000 (i % 32) else targetChunk13_0001 (i % 32)) else 0

end TanukiP62.RawSyndromeCover.TargetLookup
