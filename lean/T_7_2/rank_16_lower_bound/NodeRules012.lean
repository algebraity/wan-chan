import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks012
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node192_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨192, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨192, by decide⟩
    (fun m : Fin 15 => actualChild node192 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node183) map000
        ⟨0, by decide⟩ edgeCoordinates192_000
        (hMaps ⟨0, by decide⟩) edge192_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node173) map000
        ⟨1, by decide⟩ edgeCoordinates192_001
        (hMaps ⟨0, by decide⟩) edge192_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node173) map003
        ⟨2, by decide⟩ edgeCoordinates192_002
        (hMaps ⟨3, by decide⟩) edge192_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node147) map000
        ⟨3, by decide⟩ edgeCoordinates192_003
        (hMaps ⟨0, by decide⟩) edge192_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node147) map021
        ⟨4, by decide⟩ edgeCoordinates192_004
        (hMaps ⟨21, by decide⟩) edge192_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node147) map375
        ⟨5, by decide⟩ edgeCoordinates192_005
        (hMaps ⟨375, by decide⟩) edge192_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node147) map003
        ⟨6, by decide⟩ edgeCoordinates192_006
        (hMaps ⟨3, by decide⟩) edge192_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node092) map000
        ⟨7, by decide⟩ edgeCoordinates192_007
        (hMaps ⟨0, by decide⟩) edge192_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node092) map038
        ⟨8, by decide⟩ edgeCoordinates192_008
        (hMaps ⟨38, by decide⟩) edge192_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node092) map021
        ⟨9, by decide⟩ edgeCoordinates192_009
        (hMaps ⟨21, by decide⟩) edge192_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node092) map082
        ⟨10, by decide⟩ edgeCoordinates192_010
        (hMaps ⟨82, by decide⟩) edge192_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node092) map002
        ⟨11, by decide⟩ edgeCoordinates192_011
        (hMaps ⟨2, by decide⟩) edge192_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node092) map209
        ⟨12, by decide⟩ edgeCoordinates192_012
        (hMaps ⟨209, by decide⟩) edge192_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node092) map170
        ⟨13, by decide⟩ edgeCoordinates192_013
        (hMaps ⟨170, by decide⟩) edge192_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node192) (decodedNode node092) map003
        ⟨14, by decide⟩ edgeCoordinates192_014
        (hMaps ⟨3, by decide⟩) edge192_014_valid⟩
  · decide
#print axioms node192_rule

theorem node193_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨193, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨193, by decide⟩
    (fun m : Fin 31 => actualChild node193 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node192) map000
        ⟨0, by decide⟩ edgeCoordinates193_000
        (hMaps ⟨0, by decide⟩) edge193_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node184) map000
        ⟨1, by decide⟩ edgeCoordinates193_001
        (hMaps ⟨0, by decide⟩) edge193_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node184) map038
        ⟨2, by decide⟩ edgeCoordinates193_002
        (hMaps ⟨38, by decide⟩) edge193_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node174) map000
        ⟨3, by decide⟩ edgeCoordinates193_003
        (hMaps ⟨0, by decide⟩) edge193_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node174) map039
        ⟨4, by decide⟩ edgeCoordinates193_004
        (hMaps ⟨39, by decide⟩) edge193_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node174) map002
        ⟨5, by decide⟩ edgeCoordinates193_005
        (hMaps ⟨2, by decide⟩) edge193_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node174) map398
        ⟨6, by decide⟩ edgeCoordinates193_006
        (hMaps ⟨398, by decide⟩) edge193_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node148) map000
        ⟨7, by decide⟩ edgeCoordinates193_007
        (hMaps ⟨0, by decide⟩) edge193_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node148) map116
        ⟨8, by decide⟩ edgeCoordinates193_008
        (hMaps ⟨116, by decide⟩) edge193_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node148) map002
        ⟨9, by decide⟩ edgeCoordinates193_009
        (hMaps ⟨2, by decide⟩) edge193_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node148) map402
        ⟨10, by decide⟩ edgeCoordinates193_010
        (hMaps ⟨402, by decide⟩) edge193_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node150) map004
        ⟨11, by decide⟩ edgeCoordinates193_011
        (hMaps ⟨4, by decide⟩) edge193_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node150) map375
        ⟨12, by decide⟩ edgeCoordinates193_012
        (hMaps ⟨375, by decide⟩) edge193_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node150) map048
        ⟨13, by decide⟩ edgeCoordinates193_013
        (hMaps ⟨48, by decide⟩) edge193_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node150) map432
        ⟨14, by decide⟩ edgeCoordinates193_014
        (hMaps ⟨432, by decide⟩) edge193_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node097) map000
        ⟨15, by decide⟩ edgeCoordinates193_015
        (hMaps ⟨0, by decide⟩) edge193_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node097) map290
        ⟨16, by decide⟩ edgeCoordinates193_016
        (hMaps ⟨290, by decide⟩) edge193_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node097) map027
        ⟨17, by decide⟩ edgeCoordinates193_017
        (hMaps ⟨27, by decide⟩) edge193_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node097) map038
        ⟨18, by decide⟩ edgeCoordinates193_018
        (hMaps ⟨38, by decide⟩) edge193_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node109) map130
        ⟨19, by decide⟩ edgeCoordinates193_019
        (hMaps ⟨130, by decide⟩) edge193_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node109) map021
        ⟨20, by decide⟩ edgeCoordinates193_020
        (hMaps ⟨21, by decide⟩) edge193_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node109) map217
        ⟨21, by decide⟩ edgeCoordinates193_021
        (hMaps ⟨217, by decide⟩) edge193_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node109) map271
        ⟨22, by decide⟩ edgeCoordinates193_022
        (hMaps ⟨271, by decide⟩) edge193_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node097) map002
        ⟨23, by decide⟩ edgeCoordinates193_023
        (hMaps ⟨2, by decide⟩) edge193_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node097) map374
        ⟨24, by decide⟩ edgeCoordinates193_024
        (hMaps ⟨374, by decide⟩) edge193_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node097) map062
        ⟨25, by decide⟩ edgeCoordinates193_025
        (hMaps ⟨62, by decide⟩) edge193_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node097) map209
        ⟨26, by decide⟩ edgeCoordinates193_026
        (hMaps ⟨209, by decide⟩) edge193_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node109) map242
        ⟨27, by decide⟩ edgeCoordinates193_027
        (hMaps ⟨242, by decide⟩) edge193_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node109) map427
        ⟨28, by decide⟩ edgeCoordinates193_028
        (hMaps ⟨427, by decide⟩) edge193_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node109) map112
        ⟨29, by decide⟩ edgeCoordinates193_029
        (hMaps ⟨112, by decide⟩) edge193_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node193) (decodedNode node109) map029
        ⟨30, by decide⟩ edgeCoordinates193_030
        (hMaps ⟨29, by decide⟩) edge193_030_valid⟩
  · decide
#print axioms node193_rule

