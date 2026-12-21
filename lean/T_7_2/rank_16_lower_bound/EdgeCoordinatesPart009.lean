import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def edgeCoordinates144_000 : Array Nat := #[2,4,8]

def edgeCoordinates144_001 : Array Nat := #[1,4,8]

def edgeCoordinates144_002 : Array Nat := #[3,4,8]

def edgeCoordinates144_003 : Array Nat := #[1,2,8]

def edgeCoordinates144_004 : Array Nat := #[5,2,8]

def edgeCoordinates144_005 : Array Nat := #[7,6,8]

def edgeCoordinates144_006 : Array Nat := #[3,6,8]

def edgeCoordinates144_007 : Array Nat := #[1,2,4]

def edgeCoordinates144_008 : Array Nat := #[9,2,4]

def edgeCoordinates144_009 : Array Nat := #[1,10,4]

def edgeCoordinates144_010 : Array Nat := #[9,10,4]

def edgeCoordinates144_011 : Array Nat := #[1,14,12]

def edgeCoordinates144_012 : Array Nat := #[9,14,12]

def edgeCoordinates144_013 : Array Nat := #[1,6,12]

def edgeCoordinates144_014 : Array Nat := #[9,6,12]

def getParentEdgeCoordinates144 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates144_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates144_001 else #[]) else (if edge == 2 then edgeCoordinates144_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates144_003 else #[]) else (if edge == 4 then edgeCoordinates144_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates144_005 else #[]) else (if edge == 6 then edgeCoordinates144_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates144_007 else #[]) else (if edge == 8 then edgeCoordinates144_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates144_009 else #[]) else (if edge == 10 then edgeCoordinates144_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates144_011 else #[]) else (if edge == 12 then edgeCoordinates144_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates144_013 else #[]) else (if edge == 14 then edgeCoordinates144_014 else #[]))))

def edgeCoordinates145_000 : Array Nat := #[2,4,8]

def edgeCoordinates145_001 : Array Nat := #[1,4,8]

def edgeCoordinates145_002 : Array Nat := #[3,4,8]

def edgeCoordinates145_003 : Array Nat := #[1,2,8]

def edgeCoordinates145_004 : Array Nat := #[5,2,8]

def edgeCoordinates145_005 : Array Nat := #[7,6,8]

def edgeCoordinates145_006 : Array Nat := #[3,6,8]

def edgeCoordinates145_007 : Array Nat := #[1,2,4]

def edgeCoordinates145_008 : Array Nat := #[9,2,4]

def edgeCoordinates145_009 : Array Nat := #[5,10,4]

def edgeCoordinates145_010 : Array Nat := #[13,10,4]

def edgeCoordinates145_011 : Array Nat := #[3,14,12]

def edgeCoordinates145_012 : Array Nat := #[11,14,12]

def edgeCoordinates145_013 : Array Nat := #[7,6,12]

def edgeCoordinates145_014 : Array Nat := #[9,10,12]

def getParentEdgeCoordinates145 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates145_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates145_001 else #[]) else (if edge == 2 then edgeCoordinates145_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates145_003 else #[]) else (if edge == 4 then edgeCoordinates145_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates145_005 else #[]) else (if edge == 6 then edgeCoordinates145_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates145_007 else #[]) else (if edge == 8 then edgeCoordinates145_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates145_009 else #[]) else (if edge == 10 then edgeCoordinates145_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates145_011 else #[]) else (if edge == 12 then edgeCoordinates145_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates145_013 else #[]) else (if edge == 14 then edgeCoordinates145_014 else #[]))))

def edgeCoordinates146_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates146_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates146_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates146_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates146_004 : Array Nat := #[13,2,24,16]

def edgeCoordinates146_005 : Array Nat := #[1,6,8,16]

def edgeCoordinates146_006 : Array Nat := #[29,14,24,16]

def edgeCoordinates146_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates146_008 : Array Nat := #[9,2,20,16]

