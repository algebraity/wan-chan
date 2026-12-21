import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def edgeCoordinates064_000 : Array Nat := #[2,4]

def edgeCoordinates064_001 : Array Nat := #[1,4]

def edgeCoordinates064_002 : Array Nat := #[3,4]

def edgeCoordinates064_003 : Array Nat := #[1,2]

def edgeCoordinates064_004 : Array Nat := #[5,2]

def edgeCoordinates064_005 : Array Nat := #[1,6]

def edgeCoordinates064_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates064 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates064_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates064_001 else #[]) else (if edge == 2 then edgeCoordinates064_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates064_003 else #[]) else (if edge == 4 then edgeCoordinates064_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates064_005 else #[]) else (if edge == 6 then edgeCoordinates064_006 else #[])))

def edgeCoordinates065_000 : Array Nat := #[2,4,8]

def edgeCoordinates065_001 : Array Nat := #[1,4,8]

def edgeCoordinates065_002 : Array Nat := #[3,4,8]

def edgeCoordinates065_003 : Array Nat := #[1,2,8]

def edgeCoordinates065_004 : Array Nat := #[5,10,8]

def edgeCoordinates065_005 : Array Nat := #[7,6,8]

def edgeCoordinates065_006 : Array Nat := #[5,6,8]

def edgeCoordinates065_007 : Array Nat := #[1,2,4]

def edgeCoordinates065_008 : Array Nat := #[9,2,4]

def edgeCoordinates065_009 : Array Nat := #[1,10,4]

def edgeCoordinates065_010 : Array Nat := #[9,10,4]

def edgeCoordinates065_011 : Array Nat := #[15,2,12]

def edgeCoordinates065_012 : Array Nat := #[7,2,12]

def edgeCoordinates065_013 : Array Nat := #[7,10,12]

def edgeCoordinates065_014 : Array Nat := #[15,10,12]

def getParentEdgeCoordinates065 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates065_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates065_001 else #[]) else (if edge == 2 then edgeCoordinates065_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates065_003 else #[]) else (if edge == 4 then edgeCoordinates065_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates065_005 else #[]) else (if edge == 6 then edgeCoordinates065_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates065_007 else #[]) else (if edge == 8 then edgeCoordinates065_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates065_009 else #[]) else (if edge == 10 then edgeCoordinates065_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates065_011 else #[]) else (if edge == 12 then edgeCoordinates065_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates065_013 else #[]) else (if edge == 14 then edgeCoordinates065_014 else #[]))))

def getParentEdgeCoordinates066 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates067_000 : Array Nat := #[2,4]

def edgeCoordinates067_001 : Array Nat := #[1,4]

def edgeCoordinates067_002 : Array Nat := #[3,4]

def edgeCoordinates067_003 : Array Nat := #[1,2]

def edgeCoordinates067_004 : Array Nat := #[5,2]

def edgeCoordinates067_005 : Array Nat := #[1,6]

def edgeCoordinates067_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates067 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates067_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates067_001 else #[]) else (if edge == 2 then edgeCoordinates067_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates067_003 else #[]) else (if edge == 4 then edgeCoordinates067_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates067_005 else #[]) else (if edge == 6 then edgeCoordinates067_006 else #[])))

def edgeCoordinates068_000 : Array Nat := #[2,4]

def edgeCoordinates068_001 : Array Nat := #[1,4]

def edgeCoordinates068_002 : Array Nat := #[3,4]

def edgeCoordinates068_003 : Array Nat := #[1,2]

def edgeCoordinates068_004 : Array Nat := #[5,2]

def edgeCoordinates068_005 : Array Nat := #[7,6]

def edgeCoordinates068_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates068 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates068_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates068_001 else #[]) else (if edge == 2 then edgeCoordinates068_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates068_003 else #[]) else (if edge == 4 then edgeCoordinates068_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates068_005 else #[]) else (if edge == 6 then edgeCoordinates068_006 else #[])))

