import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks009
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node144_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨144, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨144, by decide⟩
    (fun m : Fin 15 => actualChild node144 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node142) map000
        ⟨0, by decide⟩ edgeCoordinates144_000
        (hMaps ⟨0, by decide⟩) edge144_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node139) map000
        ⟨1, by decide⟩ edgeCoordinates144_001
        (hMaps ⟨0, by decide⟩) edge144_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node139) map002
        ⟨2, by decide⟩ edgeCoordinates144_002
        (hMaps ⟨2, by decide⟩) edge144_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node122) map000
        ⟨3, by decide⟩ edgeCoordinates144_003
        (hMaps ⟨0, by decide⟩) edge144_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node122) map027
        ⟨4, by decide⟩ edgeCoordinates144_004
        (hMaps ⟨27, by decide⟩) edge144_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node122) map030
        ⟨5, by decide⟩ edgeCoordinates144_005
        (hMaps ⟨30, by decide⟩) edge144_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node122) map002
        ⟨6, by decide⟩ edgeCoordinates144_006
        (hMaps ⟨2, by decide⟩) edge144_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node025) map000
        ⟨7, by decide⟩ edgeCoordinates144_007
        (hMaps ⟨0, by decide⟩) edge144_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node025) map116
        ⟨8, by decide⟩ edgeCoordinates144_008
        (hMaps ⟨116, by decide⟩) edge144_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node025) map026
        ⟨9, by decide⟩ edgeCoordinates144_009
        (hMaps ⟨26, by decide⟩) edge144_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node025) map294
        ⟨10, by decide⟩ edgeCoordinates144_010
        (hMaps ⟨294, by decide⟩) edge144_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node025) map107
        ⟨11, by decide⟩ edgeCoordinates144_011
        (hMaps ⟨107, by decide⟩) edge144_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node025) map330
        ⟨12, by decide⟩ edgeCoordinates144_012
        (hMaps ⟨330, by decide⟩) edge144_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node025) map064
        ⟨13, by decide⟩ edgeCoordinates144_013
        (hMaps ⟨64, by decide⟩) edge144_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node144) (decodedNode node025) map331
        ⟨14, by decide⟩ edgeCoordinates144_014
        (hMaps ⟨331, by decide⟩) edge144_014_valid⟩
  · decide
#print axioms node144_rule

theorem node145_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨145, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨145, by decide⟩
    (fun m : Fin 15 => actualChild node145 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node142) map000
        ⟨0, by decide⟩ edgeCoordinates145_000
        (hMaps ⟨0, by decide⟩) edge145_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node140) map000
        ⟨1, by decide⟩ edgeCoordinates145_001
        (hMaps ⟨0, by decide⟩) edge145_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node140) map002
        ⟨2, by decide⟩ edgeCoordinates145_002
        (hMaps ⟨2, by decide⟩) edge145_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node123) map000
        ⟨3, by decide⟩ edgeCoordinates145_003
        (hMaps ⟨0, by decide⟩) edge145_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node123) map027
        ⟨4, by decide⟩ edgeCoordinates145_004
        (hMaps ⟨27, by decide⟩) edge145_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node123) map030
        ⟨5, by decide⟩ edgeCoordinates145_005
        (hMaps ⟨30, by decide⟩) edge145_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node123) map002
        ⟨6, by decide⟩ edgeCoordinates145_006
        (hMaps ⟨2, by decide⟩) edge145_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node027) map000
        ⟨7, by decide⟩ edgeCoordinates145_007
        (hMaps ⟨0, by decide⟩) edge145_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node027) map290
        ⟨8, by decide⟩ edgeCoordinates145_008
        (hMaps ⟨290, by decide⟩) edge145_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node027) map026
        ⟨9, by decide⟩ edgeCoordinates145_009
        (hMaps ⟨26, by decide⟩) edge145_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node027) map332
        ⟨10, by decide⟩ edgeCoordinates145_010
        (hMaps ⟨332, by decide⟩) edge145_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node027) map333
        ⟨11, by decide⟩ edgeCoordinates145_011
        (hMaps ⟨333, by decide⟩) edge145_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node027) map107
        ⟨12, by decide⟩ edgeCoordinates145_012
        (hMaps ⟨107, by decide⟩) edge145_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node027) map064
        ⟨13, by decide⟩ edgeCoordinates145_013
        (hMaps ⟨64, by decide⟩) edge145_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node145) (decodedNode node027) map295
        ⟨14, by decide⟩ edgeCoordinates145_014
        (hMaps ⟨295, by decide⟩) edge145_014_valid⟩
  · decide
#print axioms node145_rule

