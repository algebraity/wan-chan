import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def edgeCoordinates096_000 : Array Nat := #[2,4]

def edgeCoordinates096_001 : Array Nat := #[5,4]

def edgeCoordinates096_002 : Array Nat := #[7,4]

def edgeCoordinates096_003 : Array Nat := #[1,2]

def edgeCoordinates096_004 : Array Nat := #[5,2]

def edgeCoordinates096_005 : Array Nat := #[1,6]

def edgeCoordinates096_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates096 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates096_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates096_001 else #[]) else (if edge == 2 then edgeCoordinates096_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates096_003 else #[]) else (if edge == 4 then edgeCoordinates096_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates096_005 else #[]) else (if edge == 6 then edgeCoordinates096_006 else #[])))

def edgeCoordinates097_000 : Array Nat := #[2,4,8]

def edgeCoordinates097_001 : Array Nat := #[1,4,8]

def edgeCoordinates097_002 : Array Nat := #[3,4,8]

def edgeCoordinates097_003 : Array Nat := #[1,2,8]

def edgeCoordinates097_004 : Array Nat := #[5,2,8]

def edgeCoordinates097_005 : Array Nat := #[1,6,8]

def edgeCoordinates097_006 : Array Nat := #[5,6,8]

def edgeCoordinates097_007 : Array Nat := #[1,2,4]

def edgeCoordinates097_008 : Array Nat := #[9,2,4]

def edgeCoordinates097_009 : Array Nat := #[1,10,4]

def edgeCoordinates097_010 : Array Nat := #[9,10,4]

def edgeCoordinates097_011 : Array Nat := #[3,2,12]

def edgeCoordinates097_012 : Array Nat := #[7,2,12]

def edgeCoordinates097_013 : Array Nat := #[11,10,12]

def edgeCoordinates097_014 : Array Nat := #[5,10,12]

def getParentEdgeCoordinates097 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates097_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates097_001 else #[]) else (if edge == 2 then edgeCoordinates097_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates097_003 else #[]) else (if edge == 4 then edgeCoordinates097_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates097_005 else #[]) else (if edge == 6 then edgeCoordinates097_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates097_007 else #[]) else (if edge == 8 then edgeCoordinates097_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates097_009 else #[]) else (if edge == 10 then edgeCoordinates097_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates097_011 else #[]) else (if edge == 12 then edgeCoordinates097_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates097_013 else #[]) else (if edge == 14 then edgeCoordinates097_014 else #[]))))

def edgeCoordinates098_000 : Array Nat := #[2,4,8]

def edgeCoordinates098_001 : Array Nat := #[1,4,8]

def edgeCoordinates098_002 : Array Nat := #[11,12,8]

def edgeCoordinates098_003 : Array Nat := #[1,2,8]

def edgeCoordinates098_004 : Array Nat := #[5,10,8]

def edgeCoordinates098_005 : Array Nat := #[1,6,8]

def edgeCoordinates098_006 : Array Nat := #[11,14,8]

def edgeCoordinates098_007 : Array Nat := #[3,6,4]

def edgeCoordinates098_008 : Array Nat := #[11,6,4]

def edgeCoordinates098_009 : Array Nat := #[11,14,4]

def edgeCoordinates098_010 : Array Nat := #[3,14,4]

def edgeCoordinates098_011 : Array Nat := #[3,2,12]

def edgeCoordinates098_012 : Array Nat := #[7,2,12]

def edgeCoordinates098_013 : Array Nat := #[11,10,12]

def edgeCoordinates098_014 : Array Nat := #[15,10,12]

def getParentEdgeCoordinates098 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates098_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates098_001 else #[]) else (if edge == 2 then edgeCoordinates098_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates098_003 else #[]) else (if edge == 4 then edgeCoordinates098_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates098_005 else #[]) else (if edge == 6 then edgeCoordinates098_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates098_007 else #[]) else (if edge == 8 then edgeCoordinates098_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates098_009 else #[]) else (if edge == 10 then edgeCoordinates098_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates098_011 else #[]) else (if edge == 12 then edgeCoordinates098_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates098_013 else #[]) else (if edge == 14 then edgeCoordinates098_014 else #[]))))

