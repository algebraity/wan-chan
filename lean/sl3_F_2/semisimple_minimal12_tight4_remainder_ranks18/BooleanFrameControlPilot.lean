import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.BooleanFrameControlCore
import Mathlib.Data.Fintype.Fin
import Mathlib.Tactic.FinCases

namespace Sl3Rank.BooleanFrameControls
set_option maxHeartbeats 100000000
set_option maxRecDepth 100000

def pilotCodes : Fin 64 → ℕ := ![4680,4681,4682,4683,4684,4685,4686,4687,4698,4699,4700,4701,4702,4703,4713,4715,4717,4719,4731,4733,4735,5225,5226,5227,5229,5230,5231,5242,5243,5245,5246,5247,5482,5483,5486,5487,5498,5499,5514,5515,5518,5519,5534,5535,5549,5786,5787,5806,5807,5822,6042,6043,6062,22171,22187,22207,22239,22443,22446,0,1,4696,4697,4712]
def pilotWitnesses : Fin 64 → Fin 3 → ℕ := ![![0,18450,24],![0,26642,600],![0,18962,1176],![0,27154,1752],![0,18482,2328],![0,26674,2904],![0,18994,3480],![0,27186,4056],![0,23058,4632],![0,31250,5208],![0,30770,5784],![0,22578,6360],![0,31282,6936],![0,23090,7512],![0,26898,8088],![0,27410,8664],![0,27442,9240],![0,26930,9816],![0,31506,10392],![0,23346,10968],![0,22834,11544],![0,27010,12120],![0,19362,12696],![0,27554,13272],![0,27522,13848],![0,18850,14424],![0,27042,15000],![0,60322,15576],![0,52130,16152],![0,60290,16728],![0,59810,17304],![0,51618,17880],![0,64418,18456],![0,56226,19032],![0,55714,19608],![0,63906,20184],![0,23458,20760],![0,31650,21336],![0,20904,21912],![0,53672,22488],![0,55720,23064],![0,22952,23640],![0,31144,24216],![0,63912,24792],![0,23434,25368],![0,61881,25944],![0,25017,26520],![0,19099,27096],![0,64155,27672],![0,55963,28248],![0,57785,28824],![0,29113,29400],![0,60059,29976],![0,26591,30552],![0,47839,31128],![0,27389,31704],![0,26109,32280],![0,47733,32856],![0,60021,33432],![1,0,0],![2,0,0],![0,22546,1361],![0,30738,1945],![0,18706,608]]

private theorem booleanFrameCase_000 : WitnessCheck 4680 0 18450 24 := by
  decide +kernel

private theorem booleanFrameCase_001 : WitnessCheck 4681 0 26642 600 := by
  decide +kernel

private theorem booleanFrameCase_002 : WitnessCheck 4682 0 18962 1176 := by
  decide +kernel

private theorem booleanFrameCase_003 : WitnessCheck 4683 0 27154 1752 := by
  decide +kernel

private theorem booleanFrameCase_004 : WitnessCheck 4684 0 18482 2328 := by
  decide +kernel

private theorem booleanFrameCase_005 : WitnessCheck 4685 0 26674 2904 := by
  decide +kernel

private theorem booleanFrameCase_006 : WitnessCheck 4686 0 18994 3480 := by
  decide +kernel

private theorem booleanFrameCase_007 : WitnessCheck 4687 0 27186 4056 := by
  decide +kernel

private theorem booleanFrameCase_008 : WitnessCheck 4698 0 23058 4632 := by
  decide +kernel

private theorem booleanFrameCase_009 : WitnessCheck 4699 0 31250 5208 := by
  decide +kernel

private theorem booleanFrameCase_010 : WitnessCheck 4700 0 30770 5784 := by
  decide +kernel

private theorem booleanFrameCase_011 : WitnessCheck 4701 0 22578 6360 := by
  decide +kernel

private theorem booleanFrameCase_012 : WitnessCheck 4702 0 31282 6936 := by
  decide +kernel

private theorem booleanFrameCase_013 : WitnessCheck 4703 0 23090 7512 := by
  decide +kernel

private theorem booleanFrameCase_014 : WitnessCheck 4713 0 26898 8088 := by
  decide +kernel

