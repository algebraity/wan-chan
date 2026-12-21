import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def edgeCoordinates048_000 : Array Nat := #[2,4,8]

def edgeCoordinates048_001 : Array Nat := #[1,4,8]

def edgeCoordinates048_002 : Array Nat := #[15,12,8]

def edgeCoordinates048_003 : Array Nat := #[1,2,8]

def edgeCoordinates048_004 : Array Nat := #[15,10,8]

def edgeCoordinates048_005 : Array Nat := #[7,6,8]

def edgeCoordinates048_006 : Array Nat := #[5,6,8]

def edgeCoordinates048_007 : Array Nat := #[1,2,4]

def edgeCoordinates048_008 : Array Nat := #[15,2,4]

def edgeCoordinates048_009 : Array Nat := #[1,10,4]

def edgeCoordinates048_010 : Array Nat := #[7,14,4]

def edgeCoordinates048_011 : Array Nat := #[15,2,12]

def edgeCoordinates048_012 : Array Nat := #[9,14,12]

def edgeCoordinates048_013 : Array Nat := #[1,10,12]

def edgeCoordinates048_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates048 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates048_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates048_001 else #[]) else (if edge == 2 then edgeCoordinates048_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates048_003 else #[]) else (if edge == 4 then edgeCoordinates048_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates048_005 else #[]) else (if edge == 6 then edgeCoordinates048_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates048_007 else #[]) else (if edge == 8 then edgeCoordinates048_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates048_009 else #[]) else (if edge == 10 then edgeCoordinates048_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates048_011 else #[]) else (if edge == 12 then edgeCoordinates048_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates048_013 else #[]) else (if edge == 14 then edgeCoordinates048_014 else #[]))))

def edgeCoordinates049_000 : Array Nat := #[2,4,8]

def edgeCoordinates049_001 : Array Nat := #[5,4,8]

def edgeCoordinates049_002 : Array Nat := #[11,12,8]

def edgeCoordinates049_003 : Array Nat := #[1,2,8]

def edgeCoordinates049_004 : Array Nat := #[5,2,8]

def edgeCoordinates049_005 : Array Nat := #[1,6,8]

def edgeCoordinates049_006 : Array Nat := #[13,6,8]

def edgeCoordinates049_007 : Array Nat := #[5,2,4]

def edgeCoordinates049_008 : Array Nat := #[11,6,4]

def edgeCoordinates049_009 : Array Nat := #[5,10,4]

def edgeCoordinates049_010 : Array Nat := #[3,10,4]

def edgeCoordinates049_011 : Array Nat := #[13,2,12]

def edgeCoordinates049_012 : Array Nat := #[7,14,12]

def edgeCoordinates049_013 : Array Nat := #[11,10,12]

def edgeCoordinates049_014 : Array Nat := #[5,6,12]

def getParentEdgeCoordinates049 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates049_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates049_001 else #[]) else (if edge == 2 then edgeCoordinates049_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates049_003 else #[]) else (if edge == 4 then edgeCoordinates049_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates049_005 else #[]) else (if edge == 6 then edgeCoordinates049_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates049_007 else #[]) else (if edge == 8 then edgeCoordinates049_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates049_009 else #[]) else (if edge == 10 then edgeCoordinates049_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates049_011 else #[]) else (if edge == 12 then edgeCoordinates049_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates049_013 else #[]) else (if edge == 14 then edgeCoordinates049_014 else #[]))))

def edgeCoordinates050_000 : Array Nat := #[14,12,8]

def edgeCoordinates050_001 : Array Nat := #[1,4,8]

def edgeCoordinates050_002 : Array Nat := #[3,4,8]

def edgeCoordinates050_003 : Array Nat := #[1,10,8]

def edgeCoordinates050_004 : Array Nat := #[5,10,8]

def edgeCoordinates050_005 : Array Nat := #[1,6,8]

def edgeCoordinates050_006 : Array Nat := #[13,14,8]

def edgeCoordinates050_007 : Array Nat := #[7,6,4]

def edgeCoordinates050_008 : Array Nat := #[15,2,4]

def edgeCoordinates050_009 : Array Nat := #[15,14,4]

def edgeCoordinates050_010 : Array Nat := #[7,10,4]

def edgeCoordinates050_011 : Array Nat := #[3,14,12]

def edgeCoordinates050_012 : Array Nat := #[11,2,12]

