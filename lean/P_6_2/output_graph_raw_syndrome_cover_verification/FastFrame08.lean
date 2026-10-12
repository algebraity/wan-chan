import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.RawSyndromeCover.FastFrames

def frame08 : RawChoiceFrame := ⟨4,0,#[1,2,4,7,8],#[0,2,2,0,2,0,0,2,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],65536,38910,4294862848,3,2,153,#[#[1,2,4,8,16],#[1,4,2,8,16],#[2,1,4,8,16],#[2,4,1,8,16],#[4,1,2,8,16],#[4,2,1,8,16]]⟩

def coordinateMap08_000 : Array Nat := #[1,2,4,8,16]
def coordinateMap08_001 : Array Nat := #[1,4,2,8,16]
def coordinateMap08_002 : Array Nat := #[2,1,4,8,16]
def coordinateMap08_003 : Array Nat := #[2,4,1,8,16]
def coordinateMap08_004 : Array Nat := #[4,1,2,8,16]
def coordinateMap08_005 : Array Nat := #[4,2,1,8,16]

def coordinateMapCount08 : Nat := 6

def getCoordinateMap08 (i : Nat) : Array Nat :=
  if i < 6 then (if i < 3 then (if i < 1 then coordinateMap08_000 else (if i < 2 then coordinateMap08_001 else coordinateMap08_002)) else (if i < 4 then coordinateMap08_003 else (if i < 5 then coordinateMap08_004 else coordinateMap08_005))) else #[]

end TanukiP62.RawSyndromeCover.FastFrames
