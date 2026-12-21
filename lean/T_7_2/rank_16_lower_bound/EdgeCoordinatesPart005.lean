import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def edgeCoordinates080_000 : Array Nat := #[2,4]

def edgeCoordinates080_001 : Array Nat := #[1,4]

def edgeCoordinates080_002 : Array Nat := #[3,4]

def edgeCoordinates080_003 : Array Nat := #[1,2]

def edgeCoordinates080_004 : Array Nat := #[5,2]

def edgeCoordinates080_005 : Array Nat := #[1,6]

def edgeCoordinates080_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates080 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates080_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates080_001 else #[]) else (if edge == 2 then edgeCoordinates080_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates080_003 else #[]) else (if edge == 4 then edgeCoordinates080_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates080_005 else #[]) else (if edge == 6 then edgeCoordinates080_006 else #[])))

def edgeCoordinates081_000 : Array Nat := #[2,4,8]

def edgeCoordinates081_001 : Array Nat := #[1,4,8]

def edgeCoordinates081_002 : Array Nat := #[3,12,8]

def edgeCoordinates081_003 : Array Nat := #[1,2,8]

def edgeCoordinates081_004 : Array Nat := #[5,10,8]

def edgeCoordinates081_005 : Array Nat := #[1,6,8]

def edgeCoordinates081_006 : Array Nat := #[5,14,8]

def edgeCoordinates081_007 : Array Nat := #[1,2,4]

def edgeCoordinates081_008 : Array Nat := #[9,2,4]

def edgeCoordinates081_009 : Array Nat := #[5,10,4]

def edgeCoordinates081_010 : Array Nat := #[13,10,4]

def edgeCoordinates081_011 : Array Nat := #[3,2,12]

def edgeCoordinates081_012 : Array Nat := #[7,2,12]

def edgeCoordinates081_013 : Array Nat := #[11,6,12]

def edgeCoordinates081_014 : Array Nat := #[15,10,12]

def getParentEdgeCoordinates081 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates081_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates081_001 else #[]) else (if edge == 2 then edgeCoordinates081_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates081_003 else #[]) else (if edge == 4 then edgeCoordinates081_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates081_005 else #[]) else (if edge == 6 then edgeCoordinates081_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates081_007 else #[]) else (if edge == 8 then edgeCoordinates081_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates081_009 else #[]) else (if edge == 10 then edgeCoordinates081_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates081_011 else #[]) else (if edge == 12 then edgeCoordinates081_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates081_013 else #[]) else (if edge == 14 then edgeCoordinates081_014 else #[]))))

def edgeCoordinates082_000 : Array Nat := #[2,4]

def edgeCoordinates082_001 : Array Nat := #[1,4]

def edgeCoordinates082_002 : Array Nat := #[3,4]

def edgeCoordinates082_003 : Array Nat := #[1,2]

def edgeCoordinates082_004 : Array Nat := #[5,2]

def edgeCoordinates082_005 : Array Nat := #[7,6]

def edgeCoordinates082_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates082 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates082_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates082_001 else #[]) else (if edge == 2 then edgeCoordinates082_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates082_003 else #[]) else (if edge == 4 then edgeCoordinates082_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates082_005 else #[]) else (if edge == 6 then edgeCoordinates082_006 else #[])))

def edgeCoordinates083_000 : Array Nat := #[2,4]

def edgeCoordinates083_001 : Array Nat := #[1,4]

def edgeCoordinates083_002 : Array Nat := #[7,4]

def edgeCoordinates083_003 : Array Nat := #[1,2]

def edgeCoordinates083_004 : Array Nat := #[5,2]

def edgeCoordinates083_005 : Array Nat := #[1,6]

def edgeCoordinates083_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates083 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates083_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates083_001 else #[]) else (if edge == 2 then edgeCoordinates083_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates083_003 else #[]) else (if edge == 4 then edgeCoordinates083_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates083_005 else #[]) else (if edge == 6 then edgeCoordinates083_006 else #[])))

def edgeCoordinates084_000 : Array Nat := #[2,4,8]

def edgeCoordinates084_001 : Array Nat := #[1,4,8]

def edgeCoordinates084_002 : Array Nat := #[3,4,8]

def edgeCoordinates084_003 : Array Nat := #[1,2,8]

def edgeCoordinates084_004 : Array Nat := #[5,2,8]

def edgeCoordinates084_005 : Array Nat := #[7,6,8]

def edgeCoordinates084_006 : Array Nat := #[3,6,8]

def edgeCoordinates084_007 : Array Nat := #[1,2,4]

def edgeCoordinates084_008 : Array Nat := #[9,2,4]

def edgeCoordinates084_009 : Array Nat := #[1,10,4]

def edgeCoordinates084_010 : Array Nat := #[13,14,4]