private theorem booleanFrameCase_015 : WitnessCheck 4715 0 27410 8664 := by
  decide +kernel

private theorem booleanFrameCase_016 : WitnessCheck 4717 0 27442 9240 := by
  decide +kernel

private theorem booleanFrameCase_017 : WitnessCheck 4719 0 26930 9816 := by
  decide +kernel

private theorem booleanFrameCase_018 : WitnessCheck 4731 0 31506 10392 := by
  decide +kernel

private theorem booleanFrameCase_019 : WitnessCheck 4733 0 23346 10968 := by
  decide +kernel

private theorem booleanFrameCase_020 : WitnessCheck 4735 0 22834 11544 := by
  decide +kernel

private theorem booleanFrameCase_021 : WitnessCheck 5225 0 27010 12120 := by
  decide +kernel

private theorem booleanFrameCase_022 : WitnessCheck 5226 0 19362 12696 := by
  decide +kernel

private theorem booleanFrameCase_023 : WitnessCheck 5227 0 27554 13272 := by
  decide +kernel

private theorem booleanFrameCase_024 : WitnessCheck 5229 0 27522 13848 := by
  decide +kernel

private theorem booleanFrameCase_025 : WitnessCheck 5230 0 18850 14424 := by
  decide +kernel

private theorem booleanFrameCase_026 : WitnessCheck 5231 0 27042 15000 := by
  decide +kernel

private theorem booleanFrameCase_027 : WitnessCheck 5242 0 60322 15576 := by
  decide +kernel

private theorem booleanFrameCase_028 : WitnessCheck 5243 0 52130 16152 := by
  decide +kernel

private theorem booleanFrameCase_029 : WitnessCheck 5245 0 60290 16728 := by
  decide +kernel

private theorem booleanFrameCase_030 : WitnessCheck 5246 0 59810 17304 := by
  decide +kernel

private theorem booleanFrameCase_031 : WitnessCheck 5247 0 51618 17880 := by
  decide +kernel

private theorem booleanFrameCase_032 : WitnessCheck 5482 0 64418 18456 := by
  decide +kernel

private theorem booleanFrameCase_033 : WitnessCheck 5483 0 56226 19032 := by
  decide +kernel

private theorem booleanFrameCase_034 : WitnessCheck 5486 0 55714 19608 := by
  decide +kernel

private theorem booleanFrameCase_035 : WitnessCheck 5487 0 63906 20184 := by
  decide +kernel

private theorem booleanFrameCase_036 : WitnessCheck 5498 0 23458 20760 := by
  decide +kernel

private theorem booleanFrameCase_037 : WitnessCheck 5499 0 31650 21336 := by
  decide +kernel

private theorem booleanFrameCase_038 : WitnessCheck 5514 0 20904 21912 := by
  decide +kernel

private theorem booleanFrameCase_039 : WitnessCheck 5515 0 53672 22488 := by
  decide +kernel

private theorem booleanFrameCase_040 : WitnessCheck 5518 0 55720 23064 := by
  decide +kernel

private theorem booleanFrameCase_041 : WitnessCheck 5519 0 22952 23640 := by
  decide +kernel

private theorem booleanFrameCase_042 : WitnessCheck 5534 0 31144 24216 := by
  decide +kernel

private theorem booleanFrameCase_043 : WitnessCheck 5535 0 63912 24792 := by
  decide +kernel

private theorem booleanFrameCase_044 : WitnessCheck 5549 0 23434 25368 := by
  decide +kernel

private theorem booleanFrameCase_045 : WitnessCheck 5786 0 61881 25944 := by
  decide +kernel

private theorem booleanFrameCase_046 : WitnessCheck 5787 0 25017 26520 := by
  decide +kernel

private theorem booleanFrameCase_047 : WitnessCheck 5806 0 19099 27096 := by
  decide +kernel

private theorem booleanFrameCase_048 : WitnessCheck 5807 0 64155 27672 := by
  decide +kernel

private theorem booleanFrameCase_049 : WitnessCheck 5822 0 55963 28248 := by
  decide +kernel

private theorem booleanFrameCase_050 : WitnessCheck 6042 0 57785 28824 := by
  decide +kernel

private theorem booleanFrameCase_051 : WitnessCheck 6043 0 29113 29400 := by
  decide +kernel

