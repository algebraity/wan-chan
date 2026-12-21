import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks011
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node176_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨176, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨176, by decide⟩
    (fun m : Fin 31 => actualChild node176 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node175) map000
        ⟨0, by decide⟩ edgeCoordinates176_000
        (hMaps ⟨0, by decide⟩) edge176_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node174) map000
        ⟨1, by decide⟩ edgeCoordinates176_001
        (hMaps ⟨0, by decide⟩) edge176_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node174) map004
        ⟨2, by decide⟩ edgeCoordinates176_002
        (hMaps ⟨4, by decide⟩) edge176_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node167) map000
        ⟨3, by decide⟩ edgeCoordinates176_003
        (hMaps ⟨0, by decide⟩) edge176_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node167) map119
        ⟨4, by decide⟩ edgeCoordinates176_004
        (hMaps ⟨119, by decide⟩) edge176_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node167) map006
        ⟨5, by decide⟩ edgeCoordinates176_005
        (hMaps ⟨6, by decide⟩) edge176_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node167) map004
        ⟨6, by decide⟩ edgeCoordinates176_006
        (hMaps ⟨4, by decide⟩) edge176_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node128) map000
        ⟨7, by decide⟩ edgeCoordinates176_007
        (hMaps ⟨0, by decide⟩) edge176_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node128) map116
        ⟨8, by decide⟩ edgeCoordinates176_008
        (hMaps ⟨116, by decide⟩) edge176_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node128) map114
        ⟨9, by decide⟩ edgeCoordinates176_009
        (hMaps ⟨114, by decide⟩) edge176_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node128) map376
        ⟨10, by decide⟩ edgeCoordinates176_010
        (hMaps ⟨376, by decide⟩) edge176_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node128) map131
        ⟨11, by decide⟩ edgeCoordinates176_011
        (hMaps ⟨131, by decide⟩) edge176_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node128) map154
        ⟨12, by decide⟩ edgeCoordinates176_012
        (hMaps ⟨154, by decide⟩) edge176_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node128) map006
        ⟨13, by decide⟩ edgeCoordinates176_013
        (hMaps ⟨6, by decide⟩) edge176_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node128) map129
        ⟨14, by decide⟩ edgeCoordinates176_014
        (hMaps ⟨129, by decide⟩) edge176_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node069) map000
        ⟨15, by decide⟩ edgeCoordinates176_015
        (hMaps ⟨0, by decide⟩) edge176_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node069) map290
        ⟨16, by decide⟩ edgeCoordinates176_016
        (hMaps ⟨290, by decide⟩) edge176_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node069) map116
        ⟨17, by decide⟩ edgeCoordinates176_017
        (hMaps ⟨116, by decide⟩) edge176_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node069) map377
        ⟨18, by decide⟩ edgeCoordinates176_018
        (hMaps ⟨377, by decide⟩) edge176_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node104) map167
        ⟨19, by decide⟩ edgeCoordinates176_019
        (hMaps ⟨167, by decide⟩) edge176_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node104) map211
        ⟨20, by decide⟩ edgeCoordinates176_020
        (hMaps ⟨211, by decide⟩) edge176_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node104) map400
        ⟨21, by decide⟩ edgeCoordinates176_021
        (hMaps ⟨400, by decide⟩) edge176_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node104) map401
        ⟨22, by decide⟩ edgeCoordinates176_022
        (hMaps ⟨401, by decide⟩) edge176_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node100) map002
        ⟨23, by decide⟩ edgeCoordinates176_023
        (hMaps ⟨2, by decide⟩) edge176_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node100) map374
        ⟨24, by decide⟩ edgeCoordinates176_024
        (hMaps ⟨374, by decide⟩) edge176_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node100) map402
        ⟨25, by decide⟩ edgeCoordinates176_025
        (hMaps ⟨402, by decide⟩) edge176_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node100) map403
        ⟨26, by decide⟩ edgeCoordinates176_026
        (hMaps ⟨403, by decide⟩) edge176_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node100) map404
        ⟨27, by decide⟩ edgeCoordinates176_027
        (hMaps ⟨404, by decide⟩) edge176_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node100) map405
        ⟨28, by decide⟩ edgeCoordinates176_028
        (hMaps ⟨405, by decide⟩) edge176_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node100) map062
        ⟨29, by decide⟩ edgeCoordinates176_029
        (hMaps ⟨62, by decide⟩) edge176_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node176) (decodedNode node100) map176
        ⟨30, by decide⟩ edgeCoordinates176_030
        (hMaps ⟨176, by decide⟩) edge176_030_valid⟩
  · decide
#print axioms node176_rule

theorem node177_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨177, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨177, by decide⟩
    (fun m : Fin 15 => actualChild node177 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node173) map000
        ⟨0, by decide⟩ edgeCoordinates177_000
        (hMaps ⟨0, by decide⟩) edge177_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node168) map000
        ⟨1, by decide⟩ edgeCoordinates177_001
        (hMaps ⟨0, by decide⟩) edge177_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node168) map003
        ⟨2, by decide⟩ edgeCoordinates177_002
        (hMaps ⟨3, by decide⟩) edge177_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node129) map000
        ⟨3, by decide⟩ edgeCoordinates177_003
        (hMaps ⟨0, by decide⟩) edge177_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node129) map038
        ⟨4, by decide⟩ edgeCoordinates177_004
        (hMaps ⟨38, by decide⟩) edge177_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node129) map006
        ⟨5, by decide⟩ edgeCoordinates177_005
        (hMaps ⟨6, by decide⟩) edge177_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node129) map223
        ⟨6, by decide⟩ edgeCoordinates177_006
        (hMaps ⟨223, by decide⟩) edge177_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node070) map000
        ⟨7, by decide⟩ edgeCoordinates177_007
        (hMaps ⟨0, by decide⟩) edge177_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node070) map039
        ⟨8, by decide⟩ edgeCoordinates177_008
        (hMaps ⟨39, by decide⟩) edge177_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node070) map038
        ⟨9, by decide⟩ edgeCoordinates177_009
        (hMaps ⟨38, by decide⟩) edge177_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node070) map211
        ⟨10, by decide⟩ edgeCoordinates177_010
        (hMaps ⟨211, by decide⟩) edge177_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node095) map002
        ⟨11, by decide⟩ edgeCoordinates177_011
        (hMaps ⟨2, by decide⟩) edge177_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node095) map375
        ⟨12, by decide⟩ edgeCoordinates177_012
        (hMaps ⟨375, by decide⟩) edge177_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node095) map209
        ⟨13, by decide⟩ edgeCoordinates177_013
        (hMaps ⟨209, by decide⟩) edge177_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node177) (decodedNode node095) map025
        ⟨14, by decide⟩ edgeCoordinates177_014
        (hMaps ⟨25, by decide⟩) edge177_014_valid⟩
  · decide
#print axioms node177_rule

