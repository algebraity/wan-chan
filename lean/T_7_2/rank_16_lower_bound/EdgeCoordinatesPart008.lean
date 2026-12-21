import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def edgeCoordinates128_000 : Array Nat := #[2,4,8]

def edgeCoordinates128_001 : Array Nat := #[1,4,8]

def edgeCoordinates128_002 : Array Nat := #[3,4,8]

def edgeCoordinates128_003 : Array Nat := #[1,2,8]

def edgeCoordinates128_004 : Array Nat := #[13,2,8]

def edgeCoordinates128_005 : Array Nat := #[1,6,8]

def edgeCoordinates128_006 : Array Nat := #[3,6,8]

def edgeCoordinates128_007 : Array Nat := #[1,2,4]

def edgeCoordinates128_008 : Array Nat := #[9,2,4]

def edgeCoordinates128_009 : Array Nat := #[1,10,4]

def edgeCoordinates128_010 : Array Nat := #[9,10,4]

def edgeCoordinates128_011 : Array Nat := #[1,14,12]

def edgeCoordinates128_012 : Array Nat := #[11,2,12]

def edgeCoordinates128_013 : Array Nat := #[1,6,12]

def edgeCoordinates128_014 : Array Nat := #[9,6,12]

def getParentEdgeCoordinates128 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates128_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates128_001 else #[]) else (if edge == 2 then edgeCoordinates128_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates128_003 else #[]) else (if edge == 4 then edgeCoordinates128_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates128_005 else #[]) else (if edge == 6 then edgeCoordinates128_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates128_007 else #[]) else (if edge == 8 then edgeCoordinates128_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates128_009 else #[]) else (if edge == 10 then edgeCoordinates128_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates128_011 else #[]) else (if edge == 12 then edgeCoordinates128_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates128_013 else #[]) else (if edge == 14 then edgeCoordinates128_014 else #[]))))

def edgeCoordinates129_000 : Array Nat := #[2,4]

def edgeCoordinates129_001 : Array Nat := #[1,4]

def edgeCoordinates129_002 : Array Nat := #[3,4]

def edgeCoordinates129_003 : Array Nat := #[1,2]

def edgeCoordinates129_004 : Array Nat := #[5,2]

def edgeCoordinates129_005 : Array Nat := #[1,6]

def edgeCoordinates129_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates129 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates129_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates129_001 else #[]) else (if edge == 2 then edgeCoordinates129_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates129_003 else #[]) else (if edge == 4 then edgeCoordinates129_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates129_005 else #[]) else (if edge == 6 then edgeCoordinates129_006 else #[])))

def edgeCoordinates130_000 : Array Nat := #[2,4]

def edgeCoordinates130_001 : Array Nat := #[1,4]

def edgeCoordinates130_002 : Array Nat := #[3,4]

def edgeCoordinates130_003 : Array Nat := #[1,2]

def edgeCoordinates130_004 : Array Nat := #[5,2]

def edgeCoordinates130_005 : Array Nat := #[1,6]

def edgeCoordinates130_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates130 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates130_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates130_001 else #[]) else (if edge == 2 then edgeCoordinates130_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates130_003 else #[]) else (if edge == 4 then edgeCoordinates130_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates130_005 else #[]) else (if edge == 6 then edgeCoordinates130_006 else #[])))

def edgeCoordinates131_000 : Array Nat := #[2,4,8]

def edgeCoordinates131_001 : Array Nat := #[1,4,8]

def edgeCoordinates131_002 : Array Nat := #[11,4,8]

def edgeCoordinates131_003 : Array Nat := #[1,2,8]

def edgeCoordinates131_004 : Array Nat := #[13,10,8]

def edgeCoordinates131_005 : Array Nat := #[7,14,8]

def edgeCoordinates131_006 : Array Nat := #[3,6,8]

def edgeCoordinates131_007 : Array Nat := #[1,2,4]

def edgeCoordinates131_008 : Array Nat := #[9,2,4]

def edgeCoordinates131_009 : Array Nat := #[1,10,4]

def edgeCoordinates131_010 : Array Nat := #[9,10,4]

def edgeCoordinates131_011 : Array Nat := #[1,2,12]

def edgeCoordinates131_012 : Array Nat := #[9,2,12]

def edgeCoordinates131_013 : Array Nat := #[1,10,12]

def edgeCoordinates131_014 : Array Nat := #[9,10,12]