def edgeCoordinates099_000 : Array Nat := #[2,4,8]

def edgeCoordinates099_001 : Array Nat := #[1,4,8]

def edgeCoordinates099_002 : Array Nat := #[15,12,8]

def edgeCoordinates099_003 : Array Nat := #[3,2,8]

def edgeCoordinates099_004 : Array Nat := #[15,10,8]

def edgeCoordinates099_005 : Array Nat := #[7,6,8]

def edgeCoordinates099_006 : Array Nat := #[3,14,8]

def edgeCoordinates099_007 : Array Nat := #[1,2,4]

def edgeCoordinates099_008 : Array Nat := #[9,2,4]

def edgeCoordinates099_009 : Array Nat := #[5,10,4]

def edgeCoordinates099_010 : Array Nat := #[13,10,4]

def edgeCoordinates099_011 : Array Nat := #[1,2,12]

def edgeCoordinates099_012 : Array Nat := #[9,2,12]

def edgeCoordinates099_013 : Array Nat := #[13,10,12]

def edgeCoordinates099_014 : Array Nat := #[5,10,12]

def getParentEdgeCoordinates099 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates099_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates099_001 else #[]) else (if edge == 2 then edgeCoordinates099_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates099_003 else #[]) else (if edge == 4 then edgeCoordinates099_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates099_005 else #[]) else (if edge == 6 then edgeCoordinates099_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates099_007 else #[]) else (if edge == 8 then edgeCoordinates099_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates099_009 else #[]) else (if edge == 10 then edgeCoordinates099_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates099_011 else #[]) else (if edge == 12 then edgeCoordinates099_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates099_013 else #[]) else (if edge == 14 then edgeCoordinates099_014 else #[]))))

def edgeCoordinates100_000 : Array Nat := #[2,4,8]

def edgeCoordinates100_001 : Array Nat := #[1,4,8]

def edgeCoordinates100_002 : Array Nat := #[11,4,8]

def edgeCoordinates100_003 : Array Nat := #[1,2,8]

def edgeCoordinates100_004 : Array Nat := #[15,2,8]

def edgeCoordinates100_005 : Array Nat := #[1,14,8]

def edgeCoordinates100_006 : Array Nat := #[13,14,8]

def edgeCoordinates100_007 : Array Nat := #[1,2,4]

def edgeCoordinates100_008 : Array Nat := #[9,2,4]

def edgeCoordinates100_009 : Array Nat := #[1,10,4]

def edgeCoordinates100_010 : Array Nat := #[9,10,4]

def edgeCoordinates100_011 : Array Nat := #[1,2,12]

def edgeCoordinates100_012 : Array Nat := #[11,14,12]

def edgeCoordinates100_013 : Array Nat := #[1,10,12]

def edgeCoordinates100_014 : Array Nat := #[5,10,12]

def getParentEdgeCoordinates100 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates100_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates100_001 else #[]) else (if edge == 2 then edgeCoordinates100_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates100_003 else #[]) else (if edge == 4 then edgeCoordinates100_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates100_005 else #[]) else (if edge == 6 then edgeCoordinates100_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates100_007 else #[]) else (if edge == 8 then edgeCoordinates100_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates100_009 else #[]) else (if edge == 10 then edgeCoordinates100_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates100_011 else #[]) else (if edge == 12 then edgeCoordinates100_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates100_013 else #[]) else (if edge == 14 then edgeCoordinates100_014 else #[]))))

def edgeCoordinates101_000 : Array Nat := #[2,4]

def edgeCoordinates101_001 : Array Nat := #[1,4]

def edgeCoordinates101_002 : Array Nat := #[3,4]

def edgeCoordinates101_003 : Array Nat := #[1,2]

def edgeCoordinates101_004 : Array Nat := #[7,2]

def edgeCoordinates101_005 : Array Nat := #[7,6]