theorem node178_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨178, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨178, by decide⟩
    (fun m : Fin 31 => actualChild node178 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node177) map000
        ⟨0, by decide⟩ edgeCoordinates178_000
        (hMaps ⟨0, by decide⟩) edge178_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node174) map000
        ⟨1, by decide⟩ edgeCoordinates178_001
        (hMaps ⟨0, by decide⟩) edge178_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node174) map021
        ⟨2, by decide⟩ edgeCoordinates178_002
        (hMaps ⟨21, by decide⟩) edge178_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node169) map000
        ⟨3, by decide⟩ edgeCoordinates178_003
        (hMaps ⟨0, by decide⟩) edge178_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node169) map038
        ⟨4, by decide⟩ edgeCoordinates178_004
        (hMaps ⟨38, by decide⟩) edge178_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node171) map170
        ⟨5, by decide⟩ edgeCoordinates178_005
        (hMaps ⟨170, by decide⟩) edge178_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node171) map003
        ⟨6, by decide⟩ edgeCoordinates178_006
        (hMaps ⟨3, by decide⟩) edge178_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node131) map000
        ⟨7, by decide⟩ edgeCoordinates178_007
        (hMaps ⟨0, by decide⟩) edge178_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node131) map116
        ⟨8, by decide⟩ edgeCoordinates178_008
        (hMaps ⟨116, by decide⟩) edge178_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node131) map038
        ⟨9, by decide⟩ edgeCoordinates178_009
        (hMaps ⟨38, by decide⟩) edge178_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node131) map071
        ⟨10, by decide⟩ edgeCoordinates178_010
        (hMaps ⟨71, by decide⟩) edge178_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node131) map006
        ⟨11, by decide⟩ edgeCoordinates178_011
        (hMaps ⟨6, by decide⟩) edge178_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node131) map129
        ⟨12, by decide⟩ edgeCoordinates178_012
        (hMaps ⟨129, by decide⟩) edge178_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node131) map223
        ⟨13, by decide⟩ edgeCoordinates178_013
        (hMaps ⟨223, by decide⟩) edge178_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node131) map341
        ⟨14, by decide⟩ edgeCoordinates178_014
        (hMaps ⟨341, by decide⟩) edge178_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node071) map000
        ⟨15, by decide⟩ edgeCoordinates178_015
        (hMaps ⟨0, by decide⟩) edge178_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node071) map290
        ⟨16, by decide⟩ edgeCoordinates178_016
        (hMaps ⟨290, by decide⟩) edge178_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node071) map006
        ⟨17, by decide⟩ edgeCoordinates178_017
        (hMaps ⟨6, by decide⟩) edge178_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node071) map293
        ⟨18, by decide⟩ edgeCoordinates178_018
        (hMaps ⟨293, by decide⟩) edge178_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node071) map027
        ⟨19, by decide⟩ edgeCoordinates178_019
        (hMaps ⟨27, by decide⟩) edge178_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node071) map038
        ⟨20, by decide⟩ edgeCoordinates178_020
        (hMaps ⟨38, by decide⟩) edge178_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node071) map406
        ⟨21, by decide⟩ edgeCoordinates178_021
        (hMaps ⟨406, by decide⟩) edge178_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node071) map223
        ⟨22, by decide⟩ edgeCoordinates178_022
        (hMaps ⟨223, by decide⟩) edge178_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node099) map002
        ⟨23, by decide⟩ edgeCoordinates178_023
        (hMaps ⟨2, by decide⟩) edge178_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node099) map374
        ⟨24, by decide⟩ edgeCoordinates178_024
        (hMaps ⟨374, by decide⟩) edge178_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node099) map040
        ⟨25, by decide⟩ edgeCoordinates178_025
        (hMaps ⟨40, by decide⟩) edge178_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node099) map277
        ⟨26, by decide⟩ edgeCoordinates178_026
        (hMaps ⟨277, by decide⟩) edge178_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node099) map030
        ⟨27, by decide⟩ edgeCoordinates178_027
        (hMaps ⟨30, by decide⟩) edge178_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node099) map407
        ⟨28, by decide⟩ edgeCoordinates178_028
        (hMaps ⟨407, by decide⟩) edge178_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node099) map062
        ⟨29, by decide⟩ edgeCoordinates178_029
        (hMaps ⟨62, by decide⟩) edge178_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node178) (decodedNode node099) map025
        ⟨30, by decide⟩ edgeCoordinates178_030
        (hMaps ⟨25, by decide⟩) edge178_030_valid⟩
  · decide
#print axioms node178_rule

theorem node179_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨179, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨179, by decide⟩
    (fun m : Fin 15 => actualChild node179 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node173) map000
        ⟨0, by decide⟩ edgeCoordinates179_000
        (hMaps ⟨0, by decide⟩) edge179_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node166) map003
        ⟨1, by decide⟩ edgeCoordinates179_001
        (hMaps ⟨3, by decide⟩) edge179_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node166) map047
        ⟨2, by decide⟩ edgeCoordinates179_002
        (hMaps ⟨47, by decide⟩) edge179_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node133) map000
        ⟨3, by decide⟩ edgeCoordinates179_003
        (hMaps ⟨0, by decide⟩) edge179_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node133) map039
        ⟨4, by decide⟩ edgeCoordinates179_004
        (hMaps ⟨39, by decide⟩) edge179_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node133) map217
        ⟨5, by decide⟩ edgeCoordinates179_005
        (hMaps ⟨217, by decide⟩) edge179_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node133) map006
        ⟨6, by decide⟩ edgeCoordinates179_006
        (hMaps ⟨6, by decide⟩) edge179_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node072) map000
        ⟨7, by decide⟩ edgeCoordinates179_007
        (hMaps ⟨0, by decide⟩) edge179_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node072) map039
        ⟨8, by decide⟩ edgeCoordinates179_008
        (hMaps ⟨39, by decide⟩) edge179_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node072) map217
        ⟨9, by decide⟩ edgeCoordinates179_009
        (hMaps ⟨217, by decide⟩) edge179_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node072) map164
        ⟨10, by decide⟩ edgeCoordinates179_010
        (hMaps ⟨164, by decide⟩) edge179_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node094) map375
        ⟨11, by decide⟩ edgeCoordinates179_011
        (hMaps ⟨375, by decide⟩) edge179_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node094) map032
        ⟨12, by decide⟩ edgeCoordinates179_012
        (hMaps ⟨32, by decide⟩) edge179_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node094) map029
        ⟨13, by decide⟩ edgeCoordinates179_013
        (hMaps ⟨29, by decide⟩) edge179_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node179) (decodedNode node094) map025
        ⟨14, by decide⟩ edgeCoordinates179_014
        (hMaps ⟨25, by decide⟩) edge179_014_valid⟩
  · decide
#print axioms node179_rule

theorem node180_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨180, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨180, by decide⟩
    (fun m : Fin 31 => actualChild node180 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node177) map000
        ⟨0, by decide⟩ edgeCoordinates180_000
        (hMaps ⟨0, by decide⟩) edge180_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node175) map000
        ⟨1, by decide⟩ edgeCoordinates180_001
        (hMaps ⟨0, by decide⟩) edge180_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node179) map000
        ⟨2, by decide⟩ edgeCoordinates180_002
        (hMaps ⟨0, by decide⟩) edge180_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node170) map000
        ⟨3, by decide⟩ edgeCoordinates180_003
        (hMaps ⟨0, by decide⟩) edge180_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node170) map006
        ⟨4, by decide⟩ edgeCoordinates180_004
        (hMaps ⟨6, by decide⟩) edge180_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node170) map047
        ⟨5, by decide⟩ edgeCoordinates180_005
        (hMaps ⟨47, by decide⟩) edge180_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node170) map003
        ⟨6, by decide⟩ edgeCoordinates180_006
        (hMaps ⟨3, by decide⟩) edge180_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node134) map000
        ⟨7, by decide⟩ edgeCoordinates180_007
        (hMaps ⟨0, by decide⟩) edge180_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node134) map039
        ⟨8, by decide⟩ edgeCoordinates180_008
        (hMaps ⟨39, by decide⟩) edge180_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node134) map119
        ⟨9, by decide⟩ edgeCoordinates180_009
        (hMaps ⟨119, by decide⟩) edge180_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node134) map383
        ⟨10, by decide⟩ edgeCoordinates180_010
        (hMaps ⟨383, by decide⟩) edge180_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node134) map034
        ⟨11, by decide⟩ edgeCoordinates180_011
        (hMaps ⟨34, by decide⟩) edge180_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node134) map006
        ⟨12, by decide⟩ edgeCoordinates180_012
        (hMaps ⟨6, by decide⟩) edge180_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node134) map013
        ⟨13, by decide⟩ edgeCoordinates180_013
        (hMaps ⟨13, by decide⟩) edge180_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node134) map147
        ⟨14, by decide⟩ edgeCoordinates180_014
        (hMaps ⟨147, by decide⟩) edge180_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node073) map000
        ⟨15, by decide⟩ edgeCoordinates180_015
        (hMaps ⟨0, by decide⟩) edge180_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node073) map116
        ⟨16, by decide⟩ edgeCoordinates180_016
        (hMaps ⟨116, by decide⟩) edge180_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node073) map039
        ⟨17, by decide⟩ edgeCoordinates180_017
        (hMaps ⟨39, by decide⟩) edge180_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node073) map332
        ⟨18, by decide⟩ edgeCoordinates180_018
        (hMaps ⟨332, by decide⟩) edge180_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node108) map178
        ⟨19, by decide⟩ edgeCoordinates180_019
        (hMaps ⟨178, by decide⟩) edge180_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node108) map141
        ⟨20, by decide⟩ edgeCoordinates180_020
        (hMaps ⟨141, by decide⟩) edge180_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node108) map164
        ⟨21, by decide⟩ edgeCoordinates180_021
        (hMaps ⟨164, by decide⟩) edge180_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node108) map217
        ⟨22, by decide⟩ edgeCoordinates180_022
        (hMaps ⟨217, by decide⟩) edge180_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node103) map002
        ⟨23, by decide⟩ edgeCoordinates180_023
        (hMaps ⟨2, by decide⟩) edge180_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node103) map402
        ⟨24, by decide⟩ edgeCoordinates180_024
        (hMaps ⟨402, by decide⟩) edge180_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node103) map360
        ⟨25, by decide⟩ edgeCoordinates180_025
        (hMaps ⟨360, by decide⟩) edge180_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node103) map398
        ⟨26, by decide⟩ edgeCoordinates180_026
        (hMaps ⟨398, by decide⟩) edge180_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node103) map339
        ⟨27, by decide⟩ edgeCoordinates180_027
        (hMaps ⟨339, by decide⟩) edge180_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node103) map207
        ⟨28, by decide⟩ edgeCoordinates180_028
        (hMaps ⟨207, by decide⟩) edge180_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node103) map408
        ⟨29, by decide⟩ edgeCoordinates180_029
        (hMaps ⟨408, by decide⟩) edge180_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node180) (decodedNode node103) map062
        ⟨30, by decide⟩ edgeCoordinates180_030
        (hMaps ⟨62, by decide⟩) edge180_030_valid⟩
  · decide