def edgeCoordinates146_009 : Array Nat := #[1,10,4,16]

def edgeCoordinates146_010 : Array Nat := #[29,14,20,16]

def edgeCoordinates146_011 : Array Nat := #[1,14,12,16]

def edgeCoordinates146_012 : Array Nat := #[21,2,28,16]

def edgeCoordinates146_013 : Array Nat := #[1,6,12,16]

def edgeCoordinates146_014 : Array Nat := #[9,22,28,16]

def edgeCoordinates146_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates146_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates146_017 : Array Nat := #[1,18,4,8]

def edgeCoordinates146_018 : Array Nat := #[17,18,4,8]

def edgeCoordinates146_019 : Array Nat := #[9,2,20,8]

def edgeCoordinates146_020 : Array Nat := #[25,2,20,8]

def edgeCoordinates146_021 : Array Nat := #[9,6,28,8]

def edgeCoordinates146_022 : Array Nat := #[25,6,28,8]

def edgeCoordinates146_023 : Array Nat := #[5,2,28,24]

def edgeCoordinates146_024 : Array Nat := #[21,2,28,24]

def edgeCoordinates146_025 : Array Nat := #[5,10,28,24]

def edgeCoordinates146_026 : Array Nat := #[21,10,28,24]

def edgeCoordinates146_027 : Array Nat := #[13,2,12,24]

def edgeCoordinates146_028 : Array Nat := #[29,14,20,24]

def edgeCoordinates146_029 : Array Nat := #[13,10,12,24]

def edgeCoordinates146_030 : Array Nat := #[29,6,20,24]

def getParentEdgeCoordinates146 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates146_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates146_001 else #[]) else (if edge == 2 then edgeCoordinates146_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates146_003 else #[]) else (if edge == 4 then edgeCoordinates146_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates146_005 else #[]) else (if edge == 6 then edgeCoordinates146_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates146_007 else #[]) else (if edge == 8 then edgeCoordinates146_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates146_009 else #[]) else (if edge == 10 then edgeCoordinates146_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates146_011 else #[]) else (if edge == 12 then edgeCoordinates146_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates146_013 else #[]) else (if edge == 14 then edgeCoordinates146_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates146_015 else #[]) else (if edge == 16 then edgeCoordinates146_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates146_017 else #[]) else (if edge == 18 then edgeCoordinates146_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates146_019 else #[]) else (if edge == 20 then edgeCoordinates146_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates146_021 else #[]) else (if edge == 22 then edgeCoordinates146_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates146_023 else #[]) else (if edge == 24 then edgeCoordinates146_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates146_025 else #[]) else (if edge == 26 then edgeCoordinates146_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates146_027 else #[]) else (if edge == 28 then edgeCoordinates146_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates146_029 else #[]) else (if edge == 30 then edgeCoordinates146_030 else #[])))))

def edgeCoordinates147_000 : Array Nat := #[2,4]

def edgeCoordinates147_001 : Array Nat := #[1,4]

def edgeCoordinates147_002 : Array Nat := #[3,4]

def edgeCoordinates147_003 : Array Nat := #[1,2]

def edgeCoordinates147_004 : Array Nat := #[5,2]

def edgeCoordinates147_005 : Array Nat := #[1,6]

def edgeCoordinates147_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates147 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates147_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates147_001 else #[]) else (if edge == 2 then edgeCoordinates147_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates147_003 else #[]) else (if edge == 4 then edgeCoordinates147_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates147_005 else #[]) else (if edge == 6 then edgeCoordinates147_006 else #[])))

def edgeCoordinates148_000 : Array Nat := #[2,4,8]

def edgeCoordinates148_001 : Array Nat := #[1,4,8]

def edgeCoordinates148_002 : Array Nat := #[3,4,8]

def edgeCoordinates148_003 : Array Nat := #[1,2,8]

def edgeCoordinates148_004 : Array Nat := #[5,2,8]

