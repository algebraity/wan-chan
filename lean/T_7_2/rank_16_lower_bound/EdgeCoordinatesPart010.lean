import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def edgeCoordinates160_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates160_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates160_002 : Array Nat := #[15,12,24,16]

def edgeCoordinates160_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates160_004 : Array Nat := #[5,10,24,16]

def edgeCoordinates160_005 : Array Nat := #[7,6,8,16]

def edgeCoordinates160_006 : Array Nat := #[5,6,8,16]

def edgeCoordinates160_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates160_008 : Array Nat := #[9,2,20,16]

def edgeCoordinates160_009 : Array Nat := #[1,10,4,16]

def edgeCoordinates160_010 : Array Nat := #[29,30,20,16]

def edgeCoordinates160_011 : Array Nat := #[15,18,12,16]

def edgeCoordinates160_012 : Array Nat := #[23,18,28,16]

def edgeCoordinates160_013 : Array Nat := #[11,22,28,16]

def edgeCoordinates160_014 : Array Nat := #[3,6,12,16]

def edgeCoordinates160_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates160_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates160_017 : Array Nat := #[1,18,4,8]

def edgeCoordinates160_018 : Array Nat := #[17,18,4,8]

def edgeCoordinates160_019 : Array Nat := #[9,2,20,8]

def edgeCoordinates160_020 : Array Nat := #[25,2,20,8]

def edgeCoordinates160_021 : Array Nat := #[9,18,20,8]

def edgeCoordinates160_022 : Array Nat := #[23,26,28,8]

def edgeCoordinates160_023 : Array Nat := #[1,26,4,24]

def edgeCoordinates160_024 : Array Nat := #[17,26,4,24]

def edgeCoordinates160_025 : Array Nat := #[1,10,4,24]

def edgeCoordinates160_026 : Array Nat := #[17,10,4,24]

def edgeCoordinates160_027 : Array Nat := #[15,2,12,24]

def edgeCoordinates160_028 : Array Nat := #[31,2,12,24]

def edgeCoordinates160_029 : Array Nat := #[31,18,12,24]

def edgeCoordinates160_030 : Array Nat := #[15,18,12,24]

def getParentEdgeCoordinates160 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates160_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates160_001 else #[]) else (if edge == 2 then edgeCoordinates160_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates160_003 else #[]) else (if edge == 4 then edgeCoordinates160_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates160_005 else #[]) else (if edge == 6 then edgeCoordinates160_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates160_007 else #[]) else (if edge == 8 then edgeCoordinates160_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates160_009 else #[]) else (if edge == 10 then edgeCoordinates160_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates160_011 else #[]) else (if edge == 12 then edgeCoordinates160_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates160_013 else #[]) else (if edge == 14 then edgeCoordinates160_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates160_015 else #[]) else (if edge == 16 then edgeCoordinates160_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates160_017 else #[]) else (if edge == 18 then edgeCoordinates160_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates160_019 else #[]) else (if edge == 20 then edgeCoordinates160_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates160_021 else #[]) else (if edge == 22 then edgeCoordinates160_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates160_023 else #[]) else (if edge == 24 then edgeCoordinates160_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates160_025 else #[]) else (if edge == 26 then edgeCoordinates160_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates160_027 else #[]) else (if edge == 28 then edgeCoordinates160_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates160_029 else #[]) else (if edge == 30 then edgeCoordinates160_030 else #[])))))

def edgeCoordinates161_000 : Array Nat := #[2,12,24,16]

def edgeCoordinates161_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates161_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates161_003 : Array Nat := #[1,26,8,16]

def edgeCoordinates161_004 : Array Nat := #[5,10,24,16]

def edgeCoordinates161_005 : Array Nat := #[25,30,8,16]

def edgeCoordinates161_006 : Array Nat := #[13,22,24,16]

def edgeCoordinates161_007 : Array Nat := #[7,18,20,16]

def edgeCoordinates161_008 : Array Nat := #[15,22,20,16]

def edgeCoordinates161_009 : Array Nat := #[15,10,20,16]

def edgeCoordinates161_010 : Array Nat := #[7,26,4,16]

def edgeCoordinates161_011 : Array Nat := #[3,14,12,16]

def edgeCoordinates161_012 : Array Nat := #[11,30,28,16]

def edgeCoordinates161_013 : Array Nat := #[11,22,12,16]

def edgeCoordinates161_014 : Array Nat := #[3,6,28,16]

def edgeCoordinates161_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates161_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates161_017 : Array Nat := #[1,18,4,8]