#print axioms node180_rule

theorem node181_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨181, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨181, by decide⟩
    (fun m : Fin 31 => actualChild node181 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node179) map000
        ⟨0, by decide⟩ edgeCoordinates181_000
        (hMaps ⟨0, by decide⟩) edge181_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node174) map021
        ⟨1, by decide⟩ edgeCoordinates181_001
        (hMaps ⟨21, by decide⟩) edge181_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node174) map004
        ⟨2, by decide⟩ edgeCoordinates181_002
        (hMaps ⟨4, by decide⟩) edge181_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node167) map003
        ⟨3, by decide⟩ edgeCoordinates181_003
        (hMaps ⟨3, by decide⟩) edge181_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node167) map208
        ⟨4, by decide⟩ edgeCoordinates181_004
        (hMaps ⟨208, by decide⟩) edge181_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node167) map047
        ⟨5, by decide⟩ edgeCoordinates181_005
        (hMaps ⟨47, by decide⟩) edge181_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node167) map242
        ⟨6, by decide⟩ edgeCoordinates181_006
        (hMaps ⟨242, by decide⟩) edge181_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node135) map000
        ⟨7, by decide⟩ edgeCoordinates181_007
        (hMaps ⟨0, by decide⟩) edge181_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node135) map116
        ⟨8, by decide⟩ edgeCoordinates181_008
        (hMaps ⟨116, by decide⟩) edge181_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node135) map114
        ⟨9, by decide⟩ edgeCoordinates181_009
        (hMaps ⟨114, by decide⟩) edge181_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node135) map119
        ⟨10, by decide⟩ edgeCoordinates181_010
        (hMaps ⟨119, by decide⟩) edge181_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node135) map131
        ⟨11, by decide⟩ edgeCoordinates181_011
        (hMaps ⟨131, by decide⟩) edge181_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node135) map147
        ⟨12, by decide⟩ edgeCoordinates181_012
        (hMaps ⟨147, by decide⟩) edge181_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node135) map006
        ⟨13, by decide⟩ edgeCoordinates181_013
        (hMaps ⟨6, by decide⟩) edge181_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node135) map129
        ⟨14, by decide⟩ edgeCoordinates181_014
        (hMaps ⟨129, by decide⟩) edge181_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node075) map000
        ⟨15, by decide⟩ edgeCoordinates181_015
        (hMaps ⟨0, by decide⟩) edge181_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node075) map290
        ⟨16, by decide⟩ edgeCoordinates181_016
        (hMaps ⟨290, by decide⟩) edge181_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node075) map116
        ⟨17, by decide⟩ edgeCoordinates181_017
        (hMaps ⟨116, by decide⟩) edge181_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node075) map006
        ⟨18, by decide⟩ edgeCoordinates181_018
        (hMaps ⟨6, by decide⟩) edge181_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node076) map271
        ⟨19, by decide⟩ edgeCoordinates181_019
        (hMaps ⟨271, by decide⟩) edge181_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node076) map217
        ⟨20, by decide⟩ edgeCoordinates181_020
        (hMaps ⟨217, by decide⟩) edge181_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node076) map049
        ⟨21, by decide⟩ edgeCoordinates181_021
        (hMaps ⟨49, by decide⟩) edge181_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node076) map164
        ⟨22, by decide⟩ edgeCoordinates181_022
        (hMaps ⟨164, by decide⟩) edge181_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node098) map409
        ⟨23, by decide⟩ edgeCoordinates181_023
        (hMaps ⟨409, by decide⟩) edge181_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node098) map146
        ⟨24, by decide⟩ edgeCoordinates181_024
        (hMaps ⟨146, by decide⟩) edge181_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node098) map410
        ⟨25, by decide⟩ edgeCoordinates181_025
        (hMaps ⟨410, by decide⟩) edge181_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node098) map043
        ⟨26, by decide⟩ edgeCoordinates181_026
        (hMaps ⟨43, by decide⟩) edge181_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node098) map072
        ⟨27, by decide⟩ edgeCoordinates181_027
        (hMaps ⟨72, by decide⟩) edge181_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node098) map112
        ⟨28, by decide⟩ edgeCoordinates181_028
        (hMaps ⟨112, by decide⟩) edge181_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node098) map349
        ⟨29, by decide⟩ edgeCoordinates181_029
        (hMaps ⟨349, by decide⟩) edge181_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node181) (decodedNode node098) map176
        ⟨30, by decide⟩ edgeCoordinates181_030
        (hMaps ⟨176, by decide⟩) edge181_030_valid⟩
  · decide
#print axioms node181_rule

