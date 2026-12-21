import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks007
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node112_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨112, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨112, by decide⟩
    (fun m : Fin 15 => actualChild node112 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node092) map000
        ⟨0, by decide⟩ edgeCoordinates112_000
        (hMaps ⟨0, by decide⟩) edge112_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node085) map000
        ⟨1, by decide⟩ edgeCoordinates112_001
        (hMaps ⟨0, by decide⟩) edge112_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node085) map034
        ⟨2, by decide⟩ edgeCoordinates112_002
        (hMaps ⟨34, by decide⟩) edge112_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node072) map000
        ⟨3, by decide⟩ edgeCoordinates112_003
        (hMaps ⟨0, by decide⟩) edge112_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node072) map021
        ⟨4, by decide⟩ edgeCoordinates112_004
        (hMaps ⟨21, by decide⟩) edge112_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node096) map217
        ⟨5, by decide⟩ edgeCoordinates112_005
        (hMaps ⟨217, by decide⟩) edge112_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node096) map000
        ⟨6, by decide⟩ edgeCoordinates112_006
        (hMaps ⟨0, by decide⟩) edge112_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node034) map041
        ⟨7, by decide⟩ edgeCoordinates112_007
        (hMaps ⟨41, by decide⟩) edge112_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node034) map269
        ⟨8, by decide⟩ edgeCoordinates112_008
        (hMaps ⟨269, by decide⟩) edge112_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node034) map209
        ⟨9, by decide⟩ edgeCoordinates112_009
        (hMaps ⟨209, by decide⟩) edge112_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node034) map025
        ⟨10, by decide⟩ edgeCoordinates112_010
        (hMaps ⟨25, by decide⟩) edge112_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node034) map270
        ⟨11, by decide⟩ edgeCoordinates112_011
        (hMaps ⟨270, by decide⟩) edge112_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node034) map177
        ⟨12, by decide⟩ edgeCoordinates112_012
        (hMaps ⟨177, by decide⟩) edge112_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node034) map003
        ⟨13, by decide⟩ edgeCoordinates112_013
        (hMaps ⟨3, by decide⟩) edge112_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node112) (decodedNode node034) map122
        ⟨14, by decide⟩ edgeCoordinates112_014
        (hMaps ⟨122, by decide⟩) edge112_014_valid⟩
  · decide
#print axioms node112_rule

