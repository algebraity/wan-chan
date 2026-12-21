import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.PackedPencilControlCore
import Mathlib.Tactic.FinCases

namespace Sl3Rank.PackedPencilControls
set_option maxHeartbeats 100000000
set_option maxRecDepth 100000

def pilotPencilCodes : Fin 64 → ℕ := ![1445,2645,6741,9637,10837,14933,17697,18973,23069,27165,31261,34213,35413,39509,43549,47645,51741,55837,59989,64085,68125,72221,76373,80413,83233,84509,103363,120227,128291,128451,140227,140323,156611,158771,164803,191539,193089,212019,232463,0,529,64,256,320,528,531,560,592,595,624,768,832,1152,1156,1164,1172,1408,1420,1444,1447,1680,1683,1692,1695]
def pilotPencilTags : Fin 64 → ℕ := ![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,29729,91169,25633,29728,25632,34593,38689,29985,34337,38433,25889,29200,25104,42017,95264,46113,91168,42016,46112,107552,111648,43041,43297,47137,47393]

private theorem pencilCase_000 : PencilControl 1445 0 := by
  decide +kernel

private theorem pencilCase_001 : PencilControl 2645 0 := by
  decide +kernel

private theorem pencilCase_002 : PencilControl 6741 0 := by
  decide +kernel

private theorem pencilCase_003 : PencilControl 9637 0 := by
  decide +kernel

private theorem pencilCase_004 : PencilControl 10837 0 := by
  decide +kernel

private theorem pencilCase_005 : PencilControl 14933 0 := by
  decide +kernel

private theorem pencilCase_006 : PencilControl 17697 0 := by
  decide +kernel

private theorem pencilCase_007 : PencilControl 18973 0 := by
  decide +kernel

private theorem pencilCase_008 : PencilControl 23069 0 := by
  decide +kernel

private theorem pencilCase_009 : PencilControl 27165 0 := by
  decide +kernel

private theorem pencilCase_010 : PencilControl 31261 0 := by
  decide +kernel

private theorem pencilCase_011 : PencilControl 34213 0 := by
  decide +kernel

private theorem pencilCase_012 : PencilControl 35413 0 := by
  decide +kernel

private theorem pencilCase_013 : PencilControl 39509 0 := by
  decide +kernel

private theorem pencilCase_014 : PencilControl 43549 0 := by
  decide +kernel

private theorem pencilCase_015 : PencilControl 47645 0 := by
  decide +kernel

private theorem pencilCase_016 : PencilControl 51741 0 := by
  decide +kernel

private theorem pencilCase_017 : PencilControl 55837 0 := by
  decide +kernel

private theorem pencilCase_018 : PencilControl 59989 0 := by
  decide +kernel

private theorem pencilCase_019 : PencilControl 64085 0 := by
  decide +kernel

private theorem pencilCase_020 : PencilControl 68125 0 := by
  decide +kernel

private theorem pencilCase_021 : PencilControl 72221 0 := by
  decide +kernel

private theorem pencilCase_022 : PencilControl 76373 0 := by
  decide +kernel

private theorem pencilCase_023 : PencilControl 80413 0 := by
  decide +kernel

private theorem pencilCase_024 : PencilControl 83233 0 := by
  decide +kernel

private theorem pencilCase_025 : PencilControl 84509 0 := by
  decide +kernel

private theorem pencilCase_026 : PencilControl 103363 0 := by
  decide +kernel

private theorem pencilCase_027 : PencilControl 120227 0 := by
  decide +kernel

private theorem pencilCase_028 : PencilControl 128291 0 := by
  decide +kernel

private theorem pencilCase_029 : PencilControl 128451 0 := by
  decide +kernel

private theorem pencilCase_030 : PencilControl 140227 0 := by
  decide +kernel

private theorem pencilCase_031 : PencilControl 140323 0 := by
  decide +kernel

private theorem pencilCase_032 : PencilControl 156611 0 := by
  decide +kernel

private theorem pencilCase_033 : PencilControl 158771 0 := by
  decide +kernel

private theorem pencilCase_034 : PencilControl 164803 0 := by
  decide +kernel

private theorem pencilCase_035 : PencilControl 191539 0 := by
  decide +kernel

private theorem pencilCase_036 : PencilControl 193089 0 := by
  decide +kernel

private theorem pencilCase_037 : PencilControl 212019 0 := by
  decide +kernel

private theorem pencilCase_038 : PencilControl 232463 0 := by
  decide +kernel