def edgeCoordinates069_000 : Array Nat := #[2,4,8]

def edgeCoordinates069_001 : Array Nat := #[1,4,8]

def edgeCoordinates069_002 : Array Nat := #[3,4,8]

def edgeCoordinates069_003 : Array Nat := #[1,2,8]

def edgeCoordinates069_004 : Array Nat := #[5,2,8]

def edgeCoordinates069_005 : Array Nat := #[1,6,8]

def edgeCoordinates069_006 : Array Nat := #[3,6,8]

def edgeCoordinates069_007 : Array Nat := #[1,2,4]

def edgeCoordinates069_008 : Array Nat := #[9,2,4]

def edgeCoordinates069_009 : Array Nat := #[1,10,4]

def edgeCoordinates069_010 : Array Nat := #[9,10,4]

def edgeCoordinates069_011 : Array Nat := #[1,14,12]

def edgeCoordinates069_012 : Array Nat := #[9,14,12]

def edgeCoordinates069_013 : Array Nat := #[1,6,12]

def edgeCoordinates069_014 : Array Nat := #[9,6,12]

def getParentEdgeCoordinates069 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates069_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates069_001 else #[]) else (if edge == 2 then edgeCoordinates069_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates069_003 else #[]) else (if edge == 4 then edgeCoordinates069_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates069_005 else #[]) else (if edge == 6 then edgeCoordinates069_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates069_007 else #[]) else (if edge == 8 then edgeCoordinates069_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates069_009 else #[]) else (if edge == 10 then edgeCoordinates069_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates069_011 else #[]) else (if edge == 12 then edgeCoordinates069_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates069_013 else #[]) else (if edge == 14 then edgeCoordinates069_014 else #[]))))

def edgeCoordinates070_000 : Array Nat := #[2,4]

def edgeCoordinates070_001 : Array Nat := #[1,4]

def edgeCoordinates070_002 : Array Nat := #[7,4]

def edgeCoordinates070_003 : Array Nat := #[1,2]

def edgeCoordinates070_004 : Array Nat := #[5,2]

def edgeCoordinates070_005 : Array Nat := #[1,6]

def edgeCoordinates070_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates070 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates070_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates070_001 else #[]) else (if edge == 2 then edgeCoordinates070_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates070_003 else #[]) else (if edge == 4 then edgeCoordinates070_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates070_005 else #[]) else (if edge == 6 then edgeCoordinates070_006 else #[])))

def edgeCoordinates071_000 : Array Nat := #[2,4,8]

def edgeCoordinates071_001 : Array Nat := #[1,4,8]

def edgeCoordinates071_002 : Array Nat := #[3,12,8]

def edgeCoordinates071_003 : Array Nat := #[1,2,8]

def edgeCoordinates071_004 : Array Nat := #[5,10,8]

def edgeCoordinates071_005 : Array Nat := #[7,6,8]

def edgeCoordinates071_006 : Array Nat := #[11,14,8]

def edgeCoordinates071_007 : Array Nat := #[1,2,4]

def edgeCoordinates071_008 : Array Nat := #[9,2,4]

def edgeCoordinates071_009 : Array Nat := #[5,10,4]

def edgeCoordinates071_010 : Array Nat := #[13,10,4]

def edgeCoordinates071_011 : Array Nat := #[1,2,12]

def edgeCoordinates071_012 : Array Nat := #[9,2,12]

def edgeCoordinates071_013 : Array Nat := #[13,10,12]

def edgeCoordinates071_014 : Array Nat := #[5,10,12]

def getParentEdgeCoordinates071 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates071_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates071_001 else #[]) else (if edge == 2 then edgeCoordinates071_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates071_003 else #[]) else (if edge == 4 then edgeCoordinates071_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates071_005 else #[]) else (if edge == 6 then edgeCoordinates071_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates071_007 else #[]) else (if edge == 8 then edgeCoordinates071_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates071_009 else #[]) else (if edge == 10 then edgeCoordinates071_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates071_011 else #[]) else (if edge == 12 then edgeCoordinates071_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates071_013 else #[]) else (if edge == 14 then edgeCoordinates071_014 else #[]))))

