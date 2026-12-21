import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.PositiveFrameCodeSemantics

namespace Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames
open Matrix Finset Bits
set_option maxHeartbeats 100000000
set_option maxRecDepth 100000

def pilotFrameCodes : Fin 64 → ℕ := ![4680,4681,4682,4683,4684,4685,4686,4687,4698,4699,4700,4701,4702,4703,4713,4715,4717,4719,4731,4733,4735,5225,5226,5227,5229,5230,5231,5242,5243,5245,5246,5247,5482,5483,5486,5487,5498,5499,5514,5515,5518,5519,5534,5535,5549,5786,5787,5806,5807,5822,6042,6043,6062,22171,22187,22207,22239,22443,22446,0,1,4696,4697,4712]
def pilotFrameWitnesses : Fin 64 → Fin 3 → ℕ := ![![0,18450,24],![0,26642,600],![0,18962,1176],![0,27154,1752],![0,18482,2328],![0,26674,2904],![0,18994,3480],![0,27186,4056],![0,23058,4632],![0,31250,5208],![0,30770,5784],![0,22578,6360],![0,31282,6936],![0,23090,7512],![0,26898,8088],![0,27410,8664],![0,27442,9240],![0,26930,9816],![0,31506,10392],![0,23346,10968],![0,22834,11544],![0,27010,12120],![0,19362,12696],![0,27554,13272],![0,27522,13848],![0,18850,14424],![0,27042,15000],![0,60322,15576],![0,52130,16152],![0,60290,16728],![0,59810,17304],![0,51618,17880],![0,64418,18456],![0,56226,19032],![0,55714,19608],![0,63906,20184],![0,23458,20760],![0,31650,21336],![0,20904,21912],![0,53672,22488],![0,55720,23064],![0,22952,23640],![0,31144,24216],![0,63912,24792],![0,23434,25368],![0,61881,25944],![0,25017,26520],![0,19099,27096],![0,64155,27672],![0,55963,28248],![0,57785,28824],![0,29113,29400],![0,60059,29976],![0,26591,30552],![0,47839,31128],![0,27389,31704],![0,26109,32280],![0,47733,32856],![0,60021,33432],![1,0,0],![2,0,0],![0,22546,1361],![0,30738,1945],![0,18706,608]]

private theorem pilotFrameCase_000 : FrameCodeControl 4680 0 18450 24 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_001 : FrameCodeControl 4681 0 26642 600 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_002 : FrameCodeControl 4682 0 18962 1176 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_003 : FrameCodeControl 4683 0 27154 1752 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_004 : FrameCodeControl 4684 0 18482 2328 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_005 : FrameCodeControl 4685 0 26674 2904 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_006 : FrameCodeControl 4686 0 18994 3480 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_007 : FrameCodeControl 4687 0 27186 4056 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_008 : FrameCodeControl 4698 0 23058 4632 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_009 : FrameCodeControl 4699 0 31250 5208 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_010 : FrameCodeControl 4700 0 30770 5784 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_011 : FrameCodeControl 4701 0 22578 6360 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_012 : FrameCodeControl 4702 0 31282 6936 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_013 : FrameCodeControl 4703 0 23090 7512 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_014 : FrameCodeControl 4713 0 26898 8088 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_015 : FrameCodeControl 4715 0 27410 8664 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_016 : FrameCodeControl 4717 0 27442 9240 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_017 : FrameCodeControl 4719 0 26930 9816 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_018 : FrameCodeControl 4731 0 31506 10392 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_019 : FrameCodeControl 4733 0 23346 10968 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_020 : FrameCodeControl 4735 0 22834 11544 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_021 : FrameCodeControl 5225 0 27010 12120 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_022 : FrameCodeControl 5226 0 19362 12696 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_023 : FrameCodeControl 5227 0 27554 13272 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_024 : FrameCodeControl 5229 0 27522 13848 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_025 : FrameCodeControl 5230 0 18850 14424 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_026 : FrameCodeControl 5231 0 27042 15000 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_027 : FrameCodeControl 5242 0 60322 15576 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_028 : FrameCodeControl 5243 0 52130 16152 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_029 : FrameCodeControl 5245 0 60290 16728 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_030 : FrameCodeControl 5246 0 59810 17304 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_031 : FrameCodeControl 5247 0 51618 17880 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_032 : FrameCodeControl 5482 0 64418 18456 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_033 : FrameCodeControl 5483 0 56226 19032 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_034 : FrameCodeControl 5486 0 55714 19608 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_035 : FrameCodeControl 5487 0 63906 20184 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_036 : FrameCodeControl 5498 0 23458 20760 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_037 : FrameCodeControl 5499 0 31650 21336 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_038 : FrameCodeControl 5514 0 20904 21912 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_039 : FrameCodeControl 5515 0 53672 22488 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_040 : FrameCodeControl 5518 0 55720 23064 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_041 : FrameCodeControl 5519 0 22952 23640 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_042 : FrameCodeControl 5534 0 31144 24216 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_043 : FrameCodeControl 5535 0 63912 24792 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_044 : FrameCodeControl 5549 0 23434 25368 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_045 : FrameCodeControl 5786 0 61881 25944 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_046 : FrameCodeControl 5787 0 25017 26520 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_047 : FrameCodeControl 5806 0 19099 27096 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_048 : FrameCodeControl 5807 0 64155 27672 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_049 : FrameCodeControl 5822 0 55963 28248 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_050 : FrameCodeControl 6042 0 57785 28824 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_051 : FrameCodeControl 6043 0 29113 29400 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_052 : FrameCodeControl 6062 0 60059 29976 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_053 : FrameCodeControl 22171 0 26591 30552 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_054 : FrameCodeControl 22187 0 47839 31128 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_055 : FrameCodeControl 22207 0 27389 31704 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_056 : FrameCodeControl 22239 0 26109 32280 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_057 : FrameCodeControl 22443 0 47733 32856 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_058 : FrameCodeControl 22446 0 60021 33432 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_059 : FrameCodeControl 0 1 0 0 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_060 : FrameCodeControl 1 2 0 0 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_061 : FrameCodeControl 4696 0 22546 1361 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_062 : FrameCodeControl 4697 0 30738 1945 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