def edgeCoordinates148_005 : Array Nat := #[1,14,8]

def edgeCoordinates148_006 : Array Nat := #[5,14,8]

def edgeCoordinates148_007 : Array Nat := #[1,2,4]

def edgeCoordinates148_008 : Array Nat := #[9,2,4]

def edgeCoordinates148_009 : Array Nat := #[1,10,4]

def edgeCoordinates148_010 : Array Nat := #[3,10,4]

def edgeCoordinates148_011 : Array Nat := #[13,2,12]

def edgeCoordinates148_012 : Array Nat := #[5,2,12]

def edgeCoordinates148_013 : Array Nat := #[1,6,12]

def edgeCoordinates148_014 : Array Nat := #[5,6,12]

def getParentEdgeCoordinates148 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates148_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates148_001 else #[]) else (if edge == 2 then edgeCoordinates148_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates148_003 else #[]) else (if edge == 4 then edgeCoordinates148_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates148_005 else #[]) else (if edge == 6 then edgeCoordinates148_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates148_007 else #[]) else (if edge == 8 then edgeCoordinates148_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates148_009 else #[]) else (if edge == 10 then edgeCoordinates148_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates148_011 else #[]) else (if edge == 12 then edgeCoordinates148_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates148_013 else #[]) else (if edge == 14 then edgeCoordinates148_014 else #[]))))

def edgeCoordinates149_000 : Array Nat := #[2,4,8]

def edgeCoordinates149_001 : Array Nat := #[1,4,8]

def edgeCoordinates149_002 : Array Nat := #[3,12,8]

def edgeCoordinates149_003 : Array Nat := #[1,2,8]

def edgeCoordinates149_004 : Array Nat := #[5,10,8]

def edgeCoordinates149_005 : Array Nat := #[15,14,8]

def edgeCoordinates149_006 : Array Nat := #[3,6,8]

def edgeCoordinates149_007 : Array Nat := #[1,2,4]

def edgeCoordinates149_008 : Array Nat := #[9,2,4]

def edgeCoordinates149_009 : Array Nat := #[5,10,4]

def edgeCoordinates149_010 : Array Nat := #[13,10,4]

def edgeCoordinates149_011 : Array Nat := #[1,2,12]

def edgeCoordinates149_012 : Array Nat := #[9,2,12]

def edgeCoordinates149_013 : Array Nat := #[13,10,12]

def edgeCoordinates149_014 : Array Nat := #[5,10,12]

def getParentEdgeCoordinates149 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates149_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates149_001 else #[]) else (if edge == 2 then edgeCoordinates149_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates149_003 else #[]) else (if edge == 4 then edgeCoordinates149_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates149_005 else #[]) else (if edge == 6 then edgeCoordinates149_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates149_007 else #[]) else (if edge == 8 then edgeCoordinates149_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates149_009 else #[]) else (if edge == 10 then edgeCoordinates149_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates149_011 else #[]) else (if edge == 12 then edgeCoordinates149_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates149_013 else #[]) else (if edge == 14 then edgeCoordinates149_014 else #[]))))

def edgeCoordinates150_000 : Array Nat := #[2,4,8]

def edgeCoordinates150_001 : Array Nat := #[1,4,8]

def edgeCoordinates150_002 : Array Nat := #[7,4,8]

def edgeCoordinates150_003 : Array Nat := #[1,2,8]

def edgeCoordinates150_004 : Array Nat := #[7,10,8]

def edgeCoordinates150_005 : Array Nat := #[1,6,8]

def edgeCoordinates150_006 : Array Nat := #[5,14,8]

def edgeCoordinates150_007 : Array Nat := #[1,2,4]

def edgeCoordinates150_008 : Array Nat := #[9,2,4]

def edgeCoordinates150_009 : Array Nat := #[5,10,4]

def edgeCoordinates150_010 : Array Nat := #[7,10,4]

def edgeCoordinates150_011 : Array Nat := #[13,14,12]