theorem node194_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨194, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨194, by decide⟩
    (fun m : Fin 31 => actualChild node194 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node192) map000
        ⟨0, by decide⟩ edgeCoordinates194_000
        (hMaps ⟨0, by decide⟩) edge194_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node185) map000
        ⟨1, by decide⟩ edgeCoordinates194_001
        (hMaps ⟨0, by decide⟩) edge194_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node185) map021
        ⟨2, by decide⟩ edgeCoordinates194_002
        (hMaps ⟨21, by decide⟩) edge194_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node175) map000
        ⟨3, by decide⟩ edgeCoordinates194_003
        (hMaps ⟨0, by decide⟩) edge194_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node175) map038
        ⟨4, by decide⟩ edgeCoordinates194_004
        (hMaps ⟨38, by decide⟩) edge194_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node179) map375
        ⟨5, by decide⟩ edgeCoordinates194_005
        (hMaps ⟨375, by decide⟩) edge194_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node179) map003
        ⟨6, by decide⟩ edgeCoordinates194_006
        (hMaps ⟨3, by decide⟩) edge194_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node149) map000
        ⟨7, by decide⟩ edgeCoordinates194_007
        (hMaps ⟨0, by decide⟩) edge194_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node149) map039
        ⟨8, by decide⟩ edgeCoordinates194_008
        (hMaps ⟨39, by decide⟩) edge194_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node149) map130
        ⟨9, by decide⟩ edgeCoordinates194_009
        (hMaps ⟨130, by decide⟩) edge194_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node149) map021
        ⟨10, by decide⟩ edgeCoordinates194_010
        (hMaps ⟨21, by decide⟩) edge194_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node149) map004
        ⟨11, by decide⟩ edgeCoordinates194_011
        (hMaps ⟨4, by decide⟩) edge194_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node149) map178
        ⟨12, by decide⟩ edgeCoordinates194_012
        (hMaps ⟨178, by decide⟩) edge194_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node149) map134
        ⟨13, by decide⟩ edgeCoordinates194_013
        (hMaps ⟨134, by decide⟩) edge194_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node149) map082
        ⟨14, by decide⟩ edgeCoordinates194_014
        (hMaps ⟨82, by decide⟩) edge194_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node102) map000
        ⟨15, by decide⟩ edgeCoordinates194_015
        (hMaps ⟨0, by decide⟩) edge194_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node102) map116
        ⟨16, by decide⟩ edgeCoordinates194_016
        (hMaps ⟨116, by decide⟩) edge194_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node102) map038
        ⟨17, by decide⟩ edgeCoordinates194_017
        (hMaps ⟨38, by decide⟩) edge194_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node102) map071
        ⟨18, by decide⟩ edgeCoordinates194_018
        (hMaps ⟨71, by decide⟩) edge194_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node102) map021
        ⟨19, by decide⟩ edgeCoordinates194_019
        (hMaps ⟨21, by decide⟩) edge194_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node102) map351
        ⟨20, by decide⟩ edgeCoordinates194_020
        (hMaps ⟨351, by decide⟩) edge194_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node102) map073
        ⟨21, by decide⟩ edgeCoordinates194_021
        (hMaps ⟨73, by decide⟩) edge194_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node102) map082
        ⟨22, by decide⟩ edgeCoordinates194_022
        (hMaps ⟨82, by decide⟩) edge194_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node112) map002
        ⟨23, by decide⟩ edgeCoordinates194_023
        (hMaps ⟨2, by decide⟩) edge194_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node112) map375
        ⟨24, by decide⟩ edgeCoordinates194_024
        (hMaps ⟨375, by decide⟩) edge194_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node112) map209
        ⟨25, by decide⟩ edgeCoordinates194_025
        (hMaps ⟨209, by decide⟩) edge194_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node112) map062
        ⟨26, by decide⟩ edgeCoordinates194_026
        (hMaps ⟨62, by decide⟩) edge194_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node112) map170
        ⟨27, by decide⟩ edgeCoordinates194_027
        (hMaps ⟨170, by decide⟩) edge194_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node112) map047
        ⟨28, by decide⟩ edgeCoordinates194_028
        (hMaps ⟨47, by decide⟩) edge194_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node112) map206
        ⟨29, by decide⟩ edgeCoordinates194_029
        (hMaps ⟨206, by decide⟩) edge194_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node194) (decodedNode node112) map003
        ⟨30, by decide⟩ edgeCoordinates194_030
        (hMaps ⟨3, by decide⟩) edge194_030_valid⟩
  · decide
#print axioms node194_rule