private theorem booleanFrameCase_052 : WitnessCheck 6062 0 60059 29976 := by
  decide +kernel

private theorem booleanFrameCase_053 : WitnessCheck 22171 0 26591 30552 := by
  decide +kernel

private theorem booleanFrameCase_054 : WitnessCheck 22187 0 47839 31128 := by
  decide +kernel

private theorem booleanFrameCase_055 : WitnessCheck 22207 0 27389 31704 := by
  decide +kernel

private theorem booleanFrameCase_056 : WitnessCheck 22239 0 26109 32280 := by
  decide +kernel

private theorem booleanFrameCase_057 : WitnessCheck 22443 0 47733 32856 := by
  decide +kernel

private theorem booleanFrameCase_058 : WitnessCheck 22446 0 60021 33432 := by
  decide +kernel

private theorem booleanFrameCase_059 : WitnessCheck 0 1 0 0 := by
  decide +kernel

private theorem booleanFrameCase_060 : WitnessCheck 1 2 0 0 := by
  decide +kernel

private theorem booleanFrameCase_061 : WitnessCheck 4696 0 22546 1361 := by
  decide +kernel

private theorem booleanFrameCase_062 : WitnessCheck 4697 0 30738 1945 := by
  decide +kernel

private theorem booleanFrameCase_063 : WitnessCheck 4712 0 18706 608 := by
  decide +kernel

theorem boolean_pilot64_control_checks : ∀ i : Fin 64,
    WitnessCheck (pilotCodes i) (pilotWitnesses i 0) (pilotWitnesses i 1) (pilotWitnesses i 2) := by
  intro i
  fin_cases i
  · exact booleanFrameCase_000
  · exact booleanFrameCase_001
  · exact booleanFrameCase_002
  · exact booleanFrameCase_003
  · exact booleanFrameCase_004
  · exact booleanFrameCase_005
  · exact booleanFrameCase_006
  · exact booleanFrameCase_007
  · exact booleanFrameCase_008
  · exact booleanFrameCase_009
  · exact booleanFrameCase_010
  · exact booleanFrameCase_011
  · exact booleanFrameCase_012
  · exact booleanFrameCase_013
  · exact booleanFrameCase_014
  · exact booleanFrameCase_015
  · exact booleanFrameCase_016
  · exact booleanFrameCase_017
  · exact booleanFrameCase_018
  · exact booleanFrameCase_019
  · exact booleanFrameCase_020
  · exact booleanFrameCase_021
  · exact booleanFrameCase_022
  · exact booleanFrameCase_023
  · exact booleanFrameCase_024
  · exact booleanFrameCase_025
  · exact booleanFrameCase_026
  · exact booleanFrameCase_027
  · exact booleanFrameCase_028
  · exact booleanFrameCase_029
  · exact booleanFrameCase_030
  · exact booleanFrameCase_031
  · exact booleanFrameCase_032
  · exact booleanFrameCase_033
  · exact booleanFrameCase_034
  · exact booleanFrameCase_035
  · exact booleanFrameCase_036
  · exact booleanFrameCase_037
  · exact booleanFrameCase_038
  · exact booleanFrameCase_039
  · exact booleanFrameCase_040
  · exact booleanFrameCase_041
  · exact booleanFrameCase_042
  · exact booleanFrameCase_043
  · exact booleanFrameCase_044
  · exact booleanFrameCase_045
  · exact booleanFrameCase_046
  · exact booleanFrameCase_047
  · exact booleanFrameCase_048
  · exact booleanFrameCase_049
  · exact booleanFrameCase_050
  · exact booleanFrameCase_051
  · exact booleanFrameCase_052
  · exact booleanFrameCase_053
  · exact booleanFrameCase_054
  · exact booleanFrameCase_055
  · exact booleanFrameCase_056
  · exact booleanFrameCase_057
  · exact booleanFrameCase_058
  · exact booleanFrameCase_059
  · exact booleanFrameCase_060
  · exact booleanFrameCase_061
  · exact booleanFrameCase_062
  · exact booleanFrameCase_063

end Sl3Rank.BooleanFrameControls
#print axioms Sl3Rank.BooleanFrameControls.boolean_pilot64_control_checks