def edgeCoordinates150_012 : Array Nat := #[9,14,12]

def edgeCoordinates150_013 : Array Nat := #[7,6,12]

def edgeCoordinates150_014 : Array Nat := #[15,6,12]

def getParentEdgeCoordinates150 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates150_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates150_001 else #[]) else (if edge == 2 then edgeCoordinates150_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates150_003 else #[]) else (if edge == 4 then edgeCoordinates150_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates150_005 else #[]) else (if edge == 6 then edgeCoordinates150_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates150_007 else #[]) else (if edge == 8 then edgeCoordinates150_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates150_009 else #[]) else (if edge == 10 then edgeCoordinates150_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates150_011 else #[]) else (if edge == 12 then edgeCoordinates150_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates150_013 else #[]) else (if edge == 14 then edgeCoordinates150_014 else #[]))))

def edgeCoordinates151_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates151_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates151_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates151_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates151_004 : Array Nat := #[5,10,8,16]

def edgeCoordinates151_005 : Array Nat := #[1,6,8,16]

def edgeCoordinates151_006 : Array Nat := #[5,30,8,16]

def edgeCoordinates151_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates151_008 : Array Nat := #[9,2,4,16]

def edgeCoordinates151_009 : Array Nat := #[5,10,20,16]

def edgeCoordinates151_010 : Array Nat := #[13,10,20,16]

def edgeCoordinates151_011 : Array Nat := #[17,30,12,16]

def edgeCoordinates151_012 : Array Nat := #[9,30,12,16]

def edgeCoordinates151_013 : Array Nat := #[17,6,28,16]

def edgeCoordinates151_014 : Array Nat := #[21,6,28,16]

def edgeCoordinates151_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates151_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates151_017 : Array Nat := #[1,18,4,8]

def edgeCoordinates151_018 : Array Nat := #[17,18,4,8]

def edgeCoordinates151_019 : Array Nat := #[1,10,20,8]

def edgeCoordinates151_020 : Array Nat := #[5,10,20,8]

def edgeCoordinates151_021 : Array Nat := #[1,26,20,8]

def edgeCoordinates151_022 : Array Nat := #[5,26,20,8]

def edgeCoordinates151_023 : Array Nat := #[5,6,28,24]

def edgeCoordinates151_024 : Array Nat := #[21,6,28,24]

def edgeCoordinates151_025 : Array Nat := #[5,22,28,24]

def edgeCoordinates151_026 : Array Nat := #[9,22,28,24]

def edgeCoordinates151_027 : Array Nat := #[1,14,12,24]

def edgeCoordinates151_028 : Array Nat := #[9,14,12,24]

def edgeCoordinates151_029 : Array Nat := #[1,30,12,24]

def edgeCoordinates151_030 : Array Nat := #[17,30,12,24]

def getParentEdgeCoordinates151 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates151_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates151_001 else #[]) else (if edge == 2 then edgeCoordinates151_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates151_003 else #[]) else (if edge == 4 then edgeCoordinates151_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates151_005 else #[]) else (if edge == 6 then edgeCoordinates151_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates151_007 else #[]) else (if edge == 8 then edgeCoordinates151_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates151_009 else #[]) else (if edge == 10 then edgeCoordinates151_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates151_011 else #[]) else (if edge == 12 then edgeCoordinates151_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates151_013 else #[]) else (if edge == 14 then edgeCoordinates151_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates151_015 else #[]) else (if edge == 16 then edgeCoordinates151_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates151_017 else #[]) else (if edge == 18 then edgeCoordinates151_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates151_019 else #[]) else (if edge == 20 then edgeCoordinates151_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates151_021 else #[]) else (if edge == 22 then edgeCoordinates151_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates151_023 else #[]) else (if edge == 24 then edgeCoordinates151_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates151_025 else #[]) else (if edge == 26 then edgeCoordinates151_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates151_027 else #[]) else (if edge == 28 then edgeCoordinates151_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates151_029 else #[]) else (if edge == 30 then edgeCoordinates151_030 else #[])))))