theorem node195_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨195, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨195, by decide⟩
    (fun m : Fin 63 => actualChild node195 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node194) map000
        ⟨0, by decide⟩ edgeCoordinates195_000
        (hMaps ⟨0, by decide⟩) edge195_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node193) map000
        ⟨1, by decide⟩ edgeCoordinates195_001
        (hMaps ⟨0, by decide⟩) edge195_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node193) map003
        ⟨2, by decide⟩ edgeCoordinates195_002
        (hMaps ⟨3, by decide⟩) edge195_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node186) map000
        ⟨3, by decide⟩ edgeCoordinates195_003
        (hMaps ⟨0, by decide⟩) edge195_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node186) map038
        ⟨4, by decide⟩ edgeCoordinates195_004
        (hMaps ⟨38, by decide⟩) edge195_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node186) map006
        ⟨5, by decide⟩ edgeCoordinates195_005
        (hMaps ⟨6, by decide⟩) edge195_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node186) map223
        ⟨6, by decide⟩ edgeCoordinates195_006
        (hMaps ⟨223, by decide⟩) edge195_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node176) map000
        ⟨7, by decide⟩ edgeCoordinates195_007
        (hMaps ⟨0, by decide⟩) edge195_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node176) map039
        ⟨8, by decide⟩ edgeCoordinates195_008
        (hMaps ⟨39, by decide⟩) edge195_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node176) map038
        ⟨9, by decide⟩ edgeCoordinates195_009
        (hMaps ⟨38, by decide⟩) edge195_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node176) map211
        ⟨10, by decide⟩ edgeCoordinates195_010
        (hMaps ⟨211, by decide⟩) edge195_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node181) map072
        ⟨11, by decide⟩ edgeCoordinates195_011
        (hMaps ⟨72, by decide⟩) edge195_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node181) map375
        ⟨12, by decide⟩ edgeCoordinates195_012
        (hMaps ⟨375, by decide⟩) edge195_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node181) map207
        ⟨13, by decide⟩ edgeCoordinates195_013
        (hMaps ⟨207, by decide⟩) edge195_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node181) map432
        ⟨14, by decide⟩ edgeCoordinates195_014
        (hMaps ⟨432, by decide⟩) edge195_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map000
        ⟨15, by decide⟩ edgeCoordinates195_015
        (hMaps ⟨0, by decide⟩) edge195_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map116
        ⟨16, by decide⟩ edgeCoordinates195_016
        (hMaps ⟨116, by decide⟩) edge195_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map039
        ⟨17, by decide⟩ edgeCoordinates195_017
        (hMaps ⟨39, by decide⟩) edge195_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map332
        ⟨18, by decide⟩ edgeCoordinates195_018
        (hMaps ⟨332, by decide⟩) edge195_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map034
        ⟨19, by decide⟩ edgeCoordinates195_019
        (hMaps ⟨34, by decide⟩) edge195_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map246
        ⟨20, by decide⟩ edgeCoordinates195_020
        (hMaps ⟨246, by decide⟩) edge195_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map006
        ⟨21, by decide⟩ edgeCoordinates195_021
        (hMaps ⟨6, by decide⟩) edge195_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map129
        ⟨22, by decide⟩ edgeCoordinates195_022
        (hMaps ⟨129, by decide⟩) edge195_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map004
        ⟨23, by decide⟩ edgeCoordinates195_023
        (hMaps ⟨4, by decide⟩) edge195_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map164
        ⟨24, by decide⟩ edgeCoordinates195_024
        (hMaps ⟨164, by decide⟩) edge195_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map178
        ⟨25, by decide⟩ edgeCoordinates195_025
        (hMaps ⟨178, by decide⟩) edge195_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map210
        ⟨26, by decide⟩ edgeCoordinates195_026
        (hMaps ⟨210, by decide⟩) edge195_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map165
        ⟨27, by decide⟩ edgeCoordinates195_027
        (hMaps ⟨165, by decide⟩) edge195_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map193
        ⟨28, by decide⟩ edgeCoordinates195_028
        (hMaps ⟨193, by decide⟩) edge195_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map166
        ⟨29, by decide⟩ edgeCoordinates195_029
        (hMaps ⟨166, by decide⟩) edge195_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node151) map424
        ⟨30, by decide⟩ edgeCoordinates195_030
        (hMaps ⟨424, by decide⟩) edge195_030_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node105) map000
        ⟨31, by decide⟩ edgeCoordinates195_031
        (hMaps ⟨0, by decide⟩) edge195_031_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node105) map290
        ⟨32, by decide⟩ edgeCoordinates195_032
        (hMaps ⟨290, by decide⟩) edge195_032_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node105) map116
        ⟨33, by decide⟩ edgeCoordinates195_033
        (hMaps ⟨116, by decide⟩) edge195_033_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node105) map377
        ⟨34, by decide⟩ edgeCoordinates195_034
        (hMaps ⟨377, by decide⟩) edge195_034_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node105) map027
        ⟨35, by decide⟩ edgeCoordinates195_035
        (hMaps ⟨27, by decide⟩) edge195_035_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node105) map038
        ⟨36, by decide⟩ edgeCoordinates195_036
        (hMaps ⟨38, by decide⟩) edge195_036_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node105) map357
        ⟨37, by decide⟩ edgeCoordinates195_037
        (hMaps ⟨357, by decide⟩) edge195_037_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node105) map071
        ⟨38, by decide⟩ edgeCoordinates195_038
        (hMaps ⟨71, by decide⟩) edge195_038_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node115) map130
        ⟨39, by decide⟩ edgeCoordinates195_039
        (hMaps ⟨130, by decide⟩) edge195_039_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node115) map021
        ⟨40, by decide⟩ edgeCoordinates195_040
        (hMaps ⟨21, by decide⟩) edge195_040_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node115) map251
        ⟨41, by decide⟩ edgeCoordinates195_041
        (hMaps ⟨251, by decide⟩) edge195_041_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node115) map351
        ⟨42, by decide⟩ edgeCoordinates195_042
        (hMaps ⟨351, by decide⟩) edge195_042_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node115) map073
        ⟨43, by decide⟩ edgeCoordinates195_043
        (hMaps ⟨73, by decide⟩) edge195_043_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node115) map433
        ⟨44, by decide⟩ edgeCoordinates195_044
        (hMaps ⟨433, by decide⟩) edge195_044_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node115) map217
        ⟨45, by decide⟩ edgeCoordinates195_045
        (hMaps ⟨217, by decide⟩) edge195_045_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node115) map082
        ⟨46, by decide⟩ edgeCoordinates195_046
        (hMaps ⟨82, by decide⟩) edge195_046_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map378
        ⟨47, by decide⟩ edgeCoordinates195_047
        (hMaps ⟨378, by decide⟩) edge195_047_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map302
        ⟨48, by decide⟩ edgeCoordinates195_048
        (hMaps ⟨302, by decide⟩) edge195_048_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map375
        ⟨49, by decide⟩ edgeCoordinates195_049
        (hMaps ⟨375, by decide⟩) edge195_049_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map425
        ⟨50, by decide⟩ edgeCoordinates195_050
        (hMaps ⟨425, by decide⟩) edge195_050_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map432
        ⟨51, by decide⟩ edgeCoordinates195_051
        (hMaps ⟨432, by decide⟩) edge195_051_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map008
        ⟨52, by decide⟩ edgeCoordinates195_052
        (hMaps ⟨8, by decide⟩) edge195_052_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map434
        ⟨53, by decide⟩ edgeCoordinates195_053
        (hMaps ⟨434, by decide⟩) edge195_053_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map207
        ⟨54, by decide⟩ edgeCoordinates195_054
        (hMaps ⟨207, by decide⟩) edge195_054_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map325
        ⟨55, by decide⟩ edgeCoordinates195_055
        (hMaps ⟨325, by decide⟩) edge195_055_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map295
        ⟨56, by decide⟩ edgeCoordinates195_056
        (hMaps ⟨295, by decide⟩) edge195_056_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map242
        ⟨57, by decide⟩ edgeCoordinates195_057
        (hMaps ⟨242, by decide⟩) edge195_057_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map427
        ⟨58, by decide⟩ edgeCoordinates195_058
        (hMaps ⟨427, by decide⟩) edge195_058_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map353
        ⟨59, by decide⟩ edgeCoordinates195_059
        (hMaps ⟨353, by decide⟩) edge195_059_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map029
        ⟨60, by decide⟩ edgeCoordinates195_060
        (hMaps ⟨29, by decide⟩) edge195_060_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map112
        ⟨61, by decide⟩ edgeCoordinates195_061
        (hMaps ⟨112, by decide⟩) edge195_061_valid⟩
    · exact ⟨coverOfEquations (decodedNode node195) (decodedNode node114) map072
        ⟨62, by decide⟩ edgeCoordinates195_062
        (hMaps ⟨72, by decide⟩) edge195_062_valid⟩
  · decide
#print axioms node195_rule