def edgeCoordinates072_000 : Array Nat := #[2,4]

def edgeCoordinates072_001 : Array Nat := #[1,4]

def edgeCoordinates072_002 : Array Nat := #[7,4]

def edgeCoordinates072_003 : Array Nat := #[1,2]

def edgeCoordinates072_004 : Array Nat := #[5,2]

def edgeCoordinates072_005 : Array Nat := #[7,6]

def edgeCoordinates072_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates072 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates072_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates072_001 else #[]) else (if edge == 2 then edgeCoordinates072_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates072_003 else #[]) else (if edge == 4 then edgeCoordinates072_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates072_005 else #[]) else (if edge == 6 then edgeCoordinates072_006 else #[])))

def edgeCoordinates073_000 : Array Nat := #[2,4,8]

def edgeCoordinates073_001 : Array Nat := #[1,4,8]

def edgeCoordinates073_002 : Array Nat := #[3,4,8]

def edgeCoordinates073_003 : Array Nat := #[1,2,8]

def edgeCoordinates073_004 : Array Nat := #[13,2,8]

def edgeCoordinates073_005 : Array Nat := #[1,6,8]

def edgeCoordinates073_006 : Array Nat := #[5,6,8]

def edgeCoordinates073_007 : Array Nat := #[1,2,4]

def edgeCoordinates073_008 : Array Nat := #[9,2,4]

def edgeCoordinates073_009 : Array Nat := #[1,10,4]

def edgeCoordinates073_010 : Array Nat := #[9,10,4]

def edgeCoordinates073_011 : Array Nat := #[13,2,12]

def edgeCoordinates073_012 : Array Nat := #[5,2,12]

def edgeCoordinates073_013 : Array Nat := #[1,6,12]

def edgeCoordinates073_014 : Array Nat := #[9,6,12]

def getParentEdgeCoordinates073 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates073_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates073_001 else #[]) else (if edge == 2 then edgeCoordinates073_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates073_003 else #[]) else (if edge == 4 then edgeCoordinates073_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates073_005 else #[]) else (if edge == 6 then edgeCoordinates073_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates073_007 else #[]) else (if edge == 8 then edgeCoordinates073_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates073_009 else #[]) else (if edge == 10 then edgeCoordinates073_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates073_011 else #[]) else (if edge == 12 then edgeCoordinates073_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates073_013 else #[]) else (if edge == 14 then edgeCoordinates073_014 else #[]))))

def edgeCoordinates074_000 : Array Nat := #[2,4,8]

def edgeCoordinates074_001 : Array Nat := #[13,12,8]

def edgeCoordinates074_002 : Array Nat := #[7,12,8]

def edgeCoordinates074_003 : Array Nat := #[1,2,8]

def edgeCoordinates074_004 : Array Nat := #[5,10,8]

def edgeCoordinates074_005 : Array Nat := #[1,6,8]

def edgeCoordinates074_006 : Array Nat := #[13,6,8]

def edgeCoordinates074_007 : Array Nat := #[1,6,4]

def edgeCoordinates074_008 : Array Nat := #[9,6,4]

def edgeCoordinates074_009 : Array Nat := #[1,14,4]

def edgeCoordinates074_010 : Array Nat := #[9,14,4]

def edgeCoordinates074_011 : Array Nat := #[3,14,12]

def edgeCoordinates074_012 : Array Nat := #[7,2,12]

def edgeCoordinates074_013 : Array Nat := #[11,6,12]

def edgeCoordinates074_014 : Array Nat := #[15,10,12]