def edgeCoordinates152_000 : Array Nat := #[2,4]

def edgeCoordinates152_001 : Array Nat := #[1,4]

def edgeCoordinates152_002 : Array Nat := #[7,4]

def edgeCoordinates152_003 : Array Nat := #[1,2]

def edgeCoordinates152_004 : Array Nat := #[5,2]

def edgeCoordinates152_005 : Array Nat := #[7,6]

def edgeCoordinates152_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates152 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates152_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates152_001 else #[]) else (if edge == 2 then edgeCoordinates152_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates152_003 else #[]) else (if edge == 4 then edgeCoordinates152_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates152_005 else #[]) else (if edge == 6 then edgeCoordinates152_006 else #[])))

def edgeCoordinates153_000 : Array Nat := #[2,4,8]

def edgeCoordinates153_001 : Array Nat := #[1,4,8]

def edgeCoordinates153_002 : Array Nat := #[3,4,8]

def edgeCoordinates153_003 : Array Nat := #[1,2,8]

def edgeCoordinates153_004 : Array Nat := #[13,2,8]

def edgeCoordinates153_005 : Array Nat := #[1,6,8]

def edgeCoordinates153_006 : Array Nat := #[3,6,8]

def edgeCoordinates153_007 : Array Nat := #[1,2,4]

def edgeCoordinates153_008 : Array Nat := #[9,2,4]

def edgeCoordinates153_009 : Array Nat := #[1,10,4]

def edgeCoordinates153_010 : Array Nat := #[9,10,4]

def edgeCoordinates153_011 : Array Nat := #[13,2,12]

def edgeCoordinates153_012 : Array Nat := #[5,2,12]

def edgeCoordinates153_013 : Array Nat := #[1,6,12]

def edgeCoordinates153_014 : Array Nat := #[9,6,12]

def getParentEdgeCoordinates153 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates153_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates153_001 else #[]) else (if edge == 2 then edgeCoordinates153_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates153_003 else #[]) else (if edge == 4 then edgeCoordinates153_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates153_005 else #[]) else (if edge == 6 then edgeCoordinates153_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates153_007 else #[]) else (if edge == 8 then edgeCoordinates153_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates153_009 else #[]) else (if edge == 10 then edgeCoordinates153_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates153_011 else #[]) else (if edge == 12 then edgeCoordinates153_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates153_013 else #[]) else (if edge == 14 then edgeCoordinates153_014 else #[]))))

def edgeCoordinates154_000 : Array Nat := #[2,4,8]

def edgeCoordinates154_001 : Array Nat := #[1,4,8]

def edgeCoordinates154_002 : Array Nat := #[3,12,8]

def edgeCoordinates154_003 : Array Nat := #[3,2,8]

def edgeCoordinates154_004 : Array Nat := #[15,10,8]

def edgeCoordinates154_005 : Array Nat := #[1,6,8]

def edgeCoordinates154_006 : Array Nat := #[5,14,8]

def edgeCoordinates154_007 : Array Nat := #[1,2,4]

def edgeCoordinates154_008 : Array Nat := #[9,2,4]

def edgeCoordinates154_009 : Array Nat := #[5,10,4]

def edgeCoordinates154_010 : Array Nat := #[9,10,4]

def edgeCoordinates154_011 : Array Nat := #[3,14,12]

def edgeCoordinates154_012 : Array Nat := #[11,14,12]

def edgeCoordinates154_013 : Array Nat := #[7,6,12]

def edgeCoordinates154_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates154 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates154_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates154_001 else #[]) else (if edge == 2 then edgeCoordinates154_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates154_003 else #[]) else (if edge == 4 then edgeCoordinates154_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates154_005 else #[]) else (if edge == 6 then edgeCoordinates154_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates154_007 else #[]) else (if edge == 8 then edgeCoordinates154_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates154_009 else #[]) else (if edge == 10 then edgeCoordinates154_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates154_011 else #[]) else (if edge == 12 then edgeCoordinates154_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates154_013 else #[]) else (if edge == 14 then edgeCoordinates154_014 else #[]))))