def edgeCoordinates101_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates101 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates101_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates101_001 else #[]) else (if edge == 2 then edgeCoordinates101_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates101_003 else #[]) else (if edge == 4 then edgeCoordinates101_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates101_005 else #[]) else (if edge == 6 then edgeCoordinates101_006 else #[])))

def edgeCoordinates102_000 : Array Nat := #[2,4,8]

def edgeCoordinates102_001 : Array Nat := #[1,4,8]

def edgeCoordinates102_002 : Array Nat := #[3,4,8]

def edgeCoordinates102_003 : Array Nat := #[1,2,8]

def edgeCoordinates102_004 : Array Nat := #[5,2,8]

def edgeCoordinates102_005 : Array Nat := #[7,14,8]

def edgeCoordinates102_006 : Array Nat := #[5,6,8]

def edgeCoordinates102_007 : Array Nat := #[1,2,4]

def edgeCoordinates102_008 : Array Nat := #[9,2,4]

def edgeCoordinates102_009 : Array Nat := #[11,10,4]

def edgeCoordinates102_010 : Array Nat := #[3,10,4]

def edgeCoordinates102_011 : Array Nat := #[3,2,12]

def edgeCoordinates102_012 : Array Nat := #[11,2,12]

def edgeCoordinates102_013 : Array Nat := #[1,10,12]

def edgeCoordinates102_014 : Array Nat := #[9,10,12]

def getParentEdgeCoordinates102 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates102_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates102_001 else #[]) else (if edge == 2 then edgeCoordinates102_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates102_003 else #[]) else (if edge == 4 then edgeCoordinates102_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates102_005 else #[]) else (if edge == 6 then edgeCoordinates102_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates102_007 else #[]) else (if edge == 8 then edgeCoordinates102_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates102_009 else #[]) else (if edge == 10 then edgeCoordinates102_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates102_011 else #[]) else (if edge == 12 then edgeCoordinates102_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates102_013 else #[]) else (if edge == 14 then edgeCoordinates102_014 else #[]))))

def edgeCoordinates103_000 : Array Nat := #[2,4,8]

def edgeCoordinates103_001 : Array Nat := #[5,12,8]

def edgeCoordinates103_002 : Array Nat := #[3,4,8]

def edgeCoordinates103_003 : Array Nat := #[1,2,8]

def edgeCoordinates103_004 : Array Nat := #[5,10,8]

def edgeCoordinates103_005 : Array Nat := #[1,6,8]

def edgeCoordinates103_006 : Array Nat := #[5,6,8]

def edgeCoordinates103_007 : Array Nat := #[1,2,4]

def edgeCoordinates103_008 : Array Nat := #[9,2,4]

def edgeCoordinates103_009 : Array Nat := #[1,10,4]

def edgeCoordinates103_010 : Array Nat := #[9,10,4]

def edgeCoordinates103_011 : Array Nat := #[3,2,12]

def edgeCoordinates103_012 : Array Nat := #[11,2,12]

def edgeCoordinates103_013 : Array Nat := #[11,10,12]

def edgeCoordinates103_014 : Array Nat := #[3,10,12]

def getParentEdgeCoordinates103 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates103_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates103_001 else #[]) else (if edge == 2 then edgeCoordinates103_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates103_003 else #[]) else (if edge == 4 then edgeCoordinates103_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates103_005 else #[]) else (if edge == 6 then edgeCoordinates103_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates103_007 else #[]) else (if edge == 8 then edgeCoordinates103_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates103_009 else #[]) else (if edge == 10 then edgeCoordinates103_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates103_011 else #[]) else (if edge == 12 then edgeCoordinates103_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates103_013 else #[]) else (if edge == 14 then edgeCoordinates103_014 else #[]))))

def edgeCoordinates104_000 : Array Nat := #[2,4,8]

def edgeCoordinates104_001 : Array Nat := #[1,4,8]

def edgeCoordinates104_002 : Array Nat := #[3,4,8]

