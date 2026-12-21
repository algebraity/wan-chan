import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def edgeCoordinates176_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates176_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates176_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates176_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates176_004 : Array Nat := #[21,2,8,16]

def edgeCoordinates176_005 : Array Nat := #[1,6,8,16]

def edgeCoordinates176_006 : Array Nat := #[3,6,8,16]

def edgeCoordinates176_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates176_008 : Array Nat := #[9,18,4,16]

def edgeCoordinates176_009 : Array Nat := #[1,10,4,16]

def edgeCoordinates176_010 : Array Nat := #[9,26,4,16]

def edgeCoordinates176_011 : Array Nat := #[1,14,12,16]

def edgeCoordinates176_012 : Array Nat := #[9,30,12,16]

def edgeCoordinates176_013 : Array Nat := #[1,6,12,16]

def edgeCoordinates176_014 : Array Nat := #[9,22,12,16]

def edgeCoordinates176_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates176_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates176_017 : Array Nat := #[9,18,4,8]

def edgeCoordinates176_018 : Array Nat := #[25,18,4,8]

def edgeCoordinates176_019 : Array Nat := #[1,10,20,8]

def edgeCoordinates176_020 : Array Nat := #[5,10,20,8]

def edgeCoordinates176_021 : Array Nat := #[9,26,20,8]

def edgeCoordinates176_022 : Array Nat := #[13,26,20,8]

def edgeCoordinates176_023 : Array Nat := #[1,2,28,24]

def edgeCoordinates176_024 : Array Nat := #[17,2,28,24]

def edgeCoordinates176_025 : Array Nat := #[25,18,28,24]

def edgeCoordinates176_026 : Array Nat := #[9,18,28,24]

def edgeCoordinates176_027 : Array Nat := #[3,26,20,24]

def edgeCoordinates176_028 : Array Nat := #[19,26,20,24]

def edgeCoordinates176_029 : Array Nat := #[1,6,20,24]

def edgeCoordinates176_030 : Array Nat := #[27,10,20,24]

def getParentEdgeCoordinates176 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates176_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates176_001 else #[]) else (if edge == 2 then edgeCoordinates176_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates176_003 else #[]) else (if edge == 4 then edgeCoordinates176_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates176_005 else #[]) else (if edge == 6 then edgeCoordinates176_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates176_007 else #[]) else (if edge == 8 then edgeCoordinates176_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates176_009 else #[]) else (if edge == 10 then edgeCoordinates176_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates176_011 else #[]) else (if edge == 12 then edgeCoordinates176_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates176_013 else #[]) else (if edge == 14 then edgeCoordinates176_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates176_015 else #[]) else (if edge == 16 then edgeCoordinates176_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates176_017 else #[]) else (if edge == 18 then edgeCoordinates176_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates176_019 else #[]) else (if edge == 20 then edgeCoordinates176_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates176_021 else #[]) else (if edge == 22 then edgeCoordinates176_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates176_023 else #[]) else (if edge == 24 then edgeCoordinates176_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates176_025 else #[]) else (if edge == 26 then edgeCoordinates176_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates176_027 else #[]) else (if edge == 28 then edgeCoordinates176_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates176_029 else #[]) else (if edge == 30 then edgeCoordinates176_030 else #[])))))

def edgeCoordinates177_000 : Array Nat := #[2,4,8]

def edgeCoordinates177_001 : Array Nat := #[1,4,8]

def edgeCoordinates177_002 : Array Nat := #[3,12,8]

def edgeCoordinates177_003 : Array Nat := #[1,2,8]

def edgeCoordinates177_004 : Array Nat := #[5,10,8]

def edgeCoordinates177_005 : Array Nat := #[9,6,8]

def edgeCoordinates177_006 : Array Nat := #[13,14,8]

def edgeCoordinates177_007 : Array Nat := #[1,2,4]

def edgeCoordinates177_008 : Array Nat := #[9,2,4]

def edgeCoordinates177_009 : Array Nat := #[5,10,4]

def edgeCoordinates177_010 : Array Nat := #[13,10,4]

def edgeCoordinates177_011 : Array Nat := #[1,14,12]

def edgeCoordinates177_012 : Array Nat := #[11,2,12]

def edgeCoordinates177_013 : Array Nat := #[13,6,12]

def edgeCoordinates177_014 : Array Nat := #[5,6,12]

def getParentEdgeCoordinates177 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates177_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates177_001 else #[]) else (if edge == 2 then edgeCoordinates177_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates177_003 else #[]) else (if edge == 4 then edgeCoordinates177_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates177_005 else #[]) else (if edge == 6 then edgeCoordinates177_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates177_007 else #[]) else (if edge == 8 then edgeCoordinates177_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates177_009 else #[]) else (if edge == 10 then edgeCoordinates177_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates177_011 else #[]) else (if edge == 12 then edgeCoordinates177_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates177_013 else #[]) else (if edge == 14 then edgeCoordinates177_014 else #[]))))

def edgeCoordinates178_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates178_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates178_002 : Array Nat := #[3,12,8,16]

def edgeCoordinates178_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates178_004 : Array Nat := #[5,10,8,16]

def edgeCoordinates178_005 : Array Nat := #[15,30,24,16]

def edgeCoordinates178_006 : Array Nat := #[3,6,24,16]

def edgeCoordinates178_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates178_008 : Array Nat := #[9,2,4,16]

def edgeCoordinates178_009 : Array Nat := #[5,10,20,16]

def edgeCoordinates178_010 : Array Nat := #[13,10,20,16]

def edgeCoordinates178_011 : Array Nat := #[1,18,12,16]

def edgeCoordinates178_012 : Array Nat := #[9,18,12,16]

def edgeCoordinates178_013 : Array Nat := #[13,26,28,16]

def edgeCoordinates178_014 : Array Nat := #[5,26,28,16]

def edgeCoordinates178_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates178_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates178_017 : Array Nat := #[1,18,12,8]

def edgeCoordinates178_018 : Array Nat := #[17,18,12,8]

def edgeCoordinates178_019 : Array Nat := #[1,2,20,8]

def edgeCoordinates178_020 : Array Nat := #[5,10,20,8]

def edgeCoordinates178_021 : Array Nat := #[1,18,28,8]

def edgeCoordinates178_022 : Array Nat := #[13,26,28,8]

def edgeCoordinates178_023 : Array Nat := #[1,2,28,24]

def edgeCoordinates178_024 : Array Nat := #[17,2,28,24]

def edgeCoordinates178_025 : Array Nat := #[1,18,4,24]

def edgeCoordinates178_026 : Array Nat := #[17,18,4,24]

def edgeCoordinates178_027 : Array Nat := #[1,2,12,24]

def edgeCoordinates178_028 : Array Nat := #[17,2,12,24]

