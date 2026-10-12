import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.RawSyndromeCover.FastFrames

def frame02 : RawChoiceFrame := ⟨2,0,#[1,2],#[0,2,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],65808,14,4294901472,9,6,177100,#[#[1,2,4,8,16],#[1,2,4,16,8],#[1,2,8,4,16],#[1,2,8,16,4],#[1,2,16,4,8],#[1,2,16,8,4],#[2,1,4,8,16],#[2,1,4,16,8],#[2,1,8,4,16],#[2,1,8,16,4],#[2,1,16,4,8],#[2,1,16,8,4]]⟩

def coordinateMap02_000 : Array Nat := #[1,2,4,8,16]
def coordinateMap02_001 : Array Nat := #[1,2,4,16,8]
def coordinateMap02_002 : Array Nat := #[1,2,8,4,16]
def coordinateMap02_003 : Array Nat := #[1,2,8,16,4]
def coordinateMap02_004 : Array Nat := #[1,2,16,4,8]
def coordinateMap02_005 : Array Nat := #[1,2,16,8,4]
def coordinateMap02_006 : Array Nat := #[2,1,4,8,16]
def coordinateMap02_007 : Array Nat := #[2,1,4,16,8]
def coordinateMap02_008 : Array Nat := #[2,1,8,4,16]
def coordinateMap02_009 : Array Nat := #[2,1,8,16,4]
def coordinateMap02_010 : Array Nat := #[2,1,16,4,8]
def coordinateMap02_011 : Array Nat := #[2,1,16,8,4]

def coordinateMapCount02 : Nat := 12

def getCoordinateMap02 (i : Nat) : Array Nat :=
  if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then coordinateMap02_000 else (if i < 2 then coordinateMap02_001 else coordinateMap02_002)) else (if i < 4 then coordinateMap02_003 else (if i < 5 then coordinateMap02_004 else coordinateMap02_005))) else (if i < 9 then (if i < 7 then coordinateMap02_006 else (if i < 8 then coordinateMap02_007 else coordinateMap02_008)) else (if i < 10 then coordinateMap02_009 else (if i < 11 then coordinateMap02_010 else coordinateMap02_011)))) else #[]

end TanukiP62.RawSyndromeCover.FastFrames