def getParentEdgeCoordinates074 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates074_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates074_001 else #[]) else (if edge == 2 then edgeCoordinates074_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates074_003 else #[]) else (if edge == 4 then edgeCoordinates074_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates074_005 else #[]) else (if edge == 6 then edgeCoordinates074_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates074_007 else #[]) else (if edge == 8 then edgeCoordinates074_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates074_009 else #[]) else (if edge == 10 then edgeCoordinates074_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates074_011 else #[]) else (if edge == 12 then edgeCoordinates074_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates074_013 else #[]) else (if edge == 14 then edgeCoordinates074_014 else #[]))))

def edgeCoordinates075_000 : Array Nat := #[2,4,8]

def edgeCoordinates075_001 : Array Nat := #[1,12,8]

def edgeCoordinates075_002 : Array Nat := #[3,4,8]

def edgeCoordinates075_003 : Array Nat := #[1,2,8]

def edgeCoordinates075_004 : Array Nat := #[13,10,8]

def edgeCoordinates075_005 : Array Nat := #[9,6,8]

def edgeCoordinates075_006 : Array Nat := #[11,14,8]

def edgeCoordinates075_007 : Array Nat := #[1,2,4]

def edgeCoordinates075_008 : Array Nat := #[9,2,4]

def edgeCoordinates075_009 : Array Nat := #[1,10,4]

def edgeCoordinates075_010 : Array Nat := #[13,10,4]

def edgeCoordinates075_011 : Array Nat := #[13,14,12]

def edgeCoordinates075_012 : Array Nat := #[11,14,12]

def edgeCoordinates075_013 : Array Nat := #[1,6,12]

def edgeCoordinates075_014 : Array Nat := #[9,6,12]

def getParentEdgeCoordinates075 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates075_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates075_001 else #[]) else (if edge == 2 then edgeCoordinates075_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates075_003 else #[]) else (if edge == 4 then edgeCoordinates075_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates075_005 else #[]) else (if edge == 6 then edgeCoordinates075_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates075_007 else #[]) else (if edge == 8 then edgeCoordinates075_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates075_009 else #[]) else (if edge == 10 then edgeCoordinates075_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates075_011 else #[]) else (if edge == 12 then edgeCoordinates075_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates075_013 else #[]) else (if edge == 14 then edgeCoordinates075_014 else #[]))))

def edgeCoordinates076_000 : Array Nat := #[2,4,8]

def edgeCoordinates076_001 : Array Nat := #[1,4,8]

def edgeCoordinates076_002 : Array Nat := #[7,12,8]

def edgeCoordinates076_003 : Array Nat := #[3,2,8]

def edgeCoordinates076_004 : Array Nat := #[5,10,8]

def edgeCoordinates076_005 : Array Nat := #[1,14,8]

def edgeCoordinates076_006 : Array Nat := #[5,6,8]

def edgeCoordinates076_007 : Array Nat := #[1,2,4]

def edgeCoordinates076_008 : Array Nat := #[9,2,4]

def edgeCoordinates076_009 : Array Nat := #[1,10,4]

def edgeCoordinates076_010 : Array Nat := #[9,10,4]

def edgeCoordinates076_011 : Array Nat := #[1,14,12]

def edgeCoordinates076_012 : Array Nat := #[9,14,12]

def edgeCoordinates076_013 : Array Nat := #[1,6,12]

def edgeCoordinates076_014 : Array Nat := #[9,6,12]

def getParentEdgeCoordinates076 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates076_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates076_001 else #[]) else (if edge == 2 then edgeCoordinates076_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates076_003 else #[]) else (if edge == 4 then edgeCoordinates076_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates076_005 else #[]) else (if edge == 6 then edgeCoordinates076_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates076_007 else #[]) else (if edge == 8 then edgeCoordinates076_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates076_009 else #[]) else (if edge == 10 then edgeCoordinates076_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates076_011 else #[]) else (if edge == 12 then edgeCoordinates076_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates076_013 else #[]) else (if edge == 14 then edgeCoordinates076_014 else #[]))))

def edgeCoordinates077_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates077_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates077_002 : Array Nat := #[7,28,8,16]