theorem node113_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨113, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨113, by decide⟩
    (fun m : Fin 31 => actualChild node113 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node107) map000
        ⟨0, by decide⟩ edgeCoordinates113_000
        (hMaps ⟨0, by decide⟩) edge113_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node102) map000
        ⟨1, by decide⟩ edgeCoordinates113_001
        (hMaps ⟨0, by decide⟩) edge113_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node112) map000
        ⟨2, by decide⟩ edgeCoordinates113_002
        (hMaps ⟨0, by decide⟩) edge113_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node086) map000
        ⟨3, by decide⟩ edgeCoordinates113_003
        (hMaps ⟨0, by decide⟩) edge113_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node086) map034
        ⟨4, by decide⟩ edgeCoordinates113_004
        (hMaps ⟨34, by decide⟩) edge113_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node086) map163
        ⟨5, by decide⟩ edgeCoordinates113_005
        (hMaps ⟨163, by decide⟩) edge113_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node086) map004
        ⟨6, by decide⟩ edgeCoordinates113_006
        (hMaps ⟨4, by decide⟩) edge113_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node073) map000
        ⟨7, by decide⟩ edgeCoordinates113_007
        (hMaps ⟨0, by decide⟩) edge113_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node108) map004
        ⟨8, by decide⟩ edgeCoordinates113_008
        (hMaps ⟨4, by decide⟩) edge113_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node073) map021
        ⟨9, by decide⟩ edgeCoordinates113_009
        (hMaps ⟨21, by decide⟩) edge113_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node108) map000
        ⟨10, by decide⟩ edgeCoordinates113_010
        (hMaps ⟨0, by decide⟩) edge113_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node103) map171
        ⟨11, by decide⟩ edgeCoordinates113_011
        (hMaps ⟨171, by decide⟩) edge113_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node103) map082
        ⟨12, by decide⟩ edgeCoordinates113_012
        (hMaps ⟨82, by decide⟩) edge113_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node103) map000
        ⟨13, by decide⟩ edgeCoordinates113_013
        (hMaps ⟨0, by decide⟩) edge113_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node103) map034
        ⟨14, by decide⟩ edgeCoordinates113_014
        (hMaps ⟨34, by decide⟩) edge113_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map000
        ⟨15, by decide⟩ edgeCoordinates113_015
        (hMaps ⟨0, by decide⟩) edge113_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map114
        ⟨16, by decide⟩ edgeCoordinates113_016
        (hMaps ⟨114, by decide⟩) edge113_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map119
        ⟨17, by decide⟩ edgeCoordinates113_017
        (hMaps ⟨119, by decide⟩) edge113_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map120
        ⟨18, by decide⟩ edgeCoordinates113_018
        (hMaps ⟨120, by decide⟩) edge113_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map034
        ⟨19, by decide⟩ edgeCoordinates113_019
        (hMaps ⟨34, by decide⟩) edge113_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map012
        ⟨20, by decide⟩ edgeCoordinates113_020
        (hMaps ⟨12, by decide⟩) edge113_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map025
        ⟨21, by decide⟩ edgeCoordinates113_021
        (hMaps ⟨25, by decide⟩) edge113_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map097
        ⟨22, by decide⟩ edgeCoordinates113_022
        (hMaps ⟨97, by decide⟩) edge113_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map004
        ⟨23, by decide⟩ edgeCoordinates113_023
        (hMaps ⟨4, by decide⟩) edge113_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map229
        ⟨24, by decide⟩ edgeCoordinates113_024
        (hMaps ⟨229, by decide⟩) edge113_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map177
        ⟨25, by decide⟩ edgeCoordinates113_025
        (hMaps ⟨177, by decide⟩) edge113_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map081
        ⟨26, by decide⟩ edgeCoordinates113_026
        (hMaps ⟨81, by decide⟩) edge113_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map243
        ⟨27, by decide⟩ edgeCoordinates113_027
        (hMaps ⟨243, by decide⟩) edge113_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map208
        ⟨28, by decide⟩ edgeCoordinates113_028
        (hMaps ⟨208, by decide⟩) edge113_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map122
        ⟨29, by decide⟩ edgeCoordinates113_029
        (hMaps ⟨122, by decide⟩) edge113_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node113) (decodedNode node048) map003
        ⟨30, by decide⟩ edgeCoordinates113_030
        (hMaps ⟨3, by decide⟩) edge113_030_valid⟩
  · decide
#print axioms node113_rule

