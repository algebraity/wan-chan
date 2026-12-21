import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def edgeCoordinates112_000 : Array Nat := #[2,4,8]

def edgeCoordinates112_001 : Array Nat := #[1,4,8]

def edgeCoordinates112_002 : Array Nat := #[11,4,8]

def edgeCoordinates112_003 : Array Nat := #[1,2,8]

def edgeCoordinates112_004 : Array Nat := #[7,10,8]

def edgeCoordinates112_005 : Array Nat := #[15,14,8]

def edgeCoordinates112_006 : Array Nat := #[5,6,8]

def edgeCoordinates112_007 : Array Nat := #[7,6,4]

def edgeCoordinates112_008 : Array Nat := #[15,6,4]

def edgeCoordinates112_009 : Array Nat := #[5,14,4]

def edgeCoordinates112_010 : Array Nat := #[13,14,4]

def edgeCoordinates112_011 : Array Nat := #[3,14,12]

def edgeCoordinates112_012 : Array Nat := #[11,14,12]

def edgeCoordinates112_013 : Array Nat := #[1,6,12]

def edgeCoordinates112_014 : Array Nat := #[9,6,12]

def getParentEdgeCoordinates112 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates112_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates112_001 else #[]) else (if edge == 2 then edgeCoordinates112_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates112_003 else #[]) else (if edge == 4 then edgeCoordinates112_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates112_005 else #[]) else (if edge == 6 then edgeCoordinates112_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates112_007 else #[]) else (if edge == 8 then edgeCoordinates112_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates112_009 else #[]) else (if edge == 10 then edgeCoordinates112_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates112_011 else #[]) else (if edge == 12 then edgeCoordinates112_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates112_013 else #[]) else (if edge == 14 then edgeCoordinates112_014 else #[]))))

def edgeCoordinates113_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates113_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates113_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates113_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates113_004 : Array Nat := #[21,2,8,16]

def edgeCoordinates113_005 : Array Nat := #[17,30,24,16]

def edgeCoordinates113_006 : Array Nat := #[5,30,24,16]

def edgeCoordinates113_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates113_008 : Array Nat := #[29,6,4,16]

def edgeCoordinates113_009 : Array Nat := #[5,10,20,16]

def edgeCoordinates113_010 : Array Nat := #[9,10,4,16]

def edgeCoordinates113_011 : Array Nat := #[29,2,28,16]

def edgeCoordinates113_012 : Array Nat := #[9,14,12,16]

def edgeCoordinates113_013 : Array Nat := #[1,10,12,16]

def edgeCoordinates113_014 : Array Nat := #[21,10,28,16]

def edgeCoordinates113_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates113_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates113_017 : Array Nat := #[1,18,4,8]

def edgeCoordinates113_018 : Array Nat := #[17,18,4,8]

def edgeCoordinates113_019 : Array Nat := #[21,2,20,8]

def edgeCoordinates113_020 : Array Nat := #[5,2,20,8]

def edgeCoordinates113_021 : Array Nat := #[27,26,28,8]

def edgeCoordinates113_022 : Array Nat := #[11,26,28,8]

def edgeCoordinates113_023 : Array Nat := #[5,30,4,24]

def edgeCoordinates113_024 : Array Nat := #[21,30,4,24]

def edgeCoordinates113_025 : Array Nat := #[23,22,28,24]

def edgeCoordinates113_026 : Array Nat := #[7,22,28,24]

def edgeCoordinates113_027 : Array Nat := #[3,22,12,24]

def edgeCoordinates113_028 : Array Nat := #[19,22,12,24]

def edgeCoordinates113_029 : Array Nat := #[19,6,12,24]

def edgeCoordinates113_030 : Array Nat := #[3,6,12,24]

