import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def edgeCoordinates032_000 : Array Nat := #[6,4]

def edgeCoordinates032_001 : Array Nat := #[1,4]

def edgeCoordinates032_002 : Array Nat := #[3,4]

def edgeCoordinates032_003 : Array Nat := #[1,2]

def edgeCoordinates032_004 : Array Nat := #[7,2]

def edgeCoordinates032_005 : Array Nat := #[7,6]

def edgeCoordinates032_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates032 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates032_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates032_001 else #[]) else (if edge == 2 then edgeCoordinates032_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates032_003 else #[]) else (if edge == 4 then edgeCoordinates032_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates032_005 else #[]) else (if edge == 6 then edgeCoordinates032_006 else #[])))

def edgeCoordinates033_000 : Array Nat := #[2,4]

def edgeCoordinates033_001 : Array Nat := #[1,4]

def edgeCoordinates033_002 : Array Nat := #[7,4]

def edgeCoordinates033_003 : Array Nat := #[1,2]

def edgeCoordinates033_004 : Array Nat := #[5,2]

def edgeCoordinates033_005 : Array Nat := #[1,6]

def edgeCoordinates033_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates033 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates033_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates033_001 else #[]) else (if edge == 2 then edgeCoordinates033_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates033_003 else #[]) else (if edge == 4 then edgeCoordinates033_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates033_005 else #[]) else (if edge == 6 then edgeCoordinates033_006 else #[])))

def edgeCoordinates034_000 : Array Nat := #[2,4]

def edgeCoordinates034_001 : Array Nat := #[1,4]

def edgeCoordinates034_002 : Array Nat := #[3,4]

def edgeCoordinates034_003 : Array Nat := #[1,2]

def edgeCoordinates034_004 : Array Nat := #[5,2]

def edgeCoordinates034_005 : Array Nat := #[7,6]

def edgeCoordinates034_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates034 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates034_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates034_001 else #[]) else (if edge == 2 then edgeCoordinates034_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates034_003 else #[]) else (if edge == 4 then edgeCoordinates034_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates034_005 else #[]) else (if edge == 6 then edgeCoordinates034_006 else #[])))

def edgeCoordinates035_000 : Array Nat := #[6,4]

def edgeCoordinates035_001 : Array Nat := #[5,4]

def edgeCoordinates035_002 : Array Nat := #[3,4]

def edgeCoordinates035_003 : Array Nat := #[3,2]

def edgeCoordinates035_004 : Array Nat := #[5,2]

def edgeCoordinates035_005 : Array Nat := #[1,6]

def edgeCoordinates035_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates035 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates035_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates035_001 else #[]) else (if edge == 2 then edgeCoordinates035_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates035_003 else #[]) else (if edge == 4 then edgeCoordinates035_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates035_005 else #[]) else (if edge == 6 then edgeCoordinates035_006 else #[])))

def edgeCoordinates036_000 : Array Nat := #[2,4]

def edgeCoordinates036_001 : Array Nat := #[1,4]

def edgeCoordinates036_002 : Array Nat := #[7,4]

def edgeCoordinates036_003 : Array Nat := #[1,2]

def edgeCoordinates036_004 : Array Nat := #[5,2]

def edgeCoordinates036_005 : Array Nat := #[1,6]

def edgeCoordinates036_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates036 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates036_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates036_001 else #[]) else (if edge == 2 then edgeCoordinates036_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates036_003 else #[]) else (if edge == 4 then edgeCoordinates036_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates036_005 else #[]) else (if edge == 6 then edgeCoordinates036_006 else #[])))

def edgeCoordinates037_000 : Array Nat := #[2,4,8]

def edgeCoordinates037_001 : Array Nat := #[1,4,8]

def edgeCoordinates037_002 : Array Nat := #[3,4,8]

def edgeCoordinates037_003 : Array Nat := #[1,2,8]

def edgeCoordinates037_004 : Array Nat := #[5,10,8]

def edgeCoordinates037_005 : Array Nat := #[1,6,8]

def edgeCoordinates037_006 : Array Nat := #[5,14,8]

def edgeCoordinates037_007 : Array Nat := #[1,2,4]

def edgeCoordinates037_008 : Array Nat := #[9,2,4]

def edgeCoordinates037_009 : Array Nat := #[1,14,4]

def edgeCoordinates037_010 : Array Nat := #[7,10,4]

def edgeCoordinates037_011 : Array Nat := #[1,14,12]

def edgeCoordinates037_012 : Array Nat := #[9,14,12]

def edgeCoordinates037_013 : Array Nat := #[11,6,12]