theorem node182_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨182, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨182, by decide⟩
    (fun m : Fin 63 => actualChild node182 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node180) map000
        ⟨0, by decide⟩ edgeCoordinates182_000
        (hMaps ⟨0, by decide⟩) edge182_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node178) map000
        ⟨1, by decide⟩ edgeCoordinates182_001
        (hMaps ⟨0, by decide⟩) edge182_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node178) map082
        ⟨2, by decide⟩ edgeCoordinates182_002
        (hMaps ⟨82, by decide⟩) edge182_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node176) map000
        ⟨3, by decide⟩ edgeCoordinates182_003
        (hMaps ⟨0, by decide⟩) edge182_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node176) map021
        ⟨4, by decide⟩ edgeCoordinates182_004
        (hMaps ⟨21, by decide⟩) edge182_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node181) map178
        ⟨5, by decide⟩ edgeCoordinates182_005
        (hMaps ⟨178, by decide⟩) edge182_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node181) map000
        ⟨6, by decide⟩ edgeCoordinates182_006
        (hMaps ⟨0, by decide⟩) edge182_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node172) map000
        ⟨7, by decide⟩ edgeCoordinates182_007
        (hMaps ⟨0, by decide⟩) edge182_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node172) map119
        ⟨8, by decide⟩ edgeCoordinates182_008
        (hMaps ⟨119, by decide⟩) edge182_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node172) map006
        ⟨9, by decide⟩ edgeCoordinates182_009
        (hMaps ⟨6, by decide⟩) edge182_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node172) map242
        ⟨10, by decide⟩ edgeCoordinates182_010
        (hMaps ⟨242, by decide⟩) edge182_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node172) map147
        ⟨11, by decide⟩ edgeCoordinates182_011
        (hMaps ⟨147, by decide⟩) edge182_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node172) map047
        ⟨12, by decide⟩ edgeCoordinates182_012
        (hMaps ⟨47, by decide⟩) edge182_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node172) map208
        ⟨13, by decide⟩ edgeCoordinates182_013
        (hMaps ⟨208, by decide⟩) edge182_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node172) map003
        ⟨14, by decide⟩ edgeCoordinates182_014
        (hMaps ⟨3, by decide⟩) edge182_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map000
        ⟨15, by decide⟩ edgeCoordinates182_015
        (hMaps ⟨0, by decide⟩) edge182_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map116
        ⟨16, by decide⟩ edgeCoordinates182_016
        (hMaps ⟨116, by decide⟩) edge182_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map114
        ⟨17, by decide⟩ edgeCoordinates182_017
        (hMaps ⟨114, by decide⟩) edge182_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map376
        ⟨18, by decide⟩ edgeCoordinates182_018
        (hMaps ⟨376, by decide⟩) edge182_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map119
        ⟨19, by decide⟩ edgeCoordinates182_019
        (hMaps ⟨119, by decide⟩) edge182_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map411
        ⟨20, by decide⟩ edgeCoordinates182_020
        (hMaps ⟨411, by decide⟩) edge182_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map120
        ⟨21, by decide⟩ edgeCoordinates182_021
        (hMaps ⟨120, by decide⟩) edge182_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map412
        ⟨22, by decide⟩ edgeCoordinates182_022
        (hMaps ⟨412, by decide⟩) edge182_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map131
        ⟨23, by decide⟩ edgeCoordinates182_023
        (hMaps ⟨131, by decide⟩) edge182_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map154
        ⟨24, by decide⟩ edgeCoordinates182_024
        (hMaps ⟨154, by decide⟩) edge182_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map006
        ⟨25, by decide⟩ edgeCoordinates182_025
        (hMaps ⟨6, by decide⟩) edge182_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map129
        ⟨26, by decide⟩ edgeCoordinates182_026
        (hMaps ⟨129, by decide⟩) edge182_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map317
        ⟨27, by decide⟩ edgeCoordinates182_027
        (hMaps ⟨317, by decide⟩) edge182_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map413
        ⟨28, by decide⟩ edgeCoordinates182_028
        (hMaps ⟨413, by decide⟩) edge182_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map147
        ⟨29, by decide⟩ edgeCoordinates182_029
        (hMaps ⟨147, by decide⟩) edge182_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node136) map150
        ⟨30, by decide⟩ edgeCoordinates182_030
        (hMaps ⟨150, by decide⟩) edge182_030_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node077) map000
        ⟨31, by decide⟩ edgeCoordinates182_031
        (hMaps ⟨0, by decide⟩) edge182_031_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node077) map290
        ⟨32, by decide⟩ edgeCoordinates182_032
        (hMaps ⟨290, by decide⟩) edge182_032_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node077) map116
        ⟨33, by decide⟩ edgeCoordinates182_033
        (hMaps ⟨116, by decide⟩) edge182_033_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node077) map377
        ⟨34, by decide⟩ edgeCoordinates182_034
        (hMaps ⟨377, by decide⟩) edge182_034_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node077) map006
        ⟨35, by decide⟩ edgeCoordinates182_035
        (hMaps ⟨6, by decide⟩) edge182_035_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node077) map293
        ⟨36, by decide⟩ edgeCoordinates182_036
        (hMaps ⟨293, by decide⟩) edge182_036_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node077) map129
        ⟨37, by decide⟩ edgeCoordinates182_037
        (hMaps ⟨129, by decide⟩) edge182_037_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node077) map147
        ⟨38, by decide⟩ edgeCoordinates182_038
        (hMaps ⟨147, by decide⟩) edge182_038_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node111) map312
        ⟨39, by decide⟩ edgeCoordinates182_039
        (hMaps ⟨312, by decide⟩) edge182_039_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node111) map414
        ⟨40, by decide⟩ edgeCoordinates182_040
        (hMaps ⟨414, by decide⟩) edge182_040_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node111) map309
        ⟨41, by decide⟩ edgeCoordinates182_041
        (hMaps ⟨309, by decide⟩) edge182_041_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node111) map415
        ⟨42, by decide⟩ edgeCoordinates182_042
        (hMaps ⟨415, by decide⟩) edge182_042_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node111) map164
        ⟨43, by decide⟩ edgeCoordinates182_043
        (hMaps ⟨164, by decide⟩) edge182_043_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node111) map049
        ⟨44, by decide⟩ edgeCoordinates182_044
        (hMaps ⟨49, by decide⟩) edge182_044_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node111) map217
        ⟨45, by decide⟩ edgeCoordinates182_045
        (hMaps ⟨217, by decide⟩) edge182_045_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node111) map271
        ⟨46, by decide⟩ edgeCoordinates182_046
        (hMaps ⟨271, by decide⟩) edge182_046_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map002
        ⟨47, by decide⟩ edgeCoordinates182_047
        (hMaps ⟨2, by decide⟩) edge182_047_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map374
        ⟨48, by decide⟩ edgeCoordinates182_048
        (hMaps ⟨374, by decide⟩) edge182_048_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map402
        ⟨49, by decide⟩ edgeCoordinates182_049
        (hMaps ⟨402, by decide⟩) edge182_049_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map403
        ⟨50, by decide⟩ edgeCoordinates182_050
        (hMaps ⟨403, by decide⟩) edge182_050_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map416
        ⟨51, by decide⟩ edgeCoordinates182_051
        (hMaps ⟨416, by decide⟩) edge182_051_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map417
        ⟨52, by decide⟩ edgeCoordinates182_052
        (hMaps ⟨417, by decide⟩) edge182_052_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map418
        ⟨53, by decide⟩ edgeCoordinates182_053
        (hMaps ⟨418, by decide⟩) edge182_053_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map419
        ⟨54, by decide⟩ edgeCoordinates182_054
        (hMaps ⟨419, by decide⟩) edge182_054_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map214
        ⟨55, by decide⟩ edgeCoordinates182_055
        (hMaps ⟨214, by decide⟩) edge182_055_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map420
        ⟨56, by decide⟩ edgeCoordinates182_056
        (hMaps ⟨420, by decide⟩) edge182_056_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map421
        ⟨57, by decide⟩ edgeCoordinates182_057
        (hMaps ⟨421, by decide⟩) edge182_057_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map019
        ⟨58, by decide⟩ edgeCoordinates182_058
        (hMaps ⟨19, by decide⟩) edge182_058_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map311
        ⟨59, by decide⟩ edgeCoordinates182_059
        (hMaps ⟨311, by decide⟩) edge182_059_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map422
        ⟨60, by decide⟩ edgeCoordinates182_060
        (hMaps ⟨422, by decide⟩) edge182_060_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map062
        ⟨61, by decide⟩ edgeCoordinates182_061
        (hMaps ⟨62, by decide⟩) edge182_061_valid⟩
    · exact ⟨coverOfEquations (decodedNode node182) (decodedNode node106) map299
        ⟨62, by decide⟩ edgeCoordinates182_062
        (hMaps ⟨299, by decide⟩) edge182_062_valid⟩
  · decide
#print axioms node182_rule

theorem node183_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨183, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨183, by decide⟩
    (fun m : Fin 7 => actualChild node183 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node183) (decodedNode node164) map000
        ⟨0, by decide⟩ edgeCoordinates183_000
        (hMaps ⟨0, by decide⟩) edge183_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node183) (decodedNode node137) map000
        ⟨1, by decide⟩ edgeCoordinates183_001
        (hMaps ⟨0, by decide⟩) edge183_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node183) (decodedNode node137) map003
        ⟨2, by decide⟩ edgeCoordinates183_002
        (hMaps ⟨3, by decide⟩) edge183_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node183) (decodedNode node078) map000
        ⟨3, by decide⟩ edgeCoordinates183_003
        (hMaps ⟨0, by decide⟩) edge183_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node183) (decodedNode node078) map021
        ⟨4, by decide⟩ edgeCoordinates183_004
        (hMaps ⟨21, by decide⟩) edge183_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node183) (decodedNode node078) map002
        ⟨5, by decide⟩ edgeCoordinates183_005
        (hMaps ⟨2, by decide⟩) edge183_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node183) (decodedNode node078) map003
        ⟨6, by decide⟩ edgeCoordinates183_006
        (hMaps ⟨3, by decide⟩) edge183_006_valid⟩
  · decide
#print axioms node183_rule