def edgeCoordinates084_011 : Array Nat := #[1,14,12]

def edgeCoordinates084_012 : Array Nat := #[7,14,12]

def edgeCoordinates084_013 : Array Nat := #[11,6,12]

def edgeCoordinates084_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates084 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates084_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates084_001 else #[]) else (if edge == 2 then edgeCoordinates084_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates084_003 else #[]) else (if edge == 4 then edgeCoordinates084_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates084_005 else #[]) else (if edge == 6 then edgeCoordinates084_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates084_007 else #[]) else (if edge == 8 then edgeCoordinates084_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates084_009 else #[]) else (if edge == 10 then edgeCoordinates084_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates084_011 else #[]) else (if edge == 12 then edgeCoordinates084_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates084_013 else #[]) else (if edge == 14 then edgeCoordinates084_014 else #[]))))

def edgeCoordinates085_000 : Array Nat := #[2,4]

def edgeCoordinates085_001 : Array Nat := #[1,4]

def edgeCoordinates085_002 : Array Nat := #[7,4]

def edgeCoordinates085_003 : Array Nat := #[1,2]

def edgeCoordinates085_004 : Array Nat := #[7,2]

def edgeCoordinates085_005 : Array Nat := #[1,6]

def edgeCoordinates085_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates085 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates085_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates085_001 else #[]) else (if edge == 2 then edgeCoordinates085_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates085_003 else #[]) else (if edge == 4 then edgeCoordinates085_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates085_005 else #[]) else (if edge == 6 then edgeCoordinates085_006 else #[])))

def edgeCoordinates086_000 : Array Nat := #[2,4,8]

def edgeCoordinates086_001 : Array Nat := #[1,4,8]

def edgeCoordinates086_002 : Array Nat := #[3,4,8]

def edgeCoordinates086_003 : Array Nat := #[1,2,8]

def edgeCoordinates086_004 : Array Nat := #[5,10,8]

def edgeCoordinates086_005 : Array Nat := #[1,6,8]

def edgeCoordinates086_006 : Array Nat := #[5,14,8]

def edgeCoordinates086_007 : Array Nat := #[1,2,4]

def edgeCoordinates086_008 : Array Nat := #[9,2,4]

def edgeCoordinates086_009 : Array Nat := #[5,10,4]

def edgeCoordinates086_010 : Array Nat := #[13,10,4]

def edgeCoordinates086_011 : Array Nat := #[1,14,12]

def edgeCoordinates086_012 : Array Nat := #[11,14,12]

def edgeCoordinates086_013 : Array Nat := #[7,6,12]

def edgeCoordinates086_014 : Array Nat := #[5,6,12]

def getParentEdgeCoordinates086 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates086_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates086_001 else #[]) else (if edge == 2 then edgeCoordinates086_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates086_003 else #[]) else (if edge == 4 then edgeCoordinates086_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates086_005 else #[]) else (if edge == 6 then edgeCoordinates086_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates086_007 else #[]) else (if edge == 8 then edgeCoordinates086_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates086_009 else #[]) else (if edge == 10 then edgeCoordinates086_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates086_011 else #[]) else (if edge == 12 then edgeCoordinates086_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates086_013 else #[]) else (if edge == 14 then edgeCoordinates086_014 else #[]))))

def edgeCoordinates087_000 : Array Nat := #[2,4,8]

def edgeCoordinates087_001 : Array Nat := #[1,4,8]

def edgeCoordinates087_002 : Array Nat := #[3,12,8]

def edgeCoordinates087_003 : Array Nat := #[1,2,8]

def edgeCoordinates087_004 : Array Nat := #[13,10,8]

def edgeCoordinates087_005 : Array Nat := #[1,6,8]

def edgeCoordinates087_006 : Array Nat := #[3,6,8]

def edgeCoordinates087_007 : Array Nat := #[1,2,4]

def edgeCoordinates087_008 : Array Nat := #[9,2,4]

def edgeCoordinates087_009 : Array Nat := #[1,10,4]

def edgeCoordinates087_010 : Array Nat := #[13,10,4]

def edgeCoordinates087_011 : Array Nat := #[3,2,12]

def edgeCoordinates087_012 : Array Nat := #[11,2,12]

def edgeCoordinates087_013 : Array Nat := #[7,6,12]

def edgeCoordinates087_014 : Array Nat := #[15,10,12]

def getParentEdgeCoordinates087 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates087_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates087_001 else #[]) else (if edge == 2 then edgeCoordinates087_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates087_003 else #[]) else (if edge == 4 then edgeCoordinates087_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates087_005 else #[]) else (if edge == 6 then edgeCoordinates087_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates087_007 else #[]) else (if edge == 8 then edgeCoordinates087_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates087_009 else #[]) else (if edge == 10 then edgeCoordinates087_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates087_011 else #[]) else (if edge == 12 then edgeCoordinates087_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates087_013 else #[]) else (if edge == 14 then edgeCoordinates087_014 else #[]))))