def edgeCoordinates037_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates037 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates037_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates037_001 else #[]) else (if edge == 2 then edgeCoordinates037_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates037_003 else #[]) else (if edge == 4 then edgeCoordinates037_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates037_005 else #[]) else (if edge == 6 then edgeCoordinates037_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates037_007 else #[]) else (if edge == 8 then edgeCoordinates037_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates037_009 else #[]) else (if edge == 10 then edgeCoordinates037_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates037_011 else #[]) else (if edge == 12 then edgeCoordinates037_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates037_013 else #[]) else (if edge == 14 then edgeCoordinates037_014 else #[]))))

def edgeCoordinates038_000 : Array Nat := #[2,4,8]

def edgeCoordinates038_001 : Array Nat := #[1,4,8]

def edgeCoordinates038_002 : Array Nat := #[3,12,8]

def edgeCoordinates038_003 : Array Nat := #[1,10,8]

def edgeCoordinates038_004 : Array Nat := #[5,10,8]

def edgeCoordinates038_005 : Array Nat := #[1,6,8]

def edgeCoordinates038_006 : Array Nat := #[5,6,8]

def edgeCoordinates038_007 : Array Nat := #[1,6,4]

def edgeCoordinates038_008 : Array Nat := #[11,6,4]

def edgeCoordinates038_009 : Array Nat := #[1,14,4]

def edgeCoordinates038_010 : Array Nat := #[3,10,4]

def edgeCoordinates038_011 : Array Nat := #[3,14,12]

def edgeCoordinates038_012 : Array Nat := #[9,2,12]

def edgeCoordinates038_013 : Array Nat := #[1,6,12]

def edgeCoordinates038_014 : Array Nat := #[15,10,12]

def getParentEdgeCoordinates038 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates038_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates038_001 else #[]) else (if edge == 2 then edgeCoordinates038_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates038_003 else #[]) else (if edge == 4 then edgeCoordinates038_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates038_005 else #[]) else (if edge == 6 then edgeCoordinates038_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates038_007 else #[]) else (if edge == 8 then edgeCoordinates038_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates038_009 else #[]) else (if edge == 10 then edgeCoordinates038_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates038_011 else #[]) else (if edge == 12 then edgeCoordinates038_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates038_013 else #[]) else (if edge == 14 then edgeCoordinates038_014 else #[]))))

def getParentEdgeCoordinates039 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates040_000 : Array Nat := #[2,4]

def edgeCoordinates040_001 : Array Nat := #[1,4]

def edgeCoordinates040_002 : Array Nat := #[3,4]

def edgeCoordinates040_003 : Array Nat := #[1,2]

def edgeCoordinates040_004 : Array Nat := #[5,2]

def edgeCoordinates040_005 : Array Nat := #[1,6]

def edgeCoordinates040_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates040 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates040_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates040_001 else #[]) else (if edge == 2 then edgeCoordinates040_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates040_003 else #[]) else (if edge == 4 then edgeCoordinates040_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates040_005 else #[]) else (if edge == 6 then edgeCoordinates040_006 else #[])))

def edgeCoordinates041_000 : Array Nat := #[2,4]

def edgeCoordinates041_001 : Array Nat := #[1,4]

def edgeCoordinates041_002 : Array Nat := #[3,4]

def edgeCoordinates041_003 : Array Nat := #[3,2]

def edgeCoordinates041_004 : Array Nat := #[7,2]

def edgeCoordinates041_005 : Array Nat := #[1,6]

def edgeCoordinates041_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates041 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates041_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates041_001 else #[]) else (if edge == 2 then edgeCoordinates041_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates041_003 else #[]) else (if edge == 4 then edgeCoordinates041_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates041_005 else #[]) else (if edge == 6 then edgeCoordinates041_006 else #[])))

def edgeCoordinates042_000 : Array Nat := #[2,4]

def edgeCoordinates042_001 : Array Nat := #[1,4]

def edgeCoordinates042_002 : Array Nat := #[3,4]

def edgeCoordinates042_003 : Array Nat := #[3,2]

def edgeCoordinates042_004 : Array Nat := #[5,2]

def edgeCoordinates042_005 : Array Nat := #[7,6]

def edgeCoordinates042_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates042 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates042_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates042_001 else #[]) else (if edge == 2 then edgeCoordinates042_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates042_003 else #[]) else (if edge == 4 then edgeCoordinates042_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates042_005 else #[]) else (if edge == 6 then edgeCoordinates042_006 else #[])))

def edgeCoordinates043_000 : Array Nat := #[2,4]

def edgeCoordinates043_001 : Array Nat := #[5,4]

def edgeCoordinates043_002 : Array Nat := #[3,4]

def edgeCoordinates043_003 : Array Nat := #[1,2]

def edgeCoordinates043_004 : Array Nat := #[7,2]

def edgeCoordinates043_005 : Array Nat := #[1,6]

def edgeCoordinates043_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates043 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates043_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates043_001 else #[]) else (if edge == 2 then edgeCoordinates043_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates043_003 else #[]) else (if edge == 4 then edgeCoordinates043_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates043_005 else #[]) else (if edge == 6 then edgeCoordinates043_006 else #[])))