theorem node146_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨146, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨146, by decide⟩
    (fun m : Fin 31 => actualChild node146 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node144) map000
        ⟨0, by decide⟩ edgeCoordinates146_000
        (hMaps ⟨0, by decide⟩) edge146_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node143) map000
        ⟨1, by decide⟩ edgeCoordinates146_001
        (hMaps ⟨0, by decide⟩) edge146_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node145) map000
        ⟨2, by decide⟩ edgeCoordinates146_002
        (hMaps ⟨0, by decide⟩) edge146_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node141) map000
        ⟨3, by decide⟩ edgeCoordinates146_003
        (hMaps ⟨0, by decide⟩) edge146_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node141) map064
        ⟨4, by decide⟩ edgeCoordinates146_004
        (hMaps ⟨64, by decide⟩) edge146_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node141) map002
        ⟨5, by decide⟩ edgeCoordinates146_005
        (hMaps ⟨2, by decide⟩) edge146_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node141) map295
        ⟨6, by decide⟩ edgeCoordinates146_006
        (hMaps ⟨295, by decide⟩) edge146_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node124) map000
        ⟨7, by decide⟩ edgeCoordinates146_007
        (hMaps ⟨0, by decide⟩) edge146_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node124) map026
        ⟨8, by decide⟩ edgeCoordinates146_008
        (hMaps ⟨26, by decide⟩) edge146_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node124) map027
        ⟨9, by decide⟩ edgeCoordinates146_009
        (hMaps ⟨27, by decide⟩) edge146_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node124) map295
        ⟨10, by decide⟩ edgeCoordinates146_010
        (hMaps ⟨295, by decide⟩) edge146_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node124) map030
        ⟨11, by decide⟩ edgeCoordinates146_011
        (hMaps ⟨30, by decide⟩) edge146_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node124) map107
        ⟨12, by decide⟩ edgeCoordinates146_012
        (hMaps ⟨107, by decide⟩) edge146_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node124) map002
        ⟨13, by decide⟩ edgeCoordinates146_013
        (hMaps ⟨2, by decide⟩) edge146_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node124) map334
        ⟨14, by decide⟩ edgeCoordinates146_014
        (hMaps ⟨334, by decide⟩) edge146_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map000
        ⟨15, by decide⟩ edgeCoordinates146_015
        (hMaps ⟨0, by decide⟩) edge146_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map290
        ⟨16, by decide⟩ edgeCoordinates146_016
        (hMaps ⟨290, by decide⟩) edge146_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map291
        ⟨17, by decide⟩ edgeCoordinates146_017
        (hMaps ⟨291, by decide⟩) edge146_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map292
        ⟨18, by decide⟩ edgeCoordinates146_018
        (hMaps ⟨292, by decide⟩) edge146_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map026
        ⟨19, by decide⟩ edgeCoordinates146_019
        (hMaps ⟨26, by decide⟩) edge146_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map335
        ⟨20, by decide⟩ edgeCoordinates146_020
        (hMaps ⟨335, by decide⟩) edge146_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map336
        ⟨21, by decide⟩ edgeCoordinates146_021
        (hMaps ⟨336, by decide⟩) edge146_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map337
        ⟨22, by decide⟩ edgeCoordinates146_022
        (hMaps ⟨337, by decide⟩) edge146_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map001
        ⟨23, by decide⟩ edgeCoordinates146_023
        (hMaps ⟨1, by decide⟩) edge146_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map107
        ⟨24, by decide⟩ edgeCoordinates146_024
        (hMaps ⟨107, by decide⟩) edge146_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map110
        ⟨25, by decide⟩ edgeCoordinates146_025
        (hMaps ⟨110, by decide⟩) edge146_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map338
        ⟨26, by decide⟩ edgeCoordinates146_026
        (hMaps ⟨338, by decide⟩) edge146_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map064
        ⟨27, by decide⟩ edgeCoordinates146_027
        (hMaps ⟨64, by decide⟩) edge146_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map295
        ⟨28, by decide⟩ edgeCoordinates146_028
        (hMaps ⟨295, by decide⟩) edge146_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map194
        ⟨29, by decide⟩ edgeCoordinates146_029
        (hMaps ⟨194, by decide⟩) edge146_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node146) (decodedNode node028) map327
        ⟨30, by decide⟩ edgeCoordinates146_030
        (hMaps ⟨327, by decide⟩) edge146_030_valid⟩
  · decide
#print axioms node146_rule

theorem node147_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨147, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨147, by decide⟩
    (fun m : Fin 7 => actualChild node147 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node147) (decodedNode node137) map000
        ⟨0, by decide⟩ edgeCoordinates147_000
        (hMaps ⟨0, by decide⟩) edge147_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node147) (decodedNode node125) map000
        ⟨1, by decide⟩ edgeCoordinates147_001
        (hMaps ⟨0, by decide⟩) edge147_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node147) (decodedNode node125) map003
        ⟨2, by decide⟩ edgeCoordinates147_002
        (hMaps ⟨3, by decide⟩) edge147_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node147) (decodedNode node029) map000
        ⟨3, by decide⟩ edgeCoordinates147_003
        (hMaps ⟨0, by decide⟩) edge147_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node147) (decodedNode node029) map038
        ⟨4, by decide⟩ edgeCoordinates147_004
        (hMaps ⟨38, by decide⟩) edge147_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node147) (decodedNode node029) map301
        ⟨5, by decide⟩ edgeCoordinates147_005
        (hMaps ⟨301, by decide⟩) edge147_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node147) (decodedNode node029) map029
        ⟨6, by decide⟩ edgeCoordinates147_006
        (hMaps ⟨29, by decide⟩) edge147_006_valid⟩
  · decide
#print axioms node147_rule