theorem node114_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨114, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨114, by decide⟩
    (fun m : Fin 31 => actualChild node114 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node112) map000
        ⟨0, by decide⟩ edgeCoordinates114_000
        (hMaps ⟨0, by decide⟩) edge114_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node109) map000
        ⟨1, by decide⟩ edgeCoordinates114_001
        (hMaps ⟨0, by decide⟩) edge114_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node097) map004
        ⟨2, by decide⟩ edgeCoordinates114_002
        (hMaps ⟨4, by decide⟩) edge114_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node087) map000
        ⟨3, by decide⟩ edgeCoordinates114_003
        (hMaps ⟨0, by decide⟩) edge114_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node087) map038
        ⟨4, by decide⟩ edgeCoordinates114_004
        (hMaps ⟨38, by decide⟩) edge114_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node087) map034
        ⟨5, by decide⟩ edgeCoordinates114_005
        (hMaps ⟨34, by decide⟩) edge114_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node087) map089
        ⟨6, by decide⟩ edgeCoordinates114_006
        (hMaps ⟨89, by decide⟩) edge114_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node075) map000
        ⟨7, by decide⟩ edgeCoordinates114_007
        (hMaps ⟨0, by decide⟩) edge114_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node075) map034
        ⟨8, by decide⟩ edgeCoordinates114_008
        (hMaps ⟨34, by decide⟩) edge114_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node076) map021
        ⟨9, by decide⟩ edgeCoordinates114_009
        (hMaps ⟨21, by decide⟩) edge114_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node076) map004
        ⟨10, by decide⟩ edgeCoordinates114_010
        (hMaps ⟨4, by decide⟩) edge114_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node100) map271
        ⟨11, by decide⟩ edgeCoordinates114_011
        (hMaps ⟨271, by decide⟩) edge114_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node100) map217
        ⟨12, by decide⟩ edgeCoordinates114_012
        (hMaps ⟨217, by decide⟩) edge114_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node100) map272
        ⟨13, by decide⟩ edgeCoordinates114_013
        (hMaps ⟨272, by decide⟩) edge114_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node100) map231
        ⟨14, by decide⟩ edgeCoordinates114_014
        (hMaps ⟨231, by decide⟩) edge114_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node051) map000
        ⟨15, by decide⟩ edgeCoordinates114_015
        (hMaps ⟨0, by decide⟩) edge114_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node051) map113
        ⟨16, by decide⟩ edgeCoordinates114_016
        (hMaps ⟨113, by decide⟩) edge114_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node051) map114
        ⟨17, by decide⟩ edgeCoordinates114_017
        (hMaps ⟨114, by decide⟩) edge114_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node051) map005
        ⟨18, by decide⟩ edgeCoordinates114_018
        (hMaps ⟨5, by decide⟩) edge114_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node051) map034
        ⟨19, by decide⟩ edgeCoordinates114_019
        (hMaps ⟨34, by decide⟩) edge114_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node051) map273
        ⟨20, by decide⟩ edgeCoordinates114_020
        (hMaps ⟨273, by decide⟩) edge114_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node051) map012
        ⟨21, by decide⟩ edgeCoordinates114_021
        (hMaps ⟨12, by decide⟩) edge114_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node051) map142
        ⟨22, by decide⟩ edgeCoordinates114_022
        (hMaps ⟨142, by decide⟩) edge114_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node037) map014
        ⟨23, by decide⟩ edgeCoordinates114_023
        (hMaps ⟨14, by decide⟩) edge114_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node037) map274
        ⟨24, by decide⟩ edgeCoordinates114_024
        (hMaps ⟨274, by decide⟩) edge114_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node037) map275
        ⟨25, by decide⟩ edgeCoordinates114_025
        (hMaps ⟨275, by decide⟩) edge114_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node037) map177
        ⟨26, by decide⟩ edgeCoordinates114_026
        (hMaps ⟨177, by decide⟩) edge114_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node037) map003
        ⟨27, by decide⟩ edgeCoordinates114_027
        (hMaps ⟨3, by decide⟩) edge114_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node037) map121
        ⟨28, by decide⟩ edgeCoordinates114_028
        (hMaps ⟨121, by decide⟩) edge114_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node037) map122
        ⟨29, by decide⟩ edgeCoordinates114_029
        (hMaps ⟨122, by decide⟩) edge114_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node114) (decodedNode node037) map180
        ⟨30, by decide⟩ edgeCoordinates114_030
        (hMaps ⟨180, by decide⟩) edge114_030_valid⟩
  · decide
#print axioms node114_rule