def getParentEdgeCoordinates113 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates113_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates113_001 else #[]) else (if edge == 2 then edgeCoordinates113_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates113_003 else #[]) else (if edge == 4 then edgeCoordinates113_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates113_005 else #[]) else (if edge == 6 then edgeCoordinates113_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates113_007 else #[]) else (if edge == 8 then edgeCoordinates113_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates113_009 else #[]) else (if edge == 10 then edgeCoordinates113_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates113_011 else #[]) else (if edge == 12 then edgeCoordinates113_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates113_013 else #[]) else (if edge == 14 then edgeCoordinates113_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates113_015 else #[]) else (if edge == 16 then edgeCoordinates113_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates113_017 else #[]) else (if edge == 18 then edgeCoordinates113_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates113_019 else #[]) else (if edge == 20 then edgeCoordinates113_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates113_021 else #[]) else (if edge == 22 then edgeCoordinates113_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates113_023 else #[]) else (if edge == 24 then edgeCoordinates113_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates113_025 else #[]) else (if edge == 26 then edgeCoordinates113_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates113_027 else #[]) else (if edge == 28 then edgeCoordinates113_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates113_029 else #[]) else (if edge == 30 then edgeCoordinates113_030 else #[])))))

def edgeCoordinates114_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates114_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates114_002 : Array Nat := #[3,4,24,16]

def edgeCoordinates114_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates114_004 : Array Nat := #[21,26,8,16]

def edgeCoordinates114_005 : Array Nat := #[9,22,8,16]

def edgeCoordinates114_006 : Array Nat := #[13,14,8,16]

def edgeCoordinates114_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates114_008 : Array Nat := #[9,22,20,16]

def edgeCoordinates114_009 : Array Nat := #[1,14,20,16]

def edgeCoordinates114_010 : Array Nat := #[3,26,4,16]

def edgeCoordinates114_011 : Array Nat := #[1,14,28,16]

def edgeCoordinates114_012 : Array Nat := #[21,30,28,16]

def edgeCoordinates114_013 : Array Nat := #[13,26,12,16]

def edgeCoordinates114_014 : Array Nat := #[21,10,12,16]

def edgeCoordinates114_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates114_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates114_017 : Array Nat := #[1,18,4,8]

def edgeCoordinates114_018 : Array Nat := #[21,18,4,8]

def edgeCoordinates114_019 : Array Nat := #[9,22,20,8]

def edgeCoordinates114_020 : Array Nat := #[5,22,20,8]

def edgeCoordinates114_021 : Array Nat := #[9,6,20,8]

def edgeCoordinates114_022 : Array Nat := #[17,6,20,8]

def edgeCoordinates114_023 : Array Nat := #[7,6,28,24]

def edgeCoordinates114_024 : Array Nat := #[23,6,28,24]

def edgeCoordinates114_025 : Array Nat := #[19,22,28,24]

def edgeCoordinates114_026 : Array Nat := #[31,22,28,24]

def edgeCoordinates114_027 : Array Nat := #[3,2,12,24]

def edgeCoordinates114_028 : Array Nat := #[19,2,12,24]

def edgeCoordinates114_029 : Array Nat := #[19,18,12,24]

def edgeCoordinates114_030 : Array Nat := #[27,18,12,24]

def getParentEdgeCoordinates114 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates114_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates114_001 else #[]) else (if edge == 2 then edgeCoordinates114_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates114_003 else #[]) else (if edge == 4 then edgeCoordinates114_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates114_005 else #[]) else (if edge == 6 then edgeCoordinates114_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates114_007 else #[]) else (if edge == 8 then edgeCoordinates114_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates114_009 else #[]) else (if edge == 10 then edgeCoordinates114_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates114_011 else #[]) else (if edge == 12 then edgeCoordinates114_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates114_013 else #[]) else (if edge == 14 then edgeCoordinates114_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates114_015 else #[]) else (if edge == 16 then edgeCoordinates114_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates114_017 else #[]) else (if edge == 18 then edgeCoordinates114_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates114_019 else #[]) else (if edge == 20 then edgeCoordinates114_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates114_021 else #[]) else (if edge == 22 then edgeCoordinates114_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates114_023 else #[]) else (if edge == 24 then edgeCoordinates114_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates114_025 else #[]) else (if edge == 26 then edgeCoordinates114_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates114_027 else #[]) else (if edge == 28 then edgeCoordinates114_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates114_029 else #[]) else (if edge == 30 then edgeCoordinates114_030 else #[])))))

