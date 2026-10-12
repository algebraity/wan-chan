import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.RawSyndromeCover.FastFrames

def frame13 : RawChoiceFrame := ⟨3,1,#[2,4,7],#[0,3,2,0,2,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],65792,254,4294901248,4,2,231,#[#[1,2,4,8,16],#[1,2,4,16,8],#[1,4,2,8,16],#[1,4,2,16,8]]⟩

def coordinateMap13_000 : Array Nat := #[1,2,4,8,16]
def coordinateMap13_001 : Array Nat := #[1,2,4,16,8]
def coordinateMap13_002 : Array Nat := #[1,4,2,8,16]
def coordinateMap13_003 : Array Nat := #[1,4,2,16,8]

def coordinateMapCount13 : Nat := 4

def getCoordinateMap13 (i : Nat) : Array Nat :=
  if i < 4 then (if i < 2 then (if i < 1 then coordinateMap13_000 else coordinateMap13_001) else (if i < 3 then coordinateMap13_002 else coordinateMap13_003)) else #[]

end TanukiP62.RawSyndromeCover.FastFrames