theorem node115_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨115, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨115, by decide⟩
    (fun m : Fin 31 => actualChild node115 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node102) map000
        ⟨0, by decide⟩ edgeCoordinates115_000
        (hMaps ⟨0, by decide⟩) edge115_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node109) map000
        ⟨1, by decide⟩ edgeCoordinates115_001
        (hMaps ⟨0, by decide⟩) edge115_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node109) map004
        ⟨2, by decide⟩ edgeCoordinates115_002
        (hMaps ⟨4, by decide⟩) edge115_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node089) map000
        ⟨3, by decide⟩ edgeCoordinates115_003
        (hMaps ⟨0, by decide⟩) edge115_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node089) map038
        ⟨4, by decide⟩ edgeCoordinates115_004
        (hMaps ⟨38, by decide⟩) edge115_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node089) map034
        ⟨5, by decide⟩ edgeCoordinates115_005
        (hMaps ⟨34, by decide⟩) edge115_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node089) map089
        ⟨6, by decide⟩ edgeCoordinates115_006
        (hMaps ⟨89, by decide⟩) edge115_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node069) map021
        ⟨7, by decide⟩ edgeCoordinates115_007
        (hMaps ⟨21, by decide⟩) edge115_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node069) map013
        ⟨8, by decide⟩ edgeCoordinates115_008
        (hMaps ⟨13, by decide⟩) edge115_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node104) map147
        ⟨9, by decide⟩ edgeCoordinates115_009
        (hMaps ⟨147, by decide⟩) edge115_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node104) map251
        ⟨10, by decide⟩ edgeCoordinates115_010
        (hMaps ⟨251, by decide⟩) edge115_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node098) map073
        ⟨11, by decide⟩ edgeCoordinates115_011
        (hMaps ⟨73, by decide⟩) edge115_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node098) map230
        ⟨12, by decide⟩ edgeCoordinates115_012
        (hMaps ⟨230, by decide⟩) edge115_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node098) map271
        ⟨13, by decide⟩ edgeCoordinates115_013
        (hMaps ⟨271, by decide⟩) edge115_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node098) map217
        ⟨14, by decide⟩ edgeCoordinates115_014
        (hMaps ⟨217, by decide⟩) edge115_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map041
        ⟨15, by decide⟩ edgeCoordinates115_015
        (hMaps ⟨41, by decide⟩) edge115_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map276
        ⟨16, by decide⟩ edgeCoordinates115_016
        (hMaps ⟨276, by decide⟩) edge115_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map277
        ⟨17, by decide⟩ edgeCoordinates115_017
        (hMaps ⟨277, by decide⟩) edge115_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map278
        ⟨18, by decide⟩ edgeCoordinates115_018
        (hMaps ⟨278, by decide⟩) edge115_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map025
        ⟨19, by decide⟩ edgeCoordinates115_019
        (hMaps ⟨25, by decide⟩) edge115_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map279
        ⟨20, by decide⟩ edgeCoordinates115_020
        (hMaps ⟨279, by decide⟩) edge115_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map280
        ⟨21, by decide⟩ edgeCoordinates115_021
        (hMaps ⟨280, by decide⟩) edge115_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map281
        ⟨22, by decide⟩ edgeCoordinates115_022
        (hMaps ⟨281, by decide⟩) edge115_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map282
        ⟨23, by decide⟩ edgeCoordinates115_023
        (hMaps ⟨282, by decide⟩) edge115_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map177
        ⟨24, by decide⟩ edgeCoordinates115_024
        (hMaps ⟨177, by decide⟩) edge115_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map190
        ⟨25, by decide⟩ edgeCoordinates115_025
        (hMaps ⟨190, by decide⟩) edge115_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map081
        ⟨26, by decide⟩ edgeCoordinates115_026
        (hMaps ⟨81, by decide⟩) edge115_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map122
        ⟨27, by decide⟩ edgeCoordinates115_027
        (hMaps ⟨122, by decide⟩) edge115_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map283
        ⟨28, by decide⟩ edgeCoordinates115_028
        (hMaps ⟨283, by decide⟩) edge115_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map003
        ⟨29, by decide⟩ edgeCoordinates115_029
        (hMaps ⟨3, by decide⟩) edge115_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node115) (decodedNode node051) map121
        ⟨30, by decide⟩ edgeCoordinates115_030
        (hMaps ⟨121, by decide⟩) edge115_030_valid⟩
  · decide
#print axioms node115_rule