theorem node184_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨184, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨184, by decide⟩
    (fun m : Fin 15 => actualChild node184 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node183) map000
        ⟨0, by decide⟩ edgeCoordinates184_000
        (hMaps ⟨0, by decide⟩) edge184_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node165) map000
        ⟨1, by decide⟩ edgeCoordinates184_001
        (hMaps ⟨0, by decide⟩) edge184_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node165) map039
        ⟨2, by decide⟩ edgeCoordinates184_002
        (hMaps ⟨39, by decide⟩) edge184_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node138) map000
        ⟨3, by decide⟩ edgeCoordinates184_003
        (hMaps ⟨0, by decide⟩) edge184_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node138) map116
        ⟨4, by decide⟩ edgeCoordinates184_004
        (hMaps ⟨116, by decide⟩) edge184_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node140) map378
        ⟨5, by decide⟩ edgeCoordinates184_005
        (hMaps ⟨378, by decide⟩) edge184_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node140) map375
        ⟨6, by decide⟩ edgeCoordinates184_006
        (hMaps ⟨375, by decide⟩) edge184_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node079) map000
        ⟨7, by decide⟩ edgeCoordinates184_007
        (hMaps ⟨0, by decide⟩) edge184_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node079) map290
        ⟨8, by decide⟩ edgeCoordinates184_008
        (hMaps ⟨290, by decide⟩) edge184_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node083) map130
        ⟨9, by decide⟩ edgeCoordinates184_009
        (hMaps ⟨130, by decide⟩) edge184_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node083) map021
        ⟨10, by decide⟩ edgeCoordinates184_010
        (hMaps ⟨21, by decide⟩) edge184_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node079) map002
        ⟨11, by decide⟩ edgeCoordinates184_011
        (hMaps ⟨2, by decide⟩) edge184_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node079) map374
        ⟨12, by decide⟩ edgeCoordinates184_012
        (hMaps ⟨374, by decide⟩) edge184_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node083) map112
        ⟨13, by decide⟩ edgeCoordinates184_013
        (hMaps ⟨112, by decide⟩) edge184_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node184) (decodedNode node083) map029
        ⟨14, by decide⟩ edgeCoordinates184_014
        (hMaps ⟨29, by decide⟩) edge184_014_valid⟩
  · decide
#print axioms node184_rule

theorem node185_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨185, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨185, by decide⟩
    (fun m : Fin 15 => actualChild node185 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node183) map000
        ⟨0, by decide⟩ edgeCoordinates185_000
        (hMaps ⟨0, by decide⟩) edge185_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node166) map000
        ⟨1, by decide⟩ edgeCoordinates185_001
        (hMaps ⟨0, by decide⟩) edge185_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node166) map038
        ⟨2, by decide⟩ edgeCoordinates185_002
        (hMaps ⟨38, by decide⟩) edge185_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node139) map000
        ⟨3, by decide⟩ edgeCoordinates185_003
        (hMaps ⟨0, by decide⟩) edge185_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node139) map039
        ⟨4, by decide⟩ edgeCoordinates185_004
        (hMaps ⟨39, by decide⟩) edge185_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node139) map134
        ⟨5, by decide⟩ edgeCoordinates185_005
        (hMaps ⟨134, by decide⟩) edge185_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node139) map082
        ⟨6, by decide⟩ edgeCoordinates185_006
        (hMaps ⟨82, by decide⟩) edge185_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node080) map000
        ⟨7, by decide⟩ edgeCoordinates185_007
        (hMaps ⟨0, by decide⟩) edge185_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node080) map116
        ⟨8, by decide⟩ edgeCoordinates185_008
        (hMaps ⟨116, by decide⟩) edge185_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node080) map301
        ⟨9, by decide⟩ edgeCoordinates185_009
        (hMaps ⟨301, by decide⟩) edge185_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node080) map082
        ⟨10, by decide⟩ edgeCoordinates185_010
        (hMaps ⟨82, by decide⟩) edge185_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node085) map002
        ⟨11, by decide⟩ edgeCoordinates185_011
        (hMaps ⟨2, by decide⟩) edge185_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node085) map375
        ⟨12, by decide⟩ edgeCoordinates185_012
        (hMaps ⟨375, by decide⟩) edge185_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node085) map404
        ⟨13, by decide⟩ edgeCoordinates185_013
        (hMaps ⟨404, by decide⟩) edge185_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node185) (decodedNode node085) map047
        ⟨14, by decide⟩ edgeCoordinates185_014
        (hMaps ⟨47, by decide⟩) edge185_014_valid⟩
  · decide
#print axioms node185_rule

theorem node186_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨186, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨186, by decide⟩
    (fun m : Fin 31 => actualChild node186 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node185) map000
        ⟨0, by decide⟩ edgeCoordinates186_000
        (hMaps ⟨0, by decide⟩) edge186_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node184) map000
        ⟨1, by decide⟩ edgeCoordinates186_001
        (hMaps ⟨0, by decide⟩) edge186_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node184) map003
        ⟨2, by decide⟩ edgeCoordinates186_002
        (hMaps ⟨3, by decide⟩) edge186_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node167) map000
        ⟨3, by decide⟩ edgeCoordinates186_003
        (hMaps ⟨0, by decide⟩) edge186_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node167) map039
        ⟨4, by decide⟩ edgeCoordinates186_004
        (hMaps ⟨39, by decide⟩) edge186_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node167) map027
        ⟨5, by decide⟩ edgeCoordinates186_005
        (hMaps ⟨27, by decide⟩) edge186_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node167) map167
        ⟨6, by decide⟩ edgeCoordinates186_006
        (hMaps ⟨167, by decide⟩) edge186_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node141) map000
        ⟨7, by decide⟩ edgeCoordinates186_007
        (hMaps ⟨0, by decide⟩) edge186_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node141) map116
        ⟨8, by decide⟩ edgeCoordinates186_008
        (hMaps ⟨116, by decide⟩) edge186_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node141) map039
        ⟨9, by decide⟩ edgeCoordinates186_009
        (hMaps ⟨39, by decide⟩) edge186_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node141) map332
        ⟨10, by decide⟩ edgeCoordinates186_010
        (hMaps ⟨332, by decide⟩) edge186_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node141) map165
        ⟨11, by decide⟩ edgeCoordinates186_011
        (hMaps ⟨165, by decide⟩) edge186_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node141) map423
        ⟨12, by decide⟩ edgeCoordinates186_012
        (hMaps ⟨423, by decide⟩) edge186_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node141) map169
        ⟨13, by decide⟩ edgeCoordinates186_013
        (hMaps ⟨169, by decide⟩) edge186_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node141) map424
        ⟨14, by decide⟩ edgeCoordinates186_014
        (hMaps ⟨424, by decide⟩) edge186_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node081) map000
        ⟨15, by decide⟩ edgeCoordinates186_015
        (hMaps ⟨0, by decide⟩) edge186_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node081) map290
        ⟨16, by decide⟩ edgeCoordinates186_016
        (hMaps ⟨290, by decide⟩) edge186_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node081) map116
        ⟨17, by decide⟩ edgeCoordinates186_017
        (hMaps ⟨116, by decide⟩) edge186_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node081) map377
        ⟨18, by decide⟩ edgeCoordinates186_018
        (hMaps ⟨377, by decide⟩) edge186_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node089) map007
        ⟨19, by decide⟩ edgeCoordinates186_019
        (hMaps ⟨7, by decide⟩) edge186_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node089) map301
        ⟨20, by decide⟩ edgeCoordinates186_020
        (hMaps ⟨301, by decide⟩) edge186_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node089) map284
        ⟨21, by decide⟩ edgeCoordinates186_021
        (hMaps ⟨284, by decide⟩) edge186_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node089) map147
        ⟨22, by decide⟩ edgeCoordinates186_022
        (hMaps ⟨147, by decide⟩) edge186_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node087) map378
        ⟨23, by decide⟩ edgeCoordinates186_023
        (hMaps ⟨378, by decide⟩) edge186_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node087) map302
        ⟨24, by decide⟩ edgeCoordinates186_024
        (hMaps ⟨302, by decide⟩) edge186_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node087) map375
        ⟨25, by decide⟩ edgeCoordinates186_025
        (hMaps ⟨375, by decide⟩) edge186_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node087) map425
        ⟨26, by decide⟩ edgeCoordinates186_026
        (hMaps ⟨425, by decide⟩) edge186_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node087) map326
        ⟨27, by decide⟩ edgeCoordinates186_027
        (hMaps ⟨326, by decide⟩) edge186_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node087) map295
        ⟨28, by decide⟩ edgeCoordinates186_028
        (hMaps ⟨295, by decide⟩) edge186_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node087) map381
        ⟨29, by decide⟩ edgeCoordinates186_029
        (hMaps ⟨381, by decide⟩) edge186_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node186) (decodedNode node087) map386
        ⟨30, by decide⟩ edgeCoordinates186_030
        (hMaps ⟨386, by decide⟩) edge186_030_valid⟩
  · decide