def edgeCoordinates115_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates115_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates115_002 : Array Nat := #[31,4,24,16]

def edgeCoordinates115_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates115_004 : Array Nat := #[21,10,8,16]

def edgeCoordinates115_005 : Array Nat := #[9,22,8,16]

def edgeCoordinates115_006 : Array Nat := #[13,30,8,16]

def edgeCoordinates115_007 : Array Nat := #[1,6,20,16]

def edgeCoordinates115_008 : Array Nat := #[31,2,20,16]

def edgeCoordinates115_009 : Array Nat := #[15,10,20,16]

def edgeCoordinates115_010 : Array Nat := #[25,30,20,16]

def edgeCoordinates115_011 : Array Nat := #[19,18,12,16]

def edgeCoordinates115_012 : Array Nat := #[5,18,12,16]

def edgeCoordinates115_013 : Array Nat := #[1,6,28,16]

def edgeCoordinates115_014 : Array Nat := #[21,6,28,16]

def edgeCoordinates115_015 : Array Nat := #[1,6,12,8]

def edgeCoordinates115_016 : Array Nat := #[25,6,12,8]

def edgeCoordinates115_017 : Array Nat := #[9,22,12,8]

def edgeCoordinates115_018 : Array Nat := #[25,22,12,8]

def edgeCoordinates115_019 : Array Nat := #[29,2,28,8]

def edgeCoordinates115_020 : Array Nat := #[5,2,28,8]

def edgeCoordinates115_021 : Array Nat := #[21,18,28,8]

def edgeCoordinates115_022 : Array Nat := #[5,18,28,8]

def edgeCoordinates115_023 : Array Nat := #[3,2,28,24]

def edgeCoordinates115_024 : Array Nat := #[11,2,28,24]

def edgeCoordinates115_025 : Array Nat := #[19,18,28,24]

def edgeCoordinates115_026 : Array Nat := #[27,18,28,24]

def edgeCoordinates115_027 : Array Nat := #[23,22,12,24]

def edgeCoordinates115_028 : Array Nat := #[31,22,12,24]

def edgeCoordinates115_029 : Array Nat := #[7,6,12,24]

def edgeCoordinates115_030 : Array Nat := #[23,6,12,24]

def getParentEdgeCoordinates115 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates115_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates115_001 else #[]) else (if edge == 2 then edgeCoordinates115_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates115_003 else #[]) else (if edge == 4 then edgeCoordinates115_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates115_005 else #[]) else (if edge == 6 then edgeCoordinates115_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates115_007 else #[]) else (if edge == 8 then edgeCoordinates115_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates115_009 else #[]) else (if edge == 10 then edgeCoordinates115_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates115_011 else #[]) else (if edge == 12 then edgeCoordinates115_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates115_013 else #[]) else (if edge == 14 then edgeCoordinates115_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates115_015 else #[]) else (if edge == 16 then edgeCoordinates115_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates115_017 else #[]) else (if edge == 18 then edgeCoordinates115_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates115_019 else #[]) else (if edge == 20 then edgeCoordinates115_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates115_021 else #[]) else (if edge == 22 then edgeCoordinates115_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates115_023 else #[]) else (if edge == 24 then edgeCoordinates115_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates115_025 else #[]) else (if edge == 26 then edgeCoordinates115_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates115_027 else #[]) else (if edge == 28 then edgeCoordinates115_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates115_029 else #[]) else (if edge == 30 then edgeCoordinates115_030 else #[])))))