theorem node116_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨116, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨116, by decide⟩
    (fun m : Fin 63 => actualChild node116 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node113) map000
        ⟨0, by decide⟩ edgeCoordinates116_000
        (hMaps ⟨0, by decide⟩) edge116_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node110) map000
        ⟨1, by decide⟩ edgeCoordinates116_001
        (hMaps ⟨0, by decide⟩) edge116_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node110) map004
        ⟨2, by decide⟩ edgeCoordinates116_002
        (hMaps ⟨4, by decide⟩) edge116_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node105) map000
        ⟨3, by decide⟩ edgeCoordinates116_003
        (hMaps ⟨0, by decide⟩) edge116_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node115) map000
        ⟨4, by decide⟩ edgeCoordinates116_004
        (hMaps ⟨0, by decide⟩) edge116_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node114) map004
        ⟨5, by decide⟩ edgeCoordinates116_005
        (hMaps ⟨4, by decide⟩) edge116_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node114) map000
        ⟨6, by decide⟩ edgeCoordinates116_006
        (hMaps ⟨0, by decide⟩) edge116_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node090) map000
        ⟨7, by decide⟩ edgeCoordinates116_007
        (hMaps ⟨0, by decide⟩) edge116_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node090) map038
        ⟨8, by decide⟩ edgeCoordinates116_008
        (hMaps ⟨38, by decide⟩) edge116_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node090) map034
        ⟨9, by decide⟩ edgeCoordinates116_009
        (hMaps ⟨34, by decide⟩) edge116_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node090) map089
        ⟨10, by decide⟩ edgeCoordinates116_010
        (hMaps ⟨89, by decide⟩) edge116_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node090) map163
        ⟨11, by decide⟩ edgeCoordinates116_011
        (hMaps ⟨163, by decide⟩) edge116_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node090) map193
        ⟨12, by decide⟩ edgeCoordinates116_012
        (hMaps ⟨193, by decide⟩) edge116_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node090) map069
        ⟨13, by decide⟩ edgeCoordinates116_013
        (hMaps ⟨69, by decide⟩) edge116_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node090) map004
        ⟨14, by decide⟩ edgeCoordinates116_014
        (hMaps ⟨4, by decide⟩) edge116_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node077) map000
        ⟨15, by decide⟩ edgeCoordinates116_015
        (hMaps ⟨0, by decide⟩) edge116_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node077) map034
        ⟨16, by decide⟩ edgeCoordinates116_016
        (hMaps ⟨34, by decide⟩) edge116_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node111) map284
        ⟨17, by decide⟩ edgeCoordinates116_017
        (hMaps ⟨284, by decide⟩) edge116_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node111) map004
        ⟨18, by decide⟩ edgeCoordinates116_018
        (hMaps ⟨4, by decide⟩) edge116_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node077) map004
        ⟨19, by decide⟩ edgeCoordinates116_019
        (hMaps ⟨4, by decide⟩) edge116_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node077) map021
        ⟨20, by decide⟩ edgeCoordinates116_020
        (hMaps ⟨21, by decide⟩) edge116_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node111) map000
        ⟨21, by decide⟩ edgeCoordinates116_021
        (hMaps ⟨0, by decide⟩) edge116_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node111) map034
        ⟨22, by decide⟩ edgeCoordinates116_022
        (hMaps ⟨34, by decide⟩) edge116_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node106) map285
        ⟨23, by decide⟩ edgeCoordinates116_023
        (hMaps ⟨285, by decide⟩) edge116_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node106) map171
        ⟨24, by decide⟩ edgeCoordinates116_024
        (hMaps ⟨171, by decide⟩) edge116_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node106) map076
        ⟨25, by decide⟩ edgeCoordinates116_025
        (hMaps ⟨76, by decide⟩) edge116_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node106) map082
        ⟨26, by decide⟩ edgeCoordinates116_026
        (hMaps ⟨82, by decide⟩) edge116_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node106) map000
        ⟨27, by decide⟩ edgeCoordinates116_027
        (hMaps ⟨0, by decide⟩) edge116_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node106) map005
        ⟨28, by decide⟩ edgeCoordinates116_028
        (hMaps ⟨5, by decide⟩) edge116_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node106) map061
        ⟨29, by decide⟩ edgeCoordinates116_029
        (hMaps ⟨61, by decide⟩) edge116_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node106) map034
        ⟨30, by decide⟩ edgeCoordinates116_030
        (hMaps ⟨34, by decide⟩) edge116_030_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map000
        ⟨31, by decide⟩ edgeCoordinates116_031
        (hMaps ⟨0, by decide⟩) edge116_031_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map113
        ⟨32, by decide⟩ edgeCoordinates116_032
        (hMaps ⟨113, by decide⟩) edge116_032_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map114
        ⟨33, by decide⟩ edgeCoordinates116_033
        (hMaps ⟨114, by decide⟩) edge116_033_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map115
        ⟨34, by decide⟩ edgeCoordinates116_034
        (hMaps ⟨115, by decide⟩) edge116_034_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map005
        ⟨35, by decide⟩ edgeCoordinates116_035
        (hMaps ⟨5, by decide⟩) edge116_035_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map156
        ⟨36, by decide⟩ edgeCoordinates116_036
        (hMaps ⟨156, by decide⟩) edge116_036_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map157
        ⟨37, by decide⟩ edgeCoordinates116_037
        (hMaps ⟨157, by decide⟩) edge116_037_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map199
        ⟨38, by decide⟩ edgeCoordinates116_038
        (hMaps ⟨199, by decide⟩) edge116_038_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map034
        ⟨39, by decide⟩ edgeCoordinates116_039
        (hMaps ⟨34, by decide⟩) edge116_039_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map227
        ⟨40, by decide⟩ edgeCoordinates116_040
        (hMaps ⟨227, by decide⟩) edge116_040_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map012
        ⟨41, by decide⟩ edgeCoordinates116_041
        (hMaps ⟨12, by decide⟩) edge116_041_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map236
        ⟨42, by decide⟩ edgeCoordinates116_042
        (hMaps ⟨236, by decide⟩) edge116_042_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map106
        ⟨43, by decide⟩ edgeCoordinates116_043
        (hMaps ⟨106, by decide⟩) edge116_043_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map025
        ⟨44, by decide⟩ edgeCoordinates116_044
        (hMaps ⟨25, by decide⟩) edge116_044_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map144
        ⟨45, by decide⟩ edgeCoordinates116_045
        (hMaps ⟨144, by decide⟩) edge116_045_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map097
        ⟨46, by decide⟩ edgeCoordinates116_046
        (hMaps ⟨97, by decide⟩) edge116_046_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map004
        ⟨47, by decide⟩ edgeCoordinates116_047
        (hMaps ⟨4, by decide⟩) edge116_047_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map200
        ⟨48, by decide⟩ edgeCoordinates116_048
        (hMaps ⟨200, by decide⟩) edge116_048_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map229
        ⟨49, by decide⟩ edgeCoordinates116_049
        (hMaps ⟨229, by decide⟩) edge116_049_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map286
        ⟨50, by decide⟩ edgeCoordinates116_050
        (hMaps ⟨286, by decide⟩) edge116_050_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map177
        ⟨51, by decide⟩ edgeCoordinates116_051
        (hMaps ⟨177, by decide⟩) edge116_051_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map058
        ⟨52, by decide⟩ edgeCoordinates116_052
        (hMaps ⟨58, by decide⟩) edge116_052_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map081
        ⟨53, by decide⟩ edgeCoordinates116_053
        (hMaps ⟨81, by decide⟩) edge116_053_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map287
        ⟨54, by decide⟩ edgeCoordinates116_054
        (hMaps ⟨287, by decide⟩) edge116_054_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map288
        ⟨55, by decide⟩ edgeCoordinates116_055
        (hMaps ⟨288, by decide⟩) edge116_055_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map193
        ⟨56, by decide⟩ edgeCoordinates116_056
        (hMaps ⟨193, by decide⟩) edge116_056_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map249
        ⟨57, by decide⟩ edgeCoordinates116_057
        (hMaps ⟨249, by decide⟩) edge116_057_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map289
        ⟨58, by decide⟩ edgeCoordinates116_058
        (hMaps ⟨289, by decide⟩) edge116_058_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map123
        ⟨59, by decide⟩ edgeCoordinates116_059
        (hMaps ⟨123, by decide⟩) edge116_059_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map122
        ⟨60, by decide⟩ edgeCoordinates116_060
        (hMaps ⟨122, by decide⟩) edge116_060_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map121
        ⟨61, by decide⟩ edgeCoordinates116_061
        (hMaps ⟨121, by decide⟩) edge116_061_valid⟩
    · exact ⟨coverOfEquations (decodedNode node116) (decodedNode node055) map003
        ⟨62, by decide⟩ edgeCoordinates116_062
        (hMaps ⟨3, by decide⟩) edge116_062_valid⟩
  · decide
