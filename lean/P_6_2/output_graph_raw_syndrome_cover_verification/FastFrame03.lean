import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.RawSyndromeCover.FastFrames

def frame03 : RawChoiceFrame := ⟨3,0,#[1,2,4],#[0,2,2,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],65792,126,4294901376,7,5,33649,#[#[1,2,4,8,16],#[1,2,4,16,8],#[1,4,2,8,16],#[1,4,2,16,8],#[2,1,4,8,16],#[2,1,4,16,8],#[2,4,1,8,16],#[2,4,1,16,8],#[4,1,2,8,16],#[4,1,2,16,8],#[4,2,1,8,16],#[4,2,1,16,8]]⟩

def coordinateMap03_000 : Array Nat := #[1,2,4,8,16]
def coordinateMap03_001 : Array Nat := #[1,2,4,16,8]
def coordinateMap03_002 : Array Nat := #[1,4,2,8,16]
def coordinateMap03_003 : Array Nat := #[1,4,2,16,8]
def coordinateMap03_004 : Array Nat := #[2,1,4,8,16]
def coordinateMap03_005 : Array Nat := #[2,1,4,16,8]
def coordinateMap03_006 : Array Nat := #[2,4,1,8,16]
def coordinateMap03_007 : Array Nat := #[2,4,1,16,8]
def coordinateMap03_008 : Array Nat := #[4,1,2,8,16]
def coordinateMap03_009 : Array Nat := #[4,1,2,16,8]
def coordinateMap03_010 : Array Nat := #[4,2,1,8,16]
def coordinateMap03_011 : Array Nat := #[4,2,1,16,8]

def coordinateMapCount03 : Nat := 12

def getCoordinateMap03 (i : Nat) : Array Nat :=
  if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then coordinateMap03_000 else (if i < 2 then coordinateMap03_001 else coordinateMap03_002)) else (if i < 4 then coordinateMap03_003 else (if i < 5 then coordinateMap03_004 else coordinateMap03_005))) else (if i < 9 then (if i < 7 then coordinateMap03_006 else (if i < 8 then coordinateMap03_007 else coordinateMap03_008)) else (if i < 10 then coordinateMap03_009 else (if i < 11 then coordinateMap03_010 else coordinateMap03_011)))) else #[]

end TanukiP62.RawSyndromeCover.FastFrames