private theorem pilotFrameCase_063 : FrameCodeControl 4712 0 18706 608 := by
  unfold FrameCodeControl PositiveFrameControl NormalizesPair
  decide +kernel

theorem pilot64_positive_frame_controls : ∀ i : Fin 64,
    FrameCodeControl (pilotFrameCodes i) (pilotFrameWitnesses i 0)
      (pilotFrameWitnesses i 1) (pilotFrameWitnesses i 2) := by
  intro i
  fin_cases i
  · exact pilotFrameCase_000
  · exact pilotFrameCase_001
  · exact pilotFrameCase_002
  · exact pilotFrameCase_003
  · exact pilotFrameCase_004
  · exact pilotFrameCase_005
  · exact pilotFrameCase_006
  · exact pilotFrameCase_007
  · exact pilotFrameCase_008
  · exact pilotFrameCase_009
  · exact pilotFrameCase_010
  · exact pilotFrameCase_011
  · exact pilotFrameCase_012
  · exact pilotFrameCase_013
  · exact pilotFrameCase_014
  · exact pilotFrameCase_015
  · exact pilotFrameCase_016
  · exact pilotFrameCase_017
  · exact pilotFrameCase_018
  · exact pilotFrameCase_019
  · exact pilotFrameCase_020
  · exact pilotFrameCase_021
  · exact pilotFrameCase_022
  · exact pilotFrameCase_023
  · exact pilotFrameCase_024
  · exact pilotFrameCase_025
  · exact pilotFrameCase_026
  · exact pilotFrameCase_027
  · exact pilotFrameCase_028
  · exact pilotFrameCase_029
  · exact pilotFrameCase_030
  · exact pilotFrameCase_031
  · exact pilotFrameCase_032
  · exact pilotFrameCase_033
  · exact pilotFrameCase_034
  · exact pilotFrameCase_035
  · exact pilotFrameCase_036
  · exact pilotFrameCase_037
  · exact pilotFrameCase_038
  · exact pilotFrameCase_039
  · exact pilotFrameCase_040
  · exact pilotFrameCase_041
  · exact pilotFrameCase_042
  · exact pilotFrameCase_043
  · exact pilotFrameCase_044
  · exact pilotFrameCase_045
  · exact pilotFrameCase_046
  · exact pilotFrameCase_047
  · exact pilotFrameCase_048
  · exact pilotFrameCase_049
  · exact pilotFrameCase_050
  · exact pilotFrameCase_051
  · exact pilotFrameCase_052
  · exact pilotFrameCase_053
  · exact pilotFrameCase_054
  · exact pilotFrameCase_055
  · exact pilotFrameCase_056
  · exact pilotFrameCase_057
  · exact pilotFrameCase_058
  · exact pilotFrameCase_059
  · exact pilotFrameCase_060
  · exact pilotFrameCase_061
  · exact pilotFrameCase_062
  · exact pilotFrameCase_063

end Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.pilot64_positive_frame_controls