def getParentEdgeCoordinates131 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates131_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates131_001 else #[]) else (if edge == 2 then edgeCoordinates131_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates131_003 else #[]) else (if edge == 4 then edgeCoordinates131_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates131_005 else #[]) else (if edge == 6 then edgeCoordinates131_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates131_007 else #[]) else (if edge == 8 then edgeCoordinates131_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates131_009 else #[]) else (if edge == 10 then edgeCoordinates131_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates131_011 else #[]) else (if edge == 12 then edgeCoordinates131_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates131_013 else #[]) else (if edge == 14 then edgeCoordinates131_014 else #[]))))

def edgeCoordinates132_000 : Array Nat := #[6,4,8]

def edgeCoordinates132_001 : Array Nat := #[5,12,8]

def edgeCoordinates132_002 : Array Nat := #[3,4,8]

def edgeCoordinates132_003 : Array Nat := #[1,2,8]

def edgeCoordinates132_004 : Array Nat := #[13,10,8]

def edgeCoordinates132_005 : Array Nat := #[1,6,8]

def edgeCoordinates132_006 : Array Nat := #[11,14,8]

def edgeCoordinates132_007 : Array Nat := #[1,2,4]

def edgeCoordinates132_008 : Array Nat := #[9,2,4]

def edgeCoordinates132_009 : Array Nat := #[1,10,4]

def edgeCoordinates132_010 : Array Nat := #[9,10,4]

def edgeCoordinates132_011 : Array Nat := #[1,14,12]

def edgeCoordinates132_012 : Array Nat := #[9,14,12]

def edgeCoordinates132_013 : Array Nat := #[1,6,12]

def edgeCoordinates132_014 : Array Nat := #[9,6,12]

def getParentEdgeCoordinates132 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates132_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates132_001 else #[]) else (if edge == 2 then edgeCoordinates132_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates132_003 else #[]) else (if edge == 4 then edgeCoordinates132_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates132_005 else #[]) else (if edge == 6 then edgeCoordinates132_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates132_007 else #[]) else (if edge == 8 then edgeCoordinates132_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates132_009 else #[]) else (if edge == 10 then edgeCoordinates132_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates132_011 else #[]) else (if edge == 12 then edgeCoordinates132_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates132_013 else #[]) else (if edge == 14 then edgeCoordinates132_014 else #[]))))

def edgeCoordinates133_000 : Array Nat := #[2,4]

def edgeCoordinates133_001 : Array Nat := #[1,4]

def edgeCoordinates133_002 : Array Nat := #[7,4]

def edgeCoordinates133_003 : Array Nat := #[1,2]

def edgeCoordinates133_004 : Array Nat := #[5,2]

def edgeCoordinates133_005 : Array Nat := #[1,6]

def edgeCoordinates133_006 : Array Nat := #[5,6]

def getParentEdgeCoordinates133 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates133_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates133_001 else #[]) else (if edge == 2 then edgeCoordinates133_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates133_003 else #[]) else (if edge == 4 then edgeCoordinates133_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates133_005 else #[]) else (if edge == 6 then edgeCoordinates133_006 else #[])))

def edgeCoordinates134_000 : Array Nat := #[2,4,8]

def edgeCoordinates134_001 : Array Nat := #[1,4,8]

def edgeCoordinates134_002 : Array Nat := #[3,4,8]

def edgeCoordinates134_003 : Array Nat := #[1,2,8]

def edgeCoordinates134_004 : Array Nat := #[5,10,8]

def edgeCoordinates134_005 : Array Nat := #[1,6,8]

def edgeCoordinates134_006 : Array Nat := #[3,6,8]

def edgeCoordinates134_007 : Array Nat := #[1,2,4]

def edgeCoordinates134_008 : Array Nat := #[9,2,4]

def edgeCoordinates134_009 : Array Nat := #[1,10,4]

def edgeCoordinates134_010 : Array Nat := #[9,10,4]

def edgeCoordinates134_011 : Array Nat := #[15,14,12]

def edgeCoordinates134_012 : Array Nat := #[7,14,12]

def edgeCoordinates134_013 : Array Nat := #[7,10,12]

def edgeCoordinates134_014 : Array Nat := #[15,10,12]

def getParentEdgeCoordinates134 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates134_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates134_001 else #[]) else (if edge == 2 then edgeCoordinates134_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates134_003 else #[]) else (if edge == 4 then edgeCoordinates134_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates134_005 else #[]) else (if edge == 6 then edgeCoordinates134_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates134_007 else #[]) else (if edge == 8 then edgeCoordinates134_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates134_009 else #[]) else (if edge == 10 then edgeCoordinates134_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates134_011 else #[]) else (if edge == 12 then edgeCoordinates134_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates134_013 else #[]) else (if edge == 14 then edgeCoordinates134_014 else #[]))))