theorem node196_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨196, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨196, by decide⟩
    (fun m : Fin 31 => actualChild node196 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node192) map000
        ⟨0, by decide⟩ edgeCoordinates196_000
        (hMaps ⟨0, by decide⟩) edge196_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node187) map000
        ⟨1, by decide⟩ edgeCoordinates196_001
        (hMaps ⟨0, by decide⟩) edge196_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node187) map003
        ⟨2, by decide⟩ edgeCoordinates196_002
        (hMaps ⟨3, by decide⟩) edge196_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node177) map000
        ⟨3, by decide⟩ edgeCoordinates196_003
        (hMaps ⟨0, by decide⟩) edge196_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node177) map021
        ⟨4, by decide⟩ edgeCoordinates196_004
        (hMaps ⟨21, by decide⟩) edge196_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node177) map375
        ⟨5, by decide⟩ edgeCoordinates196_005
        (hMaps ⟨375, by decide⟩) edge196_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node177) map003
        ⟨6, by decide⟩ edgeCoordinates196_006
        (hMaps ⟨3, by decide⟩) edge196_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node153) map000
        ⟨7, by decide⟩ edgeCoordinates196_007
        (hMaps ⟨0, by decide⟩) edge196_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node153) map038
        ⟨8, by decide⟩ edgeCoordinates196_008
        (hMaps ⟨38, by decide⟩) edge196_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node153) map021
        ⟨9, by decide⟩ edgeCoordinates196_009
        (hMaps ⟨21, by decide⟩) edge196_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node153) map217
        ⟨10, by decide⟩ edgeCoordinates196_010
        (hMaps ⟨217, by decide⟩) edge196_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node153) map375
        ⟨11, by decide⟩ edgeCoordinates196_011
        (hMaps ⟨375, by decide⟩) edge196_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node153) map047
        ⟨12, by decide⟩ edgeCoordinates196_012
        (hMaps ⟨47, by decide⟩) edge196_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node153) map170
        ⟨13, by decide⟩ edgeCoordinates196_013
        (hMaps ⟨170, by decide⟩) edge196_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node153) map003
        ⟨14, by decide⟩ edgeCoordinates196_014
        (hMaps ⟨3, by decide⟩) edge196_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map000
        ⟨15, by decide⟩ edgeCoordinates196_015
        (hMaps ⟨0, by decide⟩) edge196_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map039
        ⟨16, by decide⟩ edgeCoordinates196_016
        (hMaps ⟨39, by decide⟩) edge196_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map038
        ⟨17, by decide⟩ edgeCoordinates196_017
        (hMaps ⟨38, by decide⟩) edge196_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map211
        ⟨18, by decide⟩ edgeCoordinates196_018
        (hMaps ⟨211, by decide⟩) edge196_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map130
        ⟨19, by decide⟩ edgeCoordinates196_019
        (hMaps ⟨130, by decide⟩) edge196_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map021
        ⟨20, by decide⟩ edgeCoordinates196_020
        (hMaps ⟨21, by decide⟩) edge196_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map082
        ⟨21, by decide⟩ edgeCoordinates196_021
        (hMaps ⟨82, by decide⟩) edge196_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map217
        ⟨22, by decide⟩ edgeCoordinates196_022
        (hMaps ⟨217, by decide⟩) edge196_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map002
        ⟨23, by decide⟩ edgeCoordinates196_023
        (hMaps ⟨2, by decide⟩) edge196_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map375
        ⟨24, by decide⟩ edgeCoordinates196_024
        (hMaps ⟨375, by decide⟩) edge196_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map209
        ⟨25, by decide⟩ edgeCoordinates196_025
        (hMaps ⟨209, by decide⟩) edge196_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map025
        ⟨26, by decide⟩ edgeCoordinates196_026
        (hMaps ⟨25, by decide⟩) edge196_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map170
        ⟨27, by decide⟩ edgeCoordinates196_027
        (hMaps ⟨170, by decide⟩) edge196_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map032
        ⟨28, by decide⟩ edgeCoordinates196_028
        (hMaps ⟨32, by decide⟩) edge196_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map206
        ⟨29, by decide⟩ edgeCoordinates196_029
        (hMaps ⟨206, by decide⟩) edge196_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node196) (decodedNode node107) map003
        ⟨30, by decide⟩ edgeCoordinates196_030
        (hMaps ⟨3, by decide⟩) edge196_030_valid⟩
  · decide
#print axioms node196_rule

theorem node197_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨197, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨197, by decide⟩
    (fun m : Fin 63 => actualChild node197 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node196) map000
        ⟨0, by decide⟩ edgeCoordinates197_000
        (hMaps ⟨0, by decide⟩) edge197_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node193) map000
        ⟨1, by decide⟩ edgeCoordinates197_001
        (hMaps ⟨0, by decide⟩) edge197_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node193) map021
        ⟨2, by decide⟩ edgeCoordinates197_002
        (hMaps ⟨21, by decide⟩) edge197_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node188) map000
        ⟨3, by decide⟩ edgeCoordinates197_003
        (hMaps ⟨0, by decide⟩) edge197_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node188) map038
        ⟨4, by decide⟩ edgeCoordinates197_004
        (hMaps ⟨38, by decide⟩) edge197_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node190) map375
        ⟨5, by decide⟩ edgeCoordinates197_005
        (hMaps ⟨375, by decide⟩) edge197_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node190) map003
        ⟨6, by decide⟩ edgeCoordinates197_006
        (hMaps ⟨3, by decide⟩) edge197_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node178) map000
        ⟨7, by decide⟩ edgeCoordinates197_007
        (hMaps ⟨0, by decide⟩) edge197_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node178) map039
        ⟨8, by decide⟩ edgeCoordinates197_008
        (hMaps ⟨39, by decide⟩) edge197_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node178) map130
        ⟨9, by decide⟩ edgeCoordinates197_009
        (hMaps ⟨130, by decide⟩) edge197_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node178) map021
        ⟨10, by decide⟩ edgeCoordinates197_010
        (hMaps ⟨21, by decide⟩) edge197_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node178) map072
        ⟨11, by decide⟩ edgeCoordinates197_011
        (hMaps ⟨72, by decide⟩) edge197_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node178) map029
        ⟨12, by decide⟩ edgeCoordinates197_012
        (hMaps ⟨29, by decide⟩) edge197_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node178) map002
        ⟨13, by decide⟩ edgeCoordinates197_013
        (hMaps ⟨2, by decide⟩) edge197_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node178) map398
        ⟨14, by decide⟩ edgeCoordinates197_014
        (hMaps ⟨398, by decide⟩) edge197_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node158) map000
        ⟨15, by decide⟩ edgeCoordinates197_015
        (hMaps ⟨0, by decide⟩) edge197_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node158) map116
        ⟨16, by decide⟩ edgeCoordinates197_016
        (hMaps ⟨116, by decide⟩) edge197_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node158) map038
        ⟨17, by decide⟩ edgeCoordinates197_017
        (hMaps ⟨38, by decide⟩) edge197_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node158) map071
        ⟨18, by decide⟩ edgeCoordinates197_018
        (hMaps ⟨71, by decide⟩) edge197_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node158) map021
        ⟨19, by decide⟩ edgeCoordinates197_019
        (hMaps ⟨21, by decide⟩) edge197_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node158) map351
        ⟨20, by decide⟩ edgeCoordinates197_020
        (hMaps ⟨351, by decide⟩) edge197_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node158) map209
        ⟨21, by decide⟩ edgeCoordinates197_021
        (hMaps ⟨209, by decide⟩) edge197_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node158) map217
        ⟨22, by decide⟩ edgeCoordinates197_022
        (hMaps ⟨217, by decide⟩) edge197_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node162) map004
        ⟨23, by decide⟩ edgeCoordinates197_023
        (hMaps ⟨4, by decide⟩) edge197_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node162) map375
        ⟨24, by decide⟩ edgeCoordinates197_024
        (hMaps ⟨375, by decide⟩) edge197_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node162) map177
        ⟨25, by decide⟩ edgeCoordinates197_025
        (hMaps ⟨177, by decide⟩) edge197_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node162) map047
        ⟨26, by decide⟩ edgeCoordinates197_026
        (hMaps ⟨47, by decide⟩) edge197_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node162) map170
        ⟨27, by decide⟩ edgeCoordinates197_027
        (hMaps ⟨170, by decide⟩) edge197_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node162) map082
        ⟨28, by decide⟩ edgeCoordinates197_028
        (hMaps ⟨82, by decide⟩) edge197_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node162) map206
        ⟨29, by decide⟩ edgeCoordinates197_029
        (hMaps ⟨206, by decide⟩) edge197_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node162) map003
        ⟨30, by decide⟩ edgeCoordinates197_030
        (hMaps ⟨3, by decide⟩) edge197_030_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map000
        ⟨31, by decide⟩ edgeCoordinates197_031
        (hMaps ⟨0, by decide⟩) edge197_031_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map290
        ⟨32, by decide⟩ edgeCoordinates197_032
        (hMaps ⟨290, by decide⟩) edge197_032_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map039
        ⟨33, by decide⟩ edgeCoordinates197_033
        (hMaps ⟨39, by decide⟩) edge197_033_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map328
        ⟨34, by decide⟩ edgeCoordinates197_034
        (hMaps ⟨328, by decide⟩) edge197_034_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map027
        ⟨35, by decide⟩ edgeCoordinates197_035
        (hMaps ⟨27, by decide⟩) edge197_035_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map038
        ⟨36, by decide⟩ edgeCoordinates197_036
        (hMaps ⟨38, by decide⟩) edge197_036_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map167
        ⟨37, by decide⟩ edgeCoordinates197_037
        (hMaps ⟨167, by decide⟩) edge197_037_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map211
        ⟨38, by decide⟩ edgeCoordinates197_038
        (hMaps ⟨211, by decide⟩) edge197_038_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map130
        ⟨39, by decide⟩ edgeCoordinates197_039
        (hMaps ⟨130, by decide⟩) edge197_039_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map301
        ⟨40, by decide⟩ edgeCoordinates197_040
        (hMaps ⟨301, by decide⟩) edge197_040_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map329
        ⟨41, by decide⟩ edgeCoordinates197_041
        (hMaps ⟨329, by decide⟩) edge197_041_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map021
        ⟨42, by decide⟩ edgeCoordinates197_042
        (hMaps ⟨21, by decide⟩) edge197_042_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map312
        ⟨43, by decide⟩ edgeCoordinates197_043
        (hMaps ⟨312, by decide⟩) edge197_043_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map171
        ⟨44, by decide⟩ edgeCoordinates197_044
        (hMaps ⟨171, by decide⟩) edge197_044_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map217
        ⟨45, by decide⟩ edgeCoordinates197_045
        (hMaps ⟨217, by decide⟩) edge197_045_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map271
        ⟨46, by decide⟩ edgeCoordinates197_046
        (hMaps ⟨271, by decide⟩) edge197_046_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map002
        ⟨47, by decide⟩ edgeCoordinates197_047
        (hMaps ⟨2, by decide⟩) edge197_047_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map374
        ⟨48, by decide⟩ edgeCoordinates197_048
        (hMaps ⟨374, by decide⟩) edge197_048_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map398
        ⟨49, by decide⟩ edgeCoordinates197_049
        (hMaps ⟨398, by decide⟩) edge197_049_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map360
        ⟨50, by decide⟩ edgeCoordinates197_050
        (hMaps ⟨360, by decide⟩) edge197_050_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map030
        ⟨51, by decide⟩ edgeCoordinates197_051
        (hMaps ⟨30, by decide⟩) edge197_051_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map209
        ⟨52, by decide⟩ edgeCoordinates197_052
        (hMaps ⟨209, by decide⟩) edge197_052_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map062
        ⟨53, by decide⟩ edgeCoordinates197_053
        (hMaps ⟨62, by decide⟩) edge197_053_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map025
        ⟨54, by decide⟩ edgeCoordinates197_054
        (hMaps ⟨25, by decide⟩) edge197_054_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map242
        ⟨55, by decide⟩ edgeCoordinates197_055
        (hMaps ⟨242, by decide⟩) edge197_055_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map435
        ⟨56, by decide⟩ edgeCoordinates197_056
        (hMaps ⟨435, by decide⟩) edge197_056_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map325
        ⟨57, by decide⟩ edgeCoordinates197_057
        (hMaps ⟨325, by decide⟩) edge197_057_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map427
        ⟨58, by decide⟩ edgeCoordinates197_058
        (hMaps ⟨427, by decide⟩) edge197_058_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map353
        ⟨59, by decide⟩ edgeCoordinates197_059
        (hMaps ⟨353, by decide⟩) edge197_059_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map029
        ⟨60, by decide⟩ edgeCoordinates197_060
        (hMaps ⟨29, by decide⟩) edge197_060_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map112
        ⟨61, by decide⟩ edgeCoordinates197_061
        (hMaps ⟨112, by decide⟩) edge197_061_valid⟩
    · exact ⟨coverOfEquations (decodedNode node197) (decodedNode node110) map072
        ⟨62, by decide⟩ edgeCoordinates197_062
        (hMaps ⟨72, by decide⟩) edge197_062_valid⟩
  · decide