def edgeCoordinates161_018 : Array Nat := #[17,26,4,8]

def edgeCoordinates161_019 : Array Nat := #[9,2,20,8]

def edgeCoordinates161_020 : Array Nat := #[17,30,28,8]

def edgeCoordinates161_021 : Array Nat := #[9,18,20,8]

def edgeCoordinates161_022 : Array Nat := #[25,26,20,8]

def edgeCoordinates161_023 : Array Nat := #[5,2,28,24]

def edgeCoordinates161_024 : Array Nat := #[21,2,28,24]

def edgeCoordinates161_025 : Array Nat := #[5,10,28,24]

def edgeCoordinates161_026 : Array Nat := #[21,18,28,24]

def edgeCoordinates161_027 : Array Nat := #[13,2,12,24]

def edgeCoordinates161_028 : Array Nat := #[29,2,12,24]

def edgeCoordinates161_029 : Array Nat := #[13,18,12,24]

def edgeCoordinates161_030 : Array Nat := #[29,10,12,24]

def getParentEdgeCoordinates161 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates161_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates161_001 else #[]) else (if edge == 2 then edgeCoordinates161_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates161_003 else #[]) else (if edge == 4 then edgeCoordinates161_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates161_005 else #[]) else (if edge == 6 then edgeCoordinates161_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates161_007 else #[]) else (if edge == 8 then edgeCoordinates161_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates161_009 else #[]) else (if edge == 10 then edgeCoordinates161_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates161_011 else #[]) else (if edge == 12 then edgeCoordinates161_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates161_013 else #[]) else (if edge == 14 then edgeCoordinates161_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates161_015 else #[]) else (if edge == 16 then edgeCoordinates161_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates161_017 else #[]) else (if edge == 18 then edgeCoordinates161_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates161_019 else #[]) else (if edge == 20 then edgeCoordinates161_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates161_021 else #[]) else (if edge == 22 then edgeCoordinates161_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates161_023 else #[]) else (if edge == 24 then edgeCoordinates161_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates161_025 else #[]) else (if edge == 26 then edgeCoordinates161_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates161_027 else #[]) else (if edge == 28 then edgeCoordinates161_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates161_029 else #[]) else (if edge == 30 then edgeCoordinates161_030 else #[])))))

def edgeCoordinates162_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates162_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates162_002 : Array Nat := #[23,28,8,16]

def edgeCoordinates162_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates162_004 : Array Nat := #[7,10,24,16]

def edgeCoordinates162_005 : Array Nat := #[15,30,24,16]

def edgeCoordinates162_006 : Array Nat := #[5,6,8,16]

def edgeCoordinates162_007 : Array Nat := #[23,6,20,16]

def edgeCoordinates162_008 : Array Nat := #[31,22,4,16]

def edgeCoordinates162_009 : Array Nat := #[5,14,20,16]

def edgeCoordinates162_010 : Array Nat := #[13,30,20,16]

def edgeCoordinates162_011 : Array Nat := #[3,30,28,16]

def edgeCoordinates162_012 : Array Nat := #[11,14,28,16]

def edgeCoordinates162_013 : Array Nat := #[1,6,12,16]

def edgeCoordinates162_014 : Array Nat := #[9,22,28,16]

def edgeCoordinates162_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates162_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates162_017 : Array Nat := #[9,18,4,8]

def edgeCoordinates162_018 : Array Nat := #[25,18,4,8]

def edgeCoordinates162_019 : Array Nat := #[9,2,20,8]

def edgeCoordinates162_020 : Array Nat := #[25,2,20,8]

def edgeCoordinates162_021 : Array Nat := #[1,18,20,8]

def edgeCoordinates162_022 : Array Nat := #[23,26,28,8]

def edgeCoordinates162_023 : Array Nat := #[3,26,4,24]

def edgeCoordinates162_024 : Array Nat := #[19,26,4,24]

def edgeCoordinates162_025 : Array Nat := #[11,10,4,24]

def edgeCoordinates162_026 : Array Nat := #[27,10,4,24]

def edgeCoordinates162_027 : Array Nat := #[21,2,12,24]

def edgeCoordinates162_028 : Array Nat := #[5,2,12,24]

def edgeCoordinates162_029 : Array Nat := #[13,18,12,24]

def edgeCoordinates162_030 : Array Nat := #[29,18,12,24]

