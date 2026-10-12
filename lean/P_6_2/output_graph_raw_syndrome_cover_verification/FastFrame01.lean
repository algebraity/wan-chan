import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.RawSyndromeCover.FastFrames

def frame01 : RawChoiceFrame := ⟨1,0,#[1],#[0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],65812,2,4294901480,11,7,657800,#[#[1,2,4,8,16],#[1,2,4,16,8],#[1,2,8,4,16],#[1,2,8,16,4],#[1,2,16,4,8],#[1,2,16,8,4],#[1,4,2,8,16],#[1,4,2,16,8],#[1,4,8,2,16],#[1,4,8,16,2],#[1,4,16,2,8],#[1,4,16,8,2],#[1,8,2,4,16],#[1,8,2,16,4],#[1,8,4,2,16],#[1,8,4,16,2],#[1,8,16,2,4],#[1,8,16,4,2],#[1,16,2,4,8],#[1,16,2,8,4],#[1,16,4,2,8],#[1,16,4,8,2],#[1,16,8,2,4],#[1,16,8,4,2]]⟩

def coordinateMap01_000 : Array Nat := #[1,2,4,8,16]
def coordinateMap01_001 : Array Nat := #[1,2,4,16,8]
def coordinateMap01_002 : Array Nat := #[1,2,8,4,16]
def coordinateMap01_003 : Array Nat := #[1,2,8,16,4]
def coordinateMap01_004 : Array Nat := #[1,2,16,4,8]
def coordinateMap01_005 : Array Nat := #[1,2,16,8,4]
def coordinateMap01_006 : Array Nat := #[1,4,2,8,16]
def coordinateMap01_007 : Array Nat := #[1,4,2,16,8]
def coordinateMap01_008 : Array Nat := #[1,4,8,2,16]
def coordinateMap01_009 : Array Nat := #[1,4,8,16,2]
def coordinateMap01_010 : Array Nat := #[1,4,16,2,8]
def coordinateMap01_011 : Array Nat := #[1,4,16,8,2]
def coordinateMap01_012 : Array Nat := #[1,8,2,4,16]
def coordinateMap01_013 : Array Nat := #[1,8,2,16,4]
def coordinateMap01_014 : Array Nat := #[1,8,4,2,16]
def coordinateMap01_015 : Array Nat := #[1,8,4,16,2]
def coordinateMap01_016 : Array Nat := #[1,8,16,2,4]
def coordinateMap01_017 : Array Nat := #[1,8,16,4,2]
def coordinateMap01_018 : Array Nat := #[1,16,2,4,8]
def coordinateMap01_019 : Array Nat := #[1,16,2,8,4]
def coordinateMap01_020 : Array Nat := #[1,16,4,2,8]
def coordinateMap01_021 : Array Nat := #[1,16,4,8,2]
def coordinateMap01_022 : Array Nat := #[1,16,8,2,4]
def coordinateMap01_023 : Array Nat := #[1,16,8,4,2]

def coordinateMapCount01 : Nat := 24

def getCoordinateMap01 (i : Nat) : Array Nat :=
  if i < 24 then (if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then coordinateMap01_000 else (if i < 2 then coordinateMap01_001 else coordinateMap01_002)) else (if i < 4 then coordinateMap01_003 else (if i < 5 then coordinateMap01_004 else coordinateMap01_005))) else (if i < 9 then (if i < 7 then coordinateMap01_006 else (if i < 8 then coordinateMap01_007 else coordinateMap01_008)) else (if i < 10 then coordinateMap01_009 else (if i < 11 then coordinateMap01_010 else coordinateMap01_011)))) else (if i < 18 then (if i < 15 then (if i < 13 then coordinateMap01_012 else (if i < 14 then coordinateMap01_013 else coordinateMap01_014)) else (if i < 16 then coordinateMap01_015 else (if i < 17 then coordinateMap01_016 else coordinateMap01_017))) else (if i < 21 then (if i < 19 then coordinateMap01_018 else (if i < 20 then coordinateMap01_019 else coordinateMap01_020)) else (if i < 22 then coordinateMap01_021 else (if i < 23 then coordinateMap01_022 else coordinateMap01_023))))) else #[]

end TanukiP62.RawSyndromeCover.FastFrames
