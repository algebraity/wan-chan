import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def edgeCoordinates192_000 : Array Nat := #[2,4,8]

def edgeCoordinates192_001 : Array Nat := #[1,4,8]

def edgeCoordinates192_002 : Array Nat := #[3,12,8]

def edgeCoordinates192_003 : Array Nat := #[1,2,8]

def edgeCoordinates192_004 : Array Nat := #[5,10,8]

def edgeCoordinates192_005 : Array Nat := #[15,14,8]

def edgeCoordinates192_006 : Array Nat := #[3,6,8]

def edgeCoordinates192_007 : Array Nat := #[1,2,4]

def edgeCoordinates192_008 : Array Nat := #[9,2,4]

def edgeCoordinates192_009 : Array Nat := #[5,10,4]

def edgeCoordinates192_010 : Array Nat := #[13,14,4]

def edgeCoordinates192_011 : Array Nat := #[15,2,12]

def edgeCoordinates192_012 : Array Nat := #[7,2,12]

def edgeCoordinates192_013 : Array Nat := #[11,6,12]

def edgeCoordinates192_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates192 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates192_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates192_001 else #[]) else (if edge == 2 then edgeCoordinates192_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates192_003 else #[]) else (if edge == 4 then edgeCoordinates192_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates192_005 else #[]) else (if edge == 6 then edgeCoordinates192_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates192_007 else #[]) else (if edge == 8 then edgeCoordinates192_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates192_009 else #[]) else (if edge == 10 then edgeCoordinates192_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates192_011 else #[]) else (if edge == 12 then edgeCoordinates192_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates192_013 else #[]) else (if edge == 14 then edgeCoordinates192_014 else #[]))))

def edgeCoordinates193_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates193_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates193_002 : Array Nat := #[3,4,8,16]

def edgeCoordinates193_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates193_004 : Array Nat := #[5,2,8,16]

def edgeCoordinates193_005 : Array Nat := #[1,30,24,16]

def edgeCoordinates193_006 : Array Nat := #[5,30,24,16]

def edgeCoordinates193_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates193_008 : Array Nat := #[9,2,4,16]

def edgeCoordinates193_009 : Array Nat := #[1,30,4,16]

def edgeCoordinates193_010 : Array Nat := #[25,30,4,16]

def edgeCoordinates193_011 : Array Nat := #[3,2,12,16]

def edgeCoordinates193_012 : Array Nat := #[5,30,28,16]

def edgeCoordinates193_013 : Array Nat := #[11,6,28,16]

def edgeCoordinates193_014 : Array Nat := #[5,22,28,16]

def edgeCoordinates193_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates193_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates193_017 : Array Nat := #[1,18,4,8]

def edgeCoordinates193_018 : Array Nat := #[3,18,4,8]

def edgeCoordinates193_019 : Array Nat := #[1,10,20,8]

def edgeCoordinates193_020 : Array Nat := #[5,10,20,8]

def edgeCoordinates193_021 : Array Nat := #[7,26,20,8]

def edgeCoordinates193_022 : Array Nat := #[5,26,20,8]

def edgeCoordinates193_023 : Array Nat := #[1,30,4,24]

def edgeCoordinates193_024 : Array Nat := #[17,30,4,24]

def edgeCoordinates193_025 : Array Nat := #[1,22,4,24]

def edgeCoordinates193_026 : Array Nat := #[31,14,4,24]

def edgeCoordinates193_027 : Array Nat := #[27,22,20,24]

def edgeCoordinates193_028 : Array Nat := #[7,22,20,24]

def edgeCoordinates193_029 : Array Nat := #[1,6,20,24]

def edgeCoordinates193_030 : Array Nat := #[5,6,20,24]

def getParentEdgeCoordinates193 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates193_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates193_001 else #[]) else (if edge == 2 then edgeCoordinates193_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates193_003 else #[]) else (if edge == 4 then edgeCoordinates193_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates193_005 else #[]) else (if edge == 6 then edgeCoordinates193_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates193_007 else #[]) else (if edge == 8 then edgeCoordinates193_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates193_009 else #[]) else (if edge == 10 then edgeCoordinates193_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates193_011 else #[]) else (if edge == 12 then edgeCoordinates193_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates193_013 else #[]) else (if edge == 14 then edgeCoordinates193_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates193_015 else #[]) else (if edge == 16 then edgeCoordinates193_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates193_017 else #[]) else (if edge == 18 then edgeCoordinates193_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates193_019 else #[]) else (if edge == 20 then edgeCoordinates193_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates193_021 else #[]) else (if edge == 22 then edgeCoordinates193_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates193_023 else #[]) else (if edge == 24 then edgeCoordinates193_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates193_025 else #[]) else (if edge == 26 then edgeCoordinates193_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates193_027 else #[]) else (if edge == 28 then edgeCoordinates193_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates193_029 else #[]) else (if edge == 30 then edgeCoordinates193_030 else #[])))))

def edgeCoordinates194_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates194_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates194_002 : Array Nat := #[3,20,8,16]

def edgeCoordinates194_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates194_004 : Array Nat := #[5,18,8,16]

def edgeCoordinates194_005 : Array Nat := #[9,30,24,16]

def edgeCoordinates194_006 : Array Nat := #[3,6,24,16]

def edgeCoordinates194_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates194_008 : Array Nat := #[9,2,4,16]

def edgeCoordinates194_009 : Array Nat := #[11,10,20,16]

def edgeCoordinates194_010 : Array Nat := #[3,10,20,16]

def edgeCoordinates194_011 : Array Nat := #[3,2,12,16]

def edgeCoordinates194_012 : Array Nat := #[23,18,12,16]

def edgeCoordinates194_013 : Array Nat := #[13,26,28,16]

def edgeCoordinates194_014 : Array Nat := #[5,26,28,16]

def edgeCoordinates194_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates194_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates194_017 : Array Nat := #[5,18,4,8]

def edgeCoordinates194_018 : Array Nat := #[21,18,4,8]

def edgeCoordinates194_019 : Array Nat := #[3,10,20,8]

def edgeCoordinates194_020 : Array Nat := #[19,10,20,8]

def edgeCoordinates194_021 : Array Nat := #[21,26,28,8]

def edgeCoordinates194_022 : Array Nat := #[5,26,28,8]

def edgeCoordinates194_023 : Array Nat := #[5,30,4,24]

def edgeCoordinates194_024 : Array Nat := #[9,30,28,24]

def edgeCoordinates194_025 : Array Nat := #[25,14,4,24]

def edgeCoordinates194_026 : Array Nat := #[7,22,4,24]

def edgeCoordinates194_027 : Array Nat := #[23,22,12,24]

def edgeCoordinates194_028 : Array Nat := #[9,14,12,24]

def edgeCoordinates194_029 : Array Nat := #[11,6,12,24]

def edgeCoordinates194_030 : Array Nat := #[3,6,12,24]

def getParentEdgeCoordinates194 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates194_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates194_001 else #[]) else (if edge == 2 then edgeCoordinates194_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates194_003 else #[]) else (if edge == 4 then edgeCoordinates194_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates194_005 else #[]) else (if edge == 6 then edgeCoordinates194_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates194_007 else #[]) else (if edge == 8 then edgeCoordinates194_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates194_009 else #[]) else (if edge == 10 then edgeCoordinates194_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates194_011 else #[]) else (if edge == 12 then edgeCoordinates194_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates194_013 else #[]) else (if edge == 14 then edgeCoordinates194_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates194_015 else #[]) else (if edge == 16 then edgeCoordinates194_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates194_017 else #[]) else (if edge == 18 then edgeCoordinates194_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates194_019 else #[]) else (if edge == 20 then edgeCoordinates194_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates194_021 else #[]) else (if edge == 22 then edgeCoordinates194_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates194_023 else #[]) else (if edge == 24 then edgeCoordinates194_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates194_025 else #[]) else (if edge == 26 then edgeCoordinates194_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates194_027 else #[]) else (if edge == 28 then edgeCoordinates194_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates194_029 else #[]) else (if edge == 30 then edgeCoordinates194_030 else #[])))))