def edgeCoordinates178_029 : Array Nat := #[1,18,20,24]

def edgeCoordinates178_030 : Array Nat := #[5,10,12,24]

def getParentEdgeCoordinates178 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates178_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates178_001 else #[]) else (if edge == 2 then edgeCoordinates178_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates178_003 else #[]) else (if edge == 4 then edgeCoordinates178_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates178_005 else #[]) else (if edge == 6 then edgeCoordinates178_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates178_007 else #[]) else (if edge == 8 then edgeCoordinates178_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates178_009 else #[]) else (if edge == 10 then edgeCoordinates178_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates178_011 else #[]) else (if edge == 12 then edgeCoordinates178_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates178_013 else #[]) else (if edge == 14 then edgeCoordinates178_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates178_015 else #[]) else (if edge == 16 then edgeCoordinates178_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates178_017 else #[]) else (if edge == 18 then edgeCoordinates178_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates178_019 else #[]) else (if edge == 20 then edgeCoordinates178_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates178_021 else #[]) else (if edge == 22 then edgeCoordinates178_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates178_023 else #[]) else (if edge == 24 then edgeCoordinates178_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates178_025 else #[]) else (if edge == 26 then edgeCoordinates178_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates178_027 else #[]) else (if edge == 28 then edgeCoordinates178_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates178_029 else #[]) else (if edge == 30 then edgeCoordinates178_030 else #[])))))

def edgeCoordinates179_000 : Array Nat := #[2,4,8]

def edgeCoordinates179_001 : Array Nat := #[1,12,8]

def edgeCoordinates179_002 : Array Nat := #[11,12,8]

def edgeCoordinates179_003 : Array Nat := #[1,2,8]

def edgeCoordinates179_004 : Array Nat := #[13,2,8]

def edgeCoordinates179_005 : Array Nat := #[15,14,8]

def edgeCoordinates179_006 : Array Nat := #[11,6,8]

def edgeCoordinates179_007 : Array Nat := #[1,2,4]

def edgeCoordinates179_008 : Array Nat := #[13,2,4]

def edgeCoordinates179_009 : Array Nat := #[15,14,4]

def edgeCoordinates179_010 : Array Nat := #[13,10,4]

def edgeCoordinates179_011 : Array Nat := #[15,2,12]

def edgeCoordinates179_012 : Array Nat := #[5,14,12]

def edgeCoordinates179_013 : Array Nat := #[7,10,12]

def edgeCoordinates179_014 : Array Nat := #[5,6,12]

def getParentEdgeCoordinates179 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates179_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates179_001 else #[]) else (if edge == 2 then edgeCoordinates179_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates179_003 else #[]) else (if edge == 4 then edgeCoordinates179_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates179_005 else #[]) else (if edge == 6 then edgeCoordinates179_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates179_007 else #[]) else (if edge == 8 then edgeCoordinates179_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates179_009 else #[]) else (if edge == 10 then edgeCoordinates179_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates179_011 else #[]) else (if edge == 12 then edgeCoordinates179_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates179_013 else #[]) else (if edge == 14 then edgeCoordinates179_014 else #[]))))

def edgeCoordinates180_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates180_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates180_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates180_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates180_004 : Array Nat := #[5,18,8,16]

def edgeCoordinates180_005 : Array Nat := #[23,30,24,16]

def edgeCoordinates180_006 : Array Nat := #[3,6,24,16]

def edgeCoordinates180_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates180_008 : Array Nat := #[9,18,4,16]

def edgeCoordinates180_009 : Array Nat := #[1,10,4,16]

def edgeCoordinates180_010 : Array Nat := #[9,26,4,16]

def edgeCoordinates180_011 : Array Nat := #[13,2,12,16]

def edgeCoordinates180_012 : Array Nat := #[5,18,12,16]

def edgeCoordinates180_013 : Array Nat := #[1,6,12,16]

def edgeCoordinates180_014 : Array Nat := #[25,22,12,16]

def edgeCoordinates180_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates180_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates180_017 : Array Nat := #[9,18,4,8]

def edgeCoordinates180_018 : Array Nat := #[25,18,4,8]

def edgeCoordinates180_019 : Array Nat := #[29,30,20,8]

def edgeCoordinates180_020 : Array Nat := #[13,10,28,8]

def edgeCoordinates180_021 : Array Nat := #[21,14,20,8]

def edgeCoordinates180_022 : Array Nat := #[5,26,28,8]

def edgeCoordinates180_023 : Array Nat := #[3,2,28,24]

def edgeCoordinates180_024 : Array Nat := #[19,2,28,24]

def edgeCoordinates180_025 : Array Nat := #[11,18,28,24]

def edgeCoordinates180_026 : Array Nat := #[27,18,28,24]

def edgeCoordinates180_027 : Array Nat := #[15,2,20,24]

def edgeCoordinates180_028 : Array Nat := #[31,14,20,24]

def edgeCoordinates180_029 : Array Nat := #[31,10,20,24]

def edgeCoordinates180_030 : Array Nat := #[23,18,20,24]

def getParentEdgeCoordinates180 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates180_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates180_001 else #[]) else (if edge == 2 then edgeCoordinates180_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates180_003 else #[]) else (if edge == 4 then edgeCoordinates180_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates180_005 else #[]) else (if edge == 6 then edgeCoordinates180_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates180_007 else #[]) else (if edge == 8 then edgeCoordinates180_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates180_009 else #[]) else (if edge == 10 then edgeCoordinates180_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates180_011 else #[]) else (if edge == 12 then edgeCoordinates180_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates180_013 else #[]) else (if edge == 14 then edgeCoordinates180_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates180_015 else #[]) else (if edge == 16 then edgeCoordinates180_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates180_017 else #[]) else (if edge == 18 then edgeCoordinates180_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates180_019 else #[]) else (if edge == 20 then edgeCoordinates180_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates180_021 else #[]) else (if edge == 22 then edgeCoordinates180_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates180_023 else #[]) else (if edge == 24 then edgeCoordinates180_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates180_025 else #[]) else (if edge == 26 then edgeCoordinates180_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates180_027 else #[]) else (if edge == 28 then edgeCoordinates180_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates180_029 else #[]) else (if edge == 30 then edgeCoordinates180_030 else #[])))))

def edgeCoordinates181_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates181_001 : Array Nat := #[1,12,8,16]

def edgeCoordinates181_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates181_003 : Array Nat := #[3,2,24,16]

def edgeCoordinates181_004 : Array Nat := #[23,10,24,16]

def edgeCoordinates181_005 : Array Nat := #[7,22,24,16]

def edgeCoordinates181_006 : Array Nat := #[5,14,24,16]