theorem node148_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨148, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨148, by decide⟩
    (fun m : Fin 15 => actualChild node148 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node147) map000
        ⟨0, by decide⟩ edgeCoordinates148_000
        (hMaps ⟨0, by decide⟩) edge148_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node138) map000
        ⟨1, by decide⟩ edgeCoordinates148_001
        (hMaps ⟨0, by decide⟩) edge148_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node138) map038
        ⟨2, by decide⟩ edgeCoordinates148_002
        (hMaps ⟨38, by decide⟩) edge148_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node126) map000
        ⟨3, by decide⟩ edgeCoordinates148_003
        (hMaps ⟨0, by decide⟩) edge148_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node126) map039
        ⟨4, by decide⟩ edgeCoordinates148_004
        (hMaps ⟨39, by decide⟩) edge148_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node126) map062
        ⟨5, by decide⟩ edgeCoordinates148_005
        (hMaps ⟨62, by decide⟩) edge148_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node126) map339
        ⟨6, by decide⟩ edgeCoordinates148_006
        (hMaps ⟨339, by decide⟩) edge148_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node031) map000
        ⟨7, by decide⟩ edgeCoordinates148_007
        (hMaps ⟨0, by decide⟩) edge148_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node031) map290
        ⟨8, by decide⟩ edgeCoordinates148_008
        (hMaps ⟨290, by decide⟩) edge148_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node031) map027
        ⟨9, by decide⟩ edgeCoordinates148_009
        (hMaps ⟨27, by decide⟩) edge148_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node031) map038
        ⟨10, by decide⟩ edgeCoordinates148_010
        (hMaps ⟨38, by decide⟩) edge148_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node044) map007
        ⟨11, by decide⟩ edgeCoordinates148_011
        (hMaps ⟨7, by decide⟩) edge148_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node044) map301
        ⟨12, by decide⟩ edgeCoordinates148_012
        (hMaps ⟨301, by decide⟩) edge148_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node044) map112
        ⟨13, by decide⟩ edgeCoordinates148_013
        (hMaps ⟨112, by decide⟩) edge148_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node148) (decodedNode node044) map029
        ⟨14, by decide⟩ edgeCoordinates148_014
        (hMaps ⟨29, by decide⟩) edge148_014_valid⟩
  · decide
#print axioms node148_rule

theorem node149_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨149, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨149, by decide⟩
    (fun m : Fin 15 => actualChild node149 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node147) map000
        ⟨0, by decide⟩ edgeCoordinates149_000
        (hMaps ⟨0, by decide⟩) edge149_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node139) map000
        ⟨1, by decide⟩ edgeCoordinates149_001
        (hMaps ⟨0, by decide⟩) edge149_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node139) map021
        ⟨2, by decide⟩ edgeCoordinates149_002
        (hMaps ⟨21, by decide⟩) edge149_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node127) map000
        ⟨3, by decide⟩ edgeCoordinates149_003
        (hMaps ⟨0, by decide⟩) edge149_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node127) map038
        ⟨4, by decide⟩ edgeCoordinates149_004
        (hMaps ⟨38, by decide⟩) edge149_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node133) map170
        ⟨5, by decide⟩ edgeCoordinates149_005
        (hMaps ⟨170, by decide⟩) edge149_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node133) map003
        ⟨6, by decide⟩ edgeCoordinates149_006
        (hMaps ⟨3, by decide⟩) edge149_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node034) map000
        ⟨7, by decide⟩ edgeCoordinates149_007
        (hMaps ⟨0, by decide⟩) edge149_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node034) map116
        ⟨8, by decide⟩ edgeCoordinates149_008
        (hMaps ⟨116, by decide⟩) edge149_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node034) map038
        ⟨9, by decide⟩ edgeCoordinates149_009
        (hMaps ⟨38, by decide⟩) edge149_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node034) map071
        ⟨10, by decide⟩ edgeCoordinates149_010
        (hMaps ⟨71, by decide⟩) edge149_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node034) map064
        ⟨11, by decide⟩ edgeCoordinates149_011
        (hMaps ⟨64, by decide⟩) edge149_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node034) map331
        ⟨12, by decide⟩ edgeCoordinates149_012
        (hMaps ⟨331, by decide⟩) edge149_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node034) map272
        ⟨13, by decide⟩ edgeCoordinates149_013
        (hMaps ⟨272, by decide⟩) edge149_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node149) (decodedNode node034) map151
        ⟨14, by decide⟩ edgeCoordinates149_014
        (hMaps ⟨151, by decide⟩) edge149_014_valid⟩
  · decide
#print axioms node149_rule

theorem node150_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨150, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨150, by decide⟩
    (fun m : Fin 15 => actualChild node150 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node147) map000
        ⟨0, by decide⟩ edgeCoordinates150_000
        (hMaps ⟨0, by decide⟩) edge150_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node140) map000
        ⟨1, by decide⟩ edgeCoordinates150_001
        (hMaps ⟨0, by decide⟩) edge150_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node140) map038
        ⟨2, by decide⟩ edgeCoordinates150_002
        (hMaps ⟨38, by decide⟩) edge150_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node126) map004
        ⟨3, by decide⟩ edgeCoordinates150_003
        (hMaps ⟨4, by decide⟩) edge150_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node126) map178
        ⟨4, by decide⟩ edgeCoordinates150_004
        (hMaps ⟨178, by decide⟩) edge150_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node126) map003
        ⟨5, by decide⟩ edgeCoordinates150_005
        (hMaps ⟨3, by decide⟩) edge150_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node126) map032
        ⟨6, by decide⟩ edgeCoordinates150_006
        (hMaps ⟨32, by decide⟩) edge150_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node036) map000
        ⟨7, by decide⟩ edgeCoordinates150_007
        (hMaps ⟨0, by decide⟩) edge150_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node036) map290
        ⟨8, by decide⟩ edgeCoordinates150_008
        (hMaps ⟨290, by decide⟩) edge150_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node036) map027
        ⟨9, by decide⟩ edgeCoordinates150_009
        (hMaps ⟨27, by decide⟩) edge150_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node036) map038
        ⟨10, by decide⟩ edgeCoordinates150_010
        (hMaps ⟨38, by decide⟩) edge150_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node036) map325
        ⟨11, by decide⟩ edgeCoordinates150_011
        (hMaps ⟨325, by decide⟩) edge150_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node036) map340
        ⟨12, by decide⟩ edgeCoordinates150_012
        (hMaps ⟨340, by decide⟩) edge150_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node036) map072
        ⟨13, by decide⟩ edgeCoordinates150_013
        (hMaps ⟨72, by decide⟩) edge150_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node150) (decodedNode node036) map112
        ⟨14, by decide⟩ edgeCoordinates150_014
        (hMaps ⟨112, by decide⟩) edge150_014_valid⟩
  · decide
