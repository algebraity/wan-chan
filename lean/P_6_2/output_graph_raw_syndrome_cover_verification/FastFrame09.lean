import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.RawSyndromeCover.FastFrames

def frame09 : RawChoiceFrame := ⟨1,1,#[],#[0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],65812,2,4294901480,10,6,230230,#[#[1,2,4,8,16],#[1,2,4,16,8],#[1,2,8,4,16],#[1,2,8,16,4],#[1,2,16,4,8],#[1,2,16,8,4],#[1,4,2,8,16],#[1,4,2,16,8],#[1,4,8,2,16],#[1,4,8,16,2],#[1,4,16,2,8],#[1,4,16,8,2],#[1,8,2,4,16],#[1,8,2,16,4],#[1,8,4,2,16],#[1,8,4,16,2],#[1,8,16,2,4],#[1,8,16,4,2],#[1,16,2,4,8],#[1,16,2,8,4],#[1,16,4,2,8],#[1,16,4,8,2],#[1,16,8,2,4],#[1,16,8,4,2]]⟩

def coordinateMap09_000 : Array Nat := #[1,2,4,8,16]
def coordinateMap09_001 : Array Nat := #[1,2,4,16,8]
def coordinateMap09_002 : Array Nat := #[1,2,8,4,16]
def coordinateMap09_003 : Array Nat := #[1,2,8,16,4]
def coordinateMap09_004 : Array Nat := #[1,2,16,4,8]
def coordinateMap09_005 : Array Nat := #[1,2,16,8,4]
def coordinateMap09_006 : Array Nat := #[1,4,2,8,16]
def coordinateMap09_007 : Array Nat := #[1,4,2,16,8]
def coordinateMap09_008 : Array Nat := #[1,4,8,2,16]
def coordinateMap09_009 : Array Nat := #[1,4,8,16,2]
def coordinateMap09_010 : Array Nat := #[1,4,16,2,8]
def coordinateMap09_011 : Array Nat := #[1,4,16,8,2]
def coordinateMap09_012 : Array Nat := #[1,8,2,4,16]
def coordinateMap09_013 : Array Nat := #[1,8,2,16,4]
def coordinateMap09_014 : Array Nat := #[1,8,4,2,16]
def coordinateMap09_015 : Array Nat := #[1,8,4,16,2]
def coordinateMap09_016 : Array Nat := #[1,8,16,2,4]
def coordinateMap09_017 : Array Nat := #[1,8,16,4,2]
def coordinateMap09_018 : Array Nat := #[1,16,2,4,8]
def coordinateMap09_019 : Array Nat := #[1,16,2,8,4]
def coordinateMap09_020 : Array Nat := #[1,16,4,2,8]
def coordinateMap09_021 : Array Nat := #[1,16,4,8,2]
def coordinateMap09_022 : Array Nat := #[1,16,8,2,4]
def coordinateMap09_023 : Array Nat := #[1,16,8,4,2]

def coordinateMapCount09 : Nat := 24

def getCoordinateMap09 (i : Nat) : Array Nat :=
  if i < 24 then (if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then coordinateMap09_000 else (if i < 2 then coordinateMap09_001 else coordinateMap09_002)) else (if i < 4 then coordinateMap09_003 else (if i < 5 then coordinateMap09_004 else coordinateMap09_005))) else (if i < 9 then (if i < 7 then coordinateMap09_006 else (if i < 8 then coordinateMap09_007 else coordinateMap09_008)) else (if i < 10 then coordinateMap09_009 else (if i < 11 then coordinateMap09_010 else coordinateMap09_011)))) else (if i < 18 then (if i < 15 then (if i < 13 then coordinateMap09_012 else (if i < 14 then coordinateMap09_013 else coordinateMap09_014)) else (if i < 16 then coordinateMap09_015 else (if i < 17 then coordinateMap09_016 else coordinateMap09_017))) else (if i < 21 then (if i < 19 then coordinateMap09_018 else (if i < 20 then coordinateMap09_019 else coordinateMap09_020)) else (if i < 22 then coordinateMap09_021 else (if i < 23 then coordinateMap09_022 else coordinateMap09_023))))) else #[]

end TanukiP62.RawSyndromeCover.FastFrames