#print axioms node197_rule

theorem node198_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨198, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨198, by decide⟩
    (fun m : Fin 63 => actualChild node198 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node196) map000
        ⟨0, by decide⟩ edgeCoordinates198_000
        (hMaps ⟨0, by decide⟩) edge198_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node194) map000
        ⟨1, by decide⟩ edgeCoordinates198_001
        (hMaps ⟨0, by decide⟩) edge198_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node194) map003
        ⟨2, by decide⟩ edgeCoordinates198_002
        (hMaps ⟨3, by decide⟩) edge198_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node189) map000
        ⟨3, by decide⟩ edgeCoordinates198_003
        (hMaps ⟨0, by decide⟩) edge198_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node189) map021
        ⟨4, by decide⟩ edgeCoordinates198_004
        (hMaps ⟨21, by decide⟩) edge198_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node189) map375
        ⟨5, by decide⟩ edgeCoordinates198_005
        (hMaps ⟨375, by decide⟩) edge198_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node189) map003
        ⟨6, by decide⟩ edgeCoordinates198_006
        (hMaps ⟨3, by decide⟩) edge198_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node180) map000
        ⟨7, by decide⟩ edgeCoordinates198_007
        (hMaps ⟨0, by decide⟩) edge198_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node180) map038
        ⟨8, by decide⟩ edgeCoordinates198_008
        (hMaps ⟨38, by decide⟩) edge198_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node180) map021
        ⟨9, by decide⟩ edgeCoordinates198_009
        (hMaps ⟨21, by decide⟩) edge198_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node180) map217
        ⟨10, by decide⟩ edgeCoordinates198_010
        (hMaps ⟨217, by decide⟩) edge198_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node180) map375
        ⟨11, by decide⟩ edgeCoordinates198_011
        (hMaps ⟨375, by decide⟩) edge198_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node180) map207
        ⟨12, by decide⟩ edgeCoordinates198_012
        (hMaps ⟨207, by decide⟩) edge198_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node180) map170
        ⟨13, by decide⟩ edgeCoordinates198_013
        (hMaps ⟨170, by decide⟩) edge198_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node180) map003
        ⟨14, by decide⟩ edgeCoordinates198_014
        (hMaps ⟨3, by decide⟩) edge198_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map000
        ⟨15, by decide⟩ edgeCoordinates198_015
        (hMaps ⟨0, by decide⟩) edge198_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map039
        ⟨16, by decide⟩ edgeCoordinates198_016
        (hMaps ⟨39, by decide⟩) edge198_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map038
        ⟨17, by decide⟩ edgeCoordinates198_017
        (hMaps ⟨38, by decide⟩) edge198_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map211
        ⟨18, by decide⟩ edgeCoordinates198_018
        (hMaps ⟨211, by decide⟩) edge198_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map002
        ⟨19, by decide⟩ edgeCoordinates198_019
        (hMaps ⟨2, by decide⟩) edge198_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map021
        ⟨20, by decide⟩ edgeCoordinates198_020
        (hMaps ⟨21, by decide⟩) edge198_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map025
        ⟨21, by decide⟩ edgeCoordinates198_021
        (hMaps ⟨25, by decide⟩) edge198_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map217
        ⟨22, by decide⟩ edgeCoordinates198_022
        (hMaps ⟨217, by decide⟩) edge198_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map004
        ⟨23, by decide⟩ edgeCoordinates198_023
        (hMaps ⟨4, by decide⟩) edge198_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map375
        ⟨24, by decide⟩ edgeCoordinates198_024
        (hMaps ⟨375, by decide⟩) edge198_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map207
        ⟨25, by decide⟩ edgeCoordinates198_025
        (hMaps ⟨207, by decide⟩) edge198_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map047
        ⟨26, by decide⟩ edgeCoordinates198_026
        (hMaps ⟨47, by decide⟩) edge198_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map170
        ⟨27, by decide⟩ edgeCoordinates198_027
        (hMaps ⟨170, by decide⟩) edge198_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map082
        ⟨28, by decide⟩ edgeCoordinates198_028
        (hMaps ⟨82, by decide⟩) edge198_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map206
        ⟨29, by decide⟩ edgeCoordinates198_029
        (hMaps ⟨206, by decide⟩) edge198_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node160) map003
        ⟨30, by decide⟩ edgeCoordinates198_030
        (hMaps ⟨3, by decide⟩) edge198_030_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map000
        ⟨31, by decide⟩ edgeCoordinates198_031
        (hMaps ⟨0, by decide⟩) edge198_031_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map116
        ⟨32, by decide⟩ edgeCoordinates198_032
        (hMaps ⟨116, by decide⟩) edge198_032_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map039
        ⟨33, by decide⟩ edgeCoordinates198_033
        (hMaps ⟨39, by decide⟩) edge198_033_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map332
        ⟨34, by decide⟩ edgeCoordinates198_034
        (hMaps ⟨332, by decide⟩) edge198_034_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map038
        ⟨35, by decide⟩ edgeCoordinates198_035
        (hMaps ⟨38, by decide⟩) edge198_035_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map071
        ⟨36, by decide⟩ edgeCoordinates198_036
        (hMaps ⟨71, by decide⟩) edge198_036_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map211
        ⟨37, by decide⟩ edgeCoordinates198_037
        (hMaps ⟨211, by decide⟩) edge198_037_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map223
        ⟨38, by decide⟩ edgeCoordinates198_038
        (hMaps ⟨223, by decide⟩) edge198_038_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map130
        ⟨39, by decide⟩ edgeCoordinates198_039
        (hMaps ⟨130, by decide⟩) edge198_039_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map436
        ⟨40, by decide⟩ edgeCoordinates198_040
        (hMaps ⟨436, by decide⟩) edge198_040_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map021
        ⟨41, by decide⟩ edgeCoordinates198_041
        (hMaps ⟨21, by decide⟩) edge198_041_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map351
        ⟨42, by decide⟩ edgeCoordinates198_042
        (hMaps ⟨351, by decide⟩) edge198_042_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map073
        ⟨43, by decide⟩ edgeCoordinates198_043
        (hMaps ⟨73, by decide⟩) edge198_043_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map082
        ⟨44, by decide⟩ edgeCoordinates198_044
        (hMaps ⟨82, by decide⟩) edge198_044_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map050
        ⟨45, by decide⟩ edgeCoordinates198_045
        (hMaps ⟨50, by decide⟩) edge198_045_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map217
        ⟨46, by decide⟩ edgeCoordinates198_046
        (hMaps ⟨217, by decide⟩) edge198_046_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map002
        ⟨47, by decide⟩ edgeCoordinates198_047
        (hMaps ⟨2, by decide⟩) edge198_047_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map402
        ⟨48, by decide⟩ edgeCoordinates198_048
        (hMaps ⟨402, by decide⟩) edge198_048_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map302
        ⟨49, by decide⟩ edgeCoordinates198_049
        (hMaps ⟨302, by decide⟩) edge198_049_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map375
        ⟨50, by decide⟩ edgeCoordinates198_050
        (hMaps ⟨375, by decide⟩) edge198_050_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map209
        ⟨51, by decide⟩ edgeCoordinates198_051
        (hMaps ⟨209, by decide⟩) edge198_051_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map207
        ⟨52, by decide⟩ edgeCoordinates198_052
        (hMaps ⟨207, by decide⟩) edge198_052_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map025
        ⟨53, by decide⟩ edgeCoordinates198_053
        (hMaps ⟨25, by decide⟩) edge198_053_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map062
        ⟨54, by decide⟩ edgeCoordinates198_054
        (hMaps ⟨62, by decide⟩) edge198_054_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map170
        ⟨55, by decide⟩ edgeCoordinates198_055
        (hMaps ⟨170, by decide⟩) edge198_055_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map047
        ⟨56, by decide⟩ edgeCoordinates198_056
        (hMaps ⟨47, by decide⟩) edge198_056_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map032
        ⟨57, by decide⟩ edgeCoordinates198_057
        (hMaps ⟨32, by decide⟩) edge198_057_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map146
        ⟨58, by decide⟩ edgeCoordinates198_058
        (hMaps ⟨146, by decide⟩) edge198_058_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map206
        ⟨59, by decide⟩ edgeCoordinates198_059
        (hMaps ⟨206, by decide⟩) edge198_059_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map208
        ⟨60, by decide⟩ edgeCoordinates198_060
        (hMaps ⟨208, by decide⟩) edge198_060_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map172
        ⟨61, by decide⟩ edgeCoordinates198_061
        (hMaps ⟨172, by decide⟩) edge198_061_valid⟩
    · exact ⟨coverOfEquations (decodedNode node198) (decodedNode node113) map003
        ⟨62, by decide⟩ edgeCoordinates198_062
        (hMaps ⟨3, by decide⟩) edge198_062_valid⟩
  · decide