#print axioms node150_rule

theorem node151_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨151, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨151, by decide⟩
    (fun m : Fin 31 => actualChild node151 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node149) map000
        ⟨0, by decide⟩ edgeCoordinates151_000
        (hMaps ⟨0, by decide⟩) edge151_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node148) map000
        ⟨1, by decide⟩ edgeCoordinates151_001
        (hMaps ⟨0, by decide⟩) edge151_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node150) map000
        ⟨2, by decide⟩ edgeCoordinates151_002
        (hMaps ⟨0, by decide⟩) edge151_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node141) map000
        ⟨3, by decide⟩ edgeCoordinates151_003
        (hMaps ⟨0, by decide⟩) edge151_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node141) map038
        ⟨4, by decide⟩ edgeCoordinates151_004
        (hMaps ⟨38, by decide⟩) edge151_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node141) map006
        ⟨5, by decide⟩ edgeCoordinates151_005
        (hMaps ⟨6, by decide⟩) edge151_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node141) map341
        ⟨6, by decide⟩ edgeCoordinates151_006
        (hMaps ⟨341, by decide⟩) edge151_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node128) map000
        ⟨7, by decide⟩ edgeCoordinates151_007
        (hMaps ⟨0, by decide⟩) edge151_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node128) map026
        ⟨8, by decide⟩ edgeCoordinates151_008
        (hMaps ⟨26, by decide⟩) edge151_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node128) map038
        ⟨9, by decide⟩ edgeCoordinates151_009
        (hMaps ⟨38, by decide⟩) edge151_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node128) map342
        ⟨10, by decide⟩ edgeCoordinates151_010
        (hMaps ⟨342, by decide⟩) edge151_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node135) map072
        ⟨11, by decide⟩ edgeCoordinates151_011
        (hMaps ⟨72, by decide⟩) edge151_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node135) map343
        ⟨12, by decide⟩ edgeCoordinates151_012
        (hMaps ⟨343, by decide⟩) edge151_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node135) map075
        ⟨13, by decide⟩ edgeCoordinates151_013
        (hMaps ⟨75, by decide⟩) edge151_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node135) map340
        ⟨14, by decide⟩ edgeCoordinates151_014
        (hMaps ⟨340, by decide⟩) edge151_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node037) map000
        ⟨15, by decide⟩ edgeCoordinates151_015
        (hMaps ⟨0, by decide⟩) edge151_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node037) map290
        ⟨16, by decide⟩ edgeCoordinates151_016
        (hMaps ⟨290, by decide⟩) edge151_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node037) map291
        ⟨17, by decide⟩ edgeCoordinates151_017
        (hMaps ⟨291, by decide⟩) edge151_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node037) map292
        ⟨18, by decide⟩ edgeCoordinates151_018
        (hMaps ⟨292, by decide⟩) edge151_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node037) map027
        ⟨19, by decide⟩ edgeCoordinates151_019
        (hMaps ⟨27, by decide⟩) edge151_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node037) map038
        ⟨20, by decide⟩ edgeCoordinates151_020
        (hMaps ⟨38, by decide⟩) edge151_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node037) map344
        ⟨21, by decide⟩ edgeCoordinates151_021
        (hMaps ⟨344, by decide⟩) edge151_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node037) map345
        ⟨22, by decide⟩ edgeCoordinates151_022
        (hMaps ⟨345, by decide⟩) edge151_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node051) map346
        ⟨23, by decide⟩ edgeCoordinates151_023
        (hMaps ⟨346, by decide⟩) edge151_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node051) map340
        ⟨24, by decide⟩ edgeCoordinates151_024
        (hMaps ⟨340, by decide⟩) edge151_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node051) map347
        ⟨25, by decide⟩ edgeCoordinates151_025
        (hMaps ⟨347, by decide⟩) edge151_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node051) map348
        ⟨26, by decide⟩ edgeCoordinates151_026
        (hMaps ⟨348, by decide⟩) edge151_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node051) map055
        ⟨27, by decide⟩ edgeCoordinates151_027
        (hMaps ⟨55, by decide⟩) edge151_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node051) map056
        ⟨28, by decide⟩ edgeCoordinates151_028
        (hMaps ⟨56, by decide⟩) edge151_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node051) map112
        ⟨29, by decide⟩ edgeCoordinates151_029
        (hMaps ⟨112, by decide⟩) edge151_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node151) (decodedNode node051) map072
        ⟨30, by decide⟩ edgeCoordinates151_030
        (hMaps ⟨72, by decide⟩) edge151_030_valid⟩
  · decide
#print axioms node151_rule