def edgeCoordinates181_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates181_008 : Array Nat := #[9,18,4,16]

def edgeCoordinates181_009 : Array Nat := #[1,10,4,16]

def edgeCoordinates181_010 : Array Nat := #[29,10,4,16]

def edgeCoordinates181_011 : Array Nat := #[17,30,12,16]

def edgeCoordinates181_012 : Array Nat := #[11,14,12,16]

def edgeCoordinates181_013 : Array Nat := #[17,22,12,16]

def edgeCoordinates181_014 : Array Nat := #[25,6,12,16]

def edgeCoordinates181_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates181_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates181_017 : Array Nat := #[9,18,4,8]

def edgeCoordinates181_018 : Array Nat := #[17,22,12,8]

def edgeCoordinates181_019 : Array Nat := #[1,22,28,8]

def edgeCoordinates181_020 : Array Nat := #[13,30,28,8]

def edgeCoordinates181_021 : Array Nat := #[9,6,28,8]

def edgeCoordinates181_022 : Array Nat := #[31,26,20,8]

def edgeCoordinates181_023 : Array Nat := #[3,2,28,24]

def edgeCoordinates181_024 : Array Nat := #[15,26,28,24]

def edgeCoordinates181_025 : Array Nat := #[11,18,28,24]

def edgeCoordinates181_026 : Array Nat := #[27,18,28,24]

def edgeCoordinates181_027 : Array Nat := #[1,22,20,24]

def edgeCoordinates181_028 : Array Nat := #[17,22,20,24]

def edgeCoordinates181_029 : Array Nat := #[25,6,20,24]

def edgeCoordinates181_030 : Array Nat := #[27,30,20,24]

def getParentEdgeCoordinates181 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates181_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates181_001 else #[]) else (if edge == 2 then edgeCoordinates181_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates181_003 else #[]) else (if edge == 4 then edgeCoordinates181_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates181_005 else #[]) else (if edge == 6 then edgeCoordinates181_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates181_007 else #[]) else (if edge == 8 then edgeCoordinates181_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates181_009 else #[]) else (if edge == 10 then edgeCoordinates181_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates181_011 else #[]) else (if edge == 12 then edgeCoordinates181_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates181_013 else #[]) else (if edge == 14 then edgeCoordinates181_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates181_015 else #[]) else (if edge == 16 then edgeCoordinates181_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates181_017 else #[]) else (if edge == 18 then edgeCoordinates181_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates181_019 else #[]) else (if edge == 20 then edgeCoordinates181_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates181_021 else #[]) else (if edge == 22 then edgeCoordinates181_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates181_023 else #[]) else (if edge == 24 then edgeCoordinates181_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates181_025 else #[]) else (if edge == 26 then edgeCoordinates181_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates181_027 else #[]) else (if edge == 28 then edgeCoordinates181_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates181_029 else #[]) else (if edge == 30 then edgeCoordinates181_030 else #[])))))

def edgeCoordinates182_000 : Array Nat := #[2,4,8,16,32]

def edgeCoordinates182_001 : Array Nat := #[1,4,8,16,32]

def edgeCoordinates182_002 : Array Nat := #[7,60,56,16,32]

def edgeCoordinates182_003 : Array Nat := #[1,2,8,16,32]

def edgeCoordinates182_004 : Array Nat := #[5,10,24,16,32]

def edgeCoordinates182_005 : Array Nat := #[39,6,40,16,32]

def edgeCoordinates182_006 : Array Nat := #[5,6,8,16,32]

def edgeCoordinates182_007 : Array Nat := #[1,2,4,16,32]

def edgeCoordinates182_008 : Array Nat := #[41,2,20,16,32]

def edgeCoordinates182_009 : Array Nat := #[1,10,36,16,32]

def edgeCoordinates182_010 : Array Nat := #[13,30,52,48,32]

def edgeCoordinates182_011 : Array Nat := #[63,50,44,16,32]

def edgeCoordinates182_012 : Array Nat := #[11,46,60,48,32]

def edgeCoordinates182_013 : Array Nat := #[43,22,28,48,32]

def edgeCoordinates182_014 : Array Nat := #[3,6,12,48,32]

def edgeCoordinates182_015 : Array Nat := #[1,2,4,8,32]

def edgeCoordinates182_016 : Array Nat := #[17,34,4,8,32]

def edgeCoordinates182_017 : Array Nat := #[1,18,4,8,32]

def edgeCoordinates182_018 : Array Nat := #[17,50,4,8,32]

def edgeCoordinates182_019 : Array Nat := #[41,2,20,8,32]

def edgeCoordinates182_020 : Array Nat := #[57,34,20,8,32]

def edgeCoordinates182_021 : Array Nat := #[41,18,20,8,32]

def edgeCoordinates182_022 : Array Nat := #[57,50,20,8,32]

def edgeCoordinates182_023 : Array Nat := #[1,26,36,24,32]

def edgeCoordinates182_024 : Array Nat := #[17,58,36,24,32]

def edgeCoordinates182_025 : Array Nat := #[1,10,36,24,32]

def edgeCoordinates182_026 : Array Nat := #[17,42,36,24,32]

def edgeCoordinates182_027 : Array Nat := #[47,34,44,24,32]

def edgeCoordinates182_028 : Array Nat := #[63,34,44,24,32]

def edgeCoordinates182_029 : Array Nat := #[63,50,44,24,32]

def edgeCoordinates182_030 : Array Nat := #[15,18,44,24,32]

def edgeCoordinates182_031 : Array Nat := #[1,2,4,8,16]

def edgeCoordinates182_032 : Array Nat := #[33,2,4,8,16]

def edgeCoordinates182_033 : Array Nat := #[17,34,4,8,16]

def edgeCoordinates182_034 : Array Nat := #[49,34,4,8,16]

def edgeCoordinates182_035 : Array Nat := #[1,10,36,24,16]

def edgeCoordinates182_036 : Array Nat := #[33,10,36,24,16]

def edgeCoordinates182_037 : Array Nat := #[17,42,36,24,16]

def edgeCoordinates182_038 : Array Nat := #[63,50,44,24,16]

def edgeCoordinates182_039 : Array Nat := #[45,18,20,40,16]

def edgeCoordinates182_040 : Array Nat := #[37,18,4,40,16]

def edgeCoordinates182_041 : Array Nat := #[61,50,20,40,16]

def edgeCoordinates182_042 : Array Nat := #[37,50,4,40,16]

def edgeCoordinates182_043 : Array Nat := #[59,42,28,40,16]

def edgeCoordinates182_044 : Array Nat := #[21,42,36,56,16]

def edgeCoordinates182_045 : Array Nat := #[29,10,52,56,16]

def edgeCoordinates182_046 : Array Nat := #[5,10,36,56,16]

