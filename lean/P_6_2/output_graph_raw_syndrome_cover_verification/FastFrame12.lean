import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.RawSyndromeCover.FastFrames

def frame12 : RawChoiceFrame := ⟨4,1,#[2,4,8],#[0,3,2,0,2,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],65536,6014,4294895744,4,3,1140,#[#[1,2,4,8,16],#[1,2,8,4,16],#[1,4,2,8,16],#[1,4,8,2,16],#[1,8,2,4,16],#[1,8,4,2,16]]⟩

def coordinateMap12_000 : Array Nat := #[1,2,4,8,16]
def coordinateMap12_001 : Array Nat := #[1,2,8,4,16]
def coordinateMap12_002 : Array Nat := #[1,4,2,8,16]
def coordinateMap12_003 : Array Nat := #[1,4,8,2,16]
def coordinateMap12_004 : Array Nat := #[1,8,2,4,16]
def coordinateMap12_005 : Array Nat := #[1,8,4,2,16]

def coordinateMapCount12 : Nat := 6

def getCoordinateMap12 (i : Nat) : Array Nat :=
  if i < 6 then (if i < 3 then (if i < 1 then coordinateMap12_000 else (if i < 2 then coordinateMap12_001 else coordinateMap12_002)) else (if i < 4 then coordinateMap12_003 else (if i < 5 then coordinateMap12_004 else coordinateMap12_005))) else #[]

end TanukiP62.RawSyndromeCover.FastFrames