theorem node152_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨152, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨152, by decide⟩
    (fun m : Fin 7 => actualChild node152 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node152) (decodedNode node137) map000
        ⟨0, by decide⟩ edgeCoordinates152_000
        (hMaps ⟨0, by decide⟩) edge152_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node152) (decodedNode node120) map003
        ⟨1, by decide⟩ edgeCoordinates152_001
        (hMaps ⟨3, by decide⟩) edge152_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node152) (decodedNode node120) map207
        ⟨2, by decide⟩ edgeCoordinates152_002
        (hMaps ⟨207, by decide⟩) edge152_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node152) (decodedNode node039) map000
        ⟨3, by decide⟩ edgeCoordinates152_003
        (hMaps ⟨0, by decide⟩) edge152_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node152) (decodedNode node039) map039
        ⟨4, by decide⟩ edgeCoordinates152_004
        (hMaps ⟨39, by decide⟩) edge152_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node152) (decodedNode node039) map217
        ⟨5, by decide⟩ edgeCoordinates152_005
        (hMaps ⟨217, by decide⟩) edge152_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node152) (decodedNode node039) map029
        ⟨6, by decide⟩ edgeCoordinates152_006
        (hMaps ⟨29, by decide⟩) edge152_006_valid⟩
  · decide
#print axioms node152_rule

theorem node153_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨153, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨153, by decide⟩
    (fun m : Fin 15 => actualChild node153 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node147) map000
        ⟨0, by decide⟩ edgeCoordinates153_000
        (hMaps ⟨0, by decide⟩) edge153_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node142) map000
        ⟨1, by decide⟩ edgeCoordinates153_001
        (hMaps ⟨0, by decide⟩) edge153_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node152) map000
        ⟨2, by decide⟩ edgeCoordinates153_002
        (hMaps ⟨0, by decide⟩) edge153_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node129) map000
        ⟨3, by decide⟩ edgeCoordinates153_003
        (hMaps ⟨0, by decide⟩) edge153_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node129) map301
        ⟨4, by decide⟩ edgeCoordinates153_004
        (hMaps ⟨301, by decide⟩) edge153_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node129) map029
        ⟨5, by decide⟩ edgeCoordinates153_005
        (hMaps ⟨29, by decide⟩) edge153_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node129) map003
        ⟨6, by decide⟩ edgeCoordinates153_006
        (hMaps ⟨3, by decide⟩) edge153_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node040) map000
        ⟨7, by decide⟩ edgeCoordinates153_007
        (hMaps ⟨0, by decide⟩) edge153_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node040) map039
        ⟨8, by decide⟩ edgeCoordinates153_008
        (hMaps ⟨39, by decide⟩) edge153_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node040) map027
        ⟨9, by decide⟩ edgeCoordinates153_009
        (hMaps ⟨27, by decide⟩) edge153_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node040) map167
        ⟨10, by decide⟩ edgeCoordinates153_010
        (hMaps ⟨167, by decide⟩) edge153_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node040) map301
        ⟨11, by decide⟩ edgeCoordinates153_011
        (hMaps ⟨301, by decide⟩) edge153_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node040) map064
        ⟨12, by decide⟩ edgeCoordinates153_012
        (hMaps ⟨64, by decide⟩) edge153_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node040) map029
        ⟨13, by decide⟩ edgeCoordinates153_013
        (hMaps ⟨29, by decide⟩) edge153_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node153) (decodedNode node040) map072
        ⟨14, by decide⟩ edgeCoordinates153_014
        (hMaps ⟨72, by decide⟩) edge153_014_valid⟩
  · decide
#print axioms node153_rule

theorem node154_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨154, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨154, by decide⟩
    (fun m : Fin 15 => actualChild node154 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node152) map000
        ⟨0, by decide⟩ edgeCoordinates154_000
        (hMaps ⟨0, by decide⟩) edge154_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node138) map038
        ⟨1, by decide⟩ edgeCoordinates154_001
        (hMaps ⟨38, by decide⟩) edge154_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node138) map021
        ⟨2, by decide⟩ edgeCoordinates154_002
        (hMaps ⟨21, by decide⟩) edge154_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node123) map003
        ⟨3, by decide⟩ edgeCoordinates154_003
        (hMaps ⟨3, by decide⟩) edge154_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node123) map206
        ⟨4, by decide⟩ edgeCoordinates154_004
        (hMaps ⟨206, by decide⟩) edge154_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node123) map065
        ⟨5, by decide⟩ edgeCoordinates154_005
        (hMaps ⟨65, by decide⟩) edge154_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node123) map207
        ⟨6, by decide⟩ edgeCoordinates154_006
        (hMaps ⟨207, by decide⟩) edge154_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node041) map000
        ⟨7, by decide⟩ edgeCoordinates154_007
        (hMaps ⟨0, by decide⟩) edge154_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node041) map290
        ⟨8, by decide⟩ edgeCoordinates154_008
        (hMaps ⟨290, by decide⟩) edge154_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node041) map039
        ⟨9, by decide⟩ edgeCoordinates154_009
        (hMaps ⟨39, by decide⟩) edge154_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node041) map027
        ⟨10, by decide⟩ edgeCoordinates154_010
        (hMaps ⟨27, by decide⟩) edge154_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node041) map245
        ⟨11, by decide⟩ edgeCoordinates154_011
        (hMaps ⟨245, by decide⟩) edge154_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node041) map217
        ⟨12, by decide⟩ edgeCoordinates154_012
        (hMaps ⟨217, by decide⟩) edge154_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node041) map141
        ⟨13, by decide⟩ edgeCoordinates154_013
        (hMaps ⟨141, by decide⟩) edge154_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node154) (decodedNode node041) map182
        ⟨14, by decide⟩ edgeCoordinates154_014
        (hMaps ⟨182, by decide⟩) edge154_014_valid⟩
  · decide