def edgeCoordinates135_000 : Array Nat := #[2,4,8]

def edgeCoordinates135_001 : Array Nat := #[9,4,8]

def edgeCoordinates135_002 : Array Nat := #[3,4,8]

def edgeCoordinates135_003 : Array Nat := #[3,2,8]

def edgeCoordinates135_004 : Array Nat := #[15,10,8]

def edgeCoordinates135_005 : Array Nat := #[7,14,8]

def edgeCoordinates135_006 : Array Nat := #[5,6,8]

def edgeCoordinates135_007 : Array Nat := #[1,2,4]

def edgeCoordinates135_008 : Array Nat := #[9,2,4]

def edgeCoordinates135_009 : Array Nat := #[1,10,4]

def edgeCoordinates135_010 : Array Nat := #[9,10,4]

def edgeCoordinates135_011 : Array Nat := #[13,2,12]

def edgeCoordinates135_012 : Array Nat := #[5,2,12]

def edgeCoordinates135_013 : Array Nat := #[13,10,12]

def edgeCoordinates135_014 : Array Nat := #[15,10,12]

def getParentEdgeCoordinates135 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates135_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates135_001 else #[]) else (if edge == 2 then edgeCoordinates135_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates135_003 else #[]) else (if edge == 4 then edgeCoordinates135_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates135_005 else #[]) else (if edge == 6 then edgeCoordinates135_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates135_007 else #[]) else (if edge == 8 then edgeCoordinates135_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates135_009 else #[]) else (if edge == 10 then edgeCoordinates135_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates135_011 else #[]) else (if edge == 12 then edgeCoordinates135_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates135_013 else #[]) else (if edge == 14 then edgeCoordinates135_014 else #[]))))

def edgeCoordinates136_000 : Array Nat := #[2,4,8,16]

def edgeCoordinates136_001 : Array Nat := #[1,4,8,16]

def edgeCoordinates136_002 : Array Nat := #[31,12,24,16]

def edgeCoordinates136_003 : Array Nat := #[1,2,8,16]

def edgeCoordinates136_004 : Array Nat := #[21,2,8,16]

def edgeCoordinates136_005 : Array Nat := #[23,6,24,16]

def edgeCoordinates136_006 : Array Nat := #[5,6,8,16]

def edgeCoordinates136_007 : Array Nat := #[1,2,4,16]

def edgeCoordinates136_008 : Array Nat := #[15,6,20,16]

def edgeCoordinates136_009 : Array Nat := #[1,10,20,16]

def edgeCoordinates136_010 : Array Nat := #[7,26,20,16]

def edgeCoordinates136_011 : Array Nat := #[31,18,28,16]

def edgeCoordinates136_012 : Array Nat := #[9,14,12,16]

def edgeCoordinates136_013 : Array Nat := #[1,10,12,16]

def edgeCoordinates136_014 : Array Nat := #[3,6,12,16]

def edgeCoordinates136_015 : Array Nat := #[1,2,4,8]

def edgeCoordinates136_016 : Array Nat := #[17,2,4,8]

def edgeCoordinates136_017 : Array Nat := #[1,18,4,8]

def edgeCoordinates136_018 : Array Nat := #[17,18,4,8]

def edgeCoordinates136_019 : Array Nat := #[21,2,20,8]

def edgeCoordinates136_020 : Array Nat := #[5,2,20,8]

def edgeCoordinates136_021 : Array Nat := #[21,18,20,8]

def edgeCoordinates136_022 : Array Nat := #[3,26,28,8]

def edgeCoordinates136_023 : Array Nat := #[31,30,28,24]

def edgeCoordinates136_024 : Array Nat := #[15,30,28,24]

def edgeCoordinates136_025 : Array Nat := #[15,14,28,24]

def edgeCoordinates136_026 : Array Nat := #[31,14,28,24]

def edgeCoordinates136_027 : Array Nat := #[1,14,20,24]

def edgeCoordinates136_028 : Array Nat := #[17,14,20,24]

def edgeCoordinates136_029 : Array Nat := #[1,30,20,24]

def edgeCoordinates136_030 : Array Nat := #[17,30,20,24]