#print axioms node186_rule

theorem node187_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨187, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨187, by decide⟩
    (fun m : Fin 15 => actualChild node187 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node183) map000
        ⟨0, by decide⟩ edgeCoordinates187_000
        (hMaps ⟨0, by decide⟩) edge187_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node168) map000
        ⟨1, by decide⟩ edgeCoordinates187_001
        (hMaps ⟨0, by decide⟩) edge187_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node168) map021
        ⟨2, by decide⟩ edgeCoordinates187_002
        (hMaps ⟨21, by decide⟩) edge187_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node142) map000
        ⟨3, by decide⟩ edgeCoordinates187_003
        (hMaps ⟨0, by decide⟩) edge187_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node142) map038
        ⟨4, by decide⟩ edgeCoordinates187_004
        (hMaps ⟨38, by decide⟩) edge187_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node152) map375
        ⟨5, by decide⟩ edgeCoordinates187_005
        (hMaps ⟨375, by decide⟩) edge187_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node152) map003
        ⟨6, by decide⟩ edgeCoordinates187_006
        (hMaps ⟨3, by decide⟩) edge187_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node082) map000
        ⟨7, by decide⟩ edgeCoordinates187_007
        (hMaps ⟨0, by decide⟩) edge187_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node082) map039
        ⟨8, by decide⟩ edgeCoordinates187_008
        (hMaps ⟨39, by decide⟩) edge187_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node082) map130
        ⟨9, by decide⟩ edgeCoordinates187_009
        (hMaps ⟨130, by decide⟩) edge187_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node082) map021
        ⟨10, by decide⟩ edgeCoordinates187_010
        (hMaps ⟨21, by decide⟩) edge187_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node082) map002
        ⟨11, by decide⟩ edgeCoordinates187_011
        (hMaps ⟨2, by decide⟩) edge187_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node082) map398
        ⟨12, by decide⟩ edgeCoordinates187_012
        (hMaps ⟨398, by decide⟩) edge187_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node082) map029
        ⟨13, by decide⟩ edgeCoordinates187_013
        (hMaps ⟨29, by decide⟩) edge187_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node187) (decodedNode node082) map072
        ⟨14, by decide⟩ edgeCoordinates187_014
        (hMaps ⟨72, by decide⟩) edge187_014_valid⟩
  · decide
#print axioms node187_rule

theorem node188_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨188, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨188, by decide⟩
    (fun m : Fin 31 => actualChild node188 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node187) map000
        ⟨0, by decide⟩ edgeCoordinates188_000
        (hMaps ⟨0, by decide⟩) edge188_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node184) map000
        ⟨1, by decide⟩ edgeCoordinates188_001
        (hMaps ⟨0, by decide⟩) edge188_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node184) map021
        ⟨2, by decide⟩ edgeCoordinates188_002
        (hMaps ⟨21, by decide⟩) edge188_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node169) map000
        ⟨3, by decide⟩ edgeCoordinates188_003
        (hMaps ⟨0, by decide⟩) edge188_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node169) map039
        ⟨4, by decide⟩ edgeCoordinates188_004
        (hMaps ⟨39, by decide⟩) edge188_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node169) map002
        ⟨5, by decide⟩ edgeCoordinates188_005
        (hMaps ⟨2, by decide⟩) edge188_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node169) map021
        ⟨6, by decide⟩ edgeCoordinates188_006
        (hMaps ⟨21, by decide⟩) edge188_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node143) map000
        ⟨7, by decide⟩ edgeCoordinates188_007
        (hMaps ⟨0, by decide⟩) edge188_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node143) map116
        ⟨8, by decide⟩ edgeCoordinates188_008
        (hMaps ⟨116, by decide⟩) edge188_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node157) map038
        ⟨9, by decide⟩ edgeCoordinates188_009
        (hMaps ⟨38, by decide⟩) edge188_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node157) map217
        ⟨10, by decide⟩ edgeCoordinates188_010
        (hMaps ⟨217, by decide⟩) edge188_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node156) map170
        ⟨11, by decide⟩ edgeCoordinates188_011
        (hMaps ⟨170, by decide⟩) edge188_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node156) map404
        ⟨12, by decide⟩ edgeCoordinates188_012
        (hMaps ⟨404, by decide⟩) edge188_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node156) map147
        ⟨13, by decide⟩ edgeCoordinates188_013
        (hMaps ⟨147, by decide⟩) edge188_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node156) map207
        ⟨14, by decide⟩ edgeCoordinates188_014
        (hMaps ⟨207, by decide⟩) edge188_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map000
        ⟨15, by decide⟩ edgeCoordinates188_015
        (hMaps ⟨0, by decide⟩) edge188_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map290
        ⟨16, by decide⟩ edgeCoordinates188_016
        (hMaps ⟨290, by decide⟩) edge188_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map039
        ⟨17, by decide⟩ edgeCoordinates188_017
        (hMaps ⟨39, by decide⟩) edge188_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map328
        ⟨18, by decide⟩ edgeCoordinates188_018
        (hMaps ⟨328, by decide⟩) edge188_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map130
        ⟨19, by decide⟩ edgeCoordinates188_019
        (hMaps ⟨130, by decide⟩) edge188_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map301
        ⟨20, by decide⟩ edgeCoordinates188_020
        (hMaps ⟨301, by decide⟩) edge188_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map329
        ⟨21, by decide⟩ edgeCoordinates188_021
        (hMaps ⟨329, by decide⟩) edge188_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map021
        ⟨22, by decide⟩ edgeCoordinates188_022
        (hMaps ⟨21, by decide⟩) edge188_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map002
        ⟨23, by decide⟩ edgeCoordinates188_023
        (hMaps ⟨2, by decide⟩) edge188_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map374
        ⟨24, by decide⟩ edgeCoordinates188_024
        (hMaps ⟨374, by decide⟩) edge188_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map398
        ⟨25, by decide⟩ edgeCoordinates188_025
        (hMaps ⟨398, by decide⟩) edge188_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map360
        ⟨26, by decide⟩ edgeCoordinates188_026
        (hMaps ⟨360, by decide⟩) edge188_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map353
        ⟨27, by decide⟩ edgeCoordinates188_027
        (hMaps ⟨353, by decide⟩) edge188_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map029
        ⟨28, by decide⟩ edgeCoordinates188_028
        (hMaps ⟨29, by decide⟩) edge188_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map112
        ⟨29, by decide⟩ edgeCoordinates188_029
        (hMaps ⟨112, by decide⟩) edge188_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node188) (decodedNode node084) map072
        ⟨30, by decide⟩ edgeCoordinates188_030
        (hMaps ⟨72, by decide⟩) edge188_030_valid⟩
  · decide
#print axioms node188_rule