#print axioms node154_rule

theorem node155_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨155, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨155, by decide⟩
    (fun m : Fin 15 => actualChild node155 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node152) map000
        ⟨0, by decide⟩ edgeCoordinates155_000
        (hMaps ⟨0, by decide⟩) edge155_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node139) map021
        ⟨1, by decide⟩ edgeCoordinates155_001
        (hMaps ⟨21, by decide⟩) edge155_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node139) map002
        ⟨2, by decide⟩ edgeCoordinates155_002
        (hMaps ⟨2, by decide⟩) edge155_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node122) map003
        ⟨3, by decide⟩ edgeCoordinates155_003
        (hMaps ⟨3, by decide⟩) edge155_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node122) map032
        ⟨4, by decide⟩ edgeCoordinates155_004
        (hMaps ⟨32, by decide⟩) edge155_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node122) map067
        ⟨5, by decide⟩ edgeCoordinates155_005
        (hMaps ⟨67, by decide⟩) edge155_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node122) map178
        ⟨6, by decide⟩ edgeCoordinates155_006
        (hMaps ⟨178, by decide⟩) edge155_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node042) map000
        ⟨7, by decide⟩ edgeCoordinates155_007
        (hMaps ⟨0, by decide⟩) edge155_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node042) map116
        ⟨8, by decide⟩ edgeCoordinates155_008
        (hMaps ⟨116, by decide⟩) edge155_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node042) map026
        ⟨9, by decide⟩ edgeCoordinates155_009
        (hMaps ⟨26, by decide⟩) edge155_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node042) map027
        ⟨10, by decide⟩ edgeCoordinates155_010
        (hMaps ⟨27, by decide⟩) edge155_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node042) map072
        ⟨11, by decide⟩ edgeCoordinates155_011
        (hMaps ⟨72, by decide⟩) edge155_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node042) map349
        ⟨12, by decide⟩ edgeCoordinates155_012
        (hMaps ⟨349, by decide⟩) edge155_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node042) map064
        ⟨13, by decide⟩ edgeCoordinates155_013
        (hMaps ⟨64, by decide⟩) edge155_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node155) (decodedNode node042) map056
        ⟨14, by decide⟩ edgeCoordinates155_014
        (hMaps ⟨56, by decide⟩) edge155_014_valid⟩
  · decide
#print axioms node155_rule

theorem node156_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨156, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨156, by decide⟩
    (fun m : Fin 15 => actualChild node156 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node152) map000
        ⟨0, by decide⟩ edgeCoordinates156_000
        (hMaps ⟨0, by decide⟩) edge156_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node140) map038
        ⟨1, by decide⟩ edgeCoordinates156_001
        (hMaps ⟨38, by decide⟩) edge156_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node140) map002
        ⟨2, by decide⟩ edgeCoordinates156_002
        (hMaps ⟨2, by decide⟩) edge156_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node130) map000
        ⟨3, by decide⟩ edgeCoordinates156_003
        (hMaps ⟨0, by decide⟩) edge156_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node130) map027
        ⟨4, by decide⟩ edgeCoordinates156_004
        (hMaps ⟨27, by decide⟩) edge156_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node121) map069
        ⟨5, by decide⟩ edgeCoordinates156_005
        (hMaps ⟨69, by decide⟩) edge156_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node121) map178
        ⟨6, by decide⟩ edgeCoordinates156_006
        (hMaps ⟨178, by decide⟩) edge156_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node043) map000
        ⟨7, by decide⟩ edgeCoordinates156_007
        (hMaps ⟨0, by decide⟩) edge156_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node043) map290
        ⟨8, by decide⟩ edgeCoordinates156_008
        (hMaps ⟨290, by decide⟩) edge156_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node043) map209
        ⟨9, by decide⟩ edgeCoordinates156_009
        (hMaps ⟨209, by decide⟩) edge156_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node043) map027
        ⟨10, by decide⟩ edgeCoordinates156_010
        (hMaps ⟨27, by decide⟩) edge156_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node052) map350
        ⟨11, by decide⟩ edgeCoordinates156_011
        (hMaps ⟨350, by decide⟩) edge156_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node052) map072
        ⟨12, by decide⟩ edgeCoordinates156_012
        (hMaps ⟨72, by decide⟩) edge156_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node052) map064
        ⟨13, by decide⟩ edgeCoordinates156_013
        (hMaps ⟨64, by decide⟩) edge156_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node156) (decodedNode node052) map141
        ⟨14, by decide⟩ edgeCoordinates156_014
        (hMaps ⟨141, by decide⟩) edge156_014_valid⟩
  · decide
#print axioms node156_rule