def edgeCoordinates116_000 : Array Nat := #[2,4,8,16,32]

def edgeCoordinates116_001 : Array Nat := #[1,4,8,16,32]

def edgeCoordinates116_002 : Array Nat := #[3,60,8,48,32]

def edgeCoordinates116_003 : Array Nat := #[1,2,8,16,32]

def edgeCoordinates116_004 : Array Nat := #[5,2,8,16,32]

def edgeCoordinates116_005 : Array Nat := #[63,54,8,48,32]

def edgeCoordinates116_006 : Array Nat := #[5,6,8,16,32]

def edgeCoordinates116_007 : Array Nat := #[1,2,4,16,32]

def edgeCoordinates116_008 : Array Nat := #[9,18,36,16,32]

def edgeCoordinates116_009 : Array Nat := #[17,42,4,16,32]

def edgeCoordinates116_010 : Array Nat := #[57,58,36,16,32]

def edgeCoordinates116_011 : Array Nat := #[51,34,60,48,32]

def edgeCoordinates116_012 : Array Nat := #[59,2,28,48,32]

def edgeCoordinates116_013 : Array Nat := #[11,58,28,48,32]

def edgeCoordinates116_014 : Array Nat := #[3,10,60,48,32]

def edgeCoordinates116_015 : Array Nat := #[1,2,4,8,32]

def edgeCoordinates116_016 : Array Nat := #[17,42,4,40,32]

def edgeCoordinates116_017 : Array Nat := #[37,50,4,8,32]

def edgeCoordinates116_018 : Array Nat := #[3,58,12,8,32]

def edgeCoordinates116_019 : Array Nat := #[3,10,60,8,32]

def edgeCoordinates116_020 : Array Nat := #[5,10,20,40,32]

def edgeCoordinates116_021 : Array Nat := #[1,18,20,8,32]

def edgeCoordinates116_022 : Array Nat := #[17,58,20,40,32]

def edgeCoordinates116_023 : Array Nat := #[63,58,60,56,32]

def edgeCoordinates116_024 : Array Nat := #[53,58,4,56,32]

def edgeCoordinates116_025 : Array Nat := #[5,50,4,24,32]

def edgeCoordinates116_026 : Array Nat := #[7,18,28,24,32]

def edgeCoordinates116_027 : Array Nat := #[1,2,20,24,32]

def edgeCoordinates116_028 : Array Nat := #[9,2,52,24,32]

def edgeCoordinates116_029 : Array Nat := #[25,42,52,56,32]

def edgeCoordinates116_030 : Array Nat := #[17,42,20,56,32]

def edgeCoordinates116_031 : Array Nat := #[1,2,4,8,16]

def edgeCoordinates116_032 : Array Nat := #[33,2,4,8,16]

def edgeCoordinates116_033 : Array Nat := #[1,34,4,8,16]

def edgeCoordinates116_034 : Array Nat := #[33,34,4,8,16]

def edgeCoordinates116_035 : Array Nat := #[9,2,36,8,16]

def edgeCoordinates116_036 : Array Nat := #[41,2,36,8,16]

def edgeCoordinates116_037 : Array Nat := #[9,34,36,8,16]

def edgeCoordinates116_038 : Array Nat := #[57,30,52,24,16]

def edgeCoordinates116_039 : Array Nat := #[17,42,4,40,16]

def edgeCoordinates116_040 : Array Nat := #[49,42,4,40,16]

def edgeCoordinates116_041 : Array Nat := #[17,10,4,40,16]

def edgeCoordinates116_042 : Array Nat := #[33,54,20,56,16]

def edgeCoordinates116_043 : Array Nat := #[57,42,36,40,16]

def edgeCoordinates116_044 : Array Nat := #[9,54,52,56,16]

def edgeCoordinates116_045 : Array Nat := #[41,22,52,56,16]

def edgeCoordinates116_046 : Array Nat := #[9,22,52,56,16]