def edgeCoordinates050_013 : Array Nat := #[11,6,12]

def edgeCoordinates050_014 : Array Nat := #[3,10,12]

def getParentEdgeCoordinates050 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates050_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates050_001 else #[]) else (if edge == 2 then edgeCoordinates050_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates050_003 else #[]) else (if edge == 4 then edgeCoordinates050_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates050_005 else #[]) else (if edge == 6 then edgeCoordinates050_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates050_007 else #[]) else (if edge == 8 then edgeCoordinates050_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates050_009 else #[]) else (if edge == 10 then edgeCoordinates050_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates050_011 else #[]) else (if edge == 12 then edgeCoordinates050_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates050_013 else #[]) else (if edge == 14 then edgeCoordinates050_014 else #[]))))

def edgeCoordinates051_000 : Array Nat := #[14,12,8]

def edgeCoordinates051_001 : Array Nat := #[1,4,8]

def edgeCoordinates051_002 : Array Nat := #[3,4,8]

def edgeCoordinates051_003 : Array Nat := #[1,2,8]

def edgeCoordinates051_004 : Array Nat := #[13,2,8]

def edgeCoordinates051_005 : Array Nat := #[9,6,8]

def edgeCoordinates051_006 : Array Nat := #[13,14,8]

def edgeCoordinates051_007 : Array Nat := #[1,2,4]

def edgeCoordinates051_008 : Array Nat := #[13,2,4]

def edgeCoordinates051_009 : Array Nat := #[5,10,4]

def edgeCoordinates051_010 : Array Nat := #[9,10,4]

def edgeCoordinates051_011 : Array Nat := #[3,2,12]

def edgeCoordinates051_012 : Array Nat := #[9,14,12]

def edgeCoordinates051_013 : Array Nat := #[13,10,12]

def edgeCoordinates051_014 : Array Nat := #[9,10,12]

def getParentEdgeCoordinates051 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates051_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates051_001 else #[]) else (if edge == 2 then edgeCoordinates051_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates051_003 else #[]) else (if edge == 4 then edgeCoordinates051_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates051_005 else #[]) else (if edge == 6 then edgeCoordinates051_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates051_007 else #[]) else (if edge == 8 then edgeCoordinates051_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates051_009 else #[]) else (if edge == 10 then edgeCoordinates051_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates051_011 else #[]) else (if edge == 12 then edgeCoordinates051_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates051_013 else #[]) else (if edge == 14 then edgeCoordinates051_014 else #[]))))

def edgeCoordinates052_000 : Array Nat := #[2,4]

def edgeCoordinates052_001 : Array Nat := #[1,4]

def edgeCoordinates052_002 : Array Nat := #[7,4]

def edgeCoordinates052_003 : Array Nat := #[1,2]

def edgeCoordinates052_004 : Array Nat := #[5,2]

def edgeCoordinates052_005 : Array Nat := #[7,6]

def edgeCoordinates052_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates052 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates052_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates052_001 else #[]) else (if edge == 2 then edgeCoordinates052_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates052_003 else #[]) else (if edge == 4 then edgeCoordinates052_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates052_005 else #[]) else (if edge == 6 then edgeCoordinates052_006 else #[])))

def edgeCoordinates053_000 : Array Nat := #[2,4,8]

def edgeCoordinates053_001 : Array Nat := #[1,4,8]

def edgeCoordinates053_002 : Array Nat := #[3,4,8]

def edgeCoordinates053_003 : Array Nat := #[1,10,8]

def edgeCoordinates053_004 : Array Nat := #[5,2,8]

def edgeCoordinates053_005 : Array Nat := #[1,14,8]

def edgeCoordinates053_006 : Array Nat := #[5,6,8]

def edgeCoordinates053_007 : Array Nat := #[3,6,4]

def edgeCoordinates053_008 : Array Nat := #[15,2,4]

def edgeCoordinates053_009 : Array Nat := #[11,14,4]

def edgeCoordinates053_010 : Array Nat := #[7,10,4]

def edgeCoordinates053_011 : Array Nat := #[13,2,12]

def edgeCoordinates053_012 : Array Nat := #[5,14,12]

def edgeCoordinates053_013 : Array Nat := #[13,6,12]

def edgeCoordinates053_014 : Array Nat := #[5,10,12]