def edgeCoordinates104_003 : Array Nat := #[1,10,8]

def edgeCoordinates104_004 : Array Nat := #[5,10,8]

def edgeCoordinates104_005 : Array Nat := #[7,14,8]

def edgeCoordinates104_006 : Array Nat := #[13,14,8]

def edgeCoordinates104_007 : Array Nat := #[7,2,4]

def edgeCoordinates104_008 : Array Nat := #[15,2,4]

def edgeCoordinates104_009 : Array Nat := #[15,10,4]

def edgeCoordinates104_010 : Array Nat := #[13,14,4]

def edgeCoordinates104_011 : Array Nat := #[3,14,12]

def edgeCoordinates104_012 : Array Nat := #[11,14,12]

def edgeCoordinates104_013 : Array Nat := #[11,6,12]

def edgeCoordinates104_014 : Array Nat := #[5,10,12]

def getParentEdgeCoordinates104 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates104_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates104_001 else #[]) else (if edge == 2 then edgeCoordinates104_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates104_003 else #[]) else (if edge == 4 then edgeCoordinates104_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates104_005 else #[]) else (if edge == 6 then edgeCoordinates104_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates104_007 else #[]) else (if edge == 8 then edgeCoordinates104_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates104_009 else #[]) else (if edge == 10 then edgeCoordinates104_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates104_011 else #[]) else (if edge == 12 then edgeCoordinates104_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates104_013 else #[]) else (if edge == 14 then edgeCoordinates104_014 else #[]))))

def edgeCoordinates105_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates105_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates105_002 : Array Nat := #[3,4,24,16]

def edgeCoordinates105_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates105_004 : Array Nat := #[5,10,8,16]

def edgeCoordinates105_005 : Array Nat := #[1,6,8,16]

def edgeCoordinates105_006 : Array Nat := #[21,14,8,16]

def edgeCoordinates105_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates105_008 : Array Nat := #[9,18,4,16]

def edgeCoordinates105_009 : Array Nat := #[1,26,4,16]

def edgeCoordinates105_010 : Array Nat := #[9,10,4,16]

def edgeCoordinates105_011 : Array Nat := #[1,14,28,16]

def edgeCoordinates105_012 : Array Nat := #[9,30,28,16]

def edgeCoordinates105_013 : Array Nat := #[1,10,12,16]

def edgeCoordinates105_014 : Array Nat := #[9,26,12,16]

def edgeCoordinates105_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates105_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates105_017 : Array Nat := #[9,18,4,8]

def edgeCoordinates105_018 : Array Nat := #[25,18,4,8]

def edgeCoordinates105_019 : Array Nat := #[9,22,20,8]

def edgeCoordinates105_020 : Array Nat := #[25,22,20,8]

def edgeCoordinates105_021 : Array Nat := #[1,6,20,8]

def edgeCoordinates105_022 : Array Nat := #[17,6,20,8]

def edgeCoordinates105_023 : Array Nat := #[3,6,4,24]

def edgeCoordinates105_024 : Array Nat := #[11,6,4,24]

def edgeCoordinates105_025 : Array Nat := #[19,22,4,24]

def edgeCoordinates105_026 : Array Nat := #[27,22,4,24]

def edgeCoordinates105_027 : Array Nat := #[3,2,20,24]

def edgeCoordinates105_028 : Array Nat := #[31,2,20,24]

def edgeCoordinates105_029 : Array Nat := #[7,18,20,24]

def edgeCoordinates105_030 : Array Nat := #[27,18,20,24]