def edgeCoordinates182_047 : Array Nat := #[1,6,4,56,48]

def edgeCoordinates182_048 : Array Nat := #[33,6,4,56,48]

def edgeCoordinates182_049 : Array Nat := #[49,38,4,56,48]

def edgeCoordinates182_050 : Array Nat := #[17,38,4,56,48]

def edgeCoordinates182_051 : Array Nat := #[9,22,20,56,48]

def edgeCoordinates182_052 : Array Nat := #[41,22,20,56,48]

def edgeCoordinates182_053 : Array Nat := #[55,6,28,56,48]

def edgeCoordinates182_054 : Array Nat := #[25,54,20,56,48]

def edgeCoordinates182_055 : Array Nat := #[31,30,44,40,48]

def edgeCoordinates182_056 : Array Nat := #[63,30,44,40,48]

def edgeCoordinates182_057 : Array Nat := #[15,62,44,40,48]

def edgeCoordinates182_058 : Array Nat := #[9,14,52,40,48]

def edgeCoordinates182_059 : Array Nat := #[49,14,36,40,48]

def edgeCoordinates182_060 : Array Nat := #[17,14,36,40,48]

def edgeCoordinates182_061 : Array Nat := #[1,46,36,40,48]

def edgeCoordinates182_062 : Array Nat := #[33,46,36,40,48]