def edgeCoordinates155_000 : Array Nat := #[2,4,8]

def edgeCoordinates155_001 : Array Nat := #[1,12,8]

def edgeCoordinates155_002 : Array Nat := #[3,4,8]

def edgeCoordinates155_003 : Array Nat := #[3,2,8]

def edgeCoordinates155_004 : Array Nat := #[7,10,8]

def edgeCoordinates155_005 : Array Nat := #[7,6,8]

def edgeCoordinates155_006 : Array Nat := #[13,14,8]

def edgeCoordinates155_007 : Array Nat := #[1,2,4]

def edgeCoordinates155_008 : Array Nat := #[9,2,4]

def edgeCoordinates155_009 : Array Nat := #[1,10,4]

def edgeCoordinates155_010 : Array Nat := #[13,10,4]

def edgeCoordinates155_011 : Array Nat := #[3,14,12]

def edgeCoordinates155_012 : Array Nat := #[11,14,12]

def edgeCoordinates155_013 : Array Nat := #[1,6,12]

def edgeCoordinates155_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates155 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates155_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates155_001 else #[]) else (if edge == 2 then edgeCoordinates155_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates155_003 else #[]) else (if edge == 4 then edgeCoordinates155_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates155_005 else #[]) else (if edge == 6 then edgeCoordinates155_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates155_007 else #[]) else (if edge == 8 then edgeCoordinates155_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates155_009 else #[]) else (if edge == 10 then edgeCoordinates155_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates155_011 else #[]) else (if edge == 12 then edgeCoordinates155_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates155_013 else #[]) else (if edge == 14 then edgeCoordinates155_014 else #[]))))

def edgeCoordinates156_000 : Array Nat := #[2,4,8]

def edgeCoordinates156_001 : Array Nat := #[5,4,8]

def edgeCoordinates156_002 : Array Nat := #[3,4,8]

def edgeCoordinates156_003 : Array Nat := #[1,2,8]

def edgeCoordinates156_004 : Array Nat := #[13,10,8]

def edgeCoordinates156_005 : Array Nat := #[1,6,8]

def edgeCoordinates156_006 : Array Nat := #[5,14,8]

def edgeCoordinates156_007 : Array Nat := #[1,2,4]

def edgeCoordinates156_008 : Array Nat := #[9,2,4]

def edgeCoordinates156_009 : Array Nat := #[15,10,4]

def edgeCoordinates156_010 : Array Nat := #[13,10,4]

def edgeCoordinates156_011 : Array Nat := #[15,14,12]

def edgeCoordinates156_012 : Array Nat := #[5,14,12]

def edgeCoordinates156_013 : Array Nat := #[7,6,12]

def edgeCoordinates156_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates156 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates156_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates156_001 else #[]) else (if edge == 2 then edgeCoordinates156_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates156_003 else #[]) else (if edge == 4 then edgeCoordinates156_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates156_005 else #[]) else (if edge == 6 then edgeCoordinates156_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates156_007 else #[]) else (if edge == 8 then edgeCoordinates156_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates156_009 else #[]) else (if edge == 10 then edgeCoordinates156_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates156_011 else #[]) else (if edge == 12 then edgeCoordinates156_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates156_013 else #[]) else (if edge == 14 then edgeCoordinates156_014 else #[]))))

def edgeCoordinates157_000 : Array Nat := #[2,4,8]

def edgeCoordinates157_001 : Array Nat := #[1,4,8]

def edgeCoordinates157_002 : Array Nat := #[7,12,8]

def edgeCoordinates157_003 : Array Nat := #[9,10,8]

def edgeCoordinates157_004 : Array Nat := #[7,2,8]