def getParentEdgeCoordinates105 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates105_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates105_001 else #[]) else (if edge == 2 then edgeCoordinates105_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates105_003 else #[]) else (if edge == 4 then edgeCoordinates105_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates105_005 else #[]) else (if edge == 6 then edgeCoordinates105_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates105_007 else #[]) else (if edge == 8 then edgeCoordinates105_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates105_009 else #[]) else (if edge == 10 then edgeCoordinates105_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates105_011 else #[]) else (if edge == 12 then edgeCoordinates105_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates105_013 else #[]) else (if edge == 14 then edgeCoordinates105_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates105_015 else #[]) else (if edge == 16 then edgeCoordinates105_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates105_017 else #[]) else (if edge == 18 then edgeCoordinates105_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates105_019 else #[]) else (if edge == 20 then edgeCoordinates105_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates105_021 else #[]) else (if edge == 22 then edgeCoordinates105_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates105_023 else #[]) else (if edge == 24 then edgeCoordinates105_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates105_025 else #[]) else (if edge == 26 then edgeCoordinates105_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates105_027 else #[]) else (if edge == 28 then edgeCoordinates105_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates105_029 else #[]) else (if edge == 30 then edgeCoordinates105_030 else #[])))))

def edgeCoordinates106_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates106_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates106_002 : Array Nat := #[3,12,24,16]

def edgeCoordinates106_003 : Array Nat := #[1,10,24,16]

def edgeCoordinates106_004 : Array Nat := #[13,18,8,16]

def edgeCoordinates106_005 : Array Nat := #[1,6,8,16]

def edgeCoordinates106_006 : Array Nat := #[29,6,8,16]

def edgeCoordinates106_007 : Array Nat := #[5,2,4,16]

def edgeCoordinates106_008 : Array Nat := #[11,18,4,16]

def edgeCoordinates106_009 : Array Nat := #[27,10,20,16]

def edgeCoordinates106_010 : Array Nat := #[13,10,20,16]

def edgeCoordinates106_011 : Array Nat := #[1,2,28,16]

def edgeCoordinates106_012 : Array Nat := #[7,2,28,16]

def edgeCoordinates106_013 : Array Nat := #[1,10,12,16]

def edgeCoordinates106_014 : Array Nat := #[15,10,12,16]

def edgeCoordinates106_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates106_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates106_017 : Array Nat := #[1,18,4,8]

def edgeCoordinates106_018 : Array Nat := #[17,18,4,8]

def edgeCoordinates106_019 : Array Nat := #[11,2,28,8]

def edgeCoordinates106_020 : Array Nat := #[27,2,28,8]

def edgeCoordinates106_021 : Array Nat := #[27,18,28,8]

def edgeCoordinates106_022 : Array Nat := #[11,18,28,8]

def edgeCoordinates106_023 : Array Nat := #[1,6,4,24]

def edgeCoordinates106_024 : Array Nat := #[17,6,4,24]

def edgeCoordinates106_025 : Array Nat := #[1,22,4,24]

def edgeCoordinates106_026 : Array Nat := #[17,22,4,24]

def edgeCoordinates106_027 : Array Nat := #[15,14,12,24]

def edgeCoordinates106_028 : Array Nat := #[31,14,12,24]

def edgeCoordinates106_029 : Array Nat := #[31,30,12,24]

def edgeCoordinates106_030 : Array Nat := #[29,6,20,24]

def getParentEdgeCoordinates106 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates106_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates106_001 else #[]) else (if edge == 2 then edgeCoordinates106_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates106_003 else #[]) else (if edge == 4 then edgeCoordinates106_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates106_005 else #[]) else (if edge == 6 then edgeCoordinates106_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates106_007 else #[]) else (if edge == 8 then edgeCoordinates106_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates106_009 else #[]) else (if edge == 10 then edgeCoordinates106_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates106_011 else #[]) else (if edge == 12 then edgeCoordinates106_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates106_013 else #[]) else (if edge == 14 then edgeCoordinates106_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates106_015 else #[]) else (if edge == 16 then edgeCoordinates106_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates106_017 else #[]) else (if edge == 18 then edgeCoordinates106_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates106_019 else #[]) else (if edge == 20 then edgeCoordinates106_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates106_021 else #[]) else (if edge == 22 then edgeCoordinates106_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates106_023 else #[]) else (if edge == 24 then edgeCoordinates106_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates106_025 else #[]) else (if edge == 26 then edgeCoordinates106_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates106_027 else #[]) else (if edge == 28 then edgeCoordinates106_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates106_029 else #[]) else (if edge == 30 then edgeCoordinates106_030 else #[])))))

