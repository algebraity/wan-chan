import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.RawSyndromeCover.FastFrames

def frame05 : RawChoiceFrame := ⟨3,0,#[1,2,4,7],#[0,2,2,0,2,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],65792,254,4294901248,5,3,1540,#[#[1,2,4,8,16],#[1,2,4,16,8],#[1,4,2,8,16],#[1,4,2,16,8],#[2,1,4,8,16],#[2,1,4,16,8],#[2,4,1,8,16],#[2,4,1,16,8],#[4,1,2,8,16],#[4,1,2,16,8],#[4,2,1,8,16],#[4,2,1,16,8]]⟩

def coordinateMap05_000 : Array Nat := #[1,2,4,8,16]
def coordinateMap05_001 : Array Nat := #[1,2,4,16,8]
def coordinateMap05_002 : Array Nat := #[1,4,2,8,16]
def coordinateMap05_003 : Array Nat := #[1,4,2,16,8]
def coordinateMap05_004 : Array Nat := #[2,1,4,8,16]
def coordinateMap05_005 : Array Nat := #[2,1,4,16,8]
def coordinateMap05_006 : Array Nat := #[2,4,1,8,16]
def coordinateMap05_007 : Array Nat := #[2,4,1,16,8]
def coordinateMap05_008 : Array Nat := #[4,1,2,8,16]
def coordinateMap05_009 : Array Nat := #[4,1,2,16,8]
def coordinateMap05_010 : Array Nat := #[4,2,1,8,16]
def coordinateMap05_011 : Array Nat := #[4,2,1,16,8]

def coordinateMapCount05 : Nat := 12

def getCoordinateMap05 (i : Nat) : Array Nat :=
  if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then coordinateMap05_000 else (if i < 2 then coordinateMap05_001 else coordinateMap05_002)) else (if i < 4 then coordinateMap05_003 else (if i < 5 then coordinateMap05_004 else coordinateMap05_005))) else (if i < 9 then (if i < 7 then coordinateMap05_006 else (if i < 8 then coordinateMap05_007 else coordinateMap05_008)) else (if i < 10 then coordinateMap05_009 else (if i < 11 then coordinateMap05_010 else coordinateMap05_011)))) else #[]

end TanukiP62.RawSyndromeCover.FastFrames