def edgeCoordinates044_000 : Array Nat := #[2,4]

def edgeCoordinates044_001 : Array Nat := #[1,4]

def edgeCoordinates044_002 : Array Nat := #[3,4]

def edgeCoordinates044_003 : Array Nat := #[1,2]

def edgeCoordinates044_004 : Array Nat := #[5,2]

def edgeCoordinates044_005 : Array Nat := #[1,6]

def edgeCoordinates044_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates044 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates044_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates044_001 else #[]) else (if edge == 2 then edgeCoordinates044_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates044_003 else #[]) else (if edge == 4 then edgeCoordinates044_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates044_005 else #[]) else (if edge == 6 then edgeCoordinates044_006 else #[])))

def edgeCoordinates045_000 : Array Nat := #[2,4]

def edgeCoordinates045_001 : Array Nat := #[1,4]

def edgeCoordinates045_002 : Array Nat := #[3,4]

def edgeCoordinates045_003 : Array Nat := #[1,2]

def edgeCoordinates045_004 : Array Nat := #[7,2]

def edgeCoordinates045_005 : Array Nat := #[7,6]

def edgeCoordinates045_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates045 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates045_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates045_001 else #[]) else (if edge == 2 then edgeCoordinates045_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates045_003 else #[]) else (if edge == 4 then edgeCoordinates045_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates045_005 else #[]) else (if edge == 6 then edgeCoordinates045_006 else #[])))

def edgeCoordinates046_000 : Array Nat := #[2,4,8]

def edgeCoordinates046_001 : Array Nat := #[1,4,8]

def edgeCoordinates046_002 : Array Nat := #[3,4,8]

def edgeCoordinates046_003 : Array Nat := #[1,2,8]

def edgeCoordinates046_004 : Array Nat := #[5,2,8]

def edgeCoordinates046_005 : Array Nat := #[1,6,8]

def edgeCoordinates046_006 : Array Nat := #[5,6,8]

def edgeCoordinates046_007 : Array Nat := #[1,2,4]

def edgeCoordinates046_008 : Array Nat := #[9,2,4]

def edgeCoordinates046_009 : Array Nat := #[11,10,4]

def edgeCoordinates046_010 : Array Nat := #[3,10,4]

def edgeCoordinates046_011 : Array Nat := #[3,2,12]

def edgeCoordinates046_012 : Array Nat := #[11,2,12]

def edgeCoordinates046_013 : Array Nat := #[1,10,12]

def edgeCoordinates046_014 : Array Nat := #[9,10,12]

def getParentEdgeCoordinates046 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates046_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates046_001 else #[]) else (if edge == 2 then edgeCoordinates046_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates046_003 else #[]) else (if edge == 4 then edgeCoordinates046_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates046_005 else #[]) else (if edge == 6 then edgeCoordinates046_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates046_007 else #[]) else (if edge == 8 then edgeCoordinates046_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates046_009 else #[]) else (if edge == 10 then edgeCoordinates046_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates046_011 else #[]) else (if edge == 12 then edgeCoordinates046_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates046_013 else #[]) else (if edge == 14 then edgeCoordinates046_014 else #[]))))

def edgeCoordinates047_000 : Array Nat := #[2,4,8]

def edgeCoordinates047_001 : Array Nat := #[1,4,8]

def edgeCoordinates047_002 : Array Nat := #[3,4,8]

def edgeCoordinates047_003 : Array Nat := #[1,2,8]

def edgeCoordinates047_004 : Array Nat := #[5,10,8]

def edgeCoordinates047_005 : Array Nat := #[1,6,8]

def edgeCoordinates047_006 : Array Nat := #[13,6,8]

def edgeCoordinates047_007 : Array Nat := #[1,2,4]

def edgeCoordinates047_008 : Array Nat := #[9,6,4]

def edgeCoordinates047_009 : Array Nat := #[1,14,4]

def edgeCoordinates047_010 : Array Nat := #[9,10,4]

def edgeCoordinates047_011 : Array Nat := #[15,14,12]

def edgeCoordinates047_012 : Array Nat := #[11,2,12]

def edgeCoordinates047_013 : Array Nat := #[7,6,12]

def edgeCoordinates047_014 : Array Nat := #[3,10,12]

def getParentEdgeCoordinates047 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates047_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates047_001 else #[]) else (if edge == 2 then edgeCoordinates047_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates047_003 else #[]) else (if edge == 4 then edgeCoordinates047_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates047_005 else #[]) else (if edge == 6 then edgeCoordinates047_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates047_007 else #[]) else (if edge == 8 then edgeCoordinates047_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates047_009 else #[]) else (if edge == 10 then edgeCoordinates047_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates047_011 else #[]) else (if edge == 12 then edgeCoordinates047_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates047_013 else #[]) else (if edge == 14 then edgeCoordinates047_014 else #[]))))

end TanukiT72.InternalRank16Data