theorem node157_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨157, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨157, by decide⟩
    (fun m : Fin 15 => actualChild node157 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node142) map000
        ⟨0, by decide⟩ edgeCoordinates157_000
        (hMaps ⟨0, by decide⟩) edge157_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node138) map038
        ⟨1, by decide⟩ edgeCoordinates157_001
        (hMaps ⟨38, by decide⟩) edge157_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node138) map272
        ⟨2, by decide⟩ edgeCoordinates157_002
        (hMaps ⟨272, by decide⟩) edge157_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node130) map302
        ⟨3, by decide⟩ edgeCoordinates157_003
        (hMaps ⟨302, by decide⟩) edge157_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node130) map073
        ⟨4, by decide⟩ edgeCoordinates157_004
        (hMaps ⟨73, by decide⟩) edge157_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node130) map003
        ⟨5, by decide⟩ edgeCoordinates157_005
        (hMaps ⟨3, by decide⟩) edge157_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node130) map206
        ⟨6, by decide⟩ edgeCoordinates157_006
        (hMaps ⟨206, by decide⟩) edge157_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node045) map000
        ⟨7, by decide⟩ edgeCoordinates157_007
        (hMaps ⟨0, by decide⟩) edge157_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node045) map290
        ⟨8, by decide⟩ edgeCoordinates157_008
        (hMaps ⟨290, by decide⟩) edge157_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node045) map039
        ⟨9, by decide⟩ edgeCoordinates157_009
        (hMaps ⟨39, by decide⟩) edge157_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node045) map328
        ⟨10, by decide⟩ edgeCoordinates157_010
        (hMaps ⟨328, by decide⟩) edge157_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node045) map029
        ⟨11, by decide⟩ edgeCoordinates157_011
        (hMaps ⟨29, by decide⟩) edge157_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node045) map301
        ⟨12, by decide⟩ edgeCoordinates157_012
        (hMaps ⟨301, by decide⟩) edge157_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node045) map072
        ⟨13, by decide⟩ edgeCoordinates157_013
        (hMaps ⟨72, by decide⟩) edge157_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node157) (decodedNode node045) map351
        ⟨14, by decide⟩ edgeCoordinates157_014
        (hMaps ⟨351, by decide⟩) edge157_014_valid⟩
  · decide
#print axioms node157_rule

theorem node158_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨158, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨158, by decide⟩
    (fun m : Fin 31 => actualChild node158 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node153) map000
        ⟨0, by decide⟩ edgeCoordinates158_000
        (hMaps ⟨0, by decide⟩) edge158_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node148) map000
        ⟨1, by decide⟩ edgeCoordinates158_001
        (hMaps ⟨0, by decide⟩) edge158_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node148) map029
        ⟨2, by decide⟩ edgeCoordinates158_002
        (hMaps ⟨29, by decide⟩) edge158_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node143) map000
        ⟨3, by decide⟩ edgeCoordinates158_003
        (hMaps ⟨0, by decide⟩) edge158_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node157) map000
        ⟨4, by decide⟩ edgeCoordinates158_004
        (hMaps ⟨0, by decide⟩) edge158_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node154) map029
        ⟨5, by decide⟩ edgeCoordinates158_005
        (hMaps ⟨29, by decide⟩) edge158_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node154) map000
        ⟨6, by decide⟩ edgeCoordinates158_006
        (hMaps ⟨0, by decide⟩) edge158_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node131) map000
        ⟨7, by decide⟩ edgeCoordinates158_007
        (hMaps ⟨0, by decide⟩) edge158_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node131) map039
        ⟨8, by decide⟩ edgeCoordinates158_008
        (hMaps ⟨39, by decide⟩) edge158_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node131) map064
        ⟨9, by decide⟩ edgeCoordinates158_009
        (hMaps ⟨64, by decide⟩) edge158_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node131) map301
        ⟨10, by decide⟩ edgeCoordinates158_010
        (hMaps ⟨301, by decide⟩) edge158_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node131) map072
        ⟨11, by decide⟩ edgeCoordinates158_011
        (hMaps ⟨72, by decide⟩) edge158_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node131) map029
        ⟨12, by decide⟩ edgeCoordinates158_012
        (hMaps ⟨29, by decide⟩) edge158_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node131) map062
        ⟨13, by decide⟩ edgeCoordinates158_013
        (hMaps ⟨62, by decide⟩) edge158_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node131) map339
        ⟨14, by decide⟩ edgeCoordinates158_014
        (hMaps ⟨339, by decide⟩) edge158_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map000
        ⟨15, by decide⟩ edgeCoordinates158_015
        (hMaps ⟨0, by decide⟩) edge158_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map290
        ⟨16, by decide⟩ edgeCoordinates158_016
        (hMaps ⟨290, by decide⟩) edge158_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map039
        ⟨17, by decide⟩ edgeCoordinates158_017
        (hMaps ⟨39, by decide⟩) edge158_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map328
        ⟨18, by decide⟩ edgeCoordinates158_018
        (hMaps ⟨328, by decide⟩) edge158_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map027
        ⟨19, by decide⟩ edgeCoordinates158_019
        (hMaps ⟨27, by decide⟩) edge158_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map303
        ⟨20, by decide⟩ edgeCoordinates158_020
        (hMaps ⟨303, by decide⟩) edge158_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map167
        ⟨21, by decide⟩ edgeCoordinates158_021
        (hMaps ⟨167, by decide⟩) edge158_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map352
        ⟨22, by decide⟩ edgeCoordinates158_022
        (hMaps ⟨352, by decide⟩) edge158_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map007
        ⟨23, by decide⟩ edgeCoordinates158_023
        (hMaps ⟨7, by decide⟩) edge158_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map301
        ⟨24, by decide⟩ edgeCoordinates158_024
        (hMaps ⟨301, by decide⟩) edge158_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map064
        ⟨25, by decide⟩ edgeCoordinates158_025
        (hMaps ⟨64, by decide⟩) edge158_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map318
        ⟨26, by decide⟩ edgeCoordinates158_026
        (hMaps ⟨318, by decide⟩) edge158_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map353
        ⟨27, by decide⟩ edgeCoordinates158_027
        (hMaps ⟨353, by decide⟩) edge158_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map029
        ⟨28, by decide⟩ edgeCoordinates158_028
        (hMaps ⟨29, by decide⟩) edge158_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map112
        ⟨29, by decide⟩ edgeCoordinates158_029
        (hMaps ⟨112, by decide⟩) edge158_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node158) (decodedNode node046) map072
        ⟨30, by decide⟩ edgeCoordinates158_030
        (hMaps ⟨72, by decide⟩) edge158_030_valid⟩
  · decide
