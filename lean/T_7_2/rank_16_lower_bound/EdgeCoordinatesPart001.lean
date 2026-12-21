import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def edgeCoordinates016_000 : Array Nat := #[2,4]

def edgeCoordinates016_001 : Array Nat := #[1,4]

def edgeCoordinates016_002 : Array Nat := #[3,4]

def edgeCoordinates016_003 : Array Nat := #[1,2]

def edgeCoordinates016_004 : Array Nat := #[5,2]

def edgeCoordinates016_005 : Array Nat := #[1,6]

def edgeCoordinates016_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates016 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates016_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates016_001 else #[]) else (if edge == 2 then edgeCoordinates016_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates016_003 else #[]) else (if edge == 4 then edgeCoordinates016_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates016_005 else #[]) else (if edge == 6 then edgeCoordinates016_006 else #[])))

def edgeCoordinates017_000 : Array Nat := #[2,4,8]

def edgeCoordinates017_001 : Array Nat := #[1,4,8]

def edgeCoordinates017_002 : Array Nat := #[15,12,8]

def edgeCoordinates017_003 : Array Nat := #[1,2,8]

def edgeCoordinates017_004 : Array Nat := #[5,2,8]

def edgeCoordinates017_005 : Array Nat := #[1,6,8]

def edgeCoordinates017_006 : Array Nat := #[5,6,8]

def edgeCoordinates017_007 : Array Nat := #[1,2,4]

def edgeCoordinates017_008 : Array Nat := #[15,2,4]

def edgeCoordinates017_009 : Array Nat := #[1,10,4]

def edgeCoordinates017_010 : Array Nat := #[7,14,4]

def edgeCoordinates017_011 : Array Nat := #[3,14,12]

def edgeCoordinates017_012 : Array Nat := #[9,14,12]

def edgeCoordinates017_013 : Array Nat := #[1,10,12]

def edgeCoordinates017_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates017 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates017_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates017_001 else #[]) else (if edge == 2 then edgeCoordinates017_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates017_003 else #[]) else (if edge == 4 then edgeCoordinates017_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates017_005 else #[]) else (if edge == 6 then edgeCoordinates017_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates017_007 else #[]) else (if edge == 8 then edgeCoordinates017_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates017_009 else #[]) else (if edge == 10 then edgeCoordinates017_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates017_011 else #[]) else (if edge == 12 then edgeCoordinates017_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates017_013 else #[]) else (if edge == 14 then edgeCoordinates017_014 else #[]))))

def getParentEdgeCoordinates018 (edge : Nat) : Array Nat :=
  #[]

def getParentEdgeCoordinates019 (edge : Nat) : Array Nat :=
  #[]

def getParentEdgeCoordinates020 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates021_000 : Array Nat := #[2,4]

def edgeCoordinates021_001 : Array Nat := #[1,4]

def edgeCoordinates021_002 : Array Nat := #[3,4]

def edgeCoordinates021_003 : Array Nat := #[1,2]

def edgeCoordinates021_004 : Array Nat := #[5,2]

def edgeCoordinates021_005 : Array Nat := #[1,6]

def edgeCoordinates021_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates021 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates021_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates021_001 else #[]) else (if edge == 2 then edgeCoordinates021_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates021_003 else #[]) else (if edge == 4 then edgeCoordinates021_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates021_005 else #[]) else (if edge == 6 then edgeCoordinates021_006 else #[])))

def getParentEdgeCoordinates022 (edge : Nat) : Array Nat :=
  #[]

def getParentEdgeCoordinates023 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates024_000 : Array Nat := #[2,4]

def edgeCoordinates024_001 : Array Nat := #[1,4]

def edgeCoordinates024_002 : Array Nat := #[3,4]

def edgeCoordinates024_003 : Array Nat := #[1,2]

def edgeCoordinates024_004 : Array Nat := #[7,2]

def edgeCoordinates024_005 : Array Nat := #[1,6]

def edgeCoordinates024_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates024 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates024_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates024_001 else #[]) else (if edge == 2 then edgeCoordinates024_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates024_003 else #[]) else (if edge == 4 then edgeCoordinates024_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates024_005 else #[]) else (if edge == 6 then edgeCoordinates024_006 else #[])))

def edgeCoordinates025_000 : Array Nat := #[2,4]

def edgeCoordinates025_001 : Array Nat := #[1,4]

def edgeCoordinates025_002 : Array Nat := #[3,4]

def edgeCoordinates025_003 : Array Nat := #[1,2]