def getParentEdgeCoordinates162 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates162_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates162_001 else #[]) else (if edge == 2 then edgeCoordinates162_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates162_003 else #[]) else (if edge == 4 then edgeCoordinates162_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates162_005 else #[]) else (if edge == 6 then edgeCoordinates162_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates162_007 else #[]) else (if edge == 8 then edgeCoordinates162_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates162_009 else #[]) else (if edge == 10 then edgeCoordinates162_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates162_011 else #[]) else (if edge == 12 then edgeCoordinates162_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates162_013 else #[]) else (if edge == 14 then edgeCoordinates162_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates162_015 else #[]) else (if edge == 16 then edgeCoordinates162_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates162_017 else #[]) else (if edge == 18 then edgeCoordinates162_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates162_019 else #[]) else (if edge == 20 then edgeCoordinates162_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates162_021 else #[]) else (if edge == 22 then edgeCoordinates162_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates162_023 else #[]) else (if edge == 24 then edgeCoordinates162_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates162_025 else #[]) else (if edge == 26 then edgeCoordinates162_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates162_027 else #[]) else (if edge == 28 then edgeCoordinates162_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates162_029 else #[]) else (if edge == 30 then edgeCoordinates162_030 else #[])))))

def edgeCoordinates163_000 : Array Nat := #[2,4,8,16,32]

def edgeCoordinates163_001 : Array Nat := #[1,4,8,16,32]

def edgeCoordinates163_002 : Array Nat := #[3,4,8,16,32]

def edgeCoordinates163_003 : Array Nat := #[1,2,8,16,32]

def edgeCoordinates163_004 : Array Nat := #[29,50,40,48,32]

def edgeCoordinates163_005 : Array Nat := #[1,46,56,16,32]

def edgeCoordinates163_006 : Array Nat := #[5,30,24,48,32]

def edgeCoordinates163_007 : Array Nat := #[1,2,4,16,32]

def edgeCoordinates163_008 : Array Nat := #[29,6,36,48,32]

def edgeCoordinates163_009 : Array Nat := #[5,10,20,48,32]

def edgeCoordinates163_010 : Array Nat := #[9,10,4,16,32]

def edgeCoordinates163_011 : Array Nat := #[61,34,60,48,32]

def edgeCoordinates163_012 : Array Nat := #[9,14,12,16,32]

def edgeCoordinates163_013 : Array Nat := #[1,10,12,16,32]

def edgeCoordinates163_014 : Array Nat := #[5,6,60,48,32]

def edgeCoordinates163_015 : Array Nat := #[1,2,4,8,32]

def edgeCoordinates163_016 : Array Nat := #[17,2,36,8,32]

def edgeCoordinates163_017 : Array Nat := #[1,18,4,40,32]

def edgeCoordinates163_018 : Array Nat := #[47,26,12,40,32]

def edgeCoordinates163_019 : Array Nat := #[21,2,20,8,32]

def edgeCoordinates163_020 : Array Nat := #[37,2,52,8,32]

def edgeCoordinates163_021 : Array Nat := #[27,58,60,40,32]

def edgeCoordinates163_022 : Array Nat := #[43,58,28,40,32]

def edgeCoordinates163_023 : Array Nat := #[5,30,36,24,32]

def edgeCoordinates163_024 : Array Nat := #[21,62,4,24,32]

def edgeCoordinates163_025 : Array Nat := #[5,46,36,56,32]

def edgeCoordinates163_026 : Array Nat := #[39,54,60,56,32]

def edgeCoordinates163_027 : Array Nat := #[1,46,52,56,32]

def edgeCoordinates163_028 : Array Nat := #[19,22,44,56,32]

def edgeCoordinates163_029 : Array Nat := #[19,38,44,24,32]

def edgeCoordinates163_030 : Array Nat := #[3,6,12,24,32]

def edgeCoordinates163_031 : Array Nat := #[1,2,4,8,16]

def edgeCoordinates163_032 : Array Nat := #[33,2,4,8,16]

def edgeCoordinates163_033 : Array Nat := #[1,34,4,8,16]

def edgeCoordinates163_034 : Array Nat := #[33,34,4,8,16]

def edgeCoordinates163_035 : Array Nat := #[17,2,36,8,16]

def edgeCoordinates163_036 : Array Nat := #[49,2,36,8,16]

def edgeCoordinates163_037 : Array Nat := #[17,34,36,8,16]

def edgeCoordinates163_038 : Array Nat := #[49,34,36,8,16]

def edgeCoordinates163_039 : Array Nat := #[1,18,4,40,16]

def edgeCoordinates163_040 : Array Nat := #[33,18,4,40,16]