def getParentEdgeCoordinates053 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates053_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates053_001 else #[]) else (if edge == 2 then edgeCoordinates053_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates053_003 else #[]) else (if edge == 4 then edgeCoordinates053_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates053_005 else #[]) else (if edge == 6 then edgeCoordinates053_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates053_007 else #[]) else (if edge == 8 then edgeCoordinates053_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates053_009 else #[]) else (if edge == 10 then edgeCoordinates053_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates053_011 else #[]) else (if edge == 12 then edgeCoordinates053_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates053_013 else #[]) else (if edge == 14 then edgeCoordinates053_014 else #[]))))

def edgeCoordinates054_000 : Array Nat := #[2,4,8]

def edgeCoordinates054_001 : Array Nat := #[1,4,8]

def edgeCoordinates054_002 : Array Nat := #[3,12,8]

def edgeCoordinates054_003 : Array Nat := #[1,2,8]

def edgeCoordinates054_004 : Array Nat := #[7,10,8]

def edgeCoordinates054_005 : Array Nat := #[1,6,8]

def edgeCoordinates054_006 : Array Nat := #[5,6,8]

def edgeCoordinates054_007 : Array Nat := #[7,6,4]

def edgeCoordinates054_008 : Array Nat := #[15,6,4]

def edgeCoordinates054_009 : Array Nat := #[5,14,4]

def edgeCoordinates054_010 : Array Nat := #[13,14,4]

def edgeCoordinates054_011 : Array Nat := #[3,14,12]

def edgeCoordinates054_012 : Array Nat := #[11,14,12]

def edgeCoordinates054_013 : Array Nat := #[1,6,12]

def edgeCoordinates054_014 : Array Nat := #[9,6,12]

def getParentEdgeCoordinates054 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates054_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates054_001 else #[]) else (if edge == 2 then edgeCoordinates054_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates054_003 else #[]) else (if edge == 4 then edgeCoordinates054_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates054_005 else #[]) else (if edge == 6 then edgeCoordinates054_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates054_007 else #[]) else (if edge == 8 then edgeCoordinates054_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates054_009 else #[]) else (if edge == 10 then edgeCoordinates054_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates054_011 else #[]) else (if edge == 12 then edgeCoordinates054_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates054_013 else #[]) else (if edge == 14 then edgeCoordinates054_014 else #[]))))

def edgeCoordinates055_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates055_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates055_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates055_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates055_004 : Array Nat := #[5,10,24,16]

def edgeCoordinates055_005 : Array Nat := #[17,30,24,16]

def edgeCoordinates055_006 : Array Nat := #[5,6,8,16]

def edgeCoordinates055_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates055_008 : Array Nat := #[9,6,20,16]

def edgeCoordinates055_009 : Array Nat := #[17,30,20,16]

def edgeCoordinates055_010 : Array Nat := #[9,10,4,16]

def edgeCoordinates055_011 : Array Nat := #[17,2,12,16]

def edgeCoordinates055_012 : Array Nat := #[9,14,12,16]

def edgeCoordinates055_013 : Array Nat := #[1,10,12,16]

def edgeCoordinates055_014 : Array Nat := #[9,10,12,16]

def edgeCoordinates055_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates055_016 : Array Nat := #[21,2,4,8]

def edgeCoordinates055_017 : Array Nat := #[31,30,12,8]

def edgeCoordinates055_018 : Array Nat := #[17,30,4,8]

def edgeCoordinates055_019 : Array Nat := #[21,2,20,8]

def edgeCoordinates055_020 : Array Nat := #[17,2,20,8]

def edgeCoordinates055_021 : Array Nat := #[27,14,28,8]

def edgeCoordinates055_022 : Array Nat := #[5,14,20,8]

def edgeCoordinates055_023 : Array Nat := #[1,30,4,24]

def edgeCoordinates055_024 : Array Nat := #[21,30,4,24]

def edgeCoordinates055_025 : Array Nat := #[5,18,4,24]

def edgeCoordinates055_026 : Array Nat := #[7,18,28,24]

def edgeCoordinates055_027 : Array Nat := #[1,2,20,24]

def edgeCoordinates055_028 : Array Nat := #[19,2,12,24]

def edgeCoordinates055_029 : Array Nat := #[21,30,20,24]

def edgeCoordinates055_030 : Array Nat := #[3,6,12,24]