def edgeCoordinates088_000 : Array Nat := #[2,4,8]

def edgeCoordinates088_001 : Array Nat := #[1,12,8]

def edgeCoordinates088_002 : Array Nat := #[7,12,8]

def edgeCoordinates088_003 : Array Nat := #[1,2,8]

def edgeCoordinates088_004 : Array Nat := #[5,2,8]

def edgeCoordinates088_005 : Array Nat := #[7,14,8]

def edgeCoordinates088_006 : Array Nat := #[11,14,8]

def edgeCoordinates088_007 : Array Nat := #[1,2,4]

def edgeCoordinates088_008 : Array Nat := #[9,2,4]

def edgeCoordinates088_009 : Array Nat := #[1,10,4]

def edgeCoordinates088_010 : Array Nat := #[3,14,4]

def edgeCoordinates088_011 : Array Nat := #[1,14,12]

def edgeCoordinates088_012 : Array Nat := #[9,14,12]

def edgeCoordinates088_013 : Array Nat := #[1,6,12]

def edgeCoordinates088_014 : Array Nat := #[9,6,12]

def getParentEdgeCoordinates088 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates088_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates088_001 else #[]) else (if edge == 2 then edgeCoordinates088_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates088_003 else #[]) else (if edge == 4 then edgeCoordinates088_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates088_005 else #[]) else (if edge == 6 then edgeCoordinates088_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates088_007 else #[]) else (if edge == 8 then edgeCoordinates088_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates088_009 else #[]) else (if edge == 10 then edgeCoordinates088_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates088_011 else #[]) else (if edge == 12 then edgeCoordinates088_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates088_013 else #[]) else (if edge == 14 then edgeCoordinates088_014 else #[]))))

def edgeCoordinates089_000 : Array Nat := #[2,4,8]

def edgeCoordinates089_001 : Array Nat := #[1,4,8]

def edgeCoordinates089_002 : Array Nat := #[7,12,8]

def edgeCoordinates089_003 : Array Nat := #[1,10,8]

def edgeCoordinates089_004 : Array Nat := #[7,2,8]

def edgeCoordinates089_005 : Array Nat := #[1,14,8]

def edgeCoordinates089_006 : Array Nat := #[3,6,8]

def edgeCoordinates089_007 : Array Nat := #[5,6,4]

def edgeCoordinates089_008 : Array Nat := #[13,6,4]

def edgeCoordinates089_009 : Array Nat := #[5,14,4]

def edgeCoordinates089_010 : Array Nat := #[13,14,4]

def edgeCoordinates089_011 : Array Nat := #[15,14,12]

def edgeCoordinates089_012 : Array Nat := #[7,2,12]

def edgeCoordinates089_013 : Array Nat := #[11,10,12]

def edgeCoordinates089_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates089 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates089_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates089_001 else #[]) else (if edge == 2 then edgeCoordinates089_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates089_003 else #[]) else (if edge == 4 then edgeCoordinates089_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates089_005 else #[]) else (if edge == 6 then edgeCoordinates089_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates089_007 else #[]) else (if edge == 8 then edgeCoordinates089_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates089_009 else #[]) else (if edge == 10 then edgeCoordinates089_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates089_011 else #[]) else (if edge == 12 then edgeCoordinates089_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates089_013 else #[]) else (if edge == 14 then edgeCoordinates089_014 else #[]))))

def edgeCoordinates090_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates090_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates090_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates090_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates090_004 : Array Nat := #[5,2,8,16]

def edgeCoordinates090_005 : Array Nat := #[15,22,24,16]

def edgeCoordinates090_006 : Array Nat := #[5,6,8,16]

def edgeCoordinates090_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates090_008 : Array Nat := #[15,2,20,16]

def edgeCoordinates090_009 : Array Nat := #[1,10,4,16]

def edgeCoordinates090_010 : Array Nat := #[7,10,20,16]

def edgeCoordinates090_011 : Array Nat := #[13,2,12,16]

def edgeCoordinates090_012 : Array Nat := #[11,2,28,16]

def edgeCoordinates090_013 : Array Nat := #[13,10,12,16]

def edgeCoordinates090_014 : Array Nat := #[3,26,28,16]

def edgeCoordinates090_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates090_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates090_017 : Array Nat := #[1,18,4,8]

def edgeCoordinates090_018 : Array Nat := #[17,18,4,8]

def edgeCoordinates090_019 : Array Nat := #[1,30,28,8]

def edgeCoordinates090_020 : Array Nat := #[25,10,20,8]

def edgeCoordinates090_021 : Array Nat := #[1,14,28,8]

def edgeCoordinates090_022 : Array Nat := #[17,6,28,8]