def edgeCoordinates163_041 : Array Nat := #[1,50,4,40,16]

def edgeCoordinates163_042 : Array Nat := #[33,50,4,40,16]

def edgeCoordinates163_043 : Array Nat := #[17,18,36,40,16]

def edgeCoordinates163_044 : Array Nat := #[49,18,36,40,16]

def edgeCoordinates163_045 : Array Nat := #[1,46,52,56,16]

def edgeCoordinates163_046 : Array Nat := #[33,46,52,56,16]

def edgeCoordinates163_047 : Array Nat := #[5,2,52,8,48]

def edgeCoordinates163_048 : Array Nat := #[37,2,52,8,48]

def edgeCoordinates163_049 : Array Nat := #[5,34,52,8,48]

def edgeCoordinates163_050 : Array Nat := #[37,34,52,8,48]

def edgeCoordinates163_051 : Array Nat := #[21,2,20,8,48]

def edgeCoordinates163_052 : Array Nat := #[53,2,20,8,48]

def edgeCoordinates163_053 : Array Nat := #[21,34,20,8,48]

def edgeCoordinates163_054 : Array Nat := #[53,34,20,8,48]

def edgeCoordinates163_055 : Array Nat := #[53,30,4,24,48]

def edgeCoordinates163_056 : Array Nat := #[21,30,4,24,48]

def edgeCoordinates163_057 : Array Nat := #[53,62,4,24,48]

def edgeCoordinates163_058 : Array Nat := #[21,62,4,24,48]

def edgeCoordinates163_059 : Array Nat := #[37,62,36,24,48]

def edgeCoordinates163_060 : Array Nat := #[5,62,36,24,48]

def edgeCoordinates163_061 : Array Nat := #[37,30,36,24,48]

def edgeCoordinates163_062 : Array Nat := #[5,30,36,24,48]