def edgeCoordinates107_000 : Array Nat := #[2,4,8]

def edgeCoordinates107_001 : Array Nat := #[1,4,8]

def edgeCoordinates107_002 : Array Nat := #[15,12,8]

def edgeCoordinates107_003 : Array Nat := #[1,2,8]

def edgeCoordinates107_004 : Array Nat := #[5,10,8]

def edgeCoordinates107_005 : Array Nat := #[7,6,8]

def edgeCoordinates107_006 : Array Nat := #[5,6,8]

def edgeCoordinates107_007 : Array Nat := #[1,2,4]

def edgeCoordinates107_008 : Array Nat := #[9,2,4]

def edgeCoordinates107_009 : Array Nat := #[1,10,4]

def edgeCoordinates107_010 : Array Nat := #[13,14,4]

def edgeCoordinates107_011 : Array Nat := #[15,2,12]

def edgeCoordinates107_012 : Array Nat := #[11,14,12]

def edgeCoordinates107_013 : Array Nat := #[11,6,12]

def edgeCoordinates107_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates107 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates107_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates107_001 else #[]) else (if edge == 2 then edgeCoordinates107_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates107_003 else #[]) else (if edge == 4 then edgeCoordinates107_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates107_005 else #[]) else (if edge == 6 then edgeCoordinates107_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates107_007 else #[]) else (if edge == 8 then edgeCoordinates107_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates107_009 else #[]) else (if edge == 10 then edgeCoordinates107_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates107_011 else #[]) else (if edge == 12 then edgeCoordinates107_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates107_013 else #[]) else (if edge == 14 then edgeCoordinates107_014 else #[]))))

def edgeCoordinates108_000 : Array Nat := #[2,12,8]

def edgeCoordinates108_001 : Array Nat := #[1,4,8]

def edgeCoordinates108_002 : Array Nat := #[3,4,8]

def edgeCoordinates108_003 : Array Nat := #[1,10,8]

def edgeCoordinates108_004 : Array Nat := #[5,10,8]

def edgeCoordinates108_005 : Array Nat := #[9,14,8]

def edgeCoordinates108_006 : Array Nat := #[13,6,8]

def edgeCoordinates108_007 : Array Nat := #[7,6,4]

def edgeCoordinates108_008 : Array Nat := #[15,6,4]

def edgeCoordinates108_009 : Array Nat := #[15,10,4]

def edgeCoordinates108_010 : Array Nat := #[7,10,4]

def edgeCoordinates108_011 : Array Nat := #[3,14,12]

def edgeCoordinates108_012 : Array Nat := #[11,14,12]

def edgeCoordinates108_013 : Array Nat := #[11,6,12]

def edgeCoordinates108_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates108 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates108_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates108_001 else #[]) else (if edge == 2 then edgeCoordinates108_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates108_003 else #[]) else (if edge == 4 then edgeCoordinates108_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates108_005 else #[]) else (if edge == 6 then edgeCoordinates108_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates108_007 else #[]) else (if edge == 8 then edgeCoordinates108_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates108_009 else #[]) else (if edge == 10 then edgeCoordinates108_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates108_011 else #[]) else (if edge == 12 then edgeCoordinates108_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates108_013 else #[]) else (if edge == 14 then edgeCoordinates108_014 else #[]))))

def edgeCoordinates109_000 : Array Nat := #[2,4,8]

def edgeCoordinates109_001 : Array Nat := #[1,4,8]

def edgeCoordinates109_002 : Array Nat := #[11,4,8]

def edgeCoordinates109_003 : Array Nat := #[1,10,8]

def edgeCoordinates109_004 : Array Nat := #[5,10,8]

def edgeCoordinates109_005 : Array Nat := #[15,14,8]

def edgeCoordinates109_006 : Array Nat := #[11,14,8]

def edgeCoordinates109_007 : Array Nat := #[1,2,4]