#print axioms node158_rule

theorem node159_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨159, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨159, by decide⟩
    (fun m : Fin 31 => actualChild node159 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node155) map000
        ⟨0, by decide⟩ edgeCoordinates159_000
        (hMaps ⟨0, by decide⟩) edge159_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node154) map029
        ⟨1, by decide⟩ edgeCoordinates159_001
        (hMaps ⟨29, by decide⟩) edge159_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node156) map000
        ⟨2, by decide⟩ edgeCoordinates159_002
        (hMaps ⟨0, by decide⟩) edge159_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node141) map006
        ⟨3, by decide⟩ edgeCoordinates159_003
        (hMaps ⟨6, by decide⟩) edge159_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node141) map181
        ⟨4, by decide⟩ edgeCoordinates159_004
        (hMaps ⟨181, by decide⟩) edge159_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node141) map002
        ⟨5, by decide⟩ edgeCoordinates159_005
        (hMaps ⟨2, by decide⟩) edge159_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node141) map354
        ⟨6, by decide⟩ edgeCoordinates159_006
        (hMaps ⟨354, by decide⟩) edge159_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node132) map000
        ⟨7, by decide⟩ edgeCoordinates159_007
        (hMaps ⟨0, by decide⟩) edge159_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node132) map026
        ⟨8, by decide⟩ edgeCoordinates159_008
        (hMaps ⟨26, by decide⟩) edge159_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node132) map027
        ⟨9, by decide⟩ edgeCoordinates159_009
        (hMaps ⟨27, by decide⟩) edge159_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node132) map028
        ⟨10, by decide⟩ edgeCoordinates159_010
        (hMaps ⟨28, by decide⟩) edge159_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node124) map067
        ⟨11, by decide⟩ edgeCoordinates159_011
        (hMaps ⟨67, by decide⟩) edge159_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node124) map355
        ⟨12, by decide⟩ edgeCoordinates159_012
        (hMaps ⟨355, by decide⟩) edge159_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node124) map178
        ⟨13, by decide⟩ edgeCoordinates159_013
        (hMaps ⟨178, by decide⟩) edge159_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node124) map314
        ⟨14, by decide⟩ edgeCoordinates159_014
        (hMaps ⟨314, by decide⟩) edge159_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node047) map000
        ⟨15, by decide⟩ edgeCoordinates159_015
        (hMaps ⟨0, by decide⟩) edge159_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node047) map290
        ⟨16, by decide⟩ edgeCoordinates159_016
        (hMaps ⟨290, by decide⟩) edge159_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node047) map291
        ⟨17, by decide⟩ edgeCoordinates159_017
        (hMaps ⟨291, by decide⟩) edge159_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node047) map292
        ⟨18, by decide⟩ edgeCoordinates159_018
        (hMaps ⟨292, by decide⟩) edge159_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node047) map026
        ⟨19, by decide⟩ edgeCoordinates159_019
        (hMaps ⟨26, by decide⟩) edge159_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node047) map335
        ⟨20, by decide⟩ edgeCoordinates159_020
        (hMaps ⟨335, by decide⟩) edge159_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node047) map027
        ⟨21, by decide⟩ edgeCoordinates159_021
        (hMaps ⟨27, by decide⟩) edge159_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node047) map303
        ⟨22, by decide⟩ edgeCoordinates159_022
        (hMaps ⟨303, by decide⟩) edge159_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node053) map112
        ⟨23, by decide⟩ edgeCoordinates159_023
        (hMaps ⟨112, by decide⟩) edge159_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node053) map072
        ⟨24, by decide⟩ edgeCoordinates159_024
        (hMaps ⟨72, by decide⟩) edge159_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node053) map055
        ⟨25, by decide⟩ edgeCoordinates159_025
        (hMaps ⟨55, by decide⟩) edge159_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node053) map356
        ⟨26, by decide⟩ edgeCoordinates159_026
        (hMaps ⟨356, by decide⟩) edge159_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node053) map064
        ⟨27, by decide⟩ edgeCoordinates159_027
        (hMaps ⟨64, by decide⟩) edge159_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node053) map343
        ⟨28, by decide⟩ edgeCoordinates159_028
        (hMaps ⟨343, by decide⟩) edge159_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node053) map319
        ⟨29, by decide⟩ edgeCoordinates159_029
        (hMaps ⟨319, by decide⟩) edge159_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node159) (decodedNode node053) map056
        ⟨30, by decide⟩ edgeCoordinates159_030
        (hMaps ⟨56, by decide⟩) edge159_030_valid⟩
  · decide
#print axioms node159_rule

end
end TanukiT72.InternalRank16