private theorem pencilCase_039 : PencilControl 0 29729 := by
  decide +kernel

private theorem pencilCase_040 : PencilControl 529 91169 := by
  decide +kernel

private theorem pencilCase_041 : PencilControl 64 25633 := by
  decide +kernel

private theorem pencilCase_042 : PencilControl 256 29728 := by
  decide +kernel

private theorem pencilCase_043 : PencilControl 320 25632 := by
  decide +kernel

private theorem pencilCase_044 : PencilControl 528 34593 := by
  decide +kernel

private theorem pencilCase_045 : PencilControl 531 38689 := by
  decide +kernel

private theorem pencilCase_046 : PencilControl 560 29985 := by
  decide +kernel

private theorem pencilCase_047 : PencilControl 592 34337 := by
  decide +kernel

private theorem pencilCase_048 : PencilControl 595 38433 := by
  decide +kernel

private theorem pencilCase_049 : PencilControl 624 25889 := by
  decide +kernel

private theorem pencilCase_050 : PencilControl 768 29200 := by
  decide +kernel

private theorem pencilCase_051 : PencilControl 832 25104 := by
  decide +kernel

private theorem pencilCase_052 : PencilControl 1152 42017 := by
  decide +kernel

private theorem pencilCase_053 : PencilControl 1156 95264 := by
  decide +kernel

private theorem pencilCase_054 : PencilControl 1164 46113 := by
  decide +kernel

private theorem pencilCase_055 : PencilControl 1172 91168 := by
  decide +kernel

private theorem pencilCase_056 : PencilControl 1408 42016 := by
  decide +kernel

private theorem pencilCase_057 : PencilControl 1420 46112 := by
  decide +kernel

private theorem pencilCase_058 : PencilControl 1444 107552 := by
  decide +kernel

private theorem pencilCase_059 : PencilControl 1447 111648 := by
  decide +kernel

private theorem pencilCase_060 : PencilControl 1680 43041 := by
  decide +kernel

private theorem pencilCase_061 : PencilControl 1683 43297 := by
  decide +kernel

private theorem pencilCase_062 : PencilControl 1692 47137 := by
  decide +kernel

private theorem pencilCase_063 : PencilControl 1695 47393 := by
  decide +kernel

theorem all64_packed_pencil_pilot_controls : ∀ i : Fin 64,
    PencilControl (pilotPencilCodes i) (pilotPencilTags i) := by
  intro i
  fin_cases i
  · exact pencilCase_000
  · exact pencilCase_001
  · exact pencilCase_002
  · exact pencilCase_003
  · exact pencilCase_004
  · exact pencilCase_005
  · exact pencilCase_006
  · exact pencilCase_007
  · exact pencilCase_008
  · exact pencilCase_009
  · exact pencilCase_010
  · exact pencilCase_011
  · exact pencilCase_012
  · exact pencilCase_013
  · exact pencilCase_014
  · exact pencilCase_015
  · exact pencilCase_016
  · exact pencilCase_017
  · exact pencilCase_018
  · exact pencilCase_019
  · exact pencilCase_020
  · exact pencilCase_021
  · exact pencilCase_022
  · exact pencilCase_023
  · exact pencilCase_024
  · exact pencilCase_025
  · exact pencilCase_026
  · exact pencilCase_027
  · exact pencilCase_028
  · exact pencilCase_029
  · exact pencilCase_030
  · exact pencilCase_031
  · exact pencilCase_032
  · exact pencilCase_033
  · exact pencilCase_034
  · exact pencilCase_035
  · exact pencilCase_036
  · exact pencilCase_037
  · exact pencilCase_038
  · exact pencilCase_039
  · exact pencilCase_040
  · exact pencilCase_041
  · exact pencilCase_042
  · exact pencilCase_043
  · exact pencilCase_044
  · exact pencilCase_045
  · exact pencilCase_046
  · exact pencilCase_047
  · exact pencilCase_048
  · exact pencilCase_049
  · exact pencilCase_050
  · exact pencilCase_051
  · exact pencilCase_052
  · exact pencilCase_053
  · exact pencilCase_054
  · exact pencilCase_055
  · exact pencilCase_056
  · exact pencilCase_057
  · exact pencilCase_058
  · exact pencilCase_059
  · exact pencilCase_060
  · exact pencilCase_061
  · exact pencilCase_062
  · exact pencilCase_063

end Sl3Rank.PackedPencilControls
#print axioms Sl3Rank.PackedPencilControls.all64_packed_pencil_pilot_controls
