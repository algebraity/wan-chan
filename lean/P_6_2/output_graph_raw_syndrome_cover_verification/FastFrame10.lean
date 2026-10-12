import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.RawSyndromeCover.FastFrames

def frame10 : RawChoiceFrame := ⟨2,1,#[2],#[0,3,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],65808,14,4294901472,8,5,53130,#[#[1,2,4,8,16],#[1,2,4,16,8],#[1,2,8,4,16],#[1,2,8,16,4],#[1,2,16,4,8],#[1,2,16,8,4]]⟩

def coordinateMap10_000 : Array Nat := #[1,2,4,8,16]
def coordinateMap10_001 : Array Nat := #[1,2,4,16,8]
def coordinateMap10_002 : Array Nat := #[1,2,8,4,16]
def coordinateMap10_003 : Array Nat := #[1,2,8,16,4]
def coordinateMap10_004 : Array Nat := #[1,2,16,4,8]
def coordinateMap10_005 : Array Nat := #[1,2,16,8,4]

def coordinateMapCount10 : Nat := 6

def getCoordinateMap10 (i : Nat) : Array Nat :=
  if i < 6 then (if i < 3 then (if i < 1 then coordinateMap10_000 else (if i < 2 then coordinateMap10_001 else coordinateMap10_002)) else (if i < 4 then coordinateMap10_003 else (if i < 5 then coordinateMap10_004 else coordinateMap10_005))) else #[]

end TanukiP62.RawSyndromeCover.FastFrames