theorem node189_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨189, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨189, by decide⟩
    (fun m : Fin 31 => actualChild node189 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node187) map000
        ⟨0, by decide⟩ edgeCoordinates189_000
        (hMaps ⟨0, by decide⟩) edge189_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node185) map000
        ⟨1, by decide⟩ edgeCoordinates189_001
        (hMaps ⟨0, by decide⟩) edge189_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node185) map003
        ⟨2, by decide⟩ edgeCoordinates189_002
        (hMaps ⟨3, by decide⟩) edge189_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node170) map000
        ⟨3, by decide⟩ edgeCoordinates189_003
        (hMaps ⟨0, by decide⟩) edge189_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node170) map038
        ⟨4, by decide⟩ edgeCoordinates189_004
        (hMaps ⟨38, by decide⟩) edge189_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node170) map301
        ⟨5, by decide⟩ edgeCoordinates189_005
        (hMaps ⟨301, by decide⟩) edge189_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node170) map002
        ⟨6, by decide⟩ edgeCoordinates189_006
        (hMaps ⟨2, by decide⟩) edge189_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node144) map000
        ⟨7, by decide⟩ edgeCoordinates189_007
        (hMaps ⟨0, by decide⟩) edge189_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node144) map039
        ⟨8, by decide⟩ edgeCoordinates189_008
        (hMaps ⟨39, by decide⟩) edge189_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node144) map038
        ⟨9, by decide⟩ edgeCoordinates189_009
        (hMaps ⟨38, by decide⟩) edge189_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node144) map211
        ⟨10, by decide⟩ edgeCoordinates189_010
        (hMaps ⟨211, by decide⟩) edge189_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node155) map004
        ⟨11, by decide⟩ edgeCoordinates189_011
        (hMaps ⟨4, by decide⟩) edge189_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node155) map375
        ⟨12, by decide⟩ edgeCoordinates189_012
        (hMaps ⟨375, by decide⟩) edge189_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node155) map207
        ⟨13, by decide⟩ edgeCoordinates189_013
        (hMaps ⟨207, by decide⟩) edge189_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node155) map047
        ⟨14, by decide⟩ edgeCoordinates189_014
        (hMaps ⟨47, by decide⟩) edge189_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map000
        ⟨15, by decide⟩ edgeCoordinates189_015
        (hMaps ⟨0, by decide⟩) edge189_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map116
        ⟨16, by decide⟩ edgeCoordinates189_016
        (hMaps ⟨116, by decide⟩) edge189_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map039
        ⟨17, by decide⟩ edgeCoordinates189_017
        (hMaps ⟨39, by decide⟩) edge189_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map332
        ⟨18, by decide⟩ edgeCoordinates189_018
        (hMaps ⟨332, by decide⟩) edge189_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map301
        ⟨19, by decide⟩ edgeCoordinates189_019
        (hMaps ⟨301, by decide⟩) edge189_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map333
        ⟨20, by decide⟩ edgeCoordinates189_020
        (hMaps ⟨333, by decide⟩) edge189_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map272
        ⟨21, by decide⟩ edgeCoordinates189_021
        (hMaps ⟨272, by decide⟩) edge189_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map151
        ⟨22, by decide⟩ edgeCoordinates189_022
        (hMaps ⟨151, by decide⟩) edge189_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map002
        ⟨23, by decide⟩ edgeCoordinates189_023
        (hMaps ⟨2, by decide⟩) edge189_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map402
        ⟨24, by decide⟩ edgeCoordinates189_024
        (hMaps ⟨402, by decide⟩) edge189_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map025
        ⟨25, by decide⟩ edgeCoordinates189_025
        (hMaps ⟨25, by decide⟩) edge189_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map398
        ⟨26, by decide⟩ edgeCoordinates189_026
        (hMaps ⟨398, by decide⟩) edge189_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map326
        ⟨27, by decide⟩ edgeCoordinates189_027
        (hMaps ⟨326, by decide⟩) edge189_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map382
        ⟨28, by decide⟩ edgeCoordinates189_028
        (hMaps ⟨382, by decide⟩) edge189_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map295
        ⟨29, by decide⟩ edgeCoordinates189_029
        (hMaps ⟨295, by decide⟩) edge189_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node189) (decodedNode node086) map386
        ⟨30, by decide⟩ edgeCoordinates189_030
        (hMaps ⟨386, by decide⟩) edge189_030_valid⟩
  · decide
#print axioms node189_rule

theorem node190_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨190, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨190, by decide⟩
    (fun m : Fin 31 => actualChild node190 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node187) map000
        ⟨0, by decide⟩ edgeCoordinates190_000
        (hMaps ⟨0, by decide⟩) edge190_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node184) map003
        ⟨1, by decide⟩ edgeCoordinates190_001
        (hMaps ⟨3, by decide⟩) edge190_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node184) map082
        ⟨2, by decide⟩ edgeCoordinates190_002
        (hMaps ⟨82, by decide⟩) edge190_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node171) map000
        ⟨3, by decide⟩ edgeCoordinates190_003
        (hMaps ⟨0, by decide⟩) edge190_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node171) map039
        ⟨4, by decide⟩ edgeCoordinates190_004
        (hMaps ⟨39, by decide⟩) edge190_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node171) map217
        ⟨5, by decide⟩ edgeCoordinates190_005
        (hMaps ⟨217, by decide⟩) edge190_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node171) map002
        ⟨6, by decide⟩ edgeCoordinates190_006
        (hMaps ⟨2, by decide⟩) edge190_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node145) map000
        ⟨7, by decide⟩ edgeCoordinates190_007
        (hMaps ⟨0, by decide⟩) edge190_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node145) map039
        ⟨8, by decide⟩ edgeCoordinates190_008
        (hMaps ⟨39, by decide⟩) edge190_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node145) map217
        ⟨9, by decide⟩ edgeCoordinates190_009
        (hMaps ⟨217, by decide⟩) edge190_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node145) map223
        ⟨10, by decide⟩ edgeCoordinates190_010
        (hMaps ⟨223, by decide⟩) edge190_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node154) map375
        ⟨11, by decide⟩ edgeCoordinates190_011
        (hMaps ⟨375, by decide⟩) edge190_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node154) map302
        ⟨12, by decide⟩ edgeCoordinates190_012
        (hMaps ⟨302, by decide⟩) edge190_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node154) map047
        ⟨13, by decide⟩ edgeCoordinates190_013
        (hMaps ⟨47, by decide⟩) edge190_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node154) map164
        ⟨14, by decide⟩ edgeCoordinates190_014
        (hMaps ⟨164, by decide⟩) edge190_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map000
        ⟨15, by decide⟩ edgeCoordinates190_015
        (hMaps ⟨0, by decide⟩) edge190_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map116
        ⟨16, by decide⟩ edgeCoordinates190_016
        (hMaps ⟨116, by decide⟩) edge190_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map039
        ⟨17, by decide⟩ edgeCoordinates190_017
        (hMaps ⟨39, by decide⟩) edge190_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map332
        ⟨18, by decide⟩ edgeCoordinates190_018
        (hMaps ⟨332, by decide⟩) edge190_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map007
        ⟨19, by decide⟩ edgeCoordinates190_019
        (hMaps ⟨7, by decide⟩) edge190_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map301
        ⟨20, by decide⟩ edgeCoordinates190_020
        (hMaps ⟨301, by decide⟩) edge190_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map181
        ⟨21, by decide⟩ edgeCoordinates190_021
        (hMaps ⟨181, by decide⟩) edge190_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map217
        ⟨22, by decide⟩ edgeCoordinates190_022
        (hMaps ⟨217, by decide⟩) edge190_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map002
        ⟨23, by decide⟩ edgeCoordinates190_023
        (hMaps ⟨2, by decide⟩) edge190_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map402
        ⟨24, by decide⟩ edgeCoordinates190_024
        (hMaps ⟨402, by decide⟩) edge190_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map426
        ⟨25, by decide⟩ edgeCoordinates190_025
        (hMaps ⟨426, by decide⟩) edge190_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map398
        ⟨26, by decide⟩ edgeCoordinates190_026
        (hMaps ⟨398, by decide⟩) edge190_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map382
        ⟨27, by decide⟩ edgeCoordinates190_027
        (hMaps ⟨382, by decide⟩) edge190_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map242
        ⟨28, by decide⟩ edgeCoordinates190_028
        (hMaps ⟨242, by decide⟩) edge190_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map427
        ⟨29, by decide⟩ edgeCoordinates190_029
        (hMaps ⟨427, by decide⟩) edge190_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node190) (decodedNode node088) map295
        ⟨30, by decide⟩ edgeCoordinates190_030
        (hMaps ⟨295, by decide⟩) edge190_030_valid⟩
  · decide
#print axioms node190_rule