def edgeCoordinates025_004 : Array Nat := #[5,2]

def edgeCoordinates025_005 : Array Nat := #[7,6]

def edgeCoordinates025_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates025 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates025_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates025_001 else #[]) else (if edge == 2 then edgeCoordinates025_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates025_003 else #[]) else (if edge == 4 then edgeCoordinates025_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates025_005 else #[]) else (if edge == 6 then edgeCoordinates025_006 else #[])))

def edgeCoordinates026_000 : Array Nat := #[2,4]

def edgeCoordinates026_001 : Array Nat := #[1,4]

def edgeCoordinates026_002 : Array Nat := #[3,4]

def edgeCoordinates026_003 : Array Nat := #[3,2]

def edgeCoordinates026_004 : Array Nat := #[7,2]

def edgeCoordinates026_005 : Array Nat := #[7,6]

def edgeCoordinates026_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates026 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates026_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates026_001 else #[]) else (if edge == 2 then edgeCoordinates026_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates026_003 else #[]) else (if edge == 4 then edgeCoordinates026_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates026_005 else #[]) else (if edge == 6 then edgeCoordinates026_006 else #[])))

def edgeCoordinates027_000 : Array Nat := #[2,4]

def edgeCoordinates027_001 : Array Nat := #[1,4]

def edgeCoordinates027_002 : Array Nat := #[3,4]

def edgeCoordinates027_003 : Array Nat := #[1,2]

def edgeCoordinates027_004 : Array Nat := #[5,2]

def edgeCoordinates027_005 : Array Nat := #[7,6]

def edgeCoordinates027_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates027 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates027_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates027_001 else #[]) else (if edge == 2 then edgeCoordinates027_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates027_003 else #[]) else (if edge == 4 then edgeCoordinates027_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates027_005 else #[]) else (if edge == 6 then edgeCoordinates027_006 else #[])))

def edgeCoordinates028_000 : Array Nat := #[2,4,8]

def edgeCoordinates028_001 : Array Nat := #[1,4,8]

def edgeCoordinates028_002 : Array Nat := #[3,4,8]

def edgeCoordinates028_003 : Array Nat := #[1,2,8]

def edgeCoordinates028_004 : Array Nat := #[13,10,8]

def edgeCoordinates028_005 : Array Nat := #[1,6,8]

def edgeCoordinates028_006 : Array Nat := #[5,6,8]

def edgeCoordinates028_007 : Array Nat := #[1,2,4]

def edgeCoordinates028_008 : Array Nat := #[9,2,4]

def edgeCoordinates028_009 : Array Nat := #[1,10,4]

def edgeCoordinates028_010 : Array Nat := #[9,10,4]

def edgeCoordinates028_011 : Array Nat := #[1,14,12]

def edgeCoordinates028_012 : Array Nat := #[5,2,12]

def edgeCoordinates028_013 : Array Nat := #[1,6,12]

def edgeCoordinates028_014 : Array Nat := #[5,10,12]

def getParentEdgeCoordinates028 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates028_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates028_001 else #[]) else (if edge == 2 then edgeCoordinates028_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates028_003 else #[]) else (if edge == 4 then edgeCoordinates028_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates028_005 else #[]) else (if edge == 6 then edgeCoordinates028_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates028_007 else #[]) else (if edge == 8 then edgeCoordinates028_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates028_009 else #[]) else (if edge == 10 then edgeCoordinates028_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates028_011 else #[]) else (if edge == 12 then edgeCoordinates028_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates028_013 else #[]) else (if edge == 14 then edgeCoordinates028_014 else #[]))))

def getParentEdgeCoordinates029 (edge : Nat) : Array Nat :=
  #[]

def getParentEdgeCoordinates030 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates031_000 : Array Nat := #[2,4]

def edgeCoordinates031_001 : Array Nat := #[1,4]

def edgeCoordinates031_002 : Array Nat := #[3,4]

def edgeCoordinates031_003 : Array Nat := #[1,2]

def edgeCoordinates031_004 : Array Nat := #[5,2]

def edgeCoordinates031_005 : Array Nat := #[1,6]

def edgeCoordinates031_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates031 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates031_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates031_001 else #[]) else (if edge == 2 then edgeCoordinates031_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates031_003 else #[]) else (if edge == 4 then edgeCoordinates031_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates031_005 else #[]) else (if edge == 6 then edgeCoordinates031_006 else #[])))

end TanukiT72.InternalRank16Data