#print axioms node116_rule

theorem node117_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨117, by decide⟩ := by
  exact NodeRule.leaf leaf117_proven
#print axioms node117_rule

theorem node118_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨118, by decide⟩ := by
  exact NodeRule.leaf leaf118_proven
#print axioms node118_rule

theorem node119_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨119, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨119, by decide⟩
    (fun m : Fin 7 => actualChild node119 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node119) (decodedNode node118) map000
        ⟨0, by decide⟩ edgeCoordinates119_000
        (hMaps ⟨0, by decide⟩) edge119_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node119) (decodedNode node117) map000
        ⟨1, by decide⟩ edgeCoordinates119_001
        (hMaps ⟨0, by decide⟩) edge119_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node119) (decodedNode node117) map003
        ⟨2, by decide⟩ edgeCoordinates119_002
        (hMaps ⟨3, by decide⟩) edge119_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node119) (decodedNode node000) map000
        ⟨3, by decide⟩ edgeCoordinates119_003
        (hMaps ⟨0, by decide⟩) edge119_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node119) (decodedNode node000) map290
        ⟨4, by decide⟩ edgeCoordinates119_004
        (hMaps ⟨290, by decide⟩) edge119_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node119) (decodedNode node000) map291
        ⟨5, by decide⟩ edgeCoordinates119_005
        (hMaps ⟨291, by decide⟩) edge119_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node119) (decodedNode node000) map292
        ⟨6, by decide⟩ edgeCoordinates119_006
        (hMaps ⟨292, by decide⟩) edge119_006_valid⟩
  · decide
#print axioms node119_rule

theorem node120_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨120, by decide⟩ := by
  exact NodeRule.leaf leaf120_proven
#print axioms node120_rule