def getParentEdgeCoordinates055 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates055_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates055_001 else #[]) else (if edge == 2 then edgeCoordinates055_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates055_003 else #[]) else (if edge == 4 then edgeCoordinates055_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates055_005 else #[]) else (if edge == 6 then edgeCoordinates055_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates055_007 else #[]) else (if edge == 8 then edgeCoordinates055_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates055_009 else #[]) else (if edge == 10 then edgeCoordinates055_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates055_011 else #[]) else (if edge == 12 then edgeCoordinates055_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates055_013 else #[]) else (if edge == 14 then edgeCoordinates055_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates055_015 else #[]) else (if edge == 16 then edgeCoordinates055_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates055_017 else #[]) else (if edge == 18 then edgeCoordinates055_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates055_019 else #[]) else (if edge == 20 then edgeCoordinates055_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates055_021 else #[]) else (if edge == 22 then edgeCoordinates055_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates055_023 else #[]) else (if edge == 24 then edgeCoordinates055_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates055_025 else #[]) else (if edge == 26 then edgeCoordinates055_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates055_027 else #[]) else (if edge == 28 then edgeCoordinates055_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates055_029 else #[]) else (if edge == 30 then edgeCoordinates055_030 else #[])))))

def getParentEdgeCoordinates056 (edge : Nat) : Array Nat :=
  #[]

def getParentEdgeCoordinates057 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates058_000 : Array Nat := #[2,4]

def edgeCoordinates058_001 : Array Nat := #[1,4]

def edgeCoordinates058_002 : Array Nat := #[3,4]

def edgeCoordinates058_003 : Array Nat := #[1,2]

def edgeCoordinates058_004 : Array Nat := #[5,2]

def edgeCoordinates058_005 : Array Nat := #[1,6]

def edgeCoordinates058_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates058 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates058_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates058_001 else #[]) else (if edge == 2 then edgeCoordinates058_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates058_003 else #[]) else (if edge == 4 then edgeCoordinates058_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates058_005 else #[]) else (if edge == 6 then edgeCoordinates058_006 else #[])))

def getParentEdgeCoordinates059 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates060_000 : Array Nat := #[2,4]

def edgeCoordinates060_001 : Array Nat := #[1,4]

def edgeCoordinates060_002 : Array Nat := #[3,4]

def edgeCoordinates060_003 : Array Nat := #[1,2]

def edgeCoordinates060_004 : Array Nat := #[5,2]

def edgeCoordinates060_005 : Array Nat := #[1,6]

def edgeCoordinates060_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates060 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates060_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates060_001 else #[]) else (if edge == 2 then edgeCoordinates060_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates060_003 else #[]) else (if edge == 4 then edgeCoordinates060_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates060_005 else #[]) else (if edge == 6 then edgeCoordinates060_006 else #[])))

def getParentEdgeCoordinates061 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates062_000 : Array Nat := #[2,4]

def edgeCoordinates062_001 : Array Nat := #[1,4]

def edgeCoordinates062_002 : Array Nat := #[3,4]

def edgeCoordinates062_003 : Array Nat := #[1,2]

def edgeCoordinates062_004 : Array Nat := #[5,2]

def edgeCoordinates062_005 : Array Nat := #[1,6]

def edgeCoordinates062_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates062 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates062_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates062_001 else #[]) else (if edge == 2 then edgeCoordinates062_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates062_003 else #[]) else (if edge == 4 then edgeCoordinates062_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates062_005 else #[]) else (if edge == 6 then edgeCoordinates062_006 else #[])))

def edgeCoordinates063_000 : Array Nat := #[2,4]

def edgeCoordinates063_001 : Array Nat := #[1,4]

def edgeCoordinates063_002 : Array Nat := #[3,4]

def edgeCoordinates063_003 : Array Nat := #[3,2]

def edgeCoordinates063_004 : Array Nat := #[7,2]

def edgeCoordinates063_005 : Array Nat := #[7,6]

def edgeCoordinates063_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates063 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates063_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates063_001 else #[]) else (if edge == 2 then edgeCoordinates063_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates063_003 else #[]) else (if edge == 4 then edgeCoordinates063_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates063_005 else #[]) else (if edge == 6 then edgeCoordinates063_006 else #[])))

end TanukiT72.InternalRank16Data