def edgeCoordinates116_047 : Array Nat := #[3,10,60,8,48]

def edgeCoordinates116_048 : Array Nat := #[35,10,60,8,48]

def edgeCoordinates116_049 : Array Nat := #[35,42,60,8,48]

def edgeCoordinates116_050 : Array Nat := #[3,42,60,8,48]

def edgeCoordinates116_051 : Array Nat := #[59,46,44,56,48]

def edgeCoordinates116_052 : Array Nat := #[27,46,44,56,48]

def edgeCoordinates116_053 : Array Nat := #[27,14,44,56,48]

def edgeCoordinates116_054 : Array Nat := #[11,42,28,8,48]

def edgeCoordinates116_055 : Array Nat := #[43,6,44,24,48]

def edgeCoordinates116_056 : Array Nat := #[59,2,28,40,48]

def edgeCoordinates116_057 : Array Nat := #[11,38,44,24,48]

def edgeCoordinates116_058 : Array Nat := #[43,38,44,24,48]

def edgeCoordinates116_059 : Array Nat := #[3,38,12,24,48]

def edgeCoordinates116_060 : Array Nat := #[35,38,12,24,48]

def edgeCoordinates116_061 : Array Nat := #[35,6,12,24,48]

def edgeCoordinates116_062 : Array Nat := #[3,6,12,24,48]