theorem node121_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨121, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨121, by decide⟩
    (fun m : Fin 7 => actualChild node121 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node121) (decodedNode node120) map000
        ⟨0, by decide⟩ edgeCoordinates121_000
        (hMaps ⟨0, by decide⟩) edge121_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node121) (decodedNode node117) map000
        ⟨1, by decide⟩ edgeCoordinates121_001
        (hMaps ⟨0, by decide⟩) edge121_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node121) (decodedNode node117) map021
        ⟨2, by decide⟩ edgeCoordinates121_002
        (hMaps ⟨21, by decide⟩) edge121_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node121) (decodedNode node001) map000
        ⟨3, by decide⟩ edgeCoordinates121_003
        (hMaps ⟨0, by decide⟩) edge121_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node121) (decodedNode node001) map290
        ⟨4, by decide⟩ edgeCoordinates121_004
        (hMaps ⟨290, by decide⟩) edge121_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node121) (decodedNode node001) map006
        ⟨5, by decide⟩ edgeCoordinates121_005
        (hMaps ⟨6, by decide⟩) edge121_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node121) (decodedNode node001) map293
        ⟨6, by decide⟩ edgeCoordinates121_006
        (hMaps ⟨293, by decide⟩) edge121_006_valid⟩
  · decide
#print axioms node121_rule

theorem node122_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨122, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨122, by decide⟩
    (fun m : Fin 7 => actualChild node122 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node122) (decodedNode node120) map000
        ⟨0, by decide⟩ edgeCoordinates122_000
        (hMaps ⟨0, by decide⟩) edge122_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node122) (decodedNode node118) map000
        ⟨1, by decide⟩ edgeCoordinates122_001
        (hMaps ⟨0, by decide⟩) edge122_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node122) (decodedNode node118) map003
        ⟨2, by decide⟩ edgeCoordinates122_002
        (hMaps ⟨3, by decide⟩) edge122_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node122) (decodedNode node002) map000
        ⟨3, by decide⟩ edgeCoordinates122_003
        (hMaps ⟨0, by decide⟩) edge122_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node122) (decodedNode node002) map116
        ⟨4, by decide⟩ edgeCoordinates122_004
        (hMaps ⟨116, by decide⟩) edge122_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node122) (decodedNode node002) map026
        ⟨5, by decide⟩ edgeCoordinates122_005
        (hMaps ⟨26, by decide⟩) edge122_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node122) (decodedNode node002) map294
        ⟨6, by decide⟩ edgeCoordinates122_006
        (hMaps ⟨294, by decide⟩) edge122_006_valid⟩
  · decide
#print axioms node122_rule

theorem node123_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨123, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨123, by decide⟩
    (fun m : Fin 7 => actualChild node123 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node123) (decodedNode node120) map000
        ⟨0, by decide⟩ edgeCoordinates123_000
        (hMaps ⟨0, by decide⟩) edge123_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node123) (decodedNode node117) map003
        ⟨1, by decide⟩ edgeCoordinates123_001
        (hMaps ⟨3, by decide⟩) edge123_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node123) (decodedNode node117) map082
        ⟨2, by decide⟩ edgeCoordinates123_002
        (hMaps ⟨82, by decide⟩) edge123_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node123) (decodedNode node003) map000
        ⟨3, by decide⟩ edgeCoordinates123_003
        (hMaps ⟨0, by decide⟩) edge123_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node123) (decodedNode node003) map290
        ⟨4, by decide⟩ edgeCoordinates123_004
        (hMaps ⟨290, by decide⟩) edge123_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node123) (decodedNode node003) map028
        ⟨5, by decide⟩ edgeCoordinates123_005
        (hMaps ⟨28, by decide⟩) edge123_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node123) (decodedNode node003) map295
        ⟨6, by decide⟩ edgeCoordinates123_006
        (hMaps ⟨295, by decide⟩) edge123_006_valid⟩
  · decide
#print axioms node123_rule

