import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.RawSyndromeCover.FastFrames

def frame11 : RawChoiceFrame := ⟨3,1,#[2,4],#[0,3,2,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],65792,126,4294901376,6,4,8855,#[#[1,2,4,8,16],#[1,2,4,16,8],#[1,4,2,8,16],#[1,4,2,16,8]]⟩

def coordinateMap11_000 : Array Nat := #[1,2,4,8,16]
def coordinateMap11_001 : Array Nat := #[1,2,4,16,8]
def coordinateMap11_002 : Array Nat := #[1,4,2,8,16]
def coordinateMap11_003 : Array Nat := #[1,4,2,16,8]

def coordinateMapCount11 : Nat := 4

def getCoordinateMap11 (i : Nat) : Array Nat :=
  if i < 4 then (if i < 2 then (if i < 1 then coordinateMap11_000 else coordinateMap11_001) else (if i < 3 then coordinateMap11_002 else coordinateMap11_003)) else #[]

end TanukiP62.RawSyndromeCover.FastFrames