def edgeCoordinates157_005 : Array Nat := #[7,6,8]

def edgeCoordinates157_006 : Array Nat := #[11,14,8]

def edgeCoordinates157_007 : Array Nat := #[1,2,4]

def edgeCoordinates157_008 : Array Nat := #[9,2,4]

def edgeCoordinates157_009 : Array Nat := #[5,10,4]

def edgeCoordinates157_010 : Array Nat := #[13,10,4]

def edgeCoordinates157_011 : Array Nat := #[3,2,12]

def edgeCoordinates157_012 : Array Nat := #[11,14,12]

def edgeCoordinates157_013 : Array Nat := #[7,10,12]

def edgeCoordinates157_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates157 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates157_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates157_001 else #[]) else (if edge == 2 then edgeCoordinates157_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates157_003 else #[]) else (if edge == 4 then edgeCoordinates157_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates157_005 else #[]) else (if edge == 6 then edgeCoordinates157_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates157_007 else #[]) else (if edge == 8 then edgeCoordinates157_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates157_009 else #[]) else (if edge == 10 then edgeCoordinates157_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates157_011 else #[]) else (if edge == 12 then edgeCoordinates157_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates157_013 else #[]) else (if edge == 14 then edgeCoordinates157_014 else #[]))))

def edgeCoordinates158_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates158_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates158_002 : Array Nat := #[11,12,24,16]

def edgeCoordinates158_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates158_004 : Array Nat := #[5,2,8,16]

def edgeCoordinates158_005 : Array Nat := #[7,14,24,16]

def edgeCoordinates158_006 : Array Nat := #[5,6,8,16]

def edgeCoordinates158_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates158_008 : Array Nat := #[9,18,4,16]

def edgeCoordinates158_009 : Array Nat := #[11,10,4,16]

def edgeCoordinates158_010 : Array Nat := #[19,26,4,16]

def edgeCoordinates158_011 : Array Nat := #[3,18,12,16]

def edgeCoordinates158_012 : Array Nat := #[11,2,12,16]

def edgeCoordinates158_013 : Array Nat := #[1,26,28,16]

def edgeCoordinates158_014 : Array Nat := #[9,10,28,16]

def edgeCoordinates158_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates158_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates158_017 : Array Nat := #[9,18,4,8]

def edgeCoordinates158_018 : Array Nat := #[25,18,4,8]

def edgeCoordinates158_019 : Array Nat := #[1,2,20,8]

def edgeCoordinates158_020 : Array Nat := #[17,2,20,8]

def edgeCoordinates158_021 : Array Nat := #[9,18,20,8]

def edgeCoordinates158_022 : Array Nat := #[25,18,20,8]

def edgeCoordinates158_023 : Array Nat := #[3,26,4,24]

def edgeCoordinates158_024 : Array Nat := #[19,26,4,24]

def edgeCoordinates158_025 : Array Nat := #[11,10,4,24]

def edgeCoordinates158_026 : Array Nat := #[27,10,4,24]

def edgeCoordinates158_027 : Array Nat := #[27,2,12,24]

def edgeCoordinates158_028 : Array Nat := #[11,2,12,24]

def edgeCoordinates158_029 : Array Nat := #[19,18,12,24]

def edgeCoordinates158_030 : Array Nat := #[3,18,12,24]

def getParentEdgeCoordinates158 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates158_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates158_001 else #[]) else (if edge == 2 then edgeCoordinates158_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates158_003 else #[]) else (if edge == 4 then edgeCoordinates158_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates158_005 else #[]) else (if edge == 6 then edgeCoordinates158_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates158_007 else #[]) else (if edge == 8 then edgeCoordinates158_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates158_009 else #[]) else (if edge == 10 then edgeCoordinates158_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates158_011 else #[]) else (if edge == 12 then edgeCoordinates158_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates158_013 else #[]) else (if edge == 14 then edgeCoordinates158_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates158_015 else #[]) else (if edge == 16 then edgeCoordinates158_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates158_017 else #[]) else (if edge == 18 then edgeCoordinates158_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates158_019 else #[]) else (if edge == 20 then edgeCoordinates158_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates158_021 else #[]) else (if edge == 22 then edgeCoordinates158_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates158_023 else #[]) else (if edge == 24 then edgeCoordinates158_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates158_025 else #[]) else (if edge == 26 then edgeCoordinates158_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates158_027 else #[]) else (if edge == 28 then edgeCoordinates158_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates158_029 else #[]) else (if edge == 30 then edgeCoordinates158_030 else #[])))))