def edgeCoordinates195_000 : Array Nat := #[2,4,8,16,32]

def edgeCoordinates195_001 : Array Nat := #[1,4,8,16,32]

def edgeCoordinates195_002 : Array Nat := #[3,12,24,48,32]

def edgeCoordinates195_003 : Array Nat := #[1,2,8,16,32]

def edgeCoordinates195_004 : Array Nat := #[5,10,8,16,32]

def edgeCoordinates195_005 : Array Nat := #[1,6,8,16,32]

def edgeCoordinates195_006 : Array Nat := #[21,14,8,16,32]

def edgeCoordinates195_007 : Array Nat := #[1,2,4,16,32]

def edgeCoordinates195_008 : Array Nat := #[9,18,4,16,32]

def edgeCoordinates195_009 : Array Nat := #[5,10,36,16,32]

def edgeCoordinates195_010 : Array Nat := #[13,26,36,16,32]

def edgeCoordinates195_011 : Array Nat := #[33,46,12,48,32]

def edgeCoordinates195_012 : Array Nat := #[27,18,60,48,32]

def edgeCoordinates195_013 : Array Nat := #[23,26,28,48,32]

def edgeCoordinates195_014 : Array Nat := #[31,22,44,48,32]

def edgeCoordinates195_015 : Array Nat := #[1,2,4,8,32]

def edgeCoordinates195_016 : Array Nat := #[17,34,4,8,32]

def edgeCoordinates195_017 : Array Nat := #[9,18,4,8,32]

def edgeCoordinates195_018 : Array Nat := #[25,50,4,8,32]

def edgeCoordinates195_019 : Array Nat := #[9,22,20,8,32]

def edgeCoordinates195_020 : Array Nat := #[25,54,20,8,32]

def edgeCoordinates195_021 : Array Nat := #[1,6,20,8,32]

def edgeCoordinates195_022 : Array Nat := #[17,38,20,8,32]

def edgeCoordinates195_023 : Array Nat := #[3,6,4,24,32]

def edgeCoordinates195_024 : Array Nat := #[55,62,36,24,32]

def edgeCoordinates195_025 : Array Nat := #[15,46,36,24,32]

def edgeCoordinates195_026 : Array Nat := #[27,22,4,24,32]

def edgeCoordinates195_027 : Array Nat := #[3,2,20,24,32]

def edgeCoordinates195_028 : Array Nat := #[31,2,20,24,32]

def edgeCoordinates195_029 : Array Nat := #[7,18,20,24,32]

def edgeCoordinates195_030 : Array Nat := #[3,42,52,24,32]

def edgeCoordinates195_031 : Array Nat := #[1,2,4,8,16]

def edgeCoordinates195_032 : Array Nat := #[33,2,4,8,16]

def edgeCoordinates195_033 : Array Nat := #[17,34,4,8,16]

def edgeCoordinates195_034 : Array Nat := #[49,34,4,8,16]

def edgeCoordinates195_035 : Array Nat := #[1,10,36,8,16]

def edgeCoordinates195_036 : Array Nat := #[5,10,36,8,16]

def edgeCoordinates195_037 : Array Nat := #[17,42,36,8,16]

def edgeCoordinates195_038 : Array Nat := #[21,42,36,8,16]

def edgeCoordinates195_039 : Array Nat := #[1,22,20,40,16]

def edgeCoordinates195_040 : Array Nat := #[9,6,20,40,16]

def edgeCoordinates195_041 : Array Nat := #[57,54,20,40,16]

def edgeCoordinates195_042 : Array Nat := #[25,38,20,40,16]

def edgeCoordinates195_043 : Array Nat := #[39,42,52,56,16]

def edgeCoordinates195_044 : Array Nat := #[7,42,52,56,16]

def edgeCoordinates195_045 : Array Nat := #[13,46,52,40,16]

def edgeCoordinates195_046 : Array Nat := #[55,10,52,56,16]

def edgeCoordinates195_047 : Array Nat := #[3,2,60,56,48]

def edgeCoordinates195_048 : Array Nat := #[43,50,60,56,48]

def edgeCoordinates195_049 : Array Nat := #[27,18,60,56,48]

def edgeCoordinates195_050 : Array Nat := #[59,18,60,56,48]

def edgeCoordinates195_051 : Array Nat := #[31,22,44,56,48]

def edgeCoordinates195_052 : Array Nat := #[63,22,44,56,48]

def edgeCoordinates195_053 : Array Nat := #[19,26,28,56,48]

def edgeCoordinates195_054 : Array Nat := #[23,26,28,56,48]

def edgeCoordinates195_055 : Array Nat := #[29,54,44,40,48]

def edgeCoordinates195_056 : Array Nat := #[9,42,28,40,48]

def edgeCoordinates195_057 : Array Nat := #[53,38,44,40,48]

def edgeCoordinates195_058 : Array Nat := #[13,22,44,40,48]

def edgeCoordinates195_059 : Array Nat := #[41,62,12,40,48]

def edgeCoordinates195_060 : Array Nat := #[9,62,12,40,48]

def edgeCoordinates195_061 : Array Nat := #[1,46,12,40,48]

def edgeCoordinates195_062 : Array Nat := #[33,46,12,40,48]