#print axioms node198_rule

theorem node199_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨199, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨199, by decide⟩
    (fun m : Fin 127 => actualChild node199 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node198) map000
        ⟨0, by decide⟩ edgeCoordinates199_000
        (hMaps ⟨0, by decide⟩) edge199_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node197) map000
        ⟨1, by decide⟩ edgeCoordinates199_001
        (hMaps ⟨0, by decide⟩) edge199_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node197) map003
        ⟨2, by decide⟩ edgeCoordinates199_002
        (hMaps ⟨3, by decide⟩) edge199_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node195) map000
        ⟨3, by decide⟩ edgeCoordinates199_003
        (hMaps ⟨0, by decide⟩) edge199_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node195) map021
        ⟨4, by decide⟩ edgeCoordinates199_004
        (hMaps ⟨21, by decide⟩) edge199_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node195) map002
        ⟨5, by decide⟩ edgeCoordinates199_005
        (hMaps ⟨2, by decide⟩) edge199_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node195) map003
        ⟨6, by decide⟩ edgeCoordinates199_006
        (hMaps ⟨3, by decide⟩) edge199_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map000
        ⟨7, by decide⟩ edgeCoordinates199_007
        (hMaps ⟨0, by decide⟩) edge199_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map038
        ⟨8, by decide⟩ edgeCoordinates199_008
        (hMaps ⟨38, by decide⟩) edge199_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map021
        ⟨9, by decide⟩ edgeCoordinates199_009
        (hMaps ⟨21, by decide⟩) edge199_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map217
        ⟨10, by decide⟩ edgeCoordinates199_010
        (hMaps ⟨217, by decide⟩) edge199_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map375
        ⟨11, by decide⟩ edgeCoordinates199_011
        (hMaps ⟨375, by decide⟩) edge199_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map082
        ⟨12, by decide⟩ edgeCoordinates199_012
        (hMaps ⟨82, by decide⟩) edge199_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map170
        ⟨13, by decide⟩ edgeCoordinates199_013
        (hMaps ⟨170, by decide⟩) edge199_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map003
        ⟨14, by decide⟩ edgeCoordinates199_014
        (hMaps ⟨3, by decide⟩) edge199_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map000
        ⟨15, by decide⟩ edgeCoordinates199_015
        (hMaps ⟨0, by decide⟩) edge199_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map039
        ⟨16, by decide⟩ edgeCoordinates199_016
        (hMaps ⟨39, by decide⟩) edge199_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map038
        ⟨17, by decide⟩ edgeCoordinates199_017
        (hMaps ⟨38, by decide⟩) edge199_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map082
        ⟨18, by decide⟩ edgeCoordinates199_018
        (hMaps ⟨82, by decide⟩) edge199_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map130
        ⟨19, by decide⟩ edgeCoordinates199_019
        (hMaps ⟨130, by decide⟩) edge199_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map021
        ⟨20, by decide⟩ edgeCoordinates199_020
        (hMaps ⟨21, by decide⟩) edge199_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map178
        ⟨21, by decide⟩ edgeCoordinates199_021
        (hMaps ⟨178, by decide⟩) edge199_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map217
        ⟨22, by decide⟩ edgeCoordinates199_022
        (hMaps ⟨217, by decide⟩) edge199_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map072
        ⟨23, by decide⟩ edgeCoordinates199_023
        (hMaps ⟨72, by decide⟩) edge199_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map375
        ⟨24, by decide⟩ edgeCoordinates199_024
        (hMaps ⟨375, by decide⟩) edge199_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map207
        ⟨25, by decide⟩ edgeCoordinates199_025
        (hMaps ⟨207, by decide⟩) edge199_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map432
        ⟨26, by decide⟩ edgeCoordinates199_026
        (hMaps ⟨432, by decide⟩) edge199_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map170
        ⟨27, by decide⟩ edgeCoordinates199_027
        (hMaps ⟨170, by decide⟩) edge199_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map047
        ⟨28, by decide⟩ edgeCoordinates199_028
        (hMaps ⟨47, by decide⟩) edge199_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map002
        ⟨29, by decide⟩ edgeCoordinates199_029
        (hMaps ⟨2, by decide⟩) edge199_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map003
        ⟨30, by decide⟩ edgeCoordinates199_030
        (hMaps ⟨3, by decide⟩) edge199_030_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map000
        ⟨31, by decide⟩ edgeCoordinates199_031
        (hMaps ⟨0, by decide⟩) edge199_031_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map116
        ⟨32, by decide⟩ edgeCoordinates199_032
        (hMaps ⟨116, by decide⟩) edge199_032_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map039
        ⟨33, by decide⟩ edgeCoordinates199_033
        (hMaps ⟨39, by decide⟩) edge199_033_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map332
        ⟨34, by decide⟩ edgeCoordinates199_034
        (hMaps ⟨332, by decide⟩) edge199_034_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map038
        ⟨35, by decide⟩ edgeCoordinates199_035
        (hMaps ⟨38, by decide⟩) edge199_035_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map071
        ⟨36, by decide⟩ edgeCoordinates199_036
        (hMaps ⟨71, by decide⟩) edge199_036_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map211
        ⟨37, by decide⟩ edgeCoordinates199_037
        (hMaps ⟨211, by decide⟩) edge199_037_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map312
        ⟨38, by decide⟩ edgeCoordinates199_038
        (hMaps ⟨312, by decide⟩) edge199_038_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map002
        ⟨39, by decide⟩ edgeCoordinates199_039
        (hMaps ⟨2, by decide⟩) edge199_039_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map402
        ⟨40, by decide⟩ edgeCoordinates199_040
        (hMaps ⟨402, by decide⟩) edge199_040_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map021
        ⟨41, by decide⟩ edgeCoordinates199_041
        (hMaps ⟨21, by decide⟩) edge199_041_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map351
        ⟨42, by decide⟩ edgeCoordinates199_042
        (hMaps ⟨351, by decide⟩) edge199_042_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map095
        ⟨43, by decide⟩ edgeCoordinates199_043
        (hMaps ⟨95, by decide⟩) edge199_043_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map025
        ⟨44, by decide⟩ edgeCoordinates199_044
        (hMaps ⟨25, by decide⟩) edge199_044_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map209
        ⟨45, by decide⟩ edgeCoordinates199_045
        (hMaps ⟨209, by decide⟩) edge199_045_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map217
        ⟨46, by decide⟩ edgeCoordinates199_046
        (hMaps ⟨217, by decide⟩) edge199_046_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map004
        ⟨47, by decide⟩ edgeCoordinates199_047
        (hMaps ⟨4, by decide⟩) edge199_047_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map434
        ⟨48, by decide⟩ edgeCoordinates199_048
        (hMaps ⟨434, by decide⟩) edge199_048_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map302
        ⟨49, by decide⟩ edgeCoordinates199_049
        (hMaps ⟨302, by decide⟩) edge199_049_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map375
        ⟨50, by decide⟩ edgeCoordinates199_050
        (hMaps ⟨375, by decide⟩) edge199_050_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map177
        ⟨51, by decide⟩ edgeCoordinates199_051
        (hMaps ⟨177, by decide⟩) edge199_051_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map207
        ⟨52, by decide⟩ edgeCoordinates199_052
        (hMaps ⟨207, by decide⟩) edge199_052_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map270
        ⟨53, by decide⟩ edgeCoordinates199_053
        (hMaps ⟨270, by decide⟩) edge199_053_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map047
        ⟨54, by decide⟩ edgeCoordinates199_054
        (hMaps ⟨47, by decide⟩) edge199_054_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map170
        ⟨55, by decide⟩ edgeCoordinates199_055
        (hMaps ⟨170, by decide⟩) edge199_055_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map432
        ⟨56, by decide⟩ edgeCoordinates199_056
        (hMaps ⟨432, by decide⟩) edge199_056_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map208
        ⟨57, by decide⟩ edgeCoordinates199_057
        (hMaps ⟨208, by decide⟩) edge199_057_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map082
        ⟨58, by decide⟩ edgeCoordinates199_058
        (hMaps ⟨82, by decide⟩) edge199_058_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map206
        ⟨59, by decide⟩ edgeCoordinates199_059
        (hMaps ⟨206, by decide⟩) edge199_059_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map032
        ⟨60, by decide⟩ edgeCoordinates199_060
        (hMaps ⟨32, by decide⟩) edge199_060_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map172
        ⟨61, by decide⟩ edgeCoordinates199_061
        (hMaps ⟨172, by decide⟩) edge199_061_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map003
        ⟨62, by decide⟩ edgeCoordinates199_062
        (hMaps ⟨3, by decide⟩) edge199_062_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map000
        ⟨63, by decide⟩ edgeCoordinates199_063
        (hMaps ⟨0, by decide⟩) edge199_063_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map290
        ⟨64, by decide⟩ edgeCoordinates199_064
        (hMaps ⟨290, by decide⟩) edge199_064_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map116
        ⟨65, by decide⟩ edgeCoordinates199_065
        (hMaps ⟨116, by decide⟩) edge199_065_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map377
        ⟨66, by decide⟩ edgeCoordinates199_066
        (hMaps ⟨377, by decide⟩) edge199_066_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map039
        ⟨67, by decide⟩ edgeCoordinates199_067
        (hMaps ⟨39, by decide⟩) edge199_067_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map328
        ⟨68, by decide⟩ edgeCoordinates199_068
        (hMaps ⟨328, by decide⟩) edge199_068_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map332
        ⟨69, by decide⟩ edgeCoordinates199_069
        (hMaps ⟨332, by decide⟩) edge199_069_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map142
        ⟨70, by decide⟩ edgeCoordinates199_070
        (hMaps ⟨142, by decide⟩) edge199_070_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map027
        ⟨71, by decide⟩ edgeCoordinates199_071
        (hMaps ⟨27, by decide⟩) edge199_071_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map038
        ⟨72, by decide⟩ edgeCoordinates199_072
        (hMaps ⟨38, by decide⟩) edge199_072_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map357
        ⟨73, by decide⟩ edgeCoordinates199_073
        (hMaps ⟨357, by decide⟩) edge199_073_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map071
        ⟨74, by decide⟩ edgeCoordinates199_074
        (hMaps ⟨71, by decide⟩) edge199_074_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map167
        ⟨75, by decide⟩ edgeCoordinates199_075
        (hMaps ⟨167, by decide⟩) edge199_075_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map211
        ⟨76, by decide⟩ edgeCoordinates199_076
        (hMaps ⟨211, by decide⟩) edge199_076_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map437
        ⟨77, by decide⟩ edgeCoordinates199_077
        (hMaps ⟨437, by decide⟩) edge199_077_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map223
        ⟨78, by decide⟩ edgeCoordinates199_078
        (hMaps ⟨223, by decide⟩) edge199_078_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map130
        ⟨79, by decide⟩ edgeCoordinates199_079
        (hMaps ⟨130, by decide⟩) edge199_079_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map301
        ⟨80, by decide⟩ edgeCoordinates199_080
        (hMaps ⟨301, by decide⟩) edge199_080_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map436
        ⟨81, by decide⟩ edgeCoordinates199_081
        (hMaps ⟨436, by decide⟩) edge199_081_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map333
        ⟨82, by decide⟩ edgeCoordinates199_082
        (hMaps ⟨333, by decide⟩) edge199_082_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map329
        ⟨83, by decide⟩ edgeCoordinates199_083
        (hMaps ⟨329, by decide⟩) edge199_083_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map021
        ⟨84, by decide⟩ edgeCoordinates199_084
        (hMaps ⟨21, by decide⟩) edge199_084_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map251
        ⟨85, by decide⟩ edgeCoordinates199_085
        (hMaps ⟨251, by decide⟩) edge199_085_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map351
        ⟨86, by decide⟩ edgeCoordinates199_086
        (hMaps ⟨351, by decide⟩) edge199_086_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map073
        ⟨87, by decide⟩ edgeCoordinates199_087
        (hMaps ⟨73, by decide⟩) edge199_087_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map433
        ⟨88, by decide⟩ edgeCoordinates199_088
        (hMaps ⟨433, by decide⟩) edge199_088_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map219
        ⟨89, by decide⟩ edgeCoordinates199_089
        (hMaps ⟨219, by decide⟩) edge199_089_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map082
        ⟨90, by decide⟩ edgeCoordinates199_090
        (hMaps ⟨82, by decide⟩) edge199_090_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map181
        ⟨91, by decide⟩ edgeCoordinates199_091
        (hMaps ⟨181, by decide⟩) edge199_091_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map050
        ⟨92, by decide⟩ edgeCoordinates199_092
        (hMaps ⟨50, by decide⟩) edge199_092_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map217
        ⟨93, by decide⟩ edgeCoordinates199_093
        (hMaps ⟨217, by decide⟩) edge199_093_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map271
        ⟨94, by decide⟩ edgeCoordinates199_094
        (hMaps ⟨271, by decide⟩) edge199_094_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map002
        ⟨95, by decide⟩ edgeCoordinates199_095
        (hMaps ⟨2, by decide⟩) edge199_095_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map374
        ⟨96, by decide⟩ edgeCoordinates199_096
        (hMaps ⟨374, by decide⟩) edge199_096_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map402
        ⟨97, by decide⟩ edgeCoordinates199_097
        (hMaps ⟨402, by decide⟩) edge199_097_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map403
        ⟨98, by decide⟩ edgeCoordinates199_098
        (hMaps ⟨403, by decide⟩) edge199_098_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map438
        ⟨99, by decide⟩ edgeCoordinates199_099
        (hMaps ⟨438, by decide⟩) edge199_099_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map302
        ⟨100, by decide⟩ edgeCoordinates199_100
        (hMaps ⟨302, by decide⟩) edge199_100_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map375
        ⟨101, by decide⟩ edgeCoordinates199_101
        (hMaps ⟨375, by decide⟩) edge199_101_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map425
        ⟨102, by decide⟩ edgeCoordinates199_102
        (hMaps ⟨425, by decide⟩) edge199_102_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map030
        ⟨103, by decide⟩ edgeCoordinates199_103
        (hMaps ⟨30, by decide⟩) edge199_103_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map209
        ⟨104, by decide⟩ edgeCoordinates199_104
        (hMaps ⟨209, by decide⟩) edge199_104_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map421
        ⟨105, by decide⟩ edgeCoordinates199_105
        (hMaps ⟨421, by decide⟩) edge199_105_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map207
        ⟨106, by decide⟩ edgeCoordinates199_106
        (hMaps ⟨207, by decide⟩) edge199_106_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map311
        ⟨107, by decide⟩ edgeCoordinates199_107
        (hMaps ⟨311, by decide⟩) edge199_107_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map025
        ⟨108, by decide⟩ edgeCoordinates199_108
        (hMaps ⟨25, by decide⟩) edge199_108_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map062
        ⟨109, by decide⟩ edgeCoordinates199_109
        (hMaps ⟨62, by decide⟩) edge199_109_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map095
        ⟨110, by decide⟩ edgeCoordinates199_110
        (hMaps ⟨95, by decide⟩) edge199_110_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map409
        ⟨111, by decide⟩ edgeCoordinates199_111
        (hMaps ⟨409, by decide⟩) edge199_111_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map170
        ⟨112, by decide⟩ edgeCoordinates199_112
        (hMaps ⟨170, by decide⟩) edge199_112_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map184
        ⟨113, by decide⟩ edgeCoordinates199_113
        (hMaps ⟨184, by decide⟩) edge199_113_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map047
        ⟨114, by decide⟩ edgeCoordinates199_114
        (hMaps ⟨47, by decide⟩) edge199_114_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map177
        ⟨115, by decide⟩ edgeCoordinates199_115
        (hMaps ⟨177, by decide⟩) edge199_115_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map032
        ⟨116, by decide⟩ edgeCoordinates199_116
        (hMaps ⟨32, by decide⟩) edge199_116_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map146
        ⟨117, by decide⟩ edgeCoordinates199_117
        (hMaps ⟨146, by decide⟩) edge199_117_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map439
        ⟨118, by decide⟩ edgeCoordinates199_118
        (hMaps ⟨439, by decide⟩) edge199_118_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map206
        ⟨119, by decide⟩ edgeCoordinates199_119
        (hMaps ⟨206, by decide⟩) edge199_119_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map029
        ⟨120, by decide⟩ edgeCoordinates199_120
        (hMaps ⟨29, by decide⟩) edge199_120_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map052
        ⟨121, by decide⟩ edgeCoordinates199_121
        (hMaps ⟨52, by decide⟩) edge199_121_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map208
        ⟨122, by decide⟩ edgeCoordinates199_122
        (hMaps ⟨208, by decide⟩) edge199_122_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map172
        ⟨123, by decide⟩ edgeCoordinates199_123
        (hMaps ⟨172, by decide⟩) edge199_123_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map122
        ⟨124, by decide⟩ edgeCoordinates199_124
        (hMaps ⟨122, by decide⟩) edge199_124_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map440
        ⟨125, by decide⟩ edgeCoordinates199_125
        (hMaps ⟨440, by decide⟩) edge199_125_valid⟩
    · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node116) map003
        ⟨126, by decide⟩ edgeCoordinates199_126
        (hMaps ⟨3, by decide⟩) edge199_126_valid⟩
  · decide
#print axioms node199_rule

end
end TanukiT72.InternalRank16