def getParentEdgeCoordinates163 (edge : Nat) : Array Nat :=
  if edge < 31 then (if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates163_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates163_001 else #[]) else (if edge == 2 then edgeCoordinates163_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates163_003 else #[]) else (if edge == 4 then edgeCoordinates163_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates163_005 else #[]) else (if edge == 6 then edgeCoordinates163_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates163_007 else #[]) else (if edge == 8 then edgeCoordinates163_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates163_009 else #[]) else (if edge == 10 then edgeCoordinates163_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates163_011 else #[]) else (if edge == 12 then edgeCoordinates163_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates163_013 else #[]) else (if edge == 14 then edgeCoordinates163_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates163_015 else #[]) else (if edge == 16 then edgeCoordinates163_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates163_017 else #[]) else (if edge == 18 then edgeCoordinates163_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates163_019 else #[]) else (if edge == 20 then edgeCoordinates163_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates163_021 else #[]) else (if edge == 22 then edgeCoordinates163_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates163_023 else #[]) else (if edge == 24 then edgeCoordinates163_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates163_025 else #[]) else (if edge == 26 then edgeCoordinates163_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates163_027 else #[]) else (if edge == 28 then edgeCoordinates163_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates163_029 else #[]) else (if edge == 30 then edgeCoordinates163_030 else #[])))))) else (if edge < 47 then (if edge < 39 then (if edge < 35 then (if edge < 33 then (if edge < 32 then (if edge == 31 then edgeCoordinates163_031 else #[]) else (if edge == 32 then edgeCoordinates163_032 else #[])) else (if edge < 34 then (if edge == 33 then edgeCoordinates163_033 else #[]) else (if edge == 34 then edgeCoordinates163_034 else #[]))) else (if edge < 37 then (if edge < 36 then (if edge == 35 then edgeCoordinates163_035 else #[]) else (if edge == 36 then edgeCoordinates163_036 else #[])) else (if edge < 38 then (if edge == 37 then edgeCoordinates163_037 else #[]) else (if edge == 38 then edgeCoordinates163_038 else #[])))) else (if edge < 43 then (if edge < 41 then (if edge < 40 then (if edge == 39 then edgeCoordinates163_039 else #[]) else (if edge == 40 then edgeCoordinates163_040 else #[])) else (if edge < 42 then (if edge == 41 then edgeCoordinates163_041 else #[]) else (if edge == 42 then edgeCoordinates163_042 else #[]))) else (if edge < 45 then (if edge < 44 then (if edge == 43 then edgeCoordinates163_043 else #[]) else (if edge == 44 then edgeCoordinates163_044 else #[])) else (if edge < 46 then (if edge == 45 then edgeCoordinates163_045 else #[]) else (if edge == 46 then edgeCoordinates163_046 else #[]))))) else (if edge < 55 then (if edge < 51 then (if edge < 49 then (if edge < 48 then (if edge == 47 then edgeCoordinates163_047 else #[]) else (if edge == 48 then edgeCoordinates163_048 else #[])) else (if edge < 50 then (if edge == 49 then edgeCoordinates163_049 else #[]) else (if edge == 50 then edgeCoordinates163_050 else #[]))) else (if edge < 53 then (if edge < 52 then (if edge == 51 then edgeCoordinates163_051 else #[]) else (if edge == 52 then edgeCoordinates163_052 else #[])) else (if edge < 54 then (if edge == 53 then edgeCoordinates163_053 else #[]) else (if edge == 54 then edgeCoordinates163_054 else #[])))) else (if edge < 59 then (if edge < 57 then (if edge < 56 then (if edge == 55 then edgeCoordinates163_055 else #[]) else (if edge == 56 then edgeCoordinates163_056 else #[])) else (if edge < 58 then (if edge == 57 then edgeCoordinates163_057 else #[]) else (if edge == 58 then edgeCoordinates163_058 else #[]))) else (if edge < 61 then (if edge < 60 then (if edge == 59 then edgeCoordinates163_059 else #[]) else (if edge == 60 then edgeCoordinates163_060 else #[])) else (if edge < 62 then (if edge == 61 then edgeCoordinates163_061 else #[]) else (if edge == 62 then edgeCoordinates163_062 else #[]))))))

def getParentEdgeCoordinates164 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates165_000 : Array Nat := #[2,4]

def edgeCoordinates165_001 : Array Nat := #[1,4]

def edgeCoordinates165_002 : Array Nat := #[3,4]

def edgeCoordinates165_003 : Array Nat := #[1,2]

def edgeCoordinates165_004 : Array Nat := #[5,2]

def edgeCoordinates165_005 : Array Nat := #[1,6]

def edgeCoordinates165_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates165 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates165_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates165_001 else #[]) else (if edge == 2 then edgeCoordinates165_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates165_003 else #[]) else (if edge == 4 then edgeCoordinates165_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates165_005 else #[]) else (if edge == 6 then edgeCoordinates165_006 else #[])))

def edgeCoordinates166_000 : Array Nat := #[2,4]

def edgeCoordinates166_001 : Array Nat := #[1,4]

def edgeCoordinates166_002 : Array Nat := #[3,4]

def edgeCoordinates166_003 : Array Nat := #[1,2]

def edgeCoordinates166_004 : Array Nat := #[5,2]

def edgeCoordinates166_005 : Array Nat := #[7,6]

def edgeCoordinates166_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates166 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates166_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates166_001 else #[]) else (if edge == 2 then edgeCoordinates166_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates166_003 else #[]) else (if edge == 4 then edgeCoordinates166_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates166_005 else #[]) else (if edge == 6 then edgeCoordinates166_006 else #[])))

def edgeCoordinates167_000 : Array Nat := #[2,4,8]

def edgeCoordinates167_001 : Array Nat := #[1,4,8]

def edgeCoordinates167_002 : Array Nat := #[3,12,8]

def edgeCoordinates167_003 : Array Nat := #[1,2,8]

def edgeCoordinates167_004 : Array Nat := #[5,10,8]

def edgeCoordinates167_005 : Array Nat := #[1,6,8]

def edgeCoordinates167_006 : Array Nat := #[5,14,8]

def edgeCoordinates167_007 : Array Nat := #[1,2,4]

def edgeCoordinates167_008 : Array Nat := #[9,2,4]

def edgeCoordinates167_009 : Array Nat := #[5,10,4]

def edgeCoordinates167_010 : Array Nat := #[13,10,4]

def edgeCoordinates167_011 : Array Nat := #[3,2,12]

def edgeCoordinates167_012 : Array Nat := #[11,2,12]

def edgeCoordinates167_013 : Array Nat := #[7,6,12]

def edgeCoordinates167_014 : Array Nat := #[15,10,12]

def getParentEdgeCoordinates167 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates167_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates167_001 else #[]) else (if edge == 2 then edgeCoordinates167_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates167_003 else #[]) else (if edge == 4 then edgeCoordinates167_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates167_005 else #[]) else (if edge == 6 then edgeCoordinates167_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates167_007 else #[]) else (if edge == 8 then edgeCoordinates167_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates167_009 else #[]) else (if edge == 10 then edgeCoordinates167_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates167_011 else #[]) else (if edge == 12 then edgeCoordinates167_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates167_013 else #[]) else (if edge == 14 then edgeCoordinates167_014 else #[]))))

def edgeCoordinates168_000 : Array Nat := #[2,4]

def edgeCoordinates168_001 : Array Nat := #[1,4]

def edgeCoordinates168_002 : Array Nat := #[3,4]

def edgeCoordinates168_003 : Array Nat := #[1,2]

def edgeCoordinates168_004 : Array Nat := #[5,2]

def edgeCoordinates168_005 : Array Nat := #[1,6]

def edgeCoordinates168_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates168 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates168_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates168_001 else #[]) else (if edge == 2 then edgeCoordinates168_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates168_003 else #[]) else (if edge == 4 then edgeCoordinates168_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates168_005 else #[]) else (if edge == 6 then edgeCoordinates168_006 else #[])))

def edgeCoordinates169_000 : Array Nat := #[2,4,8]

def edgeCoordinates169_001 : Array Nat := #[1,4,8]

def edgeCoordinates169_002 : Array Nat := #[3,4,8]

def edgeCoordinates169_003 : Array Nat := #[1,2,8]

def edgeCoordinates169_004 : Array Nat := #[5,2,8]

def edgeCoordinates169_005 : Array Nat := #[7,14,8]

def edgeCoordinates169_006 : Array Nat := #[5,14,8]

def edgeCoordinates169_007 : Array Nat := #[1,2,4]

def edgeCoordinates169_008 : Array Nat := #[9,2,4]

def edgeCoordinates169_009 : Array Nat := #[1,10,4]

def edgeCoordinates169_010 : Array Nat := #[9,10,4]

def edgeCoordinates169_011 : Array Nat := #[3,2,12]

def edgeCoordinates169_012 : Array Nat := #[11,2,12]

def edgeCoordinates169_013 : Array Nat := #[11,10,12]

def edgeCoordinates169_014 : Array Nat := #[3,10,12]

def getParentEdgeCoordinates169 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates169_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates169_001 else #[]) else (if edge == 2 then edgeCoordinates169_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates169_003 else #[]) else (if edge == 4 then edgeCoordinates169_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates169_005 else #[]) else (if edge == 6 then edgeCoordinates169_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates169_007 else #[]) else (if edge == 8 then edgeCoordinates169_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates169_009 else #[]) else (if edge == 10 then edgeCoordinates169_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates169_011 else #[]) else (if edge == 12 then edgeCoordinates169_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates169_013 else #[]) else (if edge == 14 then edgeCoordinates169_014 else #[]))))

def edgeCoordinates170_000 : Array Nat := #[2,4,8]

def edgeCoordinates170_001 : Array Nat := #[1,4,8]

def edgeCoordinates170_002 : Array Nat := #[3,12,8]

def edgeCoordinates170_003 : Array Nat := #[1,2,8]

def edgeCoordinates170_004 : Array Nat := #[5,10,8]

def edgeCoordinates170_005 : Array Nat := #[1,6,8]

def edgeCoordinates170_006 : Array Nat := #[5,14,8]

def edgeCoordinates170_007 : Array Nat := #[1,2,4]

def edgeCoordinates170_008 : Array Nat := #[9,2,4]

def edgeCoordinates170_009 : Array Nat := #[5,10,4]

def edgeCoordinates170_010 : Array Nat := #[13,10,4]

def edgeCoordinates170_011 : Array Nat := #[3,2,12]

def edgeCoordinates170_012 : Array Nat := #[7,14,12]

def edgeCoordinates170_013 : Array Nat := #[11,6,12]

def edgeCoordinates170_014 : Array Nat := #[15,10,12]

def getParentEdgeCoordinates170 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates170_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates170_001 else #[]) else (if edge == 2 then edgeCoordinates170_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates170_003 else #[]) else (if edge == 4 then edgeCoordinates170_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates170_005 else #[]) else (if edge == 6 then edgeCoordinates170_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates170_007 else #[]) else (if edge == 8 then edgeCoordinates170_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates170_009 else #[]) else (if edge == 10 then edgeCoordinates170_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates170_011 else #[]) else (if edge == 12 then edgeCoordinates170_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates170_013 else #[]) else (if edge == 14 then edgeCoordinates170_014 else #[]))))

def edgeCoordinates171_000 : Array Nat := #[2,4,8]

def edgeCoordinates171_001 : Array Nat := #[1,12,8]

def edgeCoordinates171_002 : Array Nat := #[3,4,8]

def edgeCoordinates171_003 : Array Nat := #[1,2,8]

def edgeCoordinates171_004 : Array Nat := #[13,2,8]

def edgeCoordinates171_005 : Array Nat := #[1,6,8]

def edgeCoordinates171_006 : Array Nat := #[5,14,8]

def edgeCoordinates171_007 : Array Nat := #[1,2,4]

def edgeCoordinates171_008 : Array Nat := #[13,2,4]

def edgeCoordinates171_009 : Array Nat := #[5,10,4]

def edgeCoordinates171_010 : Array Nat := #[13,14,4]

def edgeCoordinates171_011 : Array Nat := #[1,2,12]

def edgeCoordinates171_012 : Array Nat := #[5,14,12]

def edgeCoordinates171_013 : Array Nat := #[13,10,12]

def edgeCoordinates171_014 : Array Nat := #[9,10,12]

def getParentEdgeCoordinates171 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates171_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates171_001 else #[]) else (if edge == 2 then edgeCoordinates171_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates171_003 else #[]) else (if edge == 4 then edgeCoordinates171_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates171_005 else #[]) else (if edge == 6 then edgeCoordinates171_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates171_007 else #[]) else (if edge == 8 then edgeCoordinates171_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates171_009 else #[]) else (if edge == 10 then edgeCoordinates171_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates171_011 else #[]) else (if edge == 12 then edgeCoordinates171_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates171_013 else #[]) else (if edge == 14 then edgeCoordinates171_014 else #[]))))

def edgeCoordinates172_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates172_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates172_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates172_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates172_004 : Array Nat := #[21,10,8,16]

def edgeCoordinates172_005 : Array Nat := #[1,6,24,16]

def edgeCoordinates172_006 : Array Nat := #[3,6,24,16]

def edgeCoordinates172_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates172_008 : Array Nat := #[9,18,4,16]

def edgeCoordinates172_009 : Array Nat := #[1,10,4,16]

def edgeCoordinates172_010 : Array Nat := #[9,26,4,16]

def edgeCoordinates172_011 : Array Nat := #[15,14,28,16]

def edgeCoordinates172_012 : Array Nat := #[7,14,28,16]

def edgeCoordinates172_013 : Array Nat := #[7,6,28,16]

def edgeCoordinates172_014 : Array Nat := #[31,22,28,16]

def edgeCoordinates172_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates172_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates172_017 : Array Nat := #[9,18,4,8]

def edgeCoordinates172_018 : Array Nat := #[25,18,4,8]

def edgeCoordinates172_019 : Array Nat := #[31,10,28,8]

def edgeCoordinates172_020 : Array Nat := #[15,10,28,8]

def edgeCoordinates172_021 : Array Nat := #[7,26,28,8]

def edgeCoordinates172_022 : Array Nat := #[23,26,28,8]

def edgeCoordinates172_023 : Array Nat := #[5,6,4,24]

def edgeCoordinates172_024 : Array Nat := #[21,6,4,24]

def edgeCoordinates172_025 : Array Nat := #[29,22,4,24]

def edgeCoordinates172_026 : Array Nat := #[21,14,4,24]

def edgeCoordinates172_027 : Array Nat := #[23,22,12,24]

def edgeCoordinates172_028 : Array Nat := #[7,22,12,24]

def edgeCoordinates172_029 : Array Nat := #[31,6,12,24]

def edgeCoordinates172_030 : Array Nat := #[15,6,12,24]

def getParentEdgeCoordinates172 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates172_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates172_001 else #[]) else (if edge == 2 then edgeCoordinates172_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates172_003 else #[]) else (if edge == 4 then edgeCoordinates172_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates172_005 else #[]) else (if edge == 6 then edgeCoordinates172_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates172_007 else #[]) else (if edge == 8 then edgeCoordinates172_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates172_009 else #[]) else (if edge == 10 then edgeCoordinates172_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates172_011 else #[]) else (if edge == 12 then edgeCoordinates172_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates172_013 else #[]) else (if edge == 14 then edgeCoordinates172_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates172_015 else #[]) else (if edge == 16 then edgeCoordinates172_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates172_017 else #[]) else (if edge == 18 then edgeCoordinates172_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates172_019 else #[]) else (if edge == 20 then edgeCoordinates172_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates172_021 else #[]) else (if edge == 22 then edgeCoordinates172_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates172_023 else #[]) else (if edge == 24 then edgeCoordinates172_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates172_025 else #[]) else (if edge == 26 then edgeCoordinates172_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates172_027 else #[]) else (if edge == 28 then edgeCoordinates172_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates172_029 else #[]) else (if edge == 30 then edgeCoordinates172_030 else #[])))))

def edgeCoordinates173_000 : Array Nat := #[2,4]

def edgeCoordinates173_001 : Array Nat := #[1,4]

def edgeCoordinates173_002 : Array Nat := #[3,4]

def edgeCoordinates173_003 : Array Nat := #[1,2]

def edgeCoordinates173_004 : Array Nat := #[5,2]

def edgeCoordinates173_005 : Array Nat := #[7,6]

def edgeCoordinates173_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates173 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates173_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates173_001 else #[]) else (if edge == 2 then edgeCoordinates173_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates173_003 else #[]) else (if edge == 4 then edgeCoordinates173_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates173_005 else #[]) else (if edge == 6 then edgeCoordinates173_006 else #[])))

def edgeCoordinates174_000 : Array Nat := #[2,4,8]

def edgeCoordinates174_001 : Array Nat := #[1,4,8]

def edgeCoordinates174_002 : Array Nat := #[3,4,8]

def edgeCoordinates174_003 : Array Nat := #[1,2,8]

def edgeCoordinates174_004 : Array Nat := #[5,2,8]

def edgeCoordinates174_005 : Array Nat := #[1,6,8]

def edgeCoordinates174_006 : Array Nat := #[5,6,8]

def edgeCoordinates174_007 : Array Nat := #[1,2,4]

def edgeCoordinates174_008 : Array Nat := #[9,2,4]

def edgeCoordinates174_009 : Array Nat := #[1,10,4]

def edgeCoordinates174_010 : Array Nat := #[3,10,4]

def edgeCoordinates174_011 : Array Nat := #[1,14,12]

def edgeCoordinates174_012 : Array Nat := #[5,14,12]

def edgeCoordinates174_013 : Array Nat := #[7,6,12]

def edgeCoordinates174_014 : Array Nat := #[15,6,12]

def getParentEdgeCoordinates174 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates174_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates174_001 else #[]) else (if edge == 2 then edgeCoordinates174_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates174_003 else #[]) else (if edge == 4 then edgeCoordinates174_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates174_005 else #[]) else (if edge == 6 then edgeCoordinates174_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates174_007 else #[]) else (if edge == 8 then edgeCoordinates174_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates174_009 else #[]) else (if edge == 10 then edgeCoordinates174_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates174_011 else #[]) else (if edge == 12 then edgeCoordinates174_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates174_013 else #[]) else (if edge == 14 then edgeCoordinates174_014 else #[]))))

def edgeCoordinates175_000 : Array Nat := #[2,4,8]

def edgeCoordinates175_001 : Array Nat := #[1,4,8]

def edgeCoordinates175_002 : Array Nat := #[3,4,8]

def edgeCoordinates175_003 : Array Nat := #[1,2,8]

def edgeCoordinates175_004 : Array Nat := #[5,2,8]

def edgeCoordinates175_005 : Array Nat := #[7,6,8]

def edgeCoordinates175_006 : Array Nat := #[3,6,8]

def edgeCoordinates175_007 : Array Nat := #[1,2,4]

def edgeCoordinates175_008 : Array Nat := #[9,2,4]

def edgeCoordinates175_009 : Array Nat := #[1,10,4]

def edgeCoordinates175_010 : Array Nat := #[13,14,4]

def edgeCoordinates175_011 : Array Nat := #[1,14,12]

def edgeCoordinates175_012 : Array Nat := #[5,14,12]

def edgeCoordinates175_013 : Array Nat := #[7,10,12]

def edgeCoordinates175_014 : Array Nat := #[3,10,12]

def getParentEdgeCoordinates175 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates175_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates175_001 else #[]) else (if edge == 2 then edgeCoordinates175_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates175_003 else #[]) else (if edge == 4 then edgeCoordinates175_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates175_005 else #[]) else (if edge == 6 then edgeCoordinates175_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates175_007 else #[]) else (if edge == 8 then edgeCoordinates175_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates175_009 else #[]) else (if edge == 10 then edgeCoordinates175_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates175_011 else #[]) else (if edge == 12 then edgeCoordinates175_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates175_013 else #[]) else (if edge == 14 then edgeCoordinates175_014 else #[]))))

end TanukiT72.InternalRank16Data