def edgeCoordinates109_008 : Array Nat := #[9,2,4]

def edgeCoordinates109_009 : Array Nat := #[5,10,4]

def edgeCoordinates109_010 : Array Nat := #[3,14,4]

def edgeCoordinates109_011 : Array Nat := #[1,14,12]

def edgeCoordinates109_012 : Array Nat := #[5,14,12]

def edgeCoordinates109_013 : Array Nat := #[1,6,12]

def edgeCoordinates109_014 : Array Nat := #[9,6,12]

def getParentEdgeCoordinates109 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates109_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates109_001 else #[]) else (if edge == 2 then edgeCoordinates109_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates109_003 else #[]) else (if edge == 4 then edgeCoordinates109_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates109_005 else #[]) else (if edge == 6 then edgeCoordinates109_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates109_007 else #[]) else (if edge == 8 then edgeCoordinates109_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates109_009 else #[]) else (if edge == 10 then edgeCoordinates109_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates109_011 else #[]) else (if edge == 12 then edgeCoordinates109_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates109_013 else #[]) else (if edge == 14 then edgeCoordinates109_014 else #[]))))

def edgeCoordinates110_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates110_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates110_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates110_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates110_004 : Array Nat := #[5,18,8,16]

def edgeCoordinates110_005 : Array Nat := #[9,14,24,16]

def edgeCoordinates110_006 : Array Nat := #[5,30,24,16]

def edgeCoordinates110_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates110_008 : Array Nat := #[9,2,20,16]

def edgeCoordinates110_009 : Array Nat := #[11,10,4,16]

def edgeCoordinates110_010 : Array Nat := #[3,10,20,16]

def edgeCoordinates110_011 : Array Nat := #[3,2,12,16]

def edgeCoordinates110_012 : Array Nat := #[27,2,28,16]

def edgeCoordinates110_013 : Array Nat := #[1,10,12,16]

def edgeCoordinates110_014 : Array Nat := #[9,10,28,16]

def edgeCoordinates110_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates110_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates110_017 : Array Nat := #[5,18,4,8]

def edgeCoordinates110_018 : Array Nat := #[21,18,4,8]

def edgeCoordinates110_019 : Array Nat := #[9,2,20,8]

def edgeCoordinates110_020 : Array Nat := #[25,2,20,8]

def edgeCoordinates110_021 : Array Nat := #[21,26,28,8]

def edgeCoordinates110_022 : Array Nat := #[5,26,28,8]

def edgeCoordinates110_023 : Array Nat := #[5,30,4,24]

def edgeCoordinates110_024 : Array Nat := #[21,30,4,24]

def edgeCoordinates110_025 : Array Nat := #[11,22,28,24]

def edgeCoordinates110_026 : Array Nat := #[27,22,28,24]

def edgeCoordinates110_027 : Array Nat := #[23,22,12,24]

def edgeCoordinates110_028 : Array Nat := #[7,22,12,24]

def edgeCoordinates110_029 : Array Nat := #[19,6,12,24]

def edgeCoordinates110_030 : Array Nat := #[3,6,12,24]

def getParentEdgeCoordinates110 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates110_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates110_001 else #[]) else (if edge == 2 then edgeCoordinates110_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates110_003 else #[]) else (if edge == 4 then edgeCoordinates110_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates110_005 else #[]) else (if edge == 6 then edgeCoordinates110_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates110_007 else #[]) else (if edge == 8 then edgeCoordinates110_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates110_009 else #[]) else (if edge == 10 then edgeCoordinates110_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates110_011 else #[]) else (if edge == 12 then edgeCoordinates110_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates110_013 else #[]) else (if edge == 14 then edgeCoordinates110_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates110_015 else #[]) else (if edge == 16 then edgeCoordinates110_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates110_017 else #[]) else (if edge == 18 then edgeCoordinates110_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates110_019 else #[]) else (if edge == 20 then edgeCoordinates110_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates110_021 else #[]) else (if edge == 22 then edgeCoordinates110_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates110_023 else #[]) else (if edge == 24 then edgeCoordinates110_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates110_025 else #[]) else (if edge == 26 then edgeCoordinates110_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates110_027 else #[]) else (if edge == 28 then edgeCoordinates110_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates110_029 else #[]) else (if edge == 30 then edgeCoordinates110_030 else #[])))))