def getParentEdgeCoordinates195 (edge : Nat) : Array Nat :=
  if edge < 31 then (if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates195_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates195_001 else #[]) else (if edge == 2 then edgeCoordinates195_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates195_003 else #[]) else (if edge == 4 then edgeCoordinates195_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates195_005 else #[]) else (if edge == 6 then edgeCoordinates195_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates195_007 else #[]) else (if edge == 8 then edgeCoordinates195_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates195_009 else #[]) else (if edge == 10 then edgeCoordinates195_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates195_011 else #[]) else (if edge == 12 then edgeCoordinates195_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates195_013 else #[]) else (if edge == 14 then edgeCoordinates195_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates195_015 else #[]) else (if edge == 16 then edgeCoordinates195_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates195_017 else #[]) else (if edge == 18 then edgeCoordinates195_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates195_019 else #[]) else (if edge == 20 then edgeCoordinates195_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates195_021 else #[]) else (if edge == 22 then edgeCoordinates195_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates195_023 else #[]) else (if edge == 24 then edgeCoordinates195_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates195_025 else #[]) else (if edge == 26 then edgeCoordinates195_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates195_027 else #[]) else (if edge == 28 then edgeCoordinates195_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates195_029 else #[]) else (if edge == 30 then edgeCoordinates195_030 else #[])))))) else (if edge < 47 then (if edge < 39 then (if edge < 35 then (if edge < 33 then (if edge < 32 then (if edge == 31 then edgeCoordinates195_031 else #[]) else (if edge == 32 then edgeCoordinates195_032 else #[])) else (if edge < 34 then (if edge == 33 then edgeCoordinates195_033 else #[]) else (if edge == 34 then edgeCoordinates195_034 else #[]))) else (if edge < 37 then (if edge < 36 then (if edge == 35 then edgeCoordinates195_035 else #[]) else (if edge == 36 then edgeCoordinates195_036 else #[])) else (if edge < 38 then (if edge == 37 then edgeCoordinates195_037 else #[]) else (if edge == 38 then edgeCoordinates195_038 else #[])))) else (if edge < 43 then (if edge < 41 then (if edge < 40 then (if edge == 39 then edgeCoordinates195_039 else #[]) else (if edge == 40 then edgeCoordinates195_040 else #[])) else (if edge < 42 then (if edge == 41 then edgeCoordinates195_041 else #[]) else (if edge == 42 then edgeCoordinates195_042 else #[]))) else (if edge < 45 then (if edge < 44 then (if edge == 43 then edgeCoordinates195_043 else #[]) else (if edge == 44 then edgeCoordinates195_044 else #[])) else (if edge < 46 then (if edge == 45 then edgeCoordinates195_045 else #[]) else (if edge == 46 then edgeCoordinates195_046 else #[]))))) else (if edge < 55 then (if edge < 51 then (if edge < 49 then (if edge < 48 then (if edge == 47 then edgeCoordinates195_047 else #[]) else (if edge == 48 then edgeCoordinates195_048 else #[])) else (if edge < 50 then (if edge == 49 then edgeCoordinates195_049 else #[]) else (if edge == 50 then edgeCoordinates195_050 else #[]))) else (if edge < 53 then (if edge < 52 then (if edge == 51 then edgeCoordinates195_051 else #[]) else (if edge == 52 then edgeCoordinates195_052 else #[])) else (if edge < 54 then (if edge == 53 then edgeCoordinates195_053 else #[]) else (if edge == 54 then edgeCoordinates195_054 else #[])))) else (if edge < 59 then (if edge < 57 then (if edge < 56 then (if edge == 55 then edgeCoordinates195_055 else #[]) else (if edge == 56 then edgeCoordinates195_056 else #[])) else (if edge < 58 then (if edge == 57 then edgeCoordinates195_057 else #[]) else (if edge == 58 then edgeCoordinates195_058 else #[]))) else (if edge < 61 then (if edge < 60 then (if edge == 59 then edgeCoordinates195_059 else #[]) else (if edge == 60 then edgeCoordinates195_060 else #[])) else (if edge < 62 then (if edge == 61 then edgeCoordinates195_061 else #[]) else (if edge == 62 then edgeCoordinates195_062 else #[]))))))

def edgeCoordinates196_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates196_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates196_002 : Array Nat := #[3,12,24,16]

def edgeCoordinates196_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates196_004 : Array Nat := #[5,10,8,16]

def edgeCoordinates196_005 : Array Nat := #[15,30,24,16]

def edgeCoordinates196_006 : Array Nat := #[3,6,24,16]

def edgeCoordinates196_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates196_008 : Array Nat := #[9,18,4,16]

def edgeCoordinates196_009 : Array Nat := #[5,10,20,16]

def edgeCoordinates196_010 : Array Nat := #[13,26,20,16]

def edgeCoordinates196_011 : Array Nat := #[15,30,28,16]

def edgeCoordinates196_012 : Array Nat := #[27,14,12,16]

def edgeCoordinates196_013 : Array Nat := #[27,22,12,16]

def edgeCoordinates196_014 : Array Nat := #[3,6,12,16]

def edgeCoordinates196_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates196_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates196_017 : Array Nat := #[9,18,4,8]

def edgeCoordinates196_018 : Array Nat := #[25,18,4,8]

def edgeCoordinates196_019 : Array Nat := #[21,10,20,8]

def edgeCoordinates196_020 : Array Nat := #[5,10,20,8]

def edgeCoordinates196_021 : Array Nat := #[27,26,28,8]

def edgeCoordinates196_022 : Array Nat := #[13,26,20,8]

def edgeCoordinates196_023 : Array Nat := #[5,30,4,24]

def edgeCoordinates196_024 : Array Nat := #[15,30,28,24]

def edgeCoordinates196_025 : Array Nat := #[29,14,4,24]

def edgeCoordinates196_026 : Array Nat := #[13,14,4,24]

def edgeCoordinates196_027 : Array Nat := #[27,22,12,24]

def edgeCoordinates196_028 : Array Nat := #[19,22,12,24]

def edgeCoordinates196_029 : Array Nat := #[19,6,12,24]

def edgeCoordinates196_030 : Array Nat := #[3,6,12,24]

def getParentEdgeCoordinates196 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates196_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates196_001 else #[]) else (if edge == 2 then edgeCoordinates196_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates196_003 else #[]) else (if edge == 4 then edgeCoordinates196_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates196_005 else #[]) else (if edge == 6 then edgeCoordinates196_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates196_007 else #[]) else (if edge == 8 then edgeCoordinates196_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates196_009 else #[]) else (if edge == 10 then edgeCoordinates196_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates196_011 else #[]) else (if edge == 12 then edgeCoordinates196_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates196_013 else #[]) else (if edge == 14 then edgeCoordinates196_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates196_015 else #[]) else (if edge == 16 then edgeCoordinates196_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates196_017 else #[]) else (if edge == 18 then edgeCoordinates196_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates196_019 else #[]) else (if edge == 20 then edgeCoordinates196_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates196_021 else #[]) else (if edge == 22 then edgeCoordinates196_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates196_023 else #[]) else (if edge == 24 then edgeCoordinates196_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates196_025 else #[]) else (if edge == 26 then edgeCoordinates196_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates196_027 else #[]) else (if edge == 28 then edgeCoordinates196_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates196_029 else #[]) else (if edge == 30 then edgeCoordinates196_030 else #[])))))

def edgeCoordinates197_000 : Array Nat := #[2,4,8,16,32]

def edgeCoordinates197_001 : Array Nat := #[1,4,8,16,32]

def edgeCoordinates197_002 : Array Nat := #[3,20,40,16,32]

def edgeCoordinates197_003 : Array Nat := #[1,2,8,16,32]

def edgeCoordinates197_004 : Array Nat := #[5,18,8,16,32]

def edgeCoordinates197_005 : Array Nat := #[9,30,56,48,32]

def edgeCoordinates197_006 : Array Nat := #[3,6,24,48,32]

def edgeCoordinates197_007 : Array Nat := #[1,2,4,16,32]

def edgeCoordinates197_008 : Array Nat := #[9,34,4,16,32]

def edgeCoordinates197_009 : Array Nat := #[43,42,20,16,32]

def edgeCoordinates197_010 : Array Nat := #[3,10,20,16,32]

def edgeCoordinates197_011 : Array Nat := #[3,34,12,48,32]

def edgeCoordinates197_012 : Array Nat := #[11,2,12,48,32]

def edgeCoordinates197_013 : Array Nat := #[1,10,60,48,32]

def edgeCoordinates197_014 : Array Nat := #[9,42,60,48,32]

def edgeCoordinates197_015 : Array Nat := #[1,2,4,8,32]

def edgeCoordinates197_016 : Array Nat := #[17,2,4,8,32]

def edgeCoordinates197_017 : Array Nat := #[5,18,36,8,32]

def edgeCoordinates197_018 : Array Nat := #[21,18,36,8,32]

def edgeCoordinates197_019 : Array Nat := #[3,10,20,40,32]

def edgeCoordinates197_020 : Array Nat := #[19,10,20,40,32]

def edgeCoordinates197_021 : Array Nat := #[61,58,28,8,32]

def edgeCoordinates197_022 : Array Nat := #[23,26,52,40,32]

def edgeCoordinates197_023 : Array Nat := #[5,30,4,24,32]

def edgeCoordinates197_024 : Array Nat := #[9,30,60,56,32]

def edgeCoordinates197_025 : Array Nat := #[11,22,28,24,32]

def edgeCoordinates197_026 : Array Nat := #[35,54,28,24,32]

def edgeCoordinates197_027 : Array Nat := #[23,54,44,24,32]

def edgeCoordinates197_028 : Array Nat := #[11,54,52,56,32]

def edgeCoordinates197_029 : Array Nat := #[43,38,12,24,32]

def edgeCoordinates197_030 : Array Nat := #[3,6,12,24,32]

def edgeCoordinates197_031 : Array Nat := #[1,2,4,8,16]

def edgeCoordinates197_032 : Array Nat := #[33,2,4,8,16]

def edgeCoordinates197_033 : Array Nat := #[9,34,4,8,16]

def edgeCoordinates197_034 : Array Nat := #[41,34,4,8,16]

def edgeCoordinates197_035 : Array Nat := #[1,2,36,8,16]

def edgeCoordinates197_036 : Array Nat := #[5,18,36,8,16]

def edgeCoordinates197_037 : Array Nat := #[9,34,36,8,16]

def edgeCoordinates197_038 : Array Nat := #[13,50,36,8,16]

def edgeCoordinates197_039 : Array Nat := #[43,42,20,40,16]

def edgeCoordinates197_040 : Array Nat := #[35,42,4,40,16]

def edgeCoordinates197_041 : Array Nat := #[35,10,20,40,16]

def edgeCoordinates197_042 : Array Nat := #[3,10,20,40,16]

def edgeCoordinates197_043 : Array Nat := #[39,58,36,40,16]

def edgeCoordinates197_044 : Array Nat := #[27,42,52,40,16]

def edgeCoordinates197_045 : Array Nat := #[23,26,52,40,16]

def edgeCoordinates197_046 : Array Nat := #[3,10,52,40,16]

def edgeCoordinates197_047 : Array Nat := #[1,10,60,8,48]

def edgeCoordinates197_048 : Array Nat := #[33,10,60,8,48]

def edgeCoordinates197_049 : Array Nat := #[9,42,60,8,48]

def edgeCoordinates197_050 : Array Nat := #[25,42,60,8,48]

def edgeCoordinates197_051 : Array Nat := #[1,10,28,8,48]

def edgeCoordinates197_052 : Array Nat := #[61,58,28,8,48]

def edgeCoordinates197_053 : Array Nat := #[1,42,44,8,48]

def edgeCoordinates197_054 : Array Nat := #[5,26,28,8,48]

def edgeCoordinates197_055 : Array Nat := #[7,50,44,40,48]

def edgeCoordinates197_056 : Array Nat := #[11,2,44,40,48]

def edgeCoordinates197_057 : Array Nat := #[15,18,44,40,48]

def edgeCoordinates197_058 : Array Nat := #[31,18,44,40,48]

def edgeCoordinates197_059 : Array Nat := #[43,2,12,40,48]

def edgeCoordinates197_060 : Array Nat := #[11,2,12,40,48]

def edgeCoordinates197_061 : Array Nat := #[35,34,12,40,48]

def edgeCoordinates197_062 : Array Nat := #[3,34,12,40,48]

def getParentEdgeCoordinates197 (edge : Nat) : Array Nat :=
  if edge < 31 then (if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates197_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates197_001 else #[]) else (if edge == 2 then edgeCoordinates197_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates197_003 else #[]) else (if edge == 4 then edgeCoordinates197_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates197_005 else #[]) else (if edge == 6 then edgeCoordinates197_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates197_007 else #[]) else (if edge == 8 then edgeCoordinates197_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates197_009 else #[]) else (if edge == 10 then edgeCoordinates197_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates197_011 else #[]) else (if edge == 12 then edgeCoordinates197_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates197_013 else #[]) else (if edge == 14 then edgeCoordinates197_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates197_015 else #[]) else (if edge == 16 then edgeCoordinates197_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates197_017 else #[]) else (if edge == 18 then edgeCoordinates197_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates197_019 else #[]) else (if edge == 20 then edgeCoordinates197_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates197_021 else #[]) else (if edge == 22 then edgeCoordinates197_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates197_023 else #[]) else (if edge == 24 then edgeCoordinates197_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates197_025 else #[]) else (if edge == 26 then edgeCoordinates197_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates197_027 else #[]) else (if edge == 28 then edgeCoordinates197_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates197_029 else #[]) else (if edge == 30 then edgeCoordinates197_030 else #[])))))) else (if edge < 47 then (if edge < 39 then (if edge < 35 then (if edge < 33 then (if edge < 32 then (if edge == 31 then edgeCoordinates197_031 else #[]) else (if edge == 32 then edgeCoordinates197_032 else #[])) else (if edge < 34 then (if edge == 33 then edgeCoordinates197_033 else #[]) else (if edge == 34 then edgeCoordinates197_034 else #[]))) else (if edge < 37 then (if edge < 36 then (if edge == 35 then edgeCoordinates197_035 else #[]) else (if edge == 36 then edgeCoordinates197_036 else #[])) else (if edge < 38 then (if edge == 37 then edgeCoordinates197_037 else #[]) else (if edge == 38 then edgeCoordinates197_038 else #[])))) else (if edge < 43 then (if edge < 41 then (if edge < 40 then (if edge == 39 then edgeCoordinates197_039 else #[]) else (if edge == 40 then edgeCoordinates197_040 else #[])) else (if edge < 42 then (if edge == 41 then edgeCoordinates197_041 else #[]) else (if edge == 42 then edgeCoordinates197_042 else #[]))) else (if edge < 45 then (if edge < 44 then (if edge == 43 then edgeCoordinates197_043 else #[]) else (if edge == 44 then edgeCoordinates197_044 else #[])) else (if edge < 46 then (if edge == 45 then edgeCoordinates197_045 else #[]) else (if edge == 46 then edgeCoordinates197_046 else #[]))))) else (if edge < 55 then (if edge < 51 then (if edge < 49 then (if edge < 48 then (if edge == 47 then edgeCoordinates197_047 else #[]) else (if edge == 48 then edgeCoordinates197_048 else #[])) else (if edge < 50 then (if edge == 49 then edgeCoordinates197_049 else #[]) else (if edge == 50 then edgeCoordinates197_050 else #[]))) else (if edge < 53 then (if edge < 52 then (if edge == 51 then edgeCoordinates197_051 else #[]) else (if edge == 52 then edgeCoordinates197_052 else #[])) else (if edge < 54 then (if edge == 53 then edgeCoordinates197_053 else #[]) else (if edge == 54 then edgeCoordinates197_054 else #[])))) else (if edge < 59 then (if edge < 57 then (if edge < 56 then (if edge == 55 then edgeCoordinates197_055 else #[]) else (if edge == 56 then edgeCoordinates197_056 else #[])) else (if edge < 58 then (if edge == 57 then edgeCoordinates197_057 else #[]) else (if edge == 58 then edgeCoordinates197_058 else #[]))) else (if edge < 61 then (if edge < 60 then (if edge == 59 then edgeCoordinates197_059 else #[]) else (if edge == 60 then edgeCoordinates197_060 else #[])) else (if edge < 62 then (if edge == 61 then edgeCoordinates197_061 else #[]) else (if edge == 62 then edgeCoordinates197_062 else #[]))))))

def edgeCoordinates198_000 : Array Nat := #[2,4,8,16,32]

def edgeCoordinates198_001 : Array Nat := #[1,4,8,16,32]

def edgeCoordinates198_002 : Array Nat := #[3,12,24,48,32]

def edgeCoordinates198_003 : Array Nat := #[1,2,8,16,32]

def edgeCoordinates198_004 : Array Nat := #[5,10,40,16,32]

def edgeCoordinates198_005 : Array Nat := #[15,30,56,48,32]

def edgeCoordinates198_006 : Array Nat := #[3,6,24,48,32]

def edgeCoordinates198_007 : Array Nat := #[1,2,4,16,32]

def edgeCoordinates198_008 : Array Nat := #[9,18,36,16,32]

def edgeCoordinates198_009 : Array Nat := #[5,10,20,16,32]

def edgeCoordinates198_010 : Array Nat := #[45,26,52,16,32]

def edgeCoordinates198_011 : Array Nat := #[15,30,60,48,32]

def edgeCoordinates198_012 : Array Nat := #[55,46,28,48,32]

def edgeCoordinates198_013 : Array Nat := #[27,54,44,48,32]

def edgeCoordinates198_014 : Array Nat := #[3,6,12,48,32]

def edgeCoordinates198_015 : Array Nat := #[1,2,4,8,32]

def edgeCoordinates198_016 : Array Nat := #[17,34,4,8,32]

def edgeCoordinates198_017 : Array Nat := #[9,18,36,8,32]

def edgeCoordinates198_018 : Array Nat := #[25,50,36,8,32]

def edgeCoordinates198_019 : Array Nat := #[3,10,60,8,32]

def edgeCoordinates198_020 : Array Nat := #[5,10,20,40,32]

def edgeCoordinates198_021 : Array Nat := #[27,26,28,8,32]

def edgeCoordinates198_022 : Array Nat := #[45,26,52,40,32]

def edgeCoordinates198_023 : Array Nat := #[5,30,4,24,32]

def edgeCoordinates198_024 : Array Nat := #[15,30,60,56,32]

def edgeCoordinates198_025 : Array Nat := #[55,46,28,56,32]

def edgeCoordinates198_026 : Array Nat := #[39,54,28,24,32]

def edgeCoordinates198_027 : Array Nat := #[27,54,44,24,32]

def edgeCoordinates198_028 : Array Nat := #[9,54,52,56,32]

def edgeCoordinates198_029 : Array Nat := #[51,38,12,24,32]

def edgeCoordinates198_030 : Array Nat := #[3,6,12,24,32]

def edgeCoordinates198_031 : Array Nat := #[1,2,4,8,16]

def edgeCoordinates198_032 : Array Nat := #[33,2,4,8,16]

def edgeCoordinates198_033 : Array Nat := #[17,34,4,8,16]

def edgeCoordinates198_034 : Array Nat := #[49,34,4,8,16]

def edgeCoordinates198_035 : Array Nat := #[9,18,36,8,16]

def edgeCoordinates198_036 : Array Nat := #[41,18,36,8,16]

def edgeCoordinates198_037 : Array Nat := #[25,50,36,8,16]

def edgeCoordinates198_038 : Array Nat := #[13,50,52,8,16]

def edgeCoordinates198_039 : Array Nat := #[21,42,20,40,16]

def edgeCoordinates198_040 : Array Nat := #[53,42,20,40,16]

def edgeCoordinates198_041 : Array Nat := #[5,10,20,40,16]

def edgeCoordinates198_042 : Array Nat := #[37,10,20,40,16]

def edgeCoordinates198_043 : Array Nat := #[41,54,52,56,16]

def edgeCoordinates198_044 : Array Nat := #[9,54,52,56,16]

def edgeCoordinates198_045 : Array Nat := #[13,6,36,56,16]

def edgeCoordinates198_046 : Array Nat := #[45,26,52,40,16]

def edgeCoordinates198_047 : Array Nat := #[3,10,60,8,48]

def edgeCoordinates198_048 : Array Nat := #[35,10,60,8,48]

def edgeCoordinates198_049 : Array Nat := #[47,30,60,56,48]

def edgeCoordinates198_050 : Array Nat := #[15,30,60,56,48]

def edgeCoordinates198_051 : Array Nat := #[11,58,28,8,48]

def edgeCoordinates198_052 : Array Nat := #[55,46,28,56,48]

def edgeCoordinates198_053 : Array Nat := #[27,26,28,8,48]

def edgeCoordinates198_054 : Array Nat := #[39,42,44,8,48]

def edgeCoordinates198_055 : Array Nat := #[27,54,44,24,48]

def edgeCoordinates198_056 : Array Nat := #[39,54,28,24,48]

def edgeCoordinates198_057 : Array Nat := #[11,38,44,24,48]

def edgeCoordinates198_058 : Array Nat := #[43,22,44,24,48]

def edgeCoordinates198_059 : Array Nat := #[51,38,12,24,48]

def edgeCoordinates198_060 : Array Nat := #[19,22,12,24,48]

def edgeCoordinates198_061 : Array Nat := #[35,6,12,24,48]

def edgeCoordinates198_062 : Array Nat := #[3,6,12,24,48]

def getParentEdgeCoordinates198 (edge : Nat) : Array Nat :=
  if edge < 31 then (if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates198_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates198_001 else #[]) else (if edge == 2 then edgeCoordinates198_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates198_003 else #[]) else (if edge == 4 then edgeCoordinates198_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates198_005 else #[]) else (if edge == 6 then edgeCoordinates198_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates198_007 else #[]) else (if edge == 8 then edgeCoordinates198_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates198_009 else #[]) else (if edge == 10 then edgeCoordinates198_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates198_011 else #[]) else (if edge == 12 then edgeCoordinates198_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates198_013 else #[]) else (if edge == 14 then edgeCoordinates198_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates198_015 else #[]) else (if edge == 16 then edgeCoordinates198_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates198_017 else #[]) else (if edge == 18 then edgeCoordinates198_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates198_019 else #[]) else (if edge == 20 then edgeCoordinates198_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates198_021 else #[]) else (if edge == 22 then edgeCoordinates198_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates198_023 else #[]) else (if edge == 24 then edgeCoordinates198_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates198_025 else #[]) else (if edge == 26 then edgeCoordinates198_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates198_027 else #[]) else (if edge == 28 then edgeCoordinates198_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates198_029 else #[]) else (if edge == 30 then edgeCoordinates198_030 else #[])))))) else (if edge < 47 then (if edge < 39 then (if edge < 35 then (if edge < 33 then (if edge < 32 then (if edge == 31 then edgeCoordinates198_031 else #[]) else (if edge == 32 then edgeCoordinates198_032 else #[])) else (if edge < 34 then (if edge == 33 then edgeCoordinates198_033 else #[]) else (if edge == 34 then edgeCoordinates198_034 else #[]))) else (if edge < 37 then (if edge < 36 then (if edge == 35 then edgeCoordinates198_035 else #[]) else (if edge == 36 then edgeCoordinates198_036 else #[])) else (if edge < 38 then (if edge == 37 then edgeCoordinates198_037 else #[]) else (if edge == 38 then edgeCoordinates198_038 else #[])))) else (if edge < 43 then (if edge < 41 then (if edge < 40 then (if edge == 39 then edgeCoordinates198_039 else #[]) else (if edge == 40 then edgeCoordinates198_040 else #[])) else (if edge < 42 then (if edge == 41 then edgeCoordinates198_041 else #[]) else (if edge == 42 then edgeCoordinates198_042 else #[]))) else (if edge < 45 then (if edge < 44 then (if edge == 43 then edgeCoordinates198_043 else #[]) else (if edge == 44 then edgeCoordinates198_044 else #[])) else (if edge < 46 then (if edge == 45 then edgeCoordinates198_045 else #[]) else (if edge == 46 then edgeCoordinates198_046 else #[]))))) else (if edge < 55 then (if edge < 51 then (if edge < 49 then (if edge < 48 then (if edge == 47 then edgeCoordinates198_047 else #[]) else (if edge == 48 then edgeCoordinates198_048 else #[])) else (if edge < 50 then (if edge == 49 then edgeCoordinates198_049 else #[]) else (if edge == 50 then edgeCoordinates198_050 else #[]))) else (if edge < 53 then (if edge < 52 then (if edge == 51 then edgeCoordinates198_051 else #[]) else (if edge == 52 then edgeCoordinates198_052 else #[])) else (if edge < 54 then (if edge == 53 then edgeCoordinates198_053 else #[]) else (if edge == 54 then edgeCoordinates198_054 else #[])))) else (if edge < 59 then (if edge < 57 then (if edge < 56 then (if edge == 55 then edgeCoordinates198_055 else #[]) else (if edge == 56 then edgeCoordinates198_056 else #[])) else (if edge < 58 then (if edge == 57 then edgeCoordinates198_057 else #[]) else (if edge == 58 then edgeCoordinates198_058 else #[]))) else (if edge < 61 then (if edge < 60 then (if edge == 59 then edgeCoordinates198_059 else #[]) else (if edge == 60 then edgeCoordinates198_060 else #[])) else (if edge < 62 then (if edge == 61 then edgeCoordinates198_061 else #[]) else (if edge == 62 then edgeCoordinates198_062 else #[]))))))

def edgeCoordinates199_000 : Array Nat := #[2,4,8,16,32,64]

def edgeCoordinates199_001 : Array Nat := #[1,4,8,16,32,64]

def edgeCoordinates199_002 : Array Nat := #[3,12,24,48,96,64]

def edgeCoordinates199_003 : Array Nat := #[1,2,8,16,32,64]

def edgeCoordinates199_004 : Array Nat := #[5,10,40,80,32,64]

def edgeCoordinates199_005 : Array Nat := #[1,6,120,16,96,64]

def edgeCoordinates199_006 : Array Nat := #[3,6,24,48,96,64]

def edgeCoordinates199_007 : Array Nat := #[1,2,4,16,32,64]

def edgeCoordinates199_008 : Array Nat := #[9,18,36,16,32,64]

def edgeCoordinates199_009 : Array Nat := #[5,10,20,80,32,64]

def edgeCoordinates199_010 : Array Nat := #[45,90,52,80,32,64]

def edgeCoordinates199_011 : Array Nat := #[15,30,60,112,96,64]

def edgeCoordinates199_012 : Array Nat := #[7,18,108,112,32,64]

def edgeCoordinates199_013 : Array Nat := #[27,54,108,48,96,64]

def edgeCoordinates199_014 : Array Nat := #[3,6,12,48,96,64]

def edgeCoordinates199_015 : Array Nat := #[1,2,4,8,32,64]

def edgeCoordinates199_016 : Array Nat := #[17,34,68,8,32,64]

def edgeCoordinates199_017 : Array Nat := #[9,18,36,72,32,64]

def edgeCoordinates199_018 : Array Nat := #[7,18,108,104,32,64]

def edgeCoordinates199_019 : Array Nat := #[85,42,84,40,32,64]

def edgeCoordinates199_020 : Array Nat := #[5,10,20,40,32,64]

def edgeCoordinates199_021 : Array Nat := #[27,90,92,72,32,64]

def edgeCoordinates199_022 : Array Nat := #[45,90,52,104,32,64]

def edgeCoordinates199_023 : Array Nat := #[5,30,68,24,96,64]

def edgeCoordinates199_024 : Array Nat := #[15,30,60,120,96,64]

def edgeCoordinates199_025 : Array Nat := #[119,110,92,56,96,64]

def edgeCoordinates199_026 : Array Nat := #[103,118,92,88,96,64]

def edgeCoordinates199_027 : Array Nat := #[27,54,108,88,96,64]

def edgeCoordinates199_028 : Array Nat := #[11,78,108,56,96,64]

def edgeCoordinates199_029 : Array Nat := #[1,6,20,120,96,64]

def edgeCoordinates199_030 : Array Nat := #[3,6,12,24,96,64]

def edgeCoordinates199_031 : Array Nat := #[1,2,4,8,16,64]

def edgeCoordinates199_032 : Array Nat := #[33,66,4,8,16,64]

def edgeCoordinates199_033 : Array Nat := #[17,34,68,8,16,64]

def edgeCoordinates199_034 : Array Nat := #[49,98,68,8,16,64]

def edgeCoordinates199_035 : Array Nat := #[9,18,36,72,16,64]

def edgeCoordinates199_036 : Array Nat := #[41,82,36,72,16,64]

def edgeCoordinates199_037 : Array Nat := #[25,50,100,72,16,64]

def edgeCoordinates199_038 : Array Nat := #[77,114,116,72,80,64]

def edgeCoordinates199_039 : Array Nat := #[1,6,20,120,16,64]

def edgeCoordinates199_040 : Array Nat := #[97,70,20,120,16,64]

def edgeCoordinates199_041 : Array Nat := #[5,10,20,40,80,64]

def edgeCoordinates199_042 : Array Nat := #[37,74,20,40,80,64]

def edgeCoordinates199_043 : Array Nat := #[105,118,52,56,16,64]

def edgeCoordinates199_044 : Array Nat := #[9,54,52,56,16,64]

def edgeCoordinates199_045 : Array Nat := #[121,22,116,56,16,64]

def edgeCoordinates199_046 : Array Nat := #[45,90,52,104,80,64]

def edgeCoordinates199_047 : Array Nat := #[3,10,60,8,48,64]

def edgeCoordinates199_048 : Array Nat := #[95,78,124,56,112,64]

def edgeCoordinates199_049 : Array Nat := #[111,94,60,120,112,64]

def edgeCoordinates199_050 : Array Nat := #[15,30,60,120,112,64]

def edgeCoordinates199_051 : Array Nat := #[59,46,44,56,48,64]

def edgeCoordinates199_052 : Array Nat := #[119,110,92,56,112,64]

def edgeCoordinates199_053 : Array Nat := #[107,14,108,56,48,64]

def edgeCoordinates199_054 : Array Nat := #[11,78,108,56,48,64]

def edgeCoordinates199_055 : Array Nat := #[27,54,108,88,48,64]

def edgeCoordinates199_056 : Array Nat := #[103,118,92,88,112,64]

def edgeCoordinates199_057 : Array Nat := #[75,38,44,24,48,64]

def edgeCoordinates199_058 : Array Nat := #[7,18,108,104,112,64]

def edgeCoordinates199_059 : Array Nat := #[51,102,76,24,48,64]

def edgeCoordinates199_060 : Array Nat := #[19,22,76,88,48,64]

def edgeCoordinates199_061 : Array Nat := #[99,70,12,24,48,64]

def edgeCoordinates199_062 : Array Nat := #[3,6,12,24,48,64]

def edgeCoordinates199_063 : Array Nat := #[1,2,4,8,16,32]

def edgeCoordinates199_064 : Array Nat := #[65,2,4,8,16,32]

def edgeCoordinates199_065 : Array Nat := #[33,66,4,8,16,32]

def edgeCoordinates199_066 : Array Nat := #[97,66,4,8,16,32]

def edgeCoordinates199_067 : Array Nat := #[17,34,68,8,16,32]

def edgeCoordinates199_068 : Array Nat := #[81,34,68,8,16,32]

def edgeCoordinates199_069 : Array Nat := #[49,98,68,8,16,32]

def edgeCoordinates199_070 : Array Nat := #[97,74,68,40,16,32]

def edgeCoordinates199_071 : Array Nat := #[1,18,4,72,16,32]

def edgeCoordinates199_072 : Array Nat := #[9,18,36,72,16,32]

def edgeCoordinates199_073 : Array Nat := #[33,82,4,72,16,32]

def edgeCoordinates199_074 : Array Nat := #[41,82,36,72,16,32]

def edgeCoordinates199_075 : Array Nat := #[17,50,68,72,16,32]

def edgeCoordinates199_076 : Array Nat := #[25,50,100,72,16,32]

def edgeCoordinates199_077 : Array Nat := #[1,26,68,104,16,32]

def edgeCoordinates199_078 : Array Nat := #[41,26,100,104,16,32]

def edgeCoordinates199_079 : Array Nat := #[85,42,84,40,80,32]

def edgeCoordinates199_080 : Array Nat := #[69,34,84,8,80,32]

def edgeCoordinates199_081 : Array Nat := #[117,106,84,40,80,32]

def edgeCoordinates199_082 : Array Nat := #[101,98,84,8,80,32]

def edgeCoordinates199_083 : Array Nat := #[69,10,20,40,80,32]

def edgeCoordinates199_084 : Array Nat := #[5,10,20,40,80,32]

def edgeCoordinates199_085 : Array Nat := #[101,106,20,40,80,32]

def edgeCoordinates199_086 : Array Nat := #[37,74,20,40,80,32]

def edgeCoordinates199_087 : Array Nat := #[39,82,108,104,112,32]

def edgeCoordinates199_088 : Array Nat := #[103,82,108,104,112,32]

def edgeCoordinates199_089 : Array Nat := #[71,18,108,104,112,32]

def edgeCoordinates199_090 : Array Nat := #[7,18,108,104,112,32]

def edgeCoordinates199_091 : Array Nat := #[13,26,52,104,80,32]

def edgeCoordinates199_092 : Array Nat := #[79,26,12,72,112,32]

def edgeCoordinates199_093 : Array Nat := #[45,90,52,104,80,32]

def edgeCoordinates199_094 : Array Nat := #[5,90,20,104,80,32]

def edgeCoordinates199_095 : Array Nat := #[1,6,20,120,16,96]

def edgeCoordinates199_096 : Array Nat := #[65,6,20,120,16,96]

def edgeCoordinates199_097 : Array Nat := #[97,70,20,120,16,96]

def edgeCoordinates199_098 : Array Nat := #[33,70,20,120,16,96]

def edgeCoordinates199_099 : Array Nat := #[47,62,60,120,112,96]

def edgeCoordinates199_100 : Array Nat := #[111,94,60,120,112,96]

def edgeCoordinates199_101 : Array Nat := #[15,30,60,120,112,96]

def edgeCoordinates199_102 : Array Nat := #[79,30,60,120,112,96]

def edgeCoordinates199_103 : Array Nat := #[1,22,20,56,16,96]

def edgeCoordinates199_104 : Array Nat := #[121,22,116,56,16,96]

def edgeCoordinates199_105 : Array Nat := #[15,110,60,56,112,96]

def edgeCoordinates199_106 : Array Nat := #[119,110,92,56,112,96]

def edgeCoordinates199_107 : Array Nat := #[97,14,84,88,16,96]

def edgeCoordinates199_108 : Array Nat := #[9,54,52,56,16,96]

def edgeCoordinates199_109 : Array Nat := #[1,78,84,88,16,96]

def edgeCoordinates199_110 : Array Nat := #[105,118,52,56,16,96]

def edgeCoordinates199_111 : Array Nat := #[3,54,12,88,48,96]

def edgeCoordinates199_112 : Array Nat := #[27,54,108,88,48,96]

def edgeCoordinates199_113 : Array Nat := #[123,118,108,88,48,96]

def edgeCoordinates199_114 : Array Nat := #[11,78,108,56,48,96]

def edgeCoordinates199_115 : Array Nat := #[59,46,44,56,48,96]

def edgeCoordinates199_116 : Array Nat := #[19,22,76,88,48,96]

def edgeCoordinates199_117 : Array Nat := #[43,86,44,88,48,96]

def edgeCoordinates199_118 : Array Nat := #[51,54,76,88,48,96]

def edgeCoordinates199_119 : Array Nat := #[51,102,76,24,48,96]

def edgeCoordinates199_120 : Array Nat := #[21,126,4,24,80,96]

def edgeCoordinates199_121 : Array Nat := #[19,70,76,24,48,96]

def edgeCoordinates199_122 : Array Nat := #[75,38,44,24,48,96]

def edgeCoordinates199_123 : Array Nat := #[99,70,12,24,48,96]

def edgeCoordinates199_124 : Array Nat := #[35,38,12,24,48,96]

def edgeCoordinates199_125 : Array Nat := #[67,6,12,24,48,96]

def edgeCoordinates199_126 : Array Nat := #[3,6,12,24,48,96]

def getParentEdgeCoordinates199 (edge : Nat) : Array Nat :=
  if edge < 63 then (if edge < 31 then (if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates199_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates199_001 else #[]) else (if edge == 2 then edgeCoordinates199_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates199_003 else #[]) else (if edge == 4 then edgeCoordinates199_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates199_005 else #[]) else (if edge == 6 then edgeCoordinates199_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates199_007 else #[]) else (if edge == 8 then edgeCoordinates199_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates199_009 else #[]) else (if edge == 10 then edgeCoordinates199_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates199_011 else #[]) else (if edge == 12 then edgeCoordinates199_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates199_013 else #[]) else (if edge == 14 then edgeCoordinates199_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates199_015 else #[]) else (if edge == 16 then edgeCoordinates199_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates199_017 else #[]) else (if edge == 18 then edgeCoordinates199_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates199_019 else #[]) else (if edge == 20 then edgeCoordinates199_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates199_021 else #[]) else (if edge == 22 then edgeCoordinates199_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates199_023 else #[]) else (if edge == 24 then edgeCoordinates199_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates199_025 else #[]) else (if edge == 26 then edgeCoordinates199_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates199_027 else #[]) else (if edge == 28 then edgeCoordinates199_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates199_029 else #[]) else (if edge == 30 then edgeCoordinates199_030 else #[])))))) else (if edge < 47 then (if edge < 39 then (if edge < 35 then (if edge < 33 then (if edge < 32 then (if edge == 31 then edgeCoordinates199_031 else #[]) else (if edge == 32 then edgeCoordinates199_032 else #[])) else (if edge < 34 then (if edge == 33 then edgeCoordinates199_033 else #[]) else (if edge == 34 then edgeCoordinates199_034 else #[]))) else (if edge < 37 then (if edge < 36 then (if edge == 35 then edgeCoordinates199_035 else #[]) else (if edge == 36 then edgeCoordinates199_036 else #[])) else (if edge < 38 then (if edge == 37 then edgeCoordinates199_037 else #[]) else (if edge == 38 then edgeCoordinates199_038 else #[])))) else (if edge < 43 then (if edge < 41 then (if edge < 40 then (if edge == 39 then edgeCoordinates199_039 else #[]) else (if edge == 40 then edgeCoordinates199_040 else #[])) else (if edge < 42 then (if edge == 41 then edgeCoordinates199_041 else #[]) else (if edge == 42 then edgeCoordinates199_042 else #[]))) else (if edge < 45 then (if edge < 44 then (if edge == 43 then edgeCoordinates199_043 else #[]) else (if edge == 44 then edgeCoordinates199_044 else #[])) else (if edge < 46 then (if edge == 45 then edgeCoordinates199_045 else #[]) else (if edge == 46 then edgeCoordinates199_046 else #[]))))) else (if edge < 55 then (if edge < 51 then (if edge < 49 then (if edge < 48 then (if edge == 47 then edgeCoordinates199_047 else #[]) else (if edge == 48 then edgeCoordinates199_048 else #[])) else (if edge < 50 then (if edge == 49 then edgeCoordinates199_049 else #[]) else (if edge == 50 then edgeCoordinates199_050 else #[]))) else (if edge < 53 then (if edge < 52 then (if edge == 51 then edgeCoordinates199_051 else #[]) else (if edge == 52 then edgeCoordinates199_052 else #[])) else (if edge < 54 then (if edge == 53 then edgeCoordinates199_053 else #[]) else (if edge == 54 then edgeCoordinates199_054 else #[])))) else (if edge < 59 then (if edge < 57 then (if edge < 56 then (if edge == 55 then edgeCoordinates199_055 else #[]) else (if edge == 56 then edgeCoordinates199_056 else #[])) else (if edge < 58 then (if edge == 57 then edgeCoordinates199_057 else #[]) else (if edge == 58 then edgeCoordinates199_058 else #[]))) else (if edge < 61 then (if edge < 60 then (if edge == 59 then edgeCoordinates199_059 else #[]) else (if edge == 60 then edgeCoordinates199_060 else #[])) else (if edge < 62 then (if edge == 61 then edgeCoordinates199_061 else #[]) else (if edge == 62 then edgeCoordinates199_062 else #[]))))))) else (if edge < 95 then (if edge < 79 then (if edge < 71 then (if edge < 67 then (if edge < 65 then (if edge < 64 then (if edge == 63 then edgeCoordinates199_063 else #[]) else (if edge == 64 then edgeCoordinates199_064 else #[])) else (if edge < 66 then (if edge == 65 then edgeCoordinates199_065 else #[]) else (if edge == 66 then edgeCoordinates199_066 else #[]))) else (if edge < 69 then (if edge < 68 then (if edge == 67 then edgeCoordinates199_067 else #[]) else (if edge == 68 then edgeCoordinates199_068 else #[])) else (if edge < 70 then (if edge == 69 then edgeCoordinates199_069 else #[]) else (if edge == 70 then edgeCoordinates199_070 else #[])))) else (if edge < 75 then (if edge < 73 then (if edge < 72 then (if edge == 71 then edgeCoordinates199_071 else #[]) else (if edge == 72 then edgeCoordinates199_072 else #[])) else (if edge < 74 then (if edge == 73 then edgeCoordinates199_073 else #[]) else (if edge == 74 then edgeCoordinates199_074 else #[]))) else (if edge < 77 then (if edge < 76 then (if edge == 75 then edgeCoordinates199_075 else #[]) else (if edge == 76 then edgeCoordinates199_076 else #[])) else (if edge < 78 then (if edge == 77 then edgeCoordinates199_077 else #[]) else (if edge == 78 then edgeCoordinates199_078 else #[]))))) else (if edge < 87 then (if edge < 83 then (if edge < 81 then (if edge < 80 then (if edge == 79 then edgeCoordinates199_079 else #[]) else (if edge == 80 then edgeCoordinates199_080 else #[])) else (if edge < 82 then (if edge == 81 then edgeCoordinates199_081 else #[]) else (if edge == 82 then edgeCoordinates199_082 else #[]))) else (if edge < 85 then (if edge < 84 then (if edge == 83 then edgeCoordinates199_083 else #[]) else (if edge == 84 then edgeCoordinates199_084 else #[])) else (if edge < 86 then (if edge == 85 then edgeCoordinates199_085 else #[]) else (if edge == 86 then edgeCoordinates199_086 else #[])))) else (if edge < 91 then (if edge < 89 then (if edge < 88 then (if edge == 87 then edgeCoordinates199_087 else #[]) else (if edge == 88 then edgeCoordinates199_088 else #[])) else (if edge < 90 then (if edge == 89 then edgeCoordinates199_089 else #[]) else (if edge == 90 then edgeCoordinates199_090 else #[]))) else (if edge < 93 then (if edge < 92 then (if edge == 91 then edgeCoordinates199_091 else #[]) else (if edge == 92 then edgeCoordinates199_092 else #[])) else (if edge < 94 then (if edge == 93 then edgeCoordinates199_093 else #[]) else (if edge == 94 then edgeCoordinates199_094 else #[])))))) else (if edge < 111 then (if edge < 103 then (if edge < 99 then (if edge < 97 then (if edge < 96 then (if edge == 95 then edgeCoordinates199_095 else #[]) else (if edge == 96 then edgeCoordinates199_096 else #[])) else (if edge < 98 then (if edge == 97 then edgeCoordinates199_097 else #[]) else (if edge == 98 then edgeCoordinates199_098 else #[]))) else (if edge < 101 then (if edge < 100 then (if edge == 99 then edgeCoordinates199_099 else #[]) else (if edge == 100 then edgeCoordinates199_100 else #[])) else (if edge < 102 then (if edge == 101 then edgeCoordinates199_101 else #[]) else (if edge == 102 then edgeCoordinates199_102 else #[])))) else (if edge < 107 then (if edge < 105 then (if edge < 104 then (if edge == 103 then edgeCoordinates199_103 else #[]) else (if edge == 104 then edgeCoordinates199_104 else #[])) else (if edge < 106 then (if edge == 105 then edgeCoordinates199_105 else #[]) else (if edge == 106 then edgeCoordinates199_106 else #[]))) else (if edge < 109 then (if edge < 108 then (if edge == 107 then edgeCoordinates199_107 else #[]) else (if edge == 108 then edgeCoordinates199_108 else #[])) else (if edge < 110 then (if edge == 109 then edgeCoordinates199_109 else #[]) else (if edge == 110 then edgeCoordinates199_110 else #[]))))) else (if edge < 119 then (if edge < 115 then (if edge < 113 then (if edge < 112 then (if edge == 111 then edgeCoordinates199_111 else #[]) else (if edge == 112 then edgeCoordinates199_112 else #[])) else (if edge < 114 then (if edge == 113 then edgeCoordinates199_113 else #[]) else (if edge == 114 then edgeCoordinates199_114 else #[]))) else (if edge < 117 then (if edge < 116 then (if edge == 115 then edgeCoordinates199_115 else #[]) else (if edge == 116 then edgeCoordinates199_116 else #[])) else (if edge < 118 then (if edge == 117 then edgeCoordinates199_117 else #[]) else (if edge == 118 then edgeCoordinates199_118 else #[])))) else (if edge < 123 then (if edge < 121 then (if edge < 120 then (if edge == 119 then edgeCoordinates199_119 else #[]) else (if edge == 120 then edgeCoordinates199_120 else #[])) else (if edge < 122 then (if edge == 121 then edgeCoordinates199_121 else #[]) else (if edge == 122 then edgeCoordinates199_122 else #[]))) else (if edge < 125 then (if edge < 124 then (if edge == 123 then edgeCoordinates199_123 else #[]) else (if edge == 124 then edgeCoordinates199_124 else #[])) else (if edge < 126 then (if edge == 125 then edgeCoordinates199_125 else #[]) else (if edge == 126 then edgeCoordinates199_126 else #[])))))))

end TanukiT72.InternalRank16Data
