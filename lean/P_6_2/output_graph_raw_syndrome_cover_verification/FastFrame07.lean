import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.RawSyndromeCover.FastFrames

def frame07 : RawChoiceFrame := ⟨4,0,#[1,2,4,8,15],#[0,2,2,0,2,0,0,0,2,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],65536,65534,4294836224,3,2,105,#[#[1,2,4,8,16],#[1,2,8,4,16],#[1,4,2,8,16],#[1,4,8,2,16],#[1,8,2,4,16],#[1,8,4,2,16],#[2,1,4,8,16],#[2,1,8,4,16],#[2,4,1,8,16],#[2,4,8,1,16],#[2,8,1,4,16],#[2,8,4,1,16],#[4,1,2,8,16],#[4,1,8,2,16],#[4,2,1,8,16],#[4,2,8,1,16],#[4,8,1,2,16],#[4,8,2,1,16],#[8,1,2,4,16],#[8,1,4,2,16],#[8,2,1,4,16],#[8,2,4,1,16],#[8,4,1,2,16],#[8,4,2,1,16]]⟩

def coordinateMap07_000 : Array Nat := #[1,2,4,8,16]
def coordinateMap07_001 : Array Nat := #[1,2,8,4,16]
def coordinateMap07_002 : Array Nat := #[1,4,2,8,16]
def coordinateMap07_003 : Array Nat := #[1,4,8,2,16]
def coordinateMap07_004 : Array Nat := #[1,8,2,4,16]
def coordinateMap07_005 : Array Nat := #[1,8,4,2,16]
def coordinateMap07_006 : Array Nat := #[2,1,4,8,16]
def coordinateMap07_007 : Array Nat := #[2,1,8,4,16]
def coordinateMap07_008 : Array Nat := #[2,4,1,8,16]
def coordinateMap07_009 : Array Nat := #[2,4,8,1,16]
def coordinateMap07_010 : Array Nat := #[2,8,1,4,16]
def coordinateMap07_011 : Array Nat := #[2,8,4,1,16]
def coordinateMap07_012 : Array Nat := #[4,1,2,8,16]
def coordinateMap07_013 : Array Nat := #[4,1,8,2,16]
def coordinateMap07_014 : Array Nat := #[4,2,1,8,16]
def coordinateMap07_015 : Array Nat := #[4,2,8,1,16]
def coordinateMap07_016 : Array Nat := #[4,8,1,2,16]
def coordinateMap07_017 : Array Nat := #[4,8,2,1,16]
def coordinateMap07_018 : Array Nat := #[8,1,2,4,16]
def coordinateMap07_019 : Array Nat := #[8,1,4,2,16]
def coordinateMap07_020 : Array Nat := #[8,2,1,4,16]
def coordinateMap07_021 : Array Nat := #[8,2,4,1,16]
def coordinateMap07_022 : Array Nat := #[8,4,1,2,16]
def coordinateMap07_023 : Array Nat := #[8,4,2,1,16]

def coordinateMapCount07 : Nat := 24

def getCoordinateMap07 (i : Nat) : Array Nat :=
  if i < 24 then (if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then coordinateMap07_000 else (if i < 2 then coordinateMap07_001 else coordinateMap07_002)) else (if i < 4 then coordinateMap07_003 else (if i < 5 then coordinateMap07_004 else coordinateMap07_005))) else (if i < 9 then (if i < 7 then coordinateMap07_006 else (if i < 8 then coordinateMap07_007 else coordinateMap07_008)) else (if i < 10 then coordinateMap07_009 else (if i < 11 then coordinateMap07_010 else coordinateMap07_011)))) else (if i < 18 then (if i < 15 then (if i < 13 then coordinateMap07_012 else (if i < 14 then coordinateMap07_013 else coordinateMap07_014)) else (if i < 16 then coordinateMap07_015 else (if i < 17 then coordinateMap07_016 else coordinateMap07_017))) else (if i < 21 then (if i < 19 then coordinateMap07_018 else (if i < 20 then coordinateMap07_019 else coordinateMap07_020)) else (if i < 22 then coordinateMap07_021 else (if i < 23 then coordinateMap07_022 else coordinateMap07_023))))) else #[]

end TanukiP62.RawSyndromeCover.FastFrames