theorem node191_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨191, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨191, by decide⟩
    (fun m : Fin 63 => actualChild node191 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node189) map000
        ⟨0, by decide⟩ edgeCoordinates191_000
        (hMaps ⟨0, by decide⟩) edge191_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node188) map000
        ⟨1, by decide⟩ edgeCoordinates191_001
        (hMaps ⟨0, by decide⟩) edge191_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node190) map000
        ⟨2, by decide⟩ edgeCoordinates191_002
        (hMaps ⟨0, by decide⟩) edge191_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node186) map000
        ⟨3, by decide⟩ edgeCoordinates191_003
        (hMaps ⟨0, by decide⟩) edge191_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node186) map082
        ⟨4, by decide⟩ edgeCoordinates191_004
        (hMaps ⟨82, by decide⟩) edge191_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node186) map002
        ⟨5, by decide⟩ edgeCoordinates191_005
        (hMaps ⟨2, by decide⟩) edge191_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node186) map003
        ⟨6, by decide⟩ edgeCoordinates191_006
        (hMaps ⟨3, by decide⟩) edge191_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node172) map000
        ⟨7, by decide⟩ edgeCoordinates191_007
        (hMaps ⟨0, by decide⟩) edge191_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node172) map039
        ⟨8, by decide⟩ edgeCoordinates191_008
        (hMaps ⟨39, by decide⟩) edge191_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node172) map027
        ⟨9, by decide⟩ edgeCoordinates191_009
        (hMaps ⟨27, by decide⟩) edge191_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node172) map167
        ⟨10, by decide⟩ edgeCoordinates191_010
        (hMaps ⟨167, by decide⟩) edge191_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node172) map030
        ⟨11, by decide⟩ edgeCoordinates191_011
        (hMaps ⟨30, by decide⟩) edge191_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node172) map301
        ⟨12, by decide⟩ edgeCoordinates191_012
        (hMaps ⟨301, by decide⟩) edge191_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node172) map002
        ⟨13, by decide⟩ edgeCoordinates191_013
        (hMaps ⟨2, by decide⟩) edge191_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node172) map398
        ⟨14, by decide⟩ edgeCoordinates191_014
        (hMaps ⟨398, by decide⟩) edge191_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node146) map000
        ⟨15, by decide⟩ edgeCoordinates191_015
        (hMaps ⟨0, by decide⟩) edge191_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node146) map116
        ⟨16, by decide⟩ edgeCoordinates191_016
        (hMaps ⟨116, by decide⟩) edge191_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node146) map039
        ⟨17, by decide⟩ edgeCoordinates191_017
        (hMaps ⟨39, by decide⟩) edge191_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node146) map332
        ⟨18, by decide⟩ edgeCoordinates191_018
        (hMaps ⟨332, by decide⟩) edge191_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node161) map089
        ⟨19, by decide⟩ edgeCoordinates191_019
        (hMaps ⟨89, by decide⟩) edge191_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node161) map141
        ⟨20, by decide⟩ edgeCoordinates191_020
        (hMaps ⟨141, by decide⟩) edge191_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node161) map223
        ⟨21, by decide⟩ edgeCoordinates191_021
        (hMaps ⟨223, by decide⟩) edge191_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node161) map217
        ⟨22, by decide⟩ edgeCoordinates191_022
        (hMaps ⟨217, by decide⟩) edge191_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node159) map004
        ⟨23, by decide⟩ edgeCoordinates191_023
        (hMaps ⟨4, by decide⟩) edge191_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node159) map297
        ⟨24, by decide⟩ edgeCoordinates191_024
        (hMaps ⟨297, by decide⟩) edge191_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node159) map176
        ⟨25, by decide⟩ edgeCoordinates191_025
        (hMaps ⟨176, by decide⟩) edge191_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node159) map404
        ⟨26, by decide⟩ edgeCoordinates191_026
        (hMaps ⟨404, by decide⟩) edge191_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node159) map428
        ⟨27, by decide⟩ edgeCoordinates191_027
        (hMaps ⟨428, by decide⟩) edge191_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node159) map207
        ⟨28, by decide⟩ edgeCoordinates191_028
        (hMaps ⟨207, by decide⟩) edge191_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node159) map070
        ⟨29, by decide⟩ edgeCoordinates191_029
        (hMaps ⟨70, by decide⟩) edge191_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node159) map390
        ⟨30, by decide⟩ edgeCoordinates191_030
        (hMaps ⟨390, by decide⟩) edge191_030_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map000
        ⟨31, by decide⟩ edgeCoordinates191_031
        (hMaps ⟨0, by decide⟩) edge191_031_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map290
        ⟨32, by decide⟩ edgeCoordinates191_032
        (hMaps ⟨290, by decide⟩) edge191_032_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map116
        ⟨33, by decide⟩ edgeCoordinates191_033
        (hMaps ⟨116, by decide⟩) edge191_033_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map377
        ⟨34, by decide⟩ edgeCoordinates191_034
        (hMaps ⟨377, by decide⟩) edge191_034_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map039
        ⟨35, by decide⟩ edgeCoordinates191_035
        (hMaps ⟨39, by decide⟩) edge191_035_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map328
        ⟨36, by decide⟩ edgeCoordinates191_036
        (hMaps ⟨328, by decide⟩) edge191_036_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map332
        ⟨37, by decide⟩ edgeCoordinates191_037
        (hMaps ⟨332, by decide⟩) edge191_037_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map179
        ⟨38, by decide⟩ edgeCoordinates191_038
        (hMaps ⟨179, by decide⟩) edge191_038_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map007
        ⟨39, by decide⟩ edgeCoordinates191_039
        (hMaps ⟨7, by decide⟩) edge191_039_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map301
        ⟨40, by decide⟩ edgeCoordinates191_040
        (hMaps ⟨301, by decide⟩) edge191_040_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map284
        ⟨41, by decide⟩ edgeCoordinates191_041
        (hMaps ⟨284, by decide⟩) edge191_041_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map333
        ⟨42, by decide⟩ edgeCoordinates191_042
        (hMaps ⟨333, by decide⟩) edge191_042_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map064
        ⟨43, by decide⟩ edgeCoordinates191_043
        (hMaps ⟨64, by decide⟩) edge191_043_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map318
        ⟨44, by decide⟩ edgeCoordinates191_044
        (hMaps ⟨318, by decide⟩) edge191_044_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map429
        ⟨45, by decide⟩ edgeCoordinates191_045
        (hMaps ⟨429, by decide⟩) edge191_045_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map331
        ⟨46, by decide⟩ edgeCoordinates191_046
        (hMaps ⟨331, by decide⟩) edge191_046_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map002
        ⟨47, by decide⟩ edgeCoordinates191_047
        (hMaps ⟨2, by decide⟩) edge191_047_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map374
        ⟨48, by decide⟩ edgeCoordinates191_048
        (hMaps ⟨374, by decide⟩) edge191_048_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map402
        ⟨49, by decide⟩ edgeCoordinates191_049
        (hMaps ⟨402, by decide⟩) edge191_049_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map403
        ⟨50, by decide⟩ edgeCoordinates191_050
        (hMaps ⟨403, by decide⟩) edge191_050_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map426
        ⟨51, by decide⟩ edgeCoordinates191_051
        (hMaps ⟨426, by decide⟩) edge191_051_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map360
        ⟨52, by decide⟩ edgeCoordinates191_052
        (hMaps ⟨360, by decide⟩) edge191_052_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map398
        ⟨53, by decide⟩ edgeCoordinates191_053
        (hMaps ⟨398, by decide⟩) edge191_053_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map430
        ⟨54, by decide⟩ edgeCoordinates191_054
        (hMaps ⟨430, by decide⟩) edge191_054_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map326
        ⟨55, by decide⟩ edgeCoordinates191_055
        (hMaps ⟨326, by decide⟩) edge191_055_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map393
        ⟨56, by decide⟩ edgeCoordinates191_056
        (hMaps ⟨393, by decide⟩) edge191_056_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map381
        ⟨57, by decide⟩ edgeCoordinates191_057
        (hMaps ⟨381, by decide⟩) edge191_057_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map382
        ⟨58, by decide⟩ edgeCoordinates191_058
        (hMaps ⟨382, by decide⟩) edge191_058_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map033
        ⟨59, by decide⟩ edgeCoordinates191_059
        (hMaps ⟨33, by decide⟩) edge191_059_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map295
        ⟨60, by decide⟩ edgeCoordinates191_060
        (hMaps ⟨295, by decide⟩) edge191_060_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map431
        ⟨61, by decide⟩ edgeCoordinates191_061
        (hMaps ⟨431, by decide⟩) edge191_061_valid⟩
    · exact ⟨coverOfEquations (decodedNode node191) (decodedNode node090) map386
        ⟨62, by decide⟩ edgeCoordinates191_062
        (hMaps ⟨386, by decide⟩) edge191_062_valid⟩
  · decide
#print axioms node191_rule

end
end TanukiT72.InternalRank16