def edgeCoordinates090_023 : Array Nat := #[3,2,28,24]

def edgeCoordinates090_024 : Array Nat := #[19,2,28,24]

def edgeCoordinates090_025 : Array Nat := #[11,10,28,24]

def edgeCoordinates090_026 : Array Nat := #[3,22,28,24]

def edgeCoordinates090_027 : Array Nat := #[3,14,12,24]

def edgeCoordinates090_028 : Array Nat := #[19,14,12,24]

def edgeCoordinates090_029 : Array Nat := #[11,10,12,24]

def edgeCoordinates090_030 : Array Nat := #[27,6,12,24]

def getParentEdgeCoordinates090 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates090_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates090_001 else #[]) else (if edge == 2 then edgeCoordinates090_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates090_003 else #[]) else (if edge == 4 then edgeCoordinates090_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates090_005 else #[]) else (if edge == 6 then edgeCoordinates090_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates090_007 else #[]) else (if edge == 8 then edgeCoordinates090_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates090_009 else #[]) else (if edge == 10 then edgeCoordinates090_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates090_011 else #[]) else (if edge == 12 then edgeCoordinates090_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates090_013 else #[]) else (if edge == 14 then edgeCoordinates090_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates090_015 else #[]) else (if edge == 16 then edgeCoordinates090_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates090_017 else #[]) else (if edge == 18 then edgeCoordinates090_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates090_019 else #[]) else (if edge == 20 then edgeCoordinates090_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates090_021 else #[]) else (if edge == 22 then edgeCoordinates090_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates090_023 else #[]) else (if edge == 24 then edgeCoordinates090_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates090_025 else #[]) else (if edge == 26 then edgeCoordinates090_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates090_027 else #[]) else (if edge == 28 then edgeCoordinates090_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates090_029 else #[]) else (if edge == 30 then edgeCoordinates090_030 else #[])))))

def getParentEdgeCoordinates091 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates092_000 : Array Nat := #[2,4]

def edgeCoordinates092_001 : Array Nat := #[1,4]

def edgeCoordinates092_002 : Array Nat := #[3,4]

def edgeCoordinates092_003 : Array Nat := #[1,2]

def edgeCoordinates092_004 : Array Nat := #[5,2]

def edgeCoordinates092_005 : Array Nat := #[7,6]

def edgeCoordinates092_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates092 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates092_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates092_001 else #[]) else (if edge == 2 then edgeCoordinates092_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates092_003 else #[]) else (if edge == 4 then edgeCoordinates092_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates092_005 else #[]) else (if edge == 6 then edgeCoordinates092_006 else #[])))

def edgeCoordinates093_000 : Array Nat := #[2,4]

def edgeCoordinates093_001 : Array Nat := #[1,4]

def edgeCoordinates093_002 : Array Nat := #[3,4]

def edgeCoordinates093_003 : Array Nat := #[1,2]

def edgeCoordinates093_004 : Array Nat := #[7,2]

def edgeCoordinates093_005 : Array Nat := #[1,6]

def edgeCoordinates093_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates093 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates093_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates093_001 else #[]) else (if edge == 2 then edgeCoordinates093_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates093_003 else #[]) else (if edge == 4 then edgeCoordinates093_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates093_005 else #[]) else (if edge == 6 then edgeCoordinates093_006 else #[])))

def edgeCoordinates094_000 : Array Nat := #[2,4]

def edgeCoordinates094_001 : Array Nat := #[1,4]

def edgeCoordinates094_002 : Array Nat := #[3,4]

def edgeCoordinates094_003 : Array Nat := #[3,2]

def edgeCoordinates094_004 : Array Nat := #[7,2]

def edgeCoordinates094_005 : Array Nat := #[1,6]

def edgeCoordinates094_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates094 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates094_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates094_001 else #[]) else (if edge == 2 then edgeCoordinates094_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates094_003 else #[]) else (if edge == 4 then edgeCoordinates094_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates094_005 else #[]) else (if edge == 6 then edgeCoordinates094_006 else #[])))

def edgeCoordinates095_000 : Array Nat := #[2,4]

def edgeCoordinates095_001 : Array Nat := #[1,4]

def edgeCoordinates095_002 : Array Nat := #[7,4]

def edgeCoordinates095_003 : Array Nat := #[3,2]

def edgeCoordinates095_004 : Array Nat := #[7,2]

def edgeCoordinates095_005 : Array Nat := #[1,6]

def edgeCoordinates095_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates095 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates095_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates095_001 else #[]) else (if edge == 2 then edgeCoordinates095_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates095_003 else #[]) else (if edge == 4 then edgeCoordinates095_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates095_005 else #[]) else (if edge == 6 then edgeCoordinates095_006 else #[])))

end TanukiT72.InternalRank16Data