def getParentEdgeCoordinates136 (edge : Nat) : Array Nat :=
  if edge < 15 then (if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates136_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates136_001 else #[]) else (if edge == 2 then edgeCoordinates136_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates136_003 else #[]) else (if edge == 4 then edgeCoordinates136_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates136_005 else #[]) else (if edge == 6 then edgeCoordinates136_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates136_007 else #[]) else (if edge == 8 then edgeCoordinates136_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates136_009 else #[]) else (if edge == 10 then edgeCoordinates136_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates136_011 else #[]) else (if edge == 12 then edgeCoordinates136_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates136_013 else #[]) else (if edge == 14 then edgeCoordinates136_014 else #[]))))) else (if edge < 23 then (if edge < 19 then (if edge < 17 then (if edge < 16 then (if edge == 15 then edgeCoordinates136_015 else #[]) else (if edge == 16 then edgeCoordinates136_016 else #[])) else (if edge < 18 then (if edge == 17 then edgeCoordinates136_017 else #[]) else (if edge == 18 then edgeCoordinates136_018 else #[]))) else (if edge < 21 then (if edge < 20 then (if edge == 19 then edgeCoordinates136_019 else #[]) else (if edge == 20 then edgeCoordinates136_020 else #[])) else (if edge < 22 then (if edge == 21 then edgeCoordinates136_021 else #[]) else (if edge == 22 then edgeCoordinates136_022 else #[])))) else (if edge < 27 then (if edge < 25 then (if edge < 24 then (if edge == 23 then edgeCoordinates136_023 else #[]) else (if edge == 24 then edgeCoordinates136_024 else #[])) else (if edge < 26 then (if edge == 25 then edgeCoordinates136_025 else #[]) else (if edge == 26 then edgeCoordinates136_026 else #[]))) else (if edge < 29 then (if edge < 28 then (if edge == 27 then edgeCoordinates136_027 else #[]) else (if edge == 28 then edgeCoordinates136_028 else #[])) else (if edge < 30 then (if edge == 29 then edgeCoordinates136_029 else #[]) else (if edge == 30 then edgeCoordinates136_030 else #[])))))

def getParentEdgeCoordinates137 (edge : Nat) : Array Nat :=
  #[]

def edgeCoordinates138_000 : Array Nat := #[1,2]

def edgeCoordinates138_001 : Array Nat := #[5,2]

def edgeCoordinates138_002 : Array Nat := #[1,6]

def edgeCoordinates138_003 : Array Nat := #[3,6]

def getParentEdgeCoordinates138 (edge : Nat) : Array Nat :=
  if edge < 2 then (if edge < 1 then (if edge == 0 then edgeCoordinates138_000 else #[]) else (if edge == 1 then edgeCoordinates138_001 else #[])) else (if edge < 3 then (if edge == 2 then edgeCoordinates138_002 else #[]) else (if edge == 3 then edgeCoordinates138_003 else #[]))

def edgeCoordinates139_000 : Array Nat := #[1,2]

def edgeCoordinates139_001 : Array Nat := #[5,2]

def edgeCoordinates139_002 : Array Nat := #[7,6]

def edgeCoordinates139_003 : Array Nat := #[3,6]

def getParentEdgeCoordinates139 (edge : Nat) : Array Nat :=
  if edge < 2 then (if edge < 1 then (if edge == 0 then edgeCoordinates139_000 else #[]) else (if edge == 1 then edgeCoordinates139_001 else #[])) else (if edge < 3 then (if edge == 2 then edgeCoordinates139_002 else #[]) else (if edge == 3 then edgeCoordinates139_003 else #[]))

def edgeCoordinates140_000 : Array Nat := #[1,2]

def edgeCoordinates140_001 : Array Nat := #[5,2]

def edgeCoordinates140_002 : Array Nat := #[7,6]

def edgeCoordinates140_003 : Array Nat := #[5,6]

def getParentEdgeCoordinates140 (edge : Nat) : Array Nat :=
  if edge < 2 then (if edge < 1 then (if edge == 0 then edgeCoordinates140_000 else #[]) else (if edge == 1 then edgeCoordinates140_001 else #[])) else (if edge < 3 then (if edge == 2 then edgeCoordinates140_002 else #[]) else (if edge == 3 then edgeCoordinates140_003 else #[]))

def edgeCoordinates141_000 : Array Nat := #[2,4,8]

def edgeCoordinates141_001 : Array Nat := #[1,4,8]

def edgeCoordinates141_002 : Array Nat := #[3,4,8]

def edgeCoordinates141_003 : Array Nat := #[1,2,8]

def edgeCoordinates141_004 : Array Nat := #[5,2,8]

def edgeCoordinates141_005 : Array Nat := #[1,6,8]

def edgeCoordinates141_006 : Array Nat := #[5,6,8]

def edgeCoordinates141_007 : Array Nat := #[1,2,4]

def edgeCoordinates141_008 : Array Nat := #[9,2,4]

def edgeCoordinates141_009 : Array Nat := #[1,10,4]

def edgeCoordinates141_010 : Array Nat := #[9,10,4]

def edgeCoordinates141_011 : Array Nat := #[1,2,12]

def edgeCoordinates141_012 : Array Nat := #[5,14,12]

def edgeCoordinates141_013 : Array Nat := #[13,10,12]

def edgeCoordinates141_014 : Array Nat := #[5,10,12]

def getParentEdgeCoordinates141 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates141_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates141_001 else #[]) else (if edge == 2 then edgeCoordinates141_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates141_003 else #[]) else (if edge == 4 then edgeCoordinates141_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates141_005 else #[]) else (if edge == 6 then edgeCoordinates141_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates141_007 else #[]) else (if edge == 8 then edgeCoordinates141_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates141_009 else #[]) else (if edge == 10 then edgeCoordinates141_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates141_011 else #[]) else (if edge == 12 then edgeCoordinates141_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates141_013 else #[]) else (if edge == 14 then edgeCoordinates141_014 else #[]))))

def edgeCoordinates142_000 : Array Nat := #[2,4]

def edgeCoordinates142_001 : Array Nat := #[1,4]

def edgeCoordinates142_002 : Array Nat := #[3,4]

def edgeCoordinates142_003 : Array Nat := #[1,2]

def edgeCoordinates142_004 : Array Nat := #[5,2]

def edgeCoordinates142_005 : Array Nat := #[7,6]

def edgeCoordinates142_006 : Array Nat := #[3,6]

def getParentEdgeCoordinates142 (edge : Nat) : Array Nat :=
  if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates142_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates142_001 else #[]) else (if edge == 2 then edgeCoordinates142_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates142_003 else #[]) else (if edge == 4 then edgeCoordinates142_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates142_005 else #[]) else (if edge == 6 then edgeCoordinates142_006 else #[])))

def edgeCoordinates143_000 : Array Nat := #[2,4,8]

def edgeCoordinates143_001 : Array Nat := #[1,4,8]

def edgeCoordinates143_002 : Array Nat := #[3,12,8]

def edgeCoordinates143_003 : Array Nat := #[1,2,8]

def edgeCoordinates143_004 : Array Nat := #[5,10,8]

def edgeCoordinates143_005 : Array Nat := #[1,6,8]

def edgeCoordinates143_006 : Array Nat := #[3,6,8]

def edgeCoordinates143_007 : Array Nat := #[1,2,4]

def edgeCoordinates143_008 : Array Nat := #[9,2,4]

def edgeCoordinates143_009 : Array Nat := #[5,10,4]

def edgeCoordinates143_010 : Array Nat := #[13,10,4]

def edgeCoordinates143_011 : Array Nat := #[15,14,12]

def edgeCoordinates143_012 : Array Nat := #[7,2,12]

def edgeCoordinates143_013 : Array Nat := #[11,6,12]

def edgeCoordinates143_014 : Array Nat := #[3,6,12]

def getParentEdgeCoordinates143 (edge : Nat) : Array Nat :=
  if edge < 7 then (if edge < 3 then (if edge < 1 then (if edge == 0 then edgeCoordinates143_000 else #[]) else (if edge < 2 then (if edge == 1 then edgeCoordinates143_001 else #[]) else (if edge == 2 then edgeCoordinates143_002 else #[]))) else (if edge < 5 then (if edge < 4 then (if edge == 3 then edgeCoordinates143_003 else #[]) else (if edge == 4 then edgeCoordinates143_004 else #[])) else (if edge < 6 then (if edge == 5 then edgeCoordinates143_005 else #[]) else (if edge == 6 then edgeCoordinates143_006 else #[])))) else (if edge < 11 then (if edge < 9 then (if edge < 8 then (if edge == 7 then edgeCoordinates143_007 else #[]) else (if edge == 8 then edgeCoordinates143_008 else #[])) else (if edge < 10 then (if edge == 9 then edgeCoordinates143_009 else #[]) else (if edge == 10 then edgeCoordinates143_010 else #[]))) else (if edge < 13 then (if edge < 12 then (if edge == 11 then edgeCoordinates143_011 else #[]) else (if edge == 12 then edgeCoordinates143_012 else #[])) else (if edge < 14 then (if edge == 13 then edgeCoordinates143_013 else #[]) else (if edge == 14 then edgeCoordinates143_014 else #[]))))

end TanukiT72.InternalRank16Data