theorem node124_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨124, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨124, by decide⟩
    (fun m : Fin 15 => actualChild node124 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node122) map000
        ⟨0, by decide⟩ edgeCoordinates124_000
        (hMaps ⟨0, by decide⟩) edge124_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node121) map000
        ⟨1, by decide⟩ edgeCoordinates124_001
        (hMaps ⟨0, by decide⟩) edge124_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node123) map000
        ⟨2, by decide⟩ edgeCoordinates124_002
        (hMaps ⟨0, by decide⟩) edge124_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node119) map000
        ⟨3, by decide⟩ edgeCoordinates124_003
        (hMaps ⟨0, by decide⟩) edge124_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node119) map107
        ⟨4, by decide⟩ edgeCoordinates124_004
        (hMaps ⟨107, by decide⟩) edge124_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node119) map002
        ⟨5, by decide⟩ edgeCoordinates124_005
        (hMaps ⟨2, by decide⟩) edge124_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node119) map003
        ⟨6, by decide⟩ edgeCoordinates124_006
        (hMaps ⟨3, by decide⟩) edge124_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node004) map000
        ⟨7, by decide⟩ edgeCoordinates124_007
        (hMaps ⟨0, by decide⟩) edge124_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node004) map290
        ⟨8, by decide⟩ edgeCoordinates124_008
        (hMaps ⟨290, by decide⟩) edge124_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node004) map291
        ⟨9, by decide⟩ edgeCoordinates124_009
        (hMaps ⟨291, by decide⟩) edge124_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node004) map292
        ⟨10, by decide⟩ edgeCoordinates124_010
        (hMaps ⟨292, by decide⟩) edge124_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node016) map131
        ⟨11, by decide⟩ edgeCoordinates124_011
        (hMaps ⟨131, by decide⟩) edge124_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node016) map296
        ⟨12, by decide⟩ edgeCoordinates124_012
        (hMaps ⟨296, by decide⟩) edge124_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node016) map112
        ⟨13, by decide⟩ edgeCoordinates124_013
        (hMaps ⟨112, by decide⟩) edge124_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node124) (decodedNode node016) map072
        ⟨14, by decide⟩ edgeCoordinates124_014
        (hMaps ⟨72, by decide⟩) edge124_014_valid⟩
  · decide
#print axioms node124_rule

theorem node125_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨125, by decide⟩ := by
  exact NodeRule.leaf leaf125_proven
#print axioms node125_rule

theorem node126_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨126, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨126, by decide⟩
    (fun m : Fin 7 => actualChild node126 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node126) (decodedNode node125) map000
        ⟨0, by decide⟩ edgeCoordinates126_000
        (hMaps ⟨0, by decide⟩) edge126_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node126) (decodedNode node117) map000
        ⟨1, by decide⟩ edgeCoordinates126_001
        (hMaps ⟨0, by decide⟩) edge126_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node126) (decodedNode node117) map038
        ⟨2, by decide⟩ edgeCoordinates126_002
        (hMaps ⟨38, by decide⟩) edge126_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node126) (decodedNode node005) map000
        ⟨3, by decide⟩ edgeCoordinates126_003
        (hMaps ⟨0, by decide⟩) edge126_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node126) (decodedNode node005) map290
        ⟨4, by decide⟩ edgeCoordinates126_004
        (hMaps ⟨290, by decide⟩) edge126_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node126) (decodedNode node005) map027
        ⟨5, by decide⟩ edgeCoordinates126_005
        (hMaps ⟨27, by decide⟩) edge126_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node126) (decodedNode node005) map038
        ⟨6, by decide⟩ edgeCoordinates126_006
        (hMaps ⟨38, by decide⟩) edge126_006_valid⟩
  · decide
#print axioms node126_rule

theorem node127_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨127, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨127, by decide⟩
    (fun m : Fin 7 => actualChild node127 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node127) (decodedNode node125) map000
        ⟨0, by decide⟩ edgeCoordinates127_000
        (hMaps ⟨0, by decide⟩) edge127_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node127) (decodedNode node118) map000
        ⟨1, by decide⟩ edgeCoordinates127_001
        (hMaps ⟨0, by decide⟩) edge127_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node127) (decodedNode node118) map021
        ⟨2, by decide⟩ edgeCoordinates127_002
        (hMaps ⟨21, by decide⟩) edge127_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node127) (decodedNode node006) map000
        ⟨3, by decide⟩ edgeCoordinates127_003
        (hMaps ⟨0, by decide⟩) edge127_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node127) (decodedNode node006) map116
        ⟨4, by decide⟩ edgeCoordinates127_004
        (hMaps ⟨116, by decide⟩) edge127_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node127) (decodedNode node030) map297
        ⟨5, by decide⟩ edgeCoordinates127_005
        (hMaps ⟨297, by decide⟩) edge127_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node127) (decodedNode node030) map072
        ⟨6, by decide⟩ edgeCoordinates127_006
        (hMaps ⟨72, by decide⟩) edge127_006_valid⟩
  · decide
#print axioms node127_rule

end
end TanukiT72.InternalRank16