def getParentEdgeCoordinates116 (edge : Nat) : Array Nat :=
  if edge < 31 then (if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates116_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates116_001 else #[]) else (if edge == 2 then edgeCoordinates116_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates116_003 else #[]) else (if edge == 4 then edgeCoordinates116_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates116_005 else #[]) else (if edge == 6 then edgeCoordinates116_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates116_007 else #[]) else (if edge == 8 then edgeCoordinates116_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates116_009 else #[]) else (if edge == 10 then edgeCoordinates116_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates116_011 else #[]) else (if edge == 12 then edgeCoordinates116_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates116_013 else #[]) else (if edge == 14 then edgeCoordinates116_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates116_015 else #[]) else (if edge == 16 then edgeCoordinates116_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates116_017 else #[]) else (if edge == 18 then edgeCoordinates116_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates116_019 else #[]) else (if edge == 20 then edgeCoordinates116_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates116_021 else #[]) else (if edge == 22 then edgeCoordinates116_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates116_023 else #[]) else (if edge == 24 then edgeCoordinates116_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates116_025 else #[]) else (if edge == 26 then edgeCoordinates116_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates116_027 else #[]) else (if edge == 28 then edgeCoordinates116_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates116_029 else #[]) else (if edge == 30 then edgeCoordinates116_030 else #[])))))) else (if edge < 47 then (if edge < 39 then (if edge < 35 then (if edge < 33 then (if edge < 32 then (if edge == 31 then edgeCoordinates116_031 else #[]) else (if edge == 32 then edgeCoordinates116_032 else #[])) else (if edge < 34 then (if edge == 33 then edgeCoordinates116_033 else #[]) else (if edge == 34 then edgeCoordinates116_034 else #[]))) else (if edge < 37 then (if edge < 36 then (if edge == 35 then edgeCoordinates116_035 else #[]) else (if edge == 36 then edgeCoordinates116_036 else #[])) else (if edge < 38 then (if edge == 37 then edgeCoordinates116_037 else #[]) else (if edge == 38 then edgeCoordinates116_038 else #[])))) else (if edge < 43 then (if edge < 41 then (if edge < 40 then (if edge == 39 then edgeCoordinates116_039 else #[]) else (if edge == 40 then edgeCoordinates116_040 else #[])) else (if edge < 42 then (if edge == 41 then edgeCoordinates116_041 else #[]) else (if edge == 42 then edgeCoordinates116_042 else #[]))) else (if edge < 45 then (if edge < 44 then (if edge == 43 then edgeCoordinates116_043 else #[]) else (if edge == 44 then edgeCoordinates116_044 else #[])) else (if edge < 46 then (if edge == 45 then edgeCoordinates116_045 else #[]) else (if edge == 46 then edgeCoordinates116_046 else #[]))))) else (if edge < 55 then (if edge < 51 then (if edge < 49 then (if edge < 48 then (if edge == 47 then edgeCoordinates116_047 else #[]) else (if edge == 48 then edgeCoordinates116_048 else #[])) else (if edge < 50 then (if edge == 49 then edgeCoordinates116_049 else #[]) else (if edge == 50 then edgeCoordinates116_050 else #[]))) else (if edge < 53 then (if edge < 52 then (if edge == 51 then edgeCoordinates116_051 else #[]) else (if edge == 52 then edgeCoordinates116_052 else #[])) else (if edge < 54 then (if edge == 53 then edgeCoordinates116_053 else #[]) else (if edge == 54 then edgeCoordinates116_054 else #[])))) else (if edge < 59 then (if edge < 57 then (if edge < 56 then (if edge == 55 then edgeCoordinates116_055 else #[]) else (if edge == 56 then edgeCoordinates116_056 else #[])) else (if edge < 58 then (if edge == 57 then edgeCoordinates116_057 else #[]) else (if edge == 58 then edgeCoordinates116_058 else #[]))) else (if edge < 61 then (if edge < 60 then (if edge == 59 then edgeCoordinates116_059 else #[]) else (if edge == 60 then edgeCoordinates116_060 else #[])) else (if edge < 62 then (if edge == 61 then edgeCoordinates116_061 else #[]) else (if edge == 62 then edgeCoordinates116_062 else #[]))))))

def getParentEdgeCoordinates117 (edge : Nat) : Array Nat :=
  #[]

def getParentEdgeCoordinates118 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates119_000 : Array Nat := #[2,4]

def edgeCoordinates119_001 : Array Nat := #[1,4]

def edgeCoordinates119_002 : Array Nat := #[3,4]

def edgeCoordinates119_003 : Array Nat := #[1,2]

def edgeCoordinates119_004 : Array Nat := #[5,2]

def edgeCoordinates119_005 : Array Nat := #[1,6]

def edgeCoordinates119_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates119 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates119_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates119_001 else #[]) else (if edge == 2 then edgeCoordinates119_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates119_003 else #[]) else (if edge == 4 then edgeCoordinates119_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates119_005 else #[]) else (if edge == 6 then edgeCoordinates119_006 else #[])))

def getParentEdgeCoordinates120 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates121_000 : Array Nat := #[2,4]

def edgeCoordinates121_001 : Array Nat := #[1,4]

def edgeCoordinates121_002 : Array Nat := #[3,4]

def edgeCoordinates121_003 : Array Nat := #[1,2]

def edgeCoordinates121_004 : Array Nat := #[5,2]

def edgeCoordinates121_005 : Array Nat := #[1,6]

def edgeCoordinates121_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates121 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates121_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates121_001 else #[]) else (if edge == 2 then edgeCoordinates121_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates121_003 else #[]) else (if edge == 4 then edgeCoordinates121_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates121_005 else #[]) else (if edge == 6 then edgeCoordinates121_006 else #[])))

def edgeCoordinates122_000 : Array Nat := #[2,4]

def edgeCoordinates122_001 : Array Nat := #[1,4]

def edgeCoordinates122_002 : Array Nat := #[3,4]

def edgeCoordinates122_003 : Array Nat := #[1,2]

def edgeCoordinates122_004 : Array Nat := #[5,2]

def edgeCoordinates122_005 : Array Nat := #[1,6]

def edgeCoordinates122_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates122 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates122_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates122_001 else #[]) else (if edge == 2 then edgeCoordinates122_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates122_003 else #[]) else (if edge == 4 then edgeCoordinates122_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates122_005 else #[]) else (if edge == 6 then edgeCoordinates122_006 else #[])))

def edgeCoordinates123_000 : Array Nat := #[2,4]

def edgeCoordinates123_001 : Array Nat := #[1,4]

def edgeCoordinates123_002 : Array Nat := #[3,4]

def edgeCoordinates123_003 : Array Nat := #[1,2]

def edgeCoordinates123_004 : Array Nat := #[5,2]

def edgeCoordinates123_005 : Array Nat := #[1,6]

def edgeCoordinates123_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates123 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates123_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates123_001 else #[]) else (if edge == 2 then edgeCoordinates123_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates123_003 else #[]) else (if edge == 4 then edgeCoordinates123_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates123_005 else #[]) else (if edge == 6 then edgeCoordinates123_006 else #[])))

def edgeCoordinates124_000 : Array Nat := #[2,4,8]

def edgeCoordinates124_001 : Array Nat := #[1,4,8]

def edgeCoordinates124_002 : Array Nat := #[3,4,8]

def edgeCoordinates124_003 : Array Nat := #[1,2,8]

def edgeCoordinates124_004 : Array Nat := #[13,2,8]

def edgeCoordinates124_005 : Array Nat := #[1,6,8]

def edgeCoordinates124_006 : Array Nat := #[3,6,8]

def edgeCoordinates124_007 : Array Nat := #[1,2,4]

def edgeCoordinates124_008 : Array Nat := #[9,2,4]

def edgeCoordinates124_009 : Array Nat := #[1,10,4]

def edgeCoordinates124_010 : Array Nat := #[9,10,4]

def edgeCoordinates124_011 : Array Nat := #[1,2,12]

def edgeCoordinates124_012 : Array Nat := #[9,2,12]

def edgeCoordinates124_013 : Array Nat := #[13,6,12]

def edgeCoordinates124_014 : Array Nat := #[5,6,12]

def getParentEdgeCoordinates124 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates124_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates124_001 else #[]) else (if edge == 2 then edgeCoordinates124_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates124_003 else #[]) else (if edge == 4 then edgeCoordinates124_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates124_005 else #[]) else (if edge == 6 then edgeCoordinates124_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates124_007 else #[]) else (if edge == 8 then edgeCoordinates124_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates124_009 else #[]) else (if edge == 10 then edgeCoordinates124_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates124_011 else #[]) else (if edge == 12 then edgeCoordinates124_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates124_013 else #[]) else (if edge == 14 then edgeCoordinates124_014 else #[]))))

def getParentEdgeCoordinates125 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates126_000 : Array Nat := #[2,4]

def edgeCoordinates126_001 : Array Nat := #[1,4]

def edgeCoordinates126_002 : Array Nat := #[3,4]

def edgeCoordinates126_003 : Array Nat := #[1,2]

def edgeCoordinates126_004 : Array Nat := #[5,2]

def edgeCoordinates126_005 : Array Nat := #[1,6]

def edgeCoordinates126_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates126 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates126_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates126_001 else #[]) else (if edge == 2 then edgeCoordinates126_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates126_003 else #[]) else (if edge == 4 then edgeCoordinates126_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates126_005 else #[]) else (if edge == 6 then edgeCoordinates126_006 else #[])))

def edgeCoordinates127_000 : Array Nat := #[2,4]

def edgeCoordinates127_001 : Array Nat := #[1,4]

def edgeCoordinates127_002 : Array Nat := #[3,4]

def edgeCoordinates127_003 : Array Nat := #[1,2]

def edgeCoordinates127_004 : Array Nat := #[5,2]

def edgeCoordinates127_005 : Array Nat := #[1,6]

def edgeCoordinates127_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates127 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates127_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates127_001 else #[]) else (if edge == 2 then edgeCoordinates127_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates127_003 else #[]) else (if edge == 4 then edgeCoordinates127_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates127_005 else #[]) else (if edge == 6 then edgeCoordinates127_006 else #[])))

end TanukiT72.InternalRank16Data