def edgeCoordinates111_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates111_001 : Array Nat := #[5,4,8,16]

def edgeCoordinates111_002 : Array Nat := #[19,28,24,16]

def edgeCoordinates111_003 : Array Nat := #[1,18,8,16]

def edgeCoordinates111_004 : Array Nat := #[21,26,24,16]

def edgeCoordinates111_005 : Array Nat := #[1,6,8,16]

def edgeCoordinates111_006 : Array Nat := #[5,30,24,16]

def edgeCoordinates111_007 : Array Nat := #[5,2,4,16]

def edgeCoordinates111_008 : Array Nat := #[29,2,20,16]

def edgeCoordinates111_009 : Array Nat := #[27,10,20,16]

def edgeCoordinates111_010 : Array Nat := #[19,10,4,16]

def edgeCoordinates111_011 : Array Nat := #[3,2,28,16]

def edgeCoordinates111_012 : Array Nat := #[11,2,12,16]

def edgeCoordinates111_013 : Array Nat := #[13,26,28,16]

def edgeCoordinates111_014 : Array Nat := #[21,26,12,16]

def edgeCoordinates111_015 : Array Nat := #[11,14,12,8]

def edgeCoordinates111_016 : Array Nat := #[27,14,12,8]

def edgeCoordinates111_017 : Array Nat := #[27,30,12,8]

def edgeCoordinates111_018 : Array Nat := #[11,30,12,8]

def edgeCoordinates111_019 : Array Nat := #[3,30,28,8]

def edgeCoordinates111_020 : Array Nat := #[19,30,28,8]

def edgeCoordinates111_021 : Array Nat := #[19,14,28,8]

def edgeCoordinates111_022 : Array Nat := #[3,14,28,8]

def edgeCoordinates111_023 : Array Nat := #[5,6,4,24]

def edgeCoordinates111_024 : Array Nat := #[21,6,4,24]

def edgeCoordinates111_025 : Array Nat := #[5,22,4,24]

def edgeCoordinates111_026 : Array Nat := #[21,22,4,24]

def edgeCoordinates111_027 : Array Nat := #[13,22,20,24]

def edgeCoordinates111_028 : Array Nat := #[29,22,20,24]

def edgeCoordinates111_029 : Array Nat := #[13,6,20,24]

def edgeCoordinates111_030 : Array Nat := #[29,6,20,24]

def getParentEdgeCoordinates111 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates111_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates111_001 else #[]) else (if edge == 2 then edgeCoordinates111_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates111_003 else #[]) else (if edge == 4 then edgeCoordinates111_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates111_005 else #[]) else (if edge == 6 then edgeCoordinates111_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates111_007 else #[]) else (if edge == 8 then edgeCoordinates111_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates111_009 else #[]) else (if edge == 10 then edgeCoordinates111_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates111_011 else #[]) else (if edge == 12 then edgeCoordinates111_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates111_013 else #[]) else (if edge == 14 then edgeCoordinates111_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates111_015 else #[]) else (if edge == 16 then edgeCoordinates111_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates111_017 else #[]) else (if edge == 18 then edgeCoordinates111_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates111_019 else #[]) else (if edge == 20 then edgeCoordinates111_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates111_021 else #[]) else (if edge == 22 then edgeCoordinates111_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates111_023 else #[]) else (if edge == 24 then edgeCoordinates111_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates111_025 else #[]) else (if edge == 26 then edgeCoordinates111_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates111_027 else #[]) else (if edge == 28 then edgeCoordinates111_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates111_029 else #[]) else (if edge == 30 then edgeCoordinates111_030 else #[])))))

end TanukiT72.InternalRank16Data