def getParentEdgeCoordinates182 (edge : Nat) : Array Nat :=
  if edge < 31 then (if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates182_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates182_001 else #[]) else (if edge == 2 then edgeCoordinates182_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates182_003 else #[]) else (if edge == 4 then edgeCoordinates182_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates182_005 else #[]) else (if edge == 6 then edgeCoordinates182_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates182_007 else #[]) else (if edge == 8 then edgeCoordinates182_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates182_009 else #[]) else (if edge == 10 then edgeCoordinates182_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates182_011 else #[]) else (if edge == 12 then edgeCoordinates182_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates182_013 else #[]) else (if edge == 14 then edgeCoordinates182_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates182_015 else #[]) else (if edge == 16 then edgeCoordinates182_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates182_017 else #[]) else (if edge == 18 then edgeCoordinates182_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates182_019 else #[]) else (if edge == 20 then edgeCoordinates182_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates182_021 else #[]) else (if edge == 22 then edgeCoordinates182_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates182_023 else #[]) else (if edge == 24 then edgeCoordinates182_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates182_025 else #[]) else (if edge == 26 then edgeCoordinates182_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates182_027 else #[]) else (if edge == 28 then edgeCoordinates182_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates182_029 else #[]) else (if edge == 30 then edgeCoordinates182_030 else #[])))))) else (if edge < 47 then (if edge < 39 then (if edge < 35 then (if edge < 33 then (if edge < 32 then (if edge == 31 then edgeCoordinates182_031 else #[]) else (if edge == 32 then edgeCoordinates182_032 else #[])) else (if edge < 34 then (if edge == 33 then edgeCoordinates182_033 else #[]) else (if edge == 34 then edgeCoordinates182_034 else #[]))) else (if edge < 37 then (if edge < 36 then (if edge == 35 then edgeCoordinates182_035 else #[]) else (if edge == 36 then edgeCoordinates182_036 else #[])) else (if edge < 38 then (if edge == 37 then edgeCoordinates182_037 else #[]) else (if edge == 38 then edgeCoordinates182_038 else #[])))) else (if edge < 43 then (if edge < 41 then (if edge < 40 then (if edge == 39 then edgeCoordinates182_039 else #[]) else (if edge == 40 then edgeCoordinates182_040 else #[])) else (if edge < 42 then (if edge == 41 then edgeCoordinates182_041 else #[]) else (if edge == 42 then edgeCoordinates182_042 else #[]))) else (if edge < 45 then (if edge < 44 then (if edge == 43 then edgeCoordinates182_043 else #[]) else (if edge == 44 then edgeCoordinates182_044 else #[])) else (if edge < 46 then (if edge == 45 then edgeCoordinates182_045 else #[]) else (if edge == 46 then edgeCoordinates182_046 else #[]))))) else (if edge < 55 then (if edge < 51 then (if edge < 49 then (if edge < 48 then (if edge == 47 then edgeCoordinates182_047 else #[]) else (if edge == 48 then edgeCoordinates182_048 else #[])) else (if edge < 50 then (if edge == 49 then edgeCoordinates182_049 else #[]) else (if edge == 50 then edgeCoordinates182_050 else #[]))) else (if edge < 53 then (if edge < 52 then (if edge == 51 then edgeCoordinates182_051 else #[]) else (if edge == 52 then edgeCoordinates182_052 else #[])) else (if edge < 54 then (if edge == 53 then edgeCoordinates182_053 else #[]) else (if edge == 54 then edgeCoordinates182_054 else #[])))) else (if edge < 59 then (if edge < 57 then (if edge < 56 then (if edge == 55 then edgeCoordinates182_055 else #[]) else (if edge == 56 then edgeCoordinates182_056 else #[])) else (if edge < 58 then (if edge == 57 then edgeCoordinates182_057 else #[]) else (if edge == 58 then edgeCoordinates182_058 else #[]))) else (if edge < 61 then (if edge < 60 then (if edge == 59 then edgeCoordinates182_059 else #[]) else (if edge == 60 then edgeCoordinates182_060 else #[])) else (if edge < 62 then (if edge == 61 then edgeCoordinates182_061 else #[]) else (if edge == 62 then edgeCoordinates182_062 else #[]))))))

def edgeCoordinates183_000 : Array Nat := #[2,4]

def edgeCoordinates183_001 : Array Nat := #[1,4]

def edgeCoordinates183_002 : Array Nat := #[3,4]

def edgeCoordinates183_003 : Array Nat := #[1,2]

def edgeCoordinates183_004 : Array Nat := #[5,2]

def edgeCoordinates183_005 : Array Nat := #[1,6]

def edgeCoordinates183_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates183 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates183_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates183_001 else #[]) else (if edge == 2 then edgeCoordinates183_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates183_003 else #[]) else (if edge == 4 then edgeCoordinates183_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates183_005 else #[]) else (if edge == 6 then edgeCoordinates183_006 else #[])))

def edgeCoordinates184_000 : Array Nat := #[2,4,8]

def edgeCoordinates184_001 : Array Nat := #[1,4,8]

def edgeCoordinates184_002 : Array Nat := #[3,4,8]

def edgeCoordinates184_003 : Array Nat := #[1,2,8]

def edgeCoordinates184_004 : Array Nat := #[5,2,8]

def edgeCoordinates184_005 : Array Nat := #[1,14,8]

def edgeCoordinates184_006 : Array Nat := #[3,14,8]

def edgeCoordinates184_007 : Array Nat := #[1,2,4]

def edgeCoordinates184_008 : Array Nat := #[9,2,4]

def edgeCoordinates184_009 : Array Nat := #[1,10,4]

def edgeCoordinates184_010 : Array Nat := #[3,10,4]

def edgeCoordinates184_011 : Array Nat := #[1,2,12]

def edgeCoordinates184_012 : Array Nat := #[9,2,12]

def edgeCoordinates184_013 : Array Nat := #[1,10,12]

def edgeCoordinates184_014 : Array Nat := #[3,10,12]

def getParentEdgeCoordinates184 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates184_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates184_001 else #[]) else (if edge == 2 then edgeCoordinates184_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates184_003 else #[]) else (if edge == 4 then edgeCoordinates184_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates184_005 else #[]) else (if edge == 6 then edgeCoordinates184_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates184_007 else #[]) else (if edge == 8 then edgeCoordinates184_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates184_009 else #[]) else (if edge == 10 then edgeCoordinates184_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates184_011 else #[]) else (if edge == 12 then edgeCoordinates184_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates184_013 else #[]) else (if edge == 14 then edgeCoordinates184_014 else #[]))))

def edgeCoordinates185_000 : Array Nat := #[2,4,8]

def edgeCoordinates185_001 : Array Nat := #[1,4,8]

def edgeCoordinates185_002 : Array Nat := #[3,4,8]

def edgeCoordinates185_003 : Array Nat := #[1,2,8]

def edgeCoordinates185_004 : Array Nat := #[5,2,8]

def edgeCoordinates185_005 : Array Nat := #[7,14,8]

def edgeCoordinates185_006 : Array Nat := #[3,14,8]

def edgeCoordinates185_007 : Array Nat := #[1,2,4]

def edgeCoordinates185_008 : Array Nat := #[9,2,4]

def edgeCoordinates185_009 : Array Nat := #[5,10,4]

def edgeCoordinates185_010 : Array Nat := #[3,14,4]

def edgeCoordinates185_011 : Array Nat := #[3,2,12]

def edgeCoordinates185_012 : Array Nat := #[5,14,12]

def edgeCoordinates185_013 : Array Nat := #[11,6,12]

def edgeCoordinates185_014 : Array Nat := #[5,6,12]

def getParentEdgeCoordinates185 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates185_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates185_001 else #[]) else (if edge == 2 then edgeCoordinates185_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates185_003 else #[]) else (if edge == 4 then edgeCoordinates185_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates185_005 else #[]) else (if edge == 6 then edgeCoordinates185_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates185_007 else #[]) else (if edge == 8 then edgeCoordinates185_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates185_009 else #[]) else (if edge == 10 then edgeCoordinates185_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates185_011 else #[]) else (if edge == 12 then edgeCoordinates185_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates185_013 else #[]) else (if edge == 14 then edgeCoordinates185_014 else #[]))))

def edgeCoordinates186_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates186_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates186_002 : Array Nat := #[3,12,24,16]

def edgeCoordinates186_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates186_004 : Array Nat := #[5,10,8,16]

def edgeCoordinates186_005 : Array Nat := #[1,6,8,16]

def edgeCoordinates186_006 : Array Nat := #[5,14,8,16]

def edgeCoordinates186_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates186_008 : Array Nat := #[9,18,4,16]

def edgeCoordinates186_009 : Array Nat := #[5,10,4,16]

def edgeCoordinates186_010 : Array Nat := #[13,26,4,16]

def edgeCoordinates186_011 : Array Nat := #[3,2,12,16]

def edgeCoordinates186_012 : Array Nat := #[11,18,12,16]

def edgeCoordinates186_013 : Array Nat := #[11,6,12,16]

def edgeCoordinates186_014 : Array Nat := #[3,22,12,16]

def edgeCoordinates186_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates186_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates186_017 : Array Nat := #[9,18,4,8]

def edgeCoordinates186_018 : Array Nat := #[25,18,4,8]

def edgeCoordinates186_019 : Array Nat := #[21,10,20,8]

def edgeCoordinates186_020 : Array Nat := #[5,10,20,8]

def edgeCoordinates186_021 : Array Nat := #[29,26,20,8]

def edgeCoordinates186_022 : Array Nat := #[11,26,28,8]

def edgeCoordinates186_023 : Array Nat := #[3,2,28,24]

def edgeCoordinates186_024 : Array Nat := #[23,26,28,24]

def edgeCoordinates186_025 : Array Nat := #[15,10,28,24]

def edgeCoordinates186_026 : Array Nat := #[31,10,28,24]

def edgeCoordinates186_027 : Array Nat := #[1,2,20,24]

def edgeCoordinates186_028 : Array Nat := #[5,22,20,24]

def edgeCoordinates186_029 : Array Nat := #[1,30,20,24]

def edgeCoordinates186_030 : Array Nat := #[5,10,20,24]

def getParentEdgeCoordinates186 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates186_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates186_001 else #[]) else (if edge == 2 then edgeCoordinates186_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates186_003 else #[]) else (if edge == 4 then edgeCoordinates186_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates186_005 else #[]) else (if edge == 6 then edgeCoordinates186_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates186_007 else #[]) else (if edge == 8 then edgeCoordinates186_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates186_009 else #[]) else (if edge == 10 then edgeCoordinates186_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates186_011 else #[]) else (if edge == 12 then edgeCoordinates186_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates186_013 else #[]) else (if edge == 14 then edgeCoordinates186_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates186_015 else #[]) else (if edge == 16 then edgeCoordinates186_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates186_017 else #[]) else (if edge == 18 then edgeCoordinates186_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates186_019 else #[]) else (if edge == 20 then edgeCoordinates186_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates186_021 else #[]) else (if edge == 22 then edgeCoordinates186_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates186_023 else #[]) else (if edge == 24 then edgeCoordinates186_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates186_025 else #[]) else (if edge == 26 then edgeCoordinates186_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates186_027 else #[]) else (if edge == 28 then edgeCoordinates186_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates186_029 else #[]) else (if edge == 30 then edgeCoordinates186_030 else #[])))))

def edgeCoordinates187_000 : Array Nat := #[2,4,8]

def edgeCoordinates187_001 : Array Nat := #[1,4,8]

def edgeCoordinates187_002 : Array Nat := #[3,4,8]

def edgeCoordinates187_003 : Array Nat := #[1,2,8]

def edgeCoordinates187_004 : Array Nat := #[5,2,8]

def edgeCoordinates187_005 : Array Nat := #[9,14,8]

def edgeCoordinates187_006 : Array Nat := #[3,6,8]

def edgeCoordinates187_007 : Array Nat := #[1,2,4]

def edgeCoordinates187_008 : Array Nat := #[9,2,4]

def edgeCoordinates187_009 : Array Nat := #[11,10,4]

def edgeCoordinates187_010 : Array Nat := #[3,10,4]

def edgeCoordinates187_011 : Array Nat := #[3,2,12]

def edgeCoordinates187_012 : Array Nat := #[11,2,12]

def edgeCoordinates187_013 : Array Nat := #[1,10,12]

def edgeCoordinates187_014 : Array Nat := #[9,10,12]

def getParentEdgeCoordinates187 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates187_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates187_001 else #[]) else (if edge == 2 then edgeCoordinates187_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates187_003 else #[]) else (if edge == 4 then edgeCoordinates187_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates187_005 else #[]) else (if edge == 6 then edgeCoordinates187_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates187_007 else #[]) else (if edge == 8 then edgeCoordinates187_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates187_009 else #[]) else (if edge == 10 then edgeCoordinates187_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates187_011 else #[]) else (if edge == 12 then edgeCoordinates187_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates187_013 else #[]) else (if edge == 14 then edgeCoordinates187_014 else #[]))))

def edgeCoordinates188_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates188_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates188_002 : Array Nat := #[3,20,8,16]

def edgeCoordinates188_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates188_004 : Array Nat := #[5,18,8,16]

def edgeCoordinates188_005 : Array Nat := #[1,6,24,16]

def edgeCoordinates188_006 : Array Nat := #[3,6,8,16]

def edgeCoordinates188_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates188_008 : Array Nat := #[9,2,4,16]

def edgeCoordinates188_009 : Array Nat := #[17,10,4,16]

def edgeCoordinates188_010 : Array Nat := #[19,14,20,16]

def edgeCoordinates188_011 : Array Nat := #[31,14,12,16]

def edgeCoordinates188_012 : Array Nat := #[27,14,12,16]

def edgeCoordinates188_013 : Array Nat := #[11,26,28,16]

def edgeCoordinates188_014 : Array Nat := #[9,26,28,16]

def edgeCoordinates188_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates188_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates188_017 : Array Nat := #[5,18,4,8]

def edgeCoordinates188_018 : Array Nat := #[21,18,4,8]

def edgeCoordinates188_019 : Array Nat := #[23,22,20,8]

def edgeCoordinates188_020 : Array Nat := #[19,22,20,8]

def edgeCoordinates188_021 : Array Nat := #[19,6,20,8]

def edgeCoordinates188_022 : Array Nat := #[3,6,20,8]

def edgeCoordinates188_023 : Array Nat := #[1,6,4,24]

def edgeCoordinates188_024 : Array Nat := #[17,6,4,24]

def edgeCoordinates188_025 : Array Nat := #[5,22,4,24]

def edgeCoordinates188_026 : Array Nat := #[13,22,4,24]

def edgeCoordinates188_027 : Array Nat := #[23,2,20,24]

def edgeCoordinates188_028 : Array Nat := #[7,2,20,24]

def edgeCoordinates188_029 : Array Nat := #[19,18,20,24]

def edgeCoordinates188_030 : Array Nat := #[3,18,20,24]

def getParentEdgeCoordinates188 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates188_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates188_001 else #[]) else (if edge == 2 then edgeCoordinates188_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates188_003 else #[]) else (if edge == 4 then edgeCoordinates188_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates188_005 else #[]) else (if edge == 6 then edgeCoordinates188_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates188_007 else #[]) else (if edge == 8 then edgeCoordinates188_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates188_009 else #[]) else (if edge == 10 then edgeCoordinates188_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates188_011 else #[]) else (if edge == 12 then edgeCoordinates188_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates188_013 else #[]) else (if edge == 14 then edgeCoordinates188_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates188_015 else #[]) else (if edge == 16 then edgeCoordinates188_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates188_017 else #[]) else (if edge == 18 then edgeCoordinates188_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates188_019 else #[]) else (if edge == 20 then edgeCoordinates188_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates188_021 else #[]) else (if edge == 22 then edgeCoordinates188_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates188_023 else #[]) else (if edge == 24 then edgeCoordinates188_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates188_025 else #[]) else (if edge == 26 then edgeCoordinates188_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates188_027 else #[]) else (if edge == 28 then edgeCoordinates188_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates188_029 else #[]) else (if edge == 30 then edgeCoordinates188_030 else #[])))))

def edgeCoordinates189_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates189_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates189_002 : Array Nat := #[3,12,24,16]

def edgeCoordinates189_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates189_004 : Array Nat := #[5,10,8,16]

def edgeCoordinates189_005 : Array Nat := #[9,22,8,16]

def edgeCoordinates189_006 : Array Nat := #[3,6,24,16]

def edgeCoordinates189_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates189_008 : Array Nat := #[9,18,4,16]

def edgeCoordinates189_009 : Array Nat := #[5,10,4,16]

def edgeCoordinates189_010 : Array Nat := #[13,26,4,16]

def edgeCoordinates189_011 : Array Nat := #[1,14,12,16]

def edgeCoordinates189_012 : Array Nat := #[27,18,28,16]

def edgeCoordinates189_013 : Array Nat := #[23,26,28,16]

def edgeCoordinates189_014 : Array Nat := #[31,22,12,16]

def edgeCoordinates189_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates189_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates189_017 : Array Nat := #[9,18,4,8]

def edgeCoordinates189_018 : Array Nat := #[25,18,4,8]

def edgeCoordinates189_019 : Array Nat := #[9,22,20,8]

def edgeCoordinates189_020 : Array Nat := #[25,22,20,8]

def edgeCoordinates189_021 : Array Nat := #[21,14,20,8]

def edgeCoordinates189_022 : Array Nat := #[5,14,20,8]

def edgeCoordinates189_023 : Array Nat := #[3,6,4,24]

def edgeCoordinates189_024 : Array Nat := #[19,6,4,24]

def edgeCoordinates189_025 : Array Nat := #[15,14,4,24]

def edgeCoordinates189_026 : Array Nat := #[27,22,4,24]

def edgeCoordinates189_027 : Array Nat := #[3,2,20,24]

def edgeCoordinates189_028 : Array Nat := #[31,2,20,24]

def edgeCoordinates189_029 : Array Nat := #[7,18,20,24]

def edgeCoordinates189_030 : Array Nat := #[27,18,20,24]

def getParentEdgeCoordinates189 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates189_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates189_001 else #[]) else (if edge == 2 then edgeCoordinates189_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates189_003 else #[]) else (if edge == 4 then edgeCoordinates189_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates189_005 else #[]) else (if edge == 6 then edgeCoordinates189_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates189_007 else #[]) else (if edge == 8 then edgeCoordinates189_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates189_009 else #[]) else (if edge == 10 then edgeCoordinates189_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates189_011 else #[]) else (if edge == 12 then edgeCoordinates189_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates189_013 else #[]) else (if edge == 14 then edgeCoordinates189_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates189_015 else #[]) else (if edge == 16 then edgeCoordinates189_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates189_017 else #[]) else (if edge == 18 then edgeCoordinates189_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates189_019 else #[]) else (if edge == 20 then edgeCoordinates189_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates189_021 else #[]) else (if edge == 22 then edgeCoordinates189_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates189_023 else #[]) else (if edge == 24 then edgeCoordinates189_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates189_025 else #[]) else (if edge == 26 then edgeCoordinates189_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates189_027 else #[]) else (if edge == 28 then edgeCoordinates189_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates189_029 else #[]) else (if edge == 30 then edgeCoordinates189_030 else #[])))))

def edgeCoordinates190_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates190_001 : Array Nat := #[1,12,24,16]

def edgeCoordinates190_002 : Array Nat := #[3,28,8,16]

def edgeCoordinates190_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates190_004 : Array Nat := #[13,18,8,16]

def edgeCoordinates190_005 : Array Nat := #[31,14,8,16]

def edgeCoordinates190_006 : Array Nat := #[3,6,24,16]

def edgeCoordinates190_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates190_008 : Array Nat := #[13,18,4,16]

def edgeCoordinates190_009 : Array Nat := #[31,14,20,16]

def edgeCoordinates190_010 : Array Nat := #[13,26,4,16]

def edgeCoordinates190_011 : Array Nat := #[31,18,28,16]

def edgeCoordinates190_012 : Array Nat := #[7,18,28,16]

def edgeCoordinates190_013 : Array Nat := #[13,22,12,16]

def edgeCoordinates190_014 : Array Nat := #[9,22,12,16]

def edgeCoordinates190_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates190_016 : Array Nat := #[25,2,4,8]

def edgeCoordinates190_017 : Array Nat := #[13,18,4,8]

def edgeCoordinates190_018 : Array Nat := #[21,18,4,8]

def edgeCoordinates190_019 : Array Nat := #[11,22,20,8]

def edgeCoordinates190_020 : Array Nat := #[27,22,20,8]

def edgeCoordinates190_021 : Array Nat := #[7,14,20,8]

def edgeCoordinates190_022 : Array Nat := #[31,14,20,8]

def edgeCoordinates190_023 : Array Nat := #[3,6,4,24]

def edgeCoordinates190_024 : Array Nat := #[11,6,4,24]

def edgeCoordinates190_025 : Array Nat := #[23,22,4,24]

def edgeCoordinates190_026 : Array Nat := #[31,22,4,24]

def edgeCoordinates190_027 : Array Nat := #[13,2,20,24]

def edgeCoordinates190_028 : Array Nat := #[9,26,20,24]

def edgeCoordinates190_029 : Array Nat := #[13,10,20,24]

def edgeCoordinates190_030 : Array Nat := #[17,18,20,24]

def getParentEdgeCoordinates190 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates190_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates190_001 else #[]) else (if edge == 2 then edgeCoordinates190_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates190_003 else #[]) else (if edge == 4 then edgeCoordinates190_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates190_005 else #[]) else (if edge == 6 then edgeCoordinates190_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates190_007 else #[]) else (if edge == 8 then edgeCoordinates190_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates190_009 else #[]) else (if edge == 10 then edgeCoordinates190_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates190_011 else #[]) else (if edge == 12 then edgeCoordinates190_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates190_013 else #[]) else (if edge == 14 then edgeCoordinates190_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates190_015 else #[]) else (if edge == 16 then edgeCoordinates190_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates190_017 else #[]) else (if edge == 18 then edgeCoordinates190_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates190_019 else #[]) else (if edge == 20 then edgeCoordinates190_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates190_021 else #[]) else (if edge == 22 then edgeCoordinates190_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates190_023 else #[]) else (if edge == 24 then edgeCoordinates190_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates190_025 else #[]) else (if edge == 26 then edgeCoordinates190_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates190_027 else #[]) else (if edge == 28 then edgeCoordinates190_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates190_029 else #[]) else (if edge == 30 then edgeCoordinates190_030 else #[])))))

def edgeCoordinates191_000 : Array Nat := #[2,4,8,16,32]

def edgeCoordinates191_001 : Array Nat := #[1,4,8,16,32]

def edgeCoordinates191_002 : Array Nat := #[3,4,8,16,32]

def edgeCoordinates191_003 : Array Nat := #[1,2,8,16,32]

def edgeCoordinates191_004 : Array Nat := #[7,10,56,16,32]

def edgeCoordinates191_005 : Array Nat := #[1,6,8,48,32]

def edgeCoordinates191_006 : Array Nat := #[3,6,24,48,32]

def edgeCoordinates191_007 : Array Nat := #[1,2,4,16,32]

def edgeCoordinates191_008 : Array Nat := #[9,18,36,16,32]

def edgeCoordinates191_009 : Array Nat := #[1,10,4,16,32]

def edgeCoordinates191_010 : Array Nat := #[9,26,36,16,32]

def edgeCoordinates191_011 : Array Nat := #[1,14,12,48,32]

def edgeCoordinates191_012 : Array Nat := #[37,18,44,16,32]

def edgeCoordinates191_013 : Array Nat := #[1,6,12,48,32]

def edgeCoordinates191_014 : Array Nat := #[9,54,44,48,32]

def edgeCoordinates191_015 : Array Nat := #[1,2,4,8,32]

def edgeCoordinates191_016 : Array Nat := #[17,34,4,8,32]

def edgeCoordinates191_017 : Array Nat := #[9,18,36,8,32]

def edgeCoordinates191_018 : Array Nat := #[25,50,36,8,32]

def edgeCoordinates191_019 : Array Nat := #[41,42,20,8,32]

def edgeCoordinates191_020 : Array Nat := #[13,10,60,40,32]

def edgeCoordinates191_021 : Array Nat := #[33,58,52,8,32]

def edgeCoordinates191_022 : Array Nat := #[37,26,28,40,32]

def edgeCoordinates191_023 : Array Nat := #[3,2,28,24,32]

def edgeCoordinates191_024 : Array Nat := #[43,38,60,24,32]

def edgeCoordinates191_025 : Array Nat := #[51,22,28,24,32]

def edgeCoordinates191_026 : Array Nat := #[3,54,28,24,32]

def edgeCoordinates191_027 : Array Nat := #[15,14,52,56,32]

def edgeCoordinates191_028 : Array Nat := #[63,46,52,56,32]

def edgeCoordinates191_029 : Array Nat := #[7,6,52,56,32]

def edgeCoordinates191_030 : Array Nat := #[55,38,52,56,32]

def edgeCoordinates191_031 : Array Nat := #[1,2,4,8,16]

def edgeCoordinates191_032 : Array Nat := #[33,2,4,8,16]

def edgeCoordinates191_033 : Array Nat := #[17,34,4,8,16]

def edgeCoordinates191_034 : Array Nat := #[49,34,4,8,16]

def edgeCoordinates191_035 : Array Nat := #[9,18,36,8,16]

def edgeCoordinates191_036 : Array Nat := #[41,18,36,8,16]

def edgeCoordinates191_037 : Array Nat := #[25,50,36,8,16]

def edgeCoordinates191_038 : Array Nat := #[57,50,36,8,16]

def edgeCoordinates191_039 : Array Nat := #[5,18,44,40,16]

def edgeCoordinates191_040 : Array Nat := #[37,18,44,40,16]

def edgeCoordinates191_041 : Array Nat := #[21,50,44,40,16]

def edgeCoordinates191_042 : Array Nat := #[53,50,44,40,16]

def edgeCoordinates191_043 : Array Nat := #[13,2,12,40,16]

def edgeCoordinates191_044 : Array Nat := #[45,2,12,40,16]

def edgeCoordinates191_045 : Array Nat := #[29,34,12,40,16]

def edgeCoordinates191_046 : Array Nat := #[61,34,12,40,16]

def edgeCoordinates191_047 : Array Nat := #[1,6,12,8,48]

def edgeCoordinates191_048 : Array Nat := #[33,6,12,8,48]

def edgeCoordinates191_049 : Array Nat := #[49,38,12,8,48]

def edgeCoordinates191_050 : Array Nat := #[17,38,12,8,48]

def edgeCoordinates191_051 : Array Nat := #[57,22,44,8,48]

def edgeCoordinates191_052 : Array Nat := #[25,22,44,8,48]

def edgeCoordinates191_053 : Array Nat := #[9,54,44,8,48]

def edgeCoordinates191_054 : Array Nat := #[41,54,44,8,48]

def edgeCoordinates191_055 : Array Nat := #[5,6,4,40,48]

def edgeCoordinates191_056 : Array Nat := #[37,6,4,40,48]

def edgeCoordinates191_057 : Array Nat := #[5,62,4,40,48]

def edgeCoordinates191_058 : Array Nat := #[37,62,4,40,48]

def edgeCoordinates191_059 : Array Nat := #[13,14,36,40,48]

def edgeCoordinates191_060 : Array Nat := #[45,14,36,40,48]

def edgeCoordinates191_061 : Array Nat := #[13,54,36,40,48]

def edgeCoordinates191_062 : Array Nat := #[45,54,36,40,48]

def getParentEdgeCoordinates191 (edge : Nat) : Array Nat :=
  if edge < 31 then (if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates191_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates191_001 else #[]) else (if edge == 2 then edgeCoordinates191_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates191_003 else #[]) else (if edge == 4 then edgeCoordinates191_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates191_005 else #[]) else (if edge == 6 then edgeCoordinates191_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates191_007 else #[]) else (if edge == 8 then edgeCoordinates191_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates191_009 else #[]) else (if edge == 10 then edgeCoordinates191_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates191_011 else #[]) else (if edge == 12 then edgeCoordinates191_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates191_013 else #[]) else (if edge == 14 then edgeCoordinates191_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates191_015 else #[]) else (if edge == 16 then edgeCoordinates191_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates191_017 else #[]) else (if edge == 18 then edgeCoordinates191_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates191_019 else #[]) else (if edge == 20 then edgeCoordinates191_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates191_021 else #[]) else (if edge == 22 then edgeCoordinates191_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates191_023 else #[]) else (if edge == 24 then edgeCoordinates191_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates191_025 else #[]) else (if edge == 26 then edgeCoordinates191_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates191_027 else #[]) else (if edge == 28 then edgeCoordinates191_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates191_029 else #[]) else (if edge == 30 then edgeCoordinates191_030 else #[])))))) else (if edge < 47 then (if edge < 39 then (if edge < 35 then (if edge < 33 then (if edge < 32 then (if edge == 31 then edgeCoordinates191_031 else #[]) else (if edge == 32 then edgeCoordinates191_032 else #[])) else (if edge < 34 then (if edge == 33 then edgeCoordinates191_033 else #[]) else (if edge == 34 then edgeCoordinates191_034 else #[]))) else (if edge < 37 then (if edge < 36 then (if edge == 35 then edgeCoordinates191_035 else #[]) else (if edge == 36 then edgeCoordinates191_036 else #[])) else (if edge < 38 then (if edge == 37 then edgeCoordinates191_037 else #[]) else (if edge == 38 then edgeCoordinates191_038 else #[])))) else (if edge < 43 then (if edge < 41 then (if edge < 40 then (if edge == 39 then edgeCoordinates191_039 else #[]) else (if edge == 40 then edgeCoordinates191_040 else #[])) else (if edge < 42 then (if edge == 41 then edgeCoordinates191_041 else #[]) else (if edge == 42 then edgeCoordinates191_042 else #[]))) else (if edge < 45 then (if edge < 44 then (if edge == 43 then edgeCoordinates191_043 else #[]) else (if edge == 44 then edgeCoordinates191_044 else #[])) else (if edge < 46 then (if edge == 45 then edgeCoordinates191_045 else #[]) else (if edge == 46 then edgeCoordinates191_046 else #[]))))) else (if edge < 55 then (if edge < 51 then (if edge < 49 then (if edge < 48 then (if edge == 47 then edgeCoordinates191_047 else #[]) else (if edge == 48 then edgeCoordinates191_048 else #[])) else (if edge < 50 then (if edge == 49 then edgeCoordinates191_049 else #[]) else (if edge == 50 then edgeCoordinates191_050 else #[]))) else (if edge < 53 then (if edge < 52 then (if edge == 51 then edgeCoordinates191_051 else #[]) else (if edge == 52 then edgeCoordinates191_052 else #[])) else (if edge < 54 then (if edge == 53 then edgeCoordinates191_053 else #[]) else (if edge == 54 then edgeCoordinates191_054 else #[])))) else (if edge < 59 then (if edge < 57 then (if edge < 56 then (if edge == 55 then edgeCoordinates191_055 else #[]) else (if edge == 56 then edgeCoordinates191_056 else #[])) else (if edge < 58 then (if edge == 57 then edgeCoordinates191_057 else #[]) else (if edge == 58 then edgeCoordinates191_058 else #[]))) else (if edge < 61 then (if edge < 60 then (if edge == 59 then edgeCoordinates191_059 else #[]) else (if edge == 60 then edgeCoordinates191_060 else #[])) else (if edge < 62 then (if edge == 61 then edgeCoordinates191_061 else #[]) else (if edge == 62 then edgeCoordinates191_062 else #[]))))))

end TanukiT72.InternalRank16Data