def edgeCoordinates077_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates077_004 : Array Nat := #[5,10,24,16]

def edgeCoordinates077_005 : Array Nat := #[1,6,8,16]

def edgeCoordinates077_006 : Array Nat := #[5,6,8,16]

def edgeCoordinates077_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates077_008 : Array Nat := #[9,2,20,16]

def edgeCoordinates077_009 : Array Nat := #[31,26,20,16]

def edgeCoordinates077_010 : Array Nat := #[7,10,4,16]

def edgeCoordinates077_011 : Array Nat := #[1,2,28,16]

def edgeCoordinates077_012 : Array Nat := #[9,2,12,16]

def edgeCoordinates077_013 : Array Nat := #[23,26,28,16]

def edgeCoordinates077_014 : Array Nat := #[15,10,12,16]

def edgeCoordinates077_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates077_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates077_017 : Array Nat := #[1,18,4,8]

def edgeCoordinates077_018 : Array Nat := #[17,18,4,8]

def edgeCoordinates077_019 : Array Nat := #[9,2,20,8]

def edgeCoordinates077_020 : Array Nat := #[25,2,20,8]

def edgeCoordinates077_021 : Array Nat := #[9,18,20,8]

def edgeCoordinates077_022 : Array Nat := #[23,26,28,8]

def edgeCoordinates077_023 : Array Nat := #[5,26,4,24]

def edgeCoordinates077_024 : Array Nat := #[21,26,4,24]

def edgeCoordinates077_025 : Array Nat := #[5,10,4,24]

def edgeCoordinates077_026 : Array Nat := #[21,10,4,24]

def edgeCoordinates077_027 : Array Nat := #[13,26,20,24]

def edgeCoordinates077_028 : Array Nat := #[29,26,20,24]

def edgeCoordinates077_029 : Array Nat := #[19,18,12,24]

def edgeCoordinates077_030 : Array Nat := #[3,18,12,24]

def getParentEdgeCoordinates077 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates077_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates077_001 else #[]) else (if edge == 2 then edgeCoordinates077_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates077_003 else #[]) else (if edge == 4 then edgeCoordinates077_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates077_005 else #[]) else (if edge == 6 then edgeCoordinates077_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates077_007 else #[]) else (if edge == 8 then edgeCoordinates077_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates077_009 else #[]) else (if edge == 10 then edgeCoordinates077_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates077_011 else #[]) else (if edge == 12 then edgeCoordinates077_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates077_013 else #[]) else (if edge == 14 then edgeCoordinates077_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates077_015 else #[]) else (if edge == 16 then edgeCoordinates077_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates077_017 else #[]) else (if edge == 18 then edgeCoordinates077_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates077_019 else #[]) else (if edge == 20 then edgeCoordinates077_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates077_021 else #[]) else (if edge == 22 then edgeCoordinates077_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates077_023 else #[]) else (if edge == 24 then edgeCoordinates077_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates077_025 else #[]) else (if edge == 26 then edgeCoordinates077_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates077_027 else #[]) else (if edge == 28 then edgeCoordinates077_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates077_029 else #[]) else (if edge == 30 then edgeCoordinates077_030 else #[])))))

def getParentEdgeCoordinates078 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates079_000 : Array Nat := #[2,4]

def edgeCoordinates079_001 : Array Nat := #[1,4]

def edgeCoordinates079_002 : Array Nat := #[3,4]

def edgeCoordinates079_003 : Array Nat := #[1,2]

def edgeCoordinates079_004 : Array Nat := #[5,2]

def edgeCoordinates079_005 : Array Nat := #[7,6]

def edgeCoordinates079_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates079 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates079_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates079_001 else #[]) else (if edge == 2 then edgeCoordinates079_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates079_003 else #[]) else (if edge == 4 then edgeCoordinates079_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates079_005 else #[]) else (if edge == 6 then edgeCoordinates079_006 else #[])))

end TanukiT72.InternalRank16Data