def edgeCoordinates159_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates159_001 : Array Nat := #[5,12,24,16]

def edgeCoordinates159_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates159_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates159_004 : Array Nat := #[5,10,24,16]

def edgeCoordinates159_005 : Array Nat := #[1,6,8,16]

def edgeCoordinates159_006 : Array Nat := #[21,6,24,16]

def edgeCoordinates159_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates159_008 : Array Nat := #[9,2,20,16]

def edgeCoordinates159_009 : Array Nat := #[1,26,20,16]

def edgeCoordinates159_010 : Array Nat := #[9,26,4,16]

def edgeCoordinates159_011 : Array Nat := #[15,14,12,16]

def edgeCoordinates159_012 : Array Nat := #[23,30,28,16]

def edgeCoordinates159_013 : Array Nat := #[11,26,28,16]

def edgeCoordinates159_014 : Array Nat := #[19,26,12,16]

def edgeCoordinates159_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates159_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates159_017 : Array Nat := #[1,18,4,8]

def edgeCoordinates159_018 : Array Nat := #[17,18,4,8]

def edgeCoordinates159_019 : Array Nat := #[9,2,20,8]

def edgeCoordinates159_020 : Array Nat := #[25,2,20,8]

def edgeCoordinates159_021 : Array Nat := #[1,26,20,8]

def edgeCoordinates159_022 : Array Nat := #[17,26,20,8]

def edgeCoordinates159_023 : Array Nat := #[29,6,28,24]

def edgeCoordinates159_024 : Array Nat := #[13,6,28,24]

def edgeCoordinates159_025 : Array Nat := #[29,22,28,24]

def edgeCoordinates159_026 : Array Nat := #[13,22,28,24]

def edgeCoordinates159_027 : Array Nat := #[13,2,12,24]

def edgeCoordinates159_028 : Array Nat := #[5,22,12,24]

def edgeCoordinates159_029 : Array Nat := #[13,18,12,24]

def edgeCoordinates159_030 : Array Nat := #[5,6,12,24]

def getParentEdgeCoordinates159 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates159_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates159_001 else #[]) else (if edge == 2 then edgeCoordinates159_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates159_003 else #[]) else (if edge == 4 then edgeCoordinates159_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates159_005 else #[]) else (if edge == 6 then edgeCoordinates159_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates159_007 else #[]) else (if edge == 8 then edgeCoordinates159_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates159_009 else #[]) else (if edge == 10 then edgeCoordinates159_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates159_011 else #[]) else (if edge == 12 then edgeCoordinates159_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates159_013 else #[]) else (if edge == 14 then edgeCoordinates159_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates159_015 else #[]) else (if edge == 16 then edgeCoordinates159_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates159_017 else #[]) else (if edge == 18 then edgeCoordinates159_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates159_019 else #[]) else (if edge == 20 then edgeCoordinates159_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates159_021 else #[]) else (if edge == 22 then edgeCoordinates159_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates159_023 else #[]) else (if edge == 24 then edgeCoordinates159_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates159_025 else #[]) else (if edge == 26 then edgeCoordinates159_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates159_027 else #[]) else (if edge == 28 then edgeCoordinates159_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates159_029 else #[]) else (if edge == 30 then edgeCoordinates159_030 else #[])))))

end TanukiT72.InternalRank16Data
