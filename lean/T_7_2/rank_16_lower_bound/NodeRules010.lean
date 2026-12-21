import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks010
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node160_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨160, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨160, by decide⟩
    (fun m : Fin 31 => actualChild node160 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node153) map000
        ⟨0, by decide⟩ edgeCoordinates160_000
        (hMaps ⟨0, by decide⟩) edge160_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node149) map000
        ⟨1, by decide⟩ edgeCoordinates160_001
        (hMaps ⟨0, by decide⟩) edge160_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node149) map072
        ⟨2, by decide⟩ edgeCoordinates160_002
        (hMaps ⟨72, by decide⟩) edge160_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node144) map000
        ⟨3, by decide⟩ edgeCoordinates160_003
        (hMaps ⟨0, by decide⟩) edge160_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node144) map021
        ⟨4, by decide⟩ edgeCoordinates160_004
        (hMaps ⟨21, by decide⟩) edge160_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node155) map025
        ⟨5, by decide⟩ edgeCoordinates160_005
        (hMaps ⟨25, by decide⟩) edge160_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node155) map000
        ⟨6, by decide⟩ edgeCoordinates160_006
        (hMaps ⟨0, by decide⟩) edge160_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node134) map000
        ⟨7, by decide⟩ edgeCoordinates160_007
        (hMaps ⟨0, by decide⟩) edge160_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node134) map027
        ⟨8, by decide⟩ edgeCoordinates160_008
        (hMaps ⟨27, by decide⟩) edge160_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node134) map064
        ⟨9, by decide⟩ edgeCoordinates160_009
        (hMaps ⟨64, by decide⟩) edge160_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node134) map178
        ⟨10, by decide⟩ edgeCoordinates160_010
        (hMaps ⟨178, by decide⟩) edge160_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node134) map072
        ⟨11, by decide⟩ edgeCoordinates160_011
        (hMaps ⟨72, by decide⟩) edge160_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node134) map075
        ⟨12, by decide⟩ edgeCoordinates160_012
        (hMaps ⟨75, by decide⟩) edge160_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node134) map032
        ⟨13, by decide⟩ edgeCoordinates160_013
        (hMaps ⟨32, by decide⟩) edge160_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node134) map003
        ⟨14, by decide⟩ edgeCoordinates160_014
        (hMaps ⟨3, by decide⟩) edge160_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map000
        ⟨15, by decide⟩ edgeCoordinates160_015
        (hMaps ⟨0, by decide⟩) edge160_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map116
        ⟨16, by decide⟩ edgeCoordinates160_016
        (hMaps ⟨116, by decide⟩) edge160_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map026
        ⟨17, by decide⟩ edgeCoordinates160_017
        (hMaps ⟨26, by decide⟩) edge160_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map294
        ⟨18, by decide⟩ edgeCoordinates160_018
        (hMaps ⟨294, by decide⟩) edge160_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map027
        ⟨19, by decide⟩ edgeCoordinates160_019
        (hMaps ⟨27, by decide⟩) edge160_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map357
        ⟨20, by decide⟩ edgeCoordinates160_020
        (hMaps ⟨357, by decide⟩) edge160_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map028
        ⟨21, by decide⟩ edgeCoordinates160_021
        (hMaps ⟨28, by decide⟩) edge160_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map062
        ⟨22, by decide⟩ edgeCoordinates160_022
        (hMaps ⟨62, by decide⟩) edge160_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map107
        ⟨23, by decide⟩ edgeCoordinates160_023
        (hMaps ⟨107, by decide⟩) edge160_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map330
        ⟨24, by decide⟩ edgeCoordinates160_024
        (hMaps ⟨330, by decide⟩) edge160_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map064
        ⟨25, by decide⟩ edgeCoordinates160_025
        (hMaps ⟨64, by decide⟩) edge160_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map331
        ⟨26, by decide⟩ edgeCoordinates160_026
        (hMaps ⟨331, by decide⟩) edge160_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map056
        ⟨27, by decide⟩ edgeCoordinates160_027
        (hMaps ⟨56, by decide⟩) edge160_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map343
        ⟨28, by decide⟩ edgeCoordinates160_028
        (hMaps ⟨343, by decide⟩) edge160_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map349
        ⟨29, by decide⟩ edgeCoordinates160_029
        (hMaps ⟨349, by decide⟩) edge160_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node160) (decodedNode node048) map072
        ⟨30, by decide⟩ edgeCoordinates160_030
        (hMaps ⟨72, by decide⟩) edge160_030_valid⟩
  · decide
#print axioms node160_rule

theorem node161_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨161, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨161, by decide⟩
    (fun m : Fin 31 => actualChild node161 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node144) map021
        ⟨0, by decide⟩ edgeCoordinates161_000
        (hMaps ⟨21, by decide⟩) edge161_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node157) map000
        ⟨1, by decide⟩ edgeCoordinates161_001
        (hMaps ⟨0, by decide⟩) edge161_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node145) map000
        ⟨2, by decide⟩ edgeCoordinates161_002
        (hMaps ⟨0, by decide⟩) edge161_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node141) map341
        ⟨3, by decide⟩ edgeCoordinates161_003
        (hMaps ⟨341, by decide⟩) edge161_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node141) map181
        ⟨4, by decide⟩ edgeCoordinates161_004
        (hMaps ⟨181, by decide⟩) edge161_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node141) map101
        ⟨5, by decide⟩ edgeCoordinates161_005
        (hMaps ⟨101, by decide⟩) edge161_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node141) map325
        ⟨6, by decide⟩ edgeCoordinates161_006
        (hMaps ⟨325, by decide⟩) edge161_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node132) map316
        ⟨7, by decide⟩ edgeCoordinates161_007
        (hMaps ⟨316, by decide⟩) edge161_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node132) map067
        ⟨8, by decide⟩ edgeCoordinates161_008
        (hMaps ⟨67, by decide⟩) edge161_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node132) map358
        ⟨9, by decide⟩ edgeCoordinates161_009
        (hMaps ⟨358, by decide⟩) edge161_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node132) map359
        ⟨10, by decide⟩ edgeCoordinates161_010
        (hMaps ⟨359, by decide⟩) edge161_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node132) map003
        ⟨11, by decide⟩ edgeCoordinates161_011
        (hMaps ⟨3, by decide⟩) edge161_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node132) map052
        ⟨12, by decide⟩ edgeCoordinates161_012
        (hMaps ⟨52, by decide⟩) edge161_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node132) map032
        ⟨13, by decide⟩ edgeCoordinates161_013
        (hMaps ⟨32, by decide⟩) edge161_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node132) map024
        ⟨14, by decide⟩ edgeCoordinates161_014
        (hMaps ⟨24, by decide⟩) edge161_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map000
        ⟨15, by decide⟩ edgeCoordinates161_015
        (hMaps ⟨0, by decide⟩) edge161_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map290
        ⟨16, by decide⟩ edgeCoordinates161_016
        (hMaps ⟨290, by decide⟩) edge161_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map291
        ⟨17, by decide⟩ edgeCoordinates161_017
        (hMaps ⟨291, by decide⟩) edge161_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map027
        ⟨18, by decide⟩ edgeCoordinates161_018
        (hMaps ⟨27, by decide⟩) edge161_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map026
        ⟨19, by decide⟩ edgeCoordinates161_019
        (hMaps ⟨26, by decide⟩) edge161_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map360
        ⟨20, by decide⟩ edgeCoordinates161_020
        (hMaps ⟨360, by decide⟩) edge161_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map361
        ⟨21, by decide⟩ edgeCoordinates161_021
        (hMaps ⟨361, by decide⟩) edge161_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map028
        ⟨22, by decide⟩ edgeCoordinates161_022
        (hMaps ⟨28, by decide⟩) edge161_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map001
        ⟨23, by decide⟩ edgeCoordinates161_023
        (hMaps ⟨1, by decide⟩) edge161_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map107
        ⟨24, by decide⟩ edgeCoordinates161_024
        (hMaps ⟨107, by decide⟩) edge161_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map362
        ⟨25, by decide⟩ edgeCoordinates161_025
        (hMaps ⟨362, by decide⟩) edge161_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map084
        ⟨26, by decide⟩ edgeCoordinates161_026
        (hMaps ⟨84, by decide⟩) edge161_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map064
        ⟨27, by decide⟩ edgeCoordinates161_027
        (hMaps ⟨64, by decide⟩) edge161_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map318
        ⟨28, by decide⟩ edgeCoordinates161_028
        (hMaps ⟨318, by decide⟩) edge161_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map319
        ⟨29, by decide⟩ edgeCoordinates161_029
        (hMaps ⟨319, by decide⟩) edge161_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node161) (decodedNode node050) map057
        ⟨30, by decide⟩ edgeCoordinates161_030
        (hMaps ⟨57, by decide⟩) edge161_030_valid⟩
  · decide
#print axioms node161_rule

theorem node162_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨162, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨162, by decide⟩
    (fun m : Fin 31 => actualChild node162 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node153) map000
        ⟨0, by decide⟩ edgeCoordinates162_000
        (hMaps ⟨0, by decide⟩) edge162_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node150) map000
        ⟨1, by decide⟩ edgeCoordinates162_001
        (hMaps ⟨0, by decide⟩) edge162_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node150) map062
        ⟨2, by decide⟩ edgeCoordinates162_002
        (hMaps ⟨62, by decide⟩) edge162_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node145) map000
        ⟨3, by decide⟩ edgeCoordinates162_003
        (hMaps ⟨0, by decide⟩) edge162_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node145) map021
        ⟨4, by decide⟩ edgeCoordinates162_004
        (hMaps ⟨21, by decide⟩) edge162_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node156) map217
        ⟨5, by decide⟩ edgeCoordinates162_005
        (hMaps ⟨217, by decide⟩) edge162_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node156) map000
        ⟨6, by decide⟩ edgeCoordinates162_006
        (hMaps ⟨0, by decide⟩) edge162_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node131) map050
        ⟨7, by decide⟩ edgeCoordinates162_007
        (hMaps ⟨50, by decide⟩) edge162_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node131) map363
        ⟨8, by decide⟩ edgeCoordinates162_008
        (hMaps ⟨363, by decide⟩) edge162_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node131) map069
        ⟨9, by decide⟩ edgeCoordinates162_009
        (hMaps ⟨69, by decide⟩) edge162_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node131) map178
        ⟨10, by decide⟩ edgeCoordinates162_010
        (hMaps ⟨178, by decide⟩) edge162_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node131) map364
        ⟨11, by decide⟩ edgeCoordinates162_011
        (hMaps ⟨364, by decide⟩) edge162_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node131) map067
        ⟨12, by decide⟩ edgeCoordinates162_012
        (hMaps ⟨67, by decide⟩) edge162_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node131) map003
        ⟨13, by decide⟩ edgeCoordinates162_013
        (hMaps ⟨3, by decide⟩) edge162_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node131) map032
        ⟨14, by decide⟩ edgeCoordinates162_014
        (hMaps ⟨32, by decide⟩) edge162_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map000
        ⟨15, by decide⟩ edgeCoordinates162_015
        (hMaps ⟨0, by decide⟩) edge162_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map290
        ⟨16, by decide⟩ edgeCoordinates162_016
        (hMaps ⟨290, by decide⟩) edge162_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map026
        ⟨17, by decide⟩ edgeCoordinates162_017
        (hMaps ⟨26, by decide⟩) edge162_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map332
        ⟨18, by decide⟩ edgeCoordinates162_018
        (hMaps ⟨332, by decide⟩) edge162_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map027
        ⟨19, by decide⟩ edgeCoordinates162_019
        (hMaps ⟨27, by decide⟩) edge162_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map303
        ⟨20, by decide⟩ edgeCoordinates162_020
        (hMaps ⟨303, by decide⟩) edge162_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map028
        ⟨21, by decide⟩ edgeCoordinates162_021
        (hMaps ⟨28, by decide⟩) edge162_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map062
        ⟨22, by decide⟩ edgeCoordinates162_022
        (hMaps ⟨62, by decide⟩) edge162_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map333
        ⟨23, by decide⟩ edgeCoordinates162_023
        (hMaps ⟨333, by decide⟩) edge162_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map107
        ⟨24, by decide⟩ edgeCoordinates162_024
        (hMaps ⟨107, by decide⟩) edge162_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map064
        ⟨25, by decide⟩ edgeCoordinates162_025
        (hMaps ⟨64, by decide⟩) edge162_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map318
        ⟨26, by decide⟩ edgeCoordinates162_026
        (hMaps ⟨318, by decide⟩) edge162_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map365
        ⟨27, by decide⟩ edgeCoordinates162_027
        (hMaps ⟨365, by decide⟩) edge162_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map020
        ⟨28, by decide⟩ edgeCoordinates162_028
        (hMaps ⟨20, by decide⟩) edge162_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map072
        ⟨29, by decide⟩ edgeCoordinates162_029
        (hMaps ⟨72, by decide⟩) edge162_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node162) (decodedNode node054) map112
        ⟨30, by decide⟩ edgeCoordinates162_030
        (hMaps ⟨112, by decide⟩) edge162_030_valid⟩
  · decide
#print axioms node162_rule

theorem node163_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨163, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨163, by decide⟩
    (fun m : Fin 63 => actualChild node163 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node160) map000
        ⟨0, by decide⟩ edgeCoordinates163_000
        (hMaps ⟨0, by decide⟩) edge163_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node158) map000
        ⟨1, by decide⟩ edgeCoordinates163_001
        (hMaps ⟨0, by decide⟩) edge163_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node162) map000
        ⟨2, by decide⟩ edgeCoordinates163_002
        (hMaps ⟨0, by decide⟩) edge163_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node151) map000
        ⟨3, by decide⟩ edgeCoordinates163_003
        (hMaps ⟨0, by decide⟩) edge163_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node151) map272
        ⟨4, by decide⟩ edgeCoordinates163_004
        (hMaps ⟨272, by decide⟩) edge163_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node151) map062
        ⟨5, by decide⟩ edgeCoordinates163_005
        (hMaps ⟨62, by decide⟩) edge163_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node151) map072
        ⟨6, by decide⟩ edgeCoordinates163_006
        (hMaps ⟨72, by decide⟩) edge163_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node146) map000
        ⟨7, by decide⟩ edgeCoordinates163_007
        (hMaps ⟨0, by decide⟩) edge163_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node161) map072
        ⟨8, by decide⟩ edgeCoordinates163_008
        (hMaps ⟨72, by decide⟩) edge163_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node146) map021
        ⟨9, by decide⟩ edgeCoordinates163_009
        (hMaps ⟨21, by decide⟩) edge163_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node161) map000
        ⟨10, by decide⟩ edgeCoordinates163_010
        (hMaps ⟨0, by decide⟩) edge163_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node159) map366
        ⟨11, by decide⟩ edgeCoordinates163_011
        (hMaps ⟨366, by decide⟩) edge163_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node159) map025
        ⟨12, by decide⟩ edgeCoordinates163_012
        (hMaps ⟨25, by decide⟩) edge163_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node159) map000
        ⟨13, by decide⟩ edgeCoordinates163_013
        (hMaps ⟨0, by decide⟩) edge163_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node159) map072
        ⟨14, by decide⟩ edgeCoordinates163_014
        (hMaps ⟨72, by decide⟩) edge163_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map000
        ⟨15, by decide⟩ edgeCoordinates163_015
        (hMaps ⟨0, by decide⟩) edge163_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map026
        ⟨16, by decide⟩ edgeCoordinates163_016
        (hMaps ⟨26, by decide⟩) edge163_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map027
        ⟨17, by decide⟩ edgeCoordinates163_017
        (hMaps ⟨27, by decide⟩) edge163_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map050
        ⟨18, by decide⟩ edgeCoordinates163_018
        (hMaps ⟨50, by decide⟩) edge163_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map064
        ⟨19, by decide⟩ edgeCoordinates163_019
        (hMaps ⟨64, by decide⟩) edge163_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map107
        ⟨20, by decide⟩ edgeCoordinates163_020
        (hMaps ⟨107, by decide⟩) edge163_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map178
        ⟨21, by decide⟩ edgeCoordinates163_021
        (hMaps ⟨178, by decide⟩) edge163_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map314
        ⟨22, by decide⟩ edgeCoordinates163_022
        (hMaps ⟨314, by decide⟩) edge163_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map072
        ⟨23, by decide⟩ edgeCoordinates163_023
        (hMaps ⟨72, by decide⟩) edge163_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map343
        ⟨24, by decide⟩ edgeCoordinates163_024
        (hMaps ⟨343, by decide⟩) edge163_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map075
        ⟨25, by decide⟩ edgeCoordinates163_025
        (hMaps ⟨75, by decide⟩) edge163_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map355
        ⟨26, by decide⟩ edgeCoordinates163_026
        (hMaps ⟨355, by decide⟩) edge163_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map062
        ⟨27, by decide⟩ edgeCoordinates163_027
        (hMaps ⟨62, by decide⟩) edge163_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map032
        ⟨28, by decide⟩ edgeCoordinates163_028
        (hMaps ⟨32, by decide⟩) edge163_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map052
        ⟨29, by decide⟩ edgeCoordinates163_029
        (hMaps ⟨52, by decide⟩) edge163_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node136) map003
        ⟨30, by decide⟩ edgeCoordinates163_030
        (hMaps ⟨3, by decide⟩) edge163_030_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map000
        ⟨31, by decide⟩ edgeCoordinates163_031
        (hMaps ⟨0, by decide⟩) edge163_031_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map290
        ⟨32, by decide⟩ edgeCoordinates163_032
        (hMaps ⟨290, by decide⟩) edge163_032_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map291
        ⟨33, by decide⟩ edgeCoordinates163_033
        (hMaps ⟨291, by decide⟩) edge163_033_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map292
        ⟨34, by decide⟩ edgeCoordinates163_034
        (hMaps ⟨292, by decide⟩) edge163_034_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map026
        ⟨35, by decide⟩ edgeCoordinates163_035
        (hMaps ⟨26, by decide⟩) edge163_035_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map335
        ⟨36, by decide⟩ edgeCoordinates163_036
        (hMaps ⟨335, by decide⟩) edge163_036_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map361
        ⟨37, by decide⟩ edgeCoordinates163_037
        (hMaps ⟨361, by decide⟩) edge163_037_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map367
        ⟨38, by decide⟩ edgeCoordinates163_038
        (hMaps ⟨367, by decide⟩) edge163_038_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map027
        ⟨39, by decide⟩ edgeCoordinates163_039
        (hMaps ⟨27, by decide⟩) edge163_039_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map303
        ⟨40, by decide⟩ edgeCoordinates163_040
        (hMaps ⟨303, by decide⟩) edge163_040_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map344
        ⟨41, by decide⟩ edgeCoordinates163_041
        (hMaps ⟨344, by decide⟩) edge163_041_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map368
        ⟨42, by decide⟩ edgeCoordinates163_042
        (hMaps ⟨368, by decide⟩) edge163_042_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map028
        ⟨43, by decide⟩ edgeCoordinates163_043
        (hMaps ⟨28, by decide⟩) edge163_043_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map369
        ⟨44, by decide⟩ edgeCoordinates163_044
        (hMaps ⟨369, by decide⟩) edge163_044_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map062
        ⟨45, by decide⟩ edgeCoordinates163_045
        (hMaps ⟨62, by decide⟩) edge163_045_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map299
        ⟨46, by decide⟩ edgeCoordinates163_046
        (hMaps ⟨299, by decide⟩) edge163_046_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map001
        ⟨47, by decide⟩ edgeCoordinates163_047
        (hMaps ⟨1, by decide⟩) edge163_047_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map107
        ⟨48, by decide⟩ edgeCoordinates163_048
        (hMaps ⟨107, by decide⟩) edge163_048_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map370
        ⟨49, by decide⟩ edgeCoordinates163_049
        (hMaps ⟨370, by decide⟩) edge163_049_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map084
        ⟨50, by decide⟩ edgeCoordinates163_050
        (hMaps ⟨84, by decide⟩) edge163_050_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map064
        ⟨51, by decide⟩ edgeCoordinates163_051
        (hMaps ⟨64, by decide⟩) edge163_051_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map318
        ⟨52, by decide⟩ edgeCoordinates163_052
        (hMaps ⟨318, by decide⟩) edge163_052_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map319
        ⟨53, by decide⟩ edgeCoordinates163_053
        (hMaps ⟨319, by decide⟩) edge163_053_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map371
        ⟨54, by decide⟩ edgeCoordinates163_054
        (hMaps ⟨371, by decide⟩) edge163_054_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map372
        ⟨55, by decide⟩ edgeCoordinates163_055
        (hMaps ⟨372, by decide⟩) edge163_055_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map056
        ⟨56, by decide⟩ edgeCoordinates163_056
        (hMaps ⟨56, by decide⟩) edge163_056_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map373
        ⟨57, by decide⟩ edgeCoordinates163_057
        (hMaps ⟨373, by decide⟩) edge163_057_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map343
        ⟨58, by decide⟩ edgeCoordinates163_058
        (hMaps ⟨343, by decide⟩) edge163_058_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map055
        ⟨59, by decide⟩ edgeCoordinates163_059
        (hMaps ⟨55, by decide⟩) edge163_059_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map356
        ⟨60, by decide⟩ edgeCoordinates163_060
        (hMaps ⟨356, by decide⟩) edge163_060_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map112
        ⟨61, by decide⟩ edgeCoordinates163_061
        (hMaps ⟨112, by decide⟩) edge163_061_valid⟩
    · exact ⟨coverOfEquations (decodedNode node163) (decodedNode node055) map072
        ⟨62, by decide⟩ edgeCoordinates163_062
        (hMaps ⟨72, by decide⟩) edge163_062_valid⟩
  · decide
#print axioms node163_rule

theorem node164_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨164, by decide⟩ := by
  exact NodeRule.leaf leaf164_proven
#print axioms node164_rule

theorem node165_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨165, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨165, by decide⟩
    (fun m : Fin 7 => actualChild node165 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node165) (decodedNode node164) map000
        ⟨0, by decide⟩ edgeCoordinates165_000
        (hMaps ⟨0, by decide⟩) edge165_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node165) (decodedNode node117) map000
        ⟨1, by decide⟩ edgeCoordinates165_001
        (hMaps ⟨0, by decide⟩) edge165_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node165) (decodedNode node117) map116
        ⟨2, by decide⟩ edgeCoordinates165_002
        (hMaps ⟨116, by decide⟩) edge165_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node165) (decodedNode node056) map000
        ⟨3, by decide⟩ edgeCoordinates165_003
        (hMaps ⟨0, by decide⟩) edge165_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node165) (decodedNode node056) map290
        ⟨4, by decide⟩ edgeCoordinates165_004
        (hMaps ⟨290, by decide⟩) edge165_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node165) (decodedNode node056) map002
        ⟨5, by decide⟩ edgeCoordinates165_005
        (hMaps ⟨2, by decide⟩) edge165_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node165) (decodedNode node056) map374
        ⟨6, by decide⟩ edgeCoordinates165_006
        (hMaps ⟨374, by decide⟩) edge165_006_valid⟩
  · decide
#print axioms node165_rule

theorem node166_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨166, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨166, by decide⟩
    (fun m : Fin 7 => actualChild node166 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node166) (decodedNode node164) map000
        ⟨0, by decide⟩ edgeCoordinates166_000
        (hMaps ⟨0, by decide⟩) edge166_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node166) (decodedNode node118) map000
        ⟨1, by decide⟩ edgeCoordinates166_001
        (hMaps ⟨0, by decide⟩) edge166_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node166) (decodedNode node118) map039
        ⟨2, by decide⟩ edgeCoordinates166_002
        (hMaps ⟨39, by decide⟩) edge166_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node166) (decodedNode node057) map000
        ⟨3, by decide⟩ edgeCoordinates166_003
        (hMaps ⟨0, by decide⟩) edge166_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node166) (decodedNode node057) map116
        ⟨4, by decide⟩ edgeCoordinates166_004
        (hMaps ⟨116, by decide⟩) edge166_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node166) (decodedNode node061) map209
        ⟨5, by decide⟩ edgeCoordinates166_005
        (hMaps ⟨209, by decide⟩) edge166_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node166) (decodedNode node061) map375
        ⟨6, by decide⟩ edgeCoordinates166_006
        (hMaps ⟨375, by decide⟩) edge166_006_valid⟩
  · decide
#print axioms node166_rule

theorem node167_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨167, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨167, by decide⟩
    (fun m : Fin 15 => actualChild node167 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node166) map000
        ⟨0, by decide⟩ edgeCoordinates167_000
        (hMaps ⟨0, by decide⟩) edge167_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node165) map000
        ⟨1, by decide⟩ edgeCoordinates167_001
        (hMaps ⟨0, by decide⟩) edge167_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node165) map003
        ⟨2, by decide⟩ edgeCoordinates167_002
        (hMaps ⟨3, by decide⟩) edge167_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node119) map000
        ⟨3, by decide⟩ edgeCoordinates167_003
        (hMaps ⟨0, by decide⟩) edge167_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node119) map116
        ⟨4, by decide⟩ edgeCoordinates167_004
        (hMaps ⟨116, by decide⟩) edge167_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node119) map114
        ⟨5, by decide⟩ edgeCoordinates167_005
        (hMaps ⟨114, by decide⟩) edge167_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node119) map376
        ⟨6, by decide⟩ edgeCoordinates167_006
        (hMaps ⟨376, by decide⟩) edge167_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node058) map000
        ⟨7, by decide⟩ edgeCoordinates167_007
        (hMaps ⟨0, by decide⟩) edge167_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node058) map290
        ⟨8, by decide⟩ edgeCoordinates167_008
        (hMaps ⟨290, by decide⟩) edge167_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node058) map116
        ⟨9, by decide⟩ edgeCoordinates167_009
        (hMaps ⟨116, by decide⟩) edge167_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node058) map377
        ⟨10, by decide⟩ edgeCoordinates167_010
        (hMaps ⟨377, by decide⟩) edge167_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node063) map378
        ⟨11, by decide⟩ edgeCoordinates167_011
        (hMaps ⟨378, by decide⟩) edge167_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node063) map379
        ⟨12, by decide⟩ edgeCoordinates167_012
        (hMaps ⟨379, by decide⟩) edge167_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node063) map380
        ⟨13, by decide⟩ edgeCoordinates167_013
        (hMaps ⟨380, by decide⟩) edge167_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node167) (decodedNode node063) map102
        ⟨14, by decide⟩ edgeCoordinates167_014
        (hMaps ⟨102, by decide⟩) edge167_014_valid⟩
  · decide
#print axioms node167_rule

theorem node168_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨168, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨168, by decide⟩
    (fun m : Fin 7 => actualChild node168 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node168) (decodedNode node164) map000
        ⟨0, by decide⟩ edgeCoordinates168_000
        (hMaps ⟨0, by decide⟩) edge168_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node168) (decodedNode node120) map000
        ⟨1, by decide⟩ edgeCoordinates168_001
        (hMaps ⟨0, by decide⟩) edge168_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node168) (decodedNode node120) map038
        ⟨2, by decide⟩ edgeCoordinates168_002
        (hMaps ⟨38, by decide⟩) edge168_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node168) (decodedNode node059) map000
        ⟨3, by decide⟩ edgeCoordinates168_003
        (hMaps ⟨0, by decide⟩) edge168_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node168) (decodedNode node059) map039
        ⟨4, by decide⟩ edgeCoordinates168_004
        (hMaps ⟨39, by decide⟩) edge168_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node168) (decodedNode node059) map029
        ⟨5, by decide⟩ edgeCoordinates168_005
        (hMaps ⟨29, by decide⟩) edge168_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node168) (decodedNode node059) map072
        ⟨6, by decide⟩ edgeCoordinates168_006
        (hMaps ⟨72, by decide⟩) edge168_006_valid⟩
  · decide
#print axioms node168_rule

theorem node169_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨169, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨169, by decide⟩
    (fun m : Fin 15 => actualChild node169 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node168) map000
        ⟨0, by decide⟩ edgeCoordinates169_000
        (hMaps ⟨0, by decide⟩) edge169_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node165) map000
        ⟨1, by decide⟩ edgeCoordinates169_001
        (hMaps ⟨0, by decide⟩) edge169_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node165) map021
        ⟨2, by decide⟩ edgeCoordinates169_002
        (hMaps ⟨21, by decide⟩) edge169_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node121) map000
        ⟨3, by decide⟩ edgeCoordinates169_003
        (hMaps ⟨0, by decide⟩) edge169_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node121) map116
        ⟨4, by decide⟩ edgeCoordinates169_004
        (hMaps ⟨116, by decide⟩) edge169_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node130) map147
        ⟨5, by decide⟩ edgeCoordinates169_005
        (hMaps ⟨147, by decide⟩) edge169_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node130) map207
        ⟨6, by decide⟩ edgeCoordinates169_006
        (hMaps ⟨207, by decide⟩) edge169_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node060) map000
        ⟨7, by decide⟩ edgeCoordinates169_007
        (hMaps ⟨0, by decide⟩) edge169_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node060) map290
        ⟨8, by decide⟩ edgeCoordinates169_008
        (hMaps ⟨290, by decide⟩) edge169_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node060) map006
        ⟨9, by decide⟩ edgeCoordinates169_009
        (hMaps ⟨6, by decide⟩) edge169_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node060) map293
        ⟨10, by decide⟩ edgeCoordinates169_010
        (hMaps ⟨293, by decide⟩) edge169_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node060) map381
        ⟨11, by decide⟩ edgeCoordinates169_011
        (hMaps ⟨381, by decide⟩) edge169_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node060) map382
        ⟨12, by decide⟩ edgeCoordinates169_012
        (hMaps ⟨382, by decide⟩) edge169_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node060) map112
        ⟨13, by decide⟩ edgeCoordinates169_013
        (hMaps ⟨112, by decide⟩) edge169_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node169) (decodedNode node060) map072
        ⟨14, by decide⟩ edgeCoordinates169_014
        (hMaps ⟨72, by decide⟩) edge169_014_valid⟩
  · decide
#print axioms node169_rule

theorem node170_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨170, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨170, by decide⟩
    (fun m : Fin 15 => actualChild node170 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node168) map000
        ⟨0, by decide⟩ edgeCoordinates170_000
        (hMaps ⟨0, by decide⟩) edge170_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node166) map000
        ⟨1, by decide⟩ edgeCoordinates170_001
        (hMaps ⟨0, by decide⟩) edge170_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node166) map003
        ⟨2, by decide⟩ edgeCoordinates170_002
        (hMaps ⟨3, by decide⟩) edge170_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node122) map000
        ⟨3, by decide⟩ edgeCoordinates170_003
        (hMaps ⟨0, by decide⟩) edge170_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node122) map039
        ⟨4, by decide⟩ edgeCoordinates170_004
        (hMaps ⟨39, by decide⟩) edge170_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node122) map119
        ⟨5, by decide⟩ edgeCoordinates170_005
        (hMaps ⟨119, by decide⟩) edge170_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node122) map383
        ⟨6, by decide⟩ edgeCoordinates170_006
        (hMaps ⟨383, by decide⟩) edge170_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node062) map000
        ⟨7, by decide⟩ edgeCoordinates170_007
        (hMaps ⟨0, by decide⟩) edge170_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node062) map116
        ⟨8, by decide⟩ edgeCoordinates170_008
        (hMaps ⟨116, by decide⟩) edge170_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node062) map039
        ⟨9, by decide⟩ edgeCoordinates170_009
        (hMaps ⟨39, by decide⟩) edge170_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node062) map332
        ⟨10, by decide⟩ edgeCoordinates170_010
        (hMaps ⟨332, by decide⟩) edge170_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node062) map326
        ⟨11, by decide⟩ edgeCoordinates170_011
        (hMaps ⟨326, by decide⟩) edge170_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node062) map384
        ⟨12, by decide⟩ edgeCoordinates170_012
        (hMaps ⟨384, by decide⟩) edge170_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node062) map385
        ⟨13, by decide⟩ edgeCoordinates170_013
        (hMaps ⟨385, by decide⟩) edge170_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node170) (decodedNode node062) map386
        ⟨14, by decide⟩ edgeCoordinates170_014
        (hMaps ⟨386, by decide⟩) edge170_014_valid⟩
  · decide
#print axioms node170_rule

theorem node171_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨171, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨171, by decide⟩
    (fun m : Fin 15 => actualChild node171 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node168) map000
        ⟨0, by decide⟩ edgeCoordinates171_000
        (hMaps ⟨0, by decide⟩) edge171_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node165) map003
        ⟨1, by decide⟩ edgeCoordinates171_001
        (hMaps ⟨3, by decide⟩) edge171_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node165) map082
        ⟨2, by decide⟩ edgeCoordinates171_002
        (hMaps ⟨82, by decide⟩) edge171_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node123) map000
        ⟨3, by decide⟩ edgeCoordinates171_003
        (hMaps ⟨0, by decide⟩) edge171_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node123) map116
        ⟨4, by decide⟩ edgeCoordinates171_004
        (hMaps ⟨116, by decide⟩) edge171_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node123) map089
        ⟨5, by decide⟩ edgeCoordinates171_005
        (hMaps ⟨89, by decide⟩) edge171_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node123) map242
        ⟨6, by decide⟩ edgeCoordinates171_006
        (hMaps ⟨242, by decide⟩) edge171_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node064) map000
        ⟨7, by decide⟩ edgeCoordinates171_007
        (hMaps ⟨0, by decide⟩) edge171_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node064) map116
        ⟨8, by decide⟩ edgeCoordinates171_008
        (hMaps ⟨116, by decide⟩) edge171_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node064) map167
        ⟨9, by decide⟩ edgeCoordinates171_009
        (hMaps ⟨167, by decide⟩) edge171_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node064) map300
        ⟨10, by decide⟩ edgeCoordinates171_010
        (hMaps ⟨300, by decide⟩) edge171_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node064) map326
        ⟨11, by decide⟩ edgeCoordinates171_011
        (hMaps ⟨326, by decide⟩) edge171_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node064) map242
        ⟨12, by decide⟩ edgeCoordinates171_012
        (hMaps ⟨242, by decide⟩) edge171_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node064) map387
        ⟨13, by decide⟩ edgeCoordinates171_013
        (hMaps ⟨387, by decide⟩) edge171_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node171) (decodedNode node064) map295
        ⟨14, by decide⟩ edgeCoordinates171_014
        (hMaps ⟨295, by decide⟩) edge171_014_valid⟩
  · decide
#print axioms node171_rule

theorem node172_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨172, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨172, by decide⟩
    (fun m : Fin 31 => actualChild node172 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node170) map000
        ⟨0, by decide⟩ edgeCoordinates172_000
        (hMaps ⟨0, by decide⟩) edge172_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node169) map000
        ⟨1, by decide⟩ edgeCoordinates172_001
        (hMaps ⟨0, by decide⟩) edge172_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node171) map000
        ⟨2, by decide⟩ edgeCoordinates172_002
        (hMaps ⟨0, by decide⟩) edge172_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node167) map000
        ⟨3, by decide⟩ edgeCoordinates172_003
        (hMaps ⟨0, by decide⟩) edge172_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node167) map301
        ⟨4, by decide⟩ edgeCoordinates172_004
        (hMaps ⟨301, by decide⟩) edge172_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node167) map002
        ⟨5, by decide⟩ edgeCoordinates172_005
        (hMaps ⟨2, by decide⟩) edge172_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node167) map003
        ⟨6, by decide⟩ edgeCoordinates172_006
        (hMaps ⟨3, by decide⟩) edge172_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node124) map000
        ⟨7, by decide⟩ edgeCoordinates172_007
        (hMaps ⟨0, by decide⟩) edge172_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node124) map116
        ⟨8, by decide⟩ edgeCoordinates172_008
        (hMaps ⟨116, by decide⟩) edge172_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node124) map114
        ⟨9, by decide⟩ edgeCoordinates172_009
        (hMaps ⟨114, by decide⟩) edge172_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node124) map376
        ⟨10, by decide⟩ edgeCoordinates172_010
        (hMaps ⟨376, by decide⟩) edge172_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node132) map388
        ⟨11, by decide⟩ edgeCoordinates172_011
        (hMaps ⟨388, by decide⟩) edge172_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node132) map389
        ⟨12, by decide⟩ edgeCoordinates172_012
        (hMaps ⟨389, by decide⟩) edge172_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node132) map070
        ⟨13, by decide⟩ edgeCoordinates172_013
        (hMaps ⟨70, by decide⟩) edge172_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node132) map390
        ⟨14, by decide⟩ edgeCoordinates172_014
        (hMaps ⟨390, by decide⟩) edge172_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node065) map000
        ⟨15, by decide⟩ edgeCoordinates172_015
        (hMaps ⟨0, by decide⟩) edge172_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node065) map290
        ⟨16, by decide⟩ edgeCoordinates172_016
        (hMaps ⟨290, by decide⟩) edge172_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node065) map116
        ⟨17, by decide⟩ edgeCoordinates172_017
        (hMaps ⟨116, by decide⟩) edge172_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node065) map377
        ⟨18, by decide⟩ edgeCoordinates172_018
        (hMaps ⟨377, by decide⟩) edge172_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node074) map391
        ⟨19, by decide⟩ edgeCoordinates172_019
        (hMaps ⟨391, by decide⟩) edge172_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node074) map150
        ⟨20, by decide⟩ edgeCoordinates172_020
        (hMaps ⟨150, by decide⟩) edge172_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node074) map392
        ⟨21, by decide⟩ edgeCoordinates172_021
        (hMaps ⟨392, by decide⟩) edge172_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node074) map147
        ⟨22, by decide⟩ edgeCoordinates172_022
        (hMaps ⟨147, by decide⟩) edge172_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node065) map326
        ⟨23, by decide⟩ edgeCoordinates172_023
        (hMaps ⟨326, by decide⟩) edge172_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node065) map393
        ⟨24, by decide⟩ edgeCoordinates172_024
        (hMaps ⟨393, by decide⟩) edge172_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node065) map394
        ⟨25, by decide⟩ edgeCoordinates172_025
        (hMaps ⟨394, by decide⟩) edge172_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node065) map395
        ⟨26, by decide⟩ edgeCoordinates172_026
        (hMaps ⟨395, by decide⟩) edge172_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node074) map117
        ⟨27, by decide⟩ edgeCoordinates172_027
        (hMaps ⟨117, by decide⟩) edge172_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node074) map396
        ⟨28, by decide⟩ edgeCoordinates172_028
        (hMaps ⟨396, by decide⟩) edge172_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node074) map397
        ⟨29, by decide⟩ edgeCoordinates172_029
        (hMaps ⟨397, by decide⟩) edge172_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node172) (decodedNode node074) map118
        ⟨30, by decide⟩ edgeCoordinates172_030
        (hMaps ⟨118, by decide⟩) edge172_030_valid⟩
  · decide
#print axioms node172_rule

theorem node173_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨173, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨173, by decide⟩
    (fun m : Fin 7 => actualChild node173 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node173) (decodedNode node164) map000
        ⟨0, by decide⟩ edgeCoordinates173_000
        (hMaps ⟨0, by decide⟩) edge173_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node173) (decodedNode node125) map000
        ⟨1, by decide⟩ edgeCoordinates173_001
        (hMaps ⟨0, by decide⟩) edge173_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node173) (decodedNode node125) map021
        ⟨2, by decide⟩ edgeCoordinates173_002
        (hMaps ⟨21, by decide⟩) edge173_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node173) (decodedNode node066) map000
        ⟨3, by decide⟩ edgeCoordinates173_003
        (hMaps ⟨0, by decide⟩) edge173_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node173) (decodedNode node066) map038
        ⟨4, by decide⟩ edgeCoordinates173_004
        (hMaps ⟨38, by decide⟩) edge173_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node173) (decodedNode node091) map002
        ⟨5, by decide⟩ edgeCoordinates173_005
        (hMaps ⟨2, by decide⟩) edge173_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node173) (decodedNode node091) map003
        ⟨6, by decide⟩ edgeCoordinates173_006
        (hMaps ⟨3, by decide⟩) edge173_006_valid⟩
  · decide
#print axioms node173_rule

theorem node174_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨174, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨174, by decide⟩
    (fun m : Fin 15 => actualChild node174 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node173) map000
        ⟨0, by decide⟩ edgeCoordinates174_000
        (hMaps ⟨0, by decide⟩) edge174_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node165) map000
        ⟨1, by decide⟩ edgeCoordinates174_001
        (hMaps ⟨0, by decide⟩) edge174_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node165) map038
        ⟨2, by decide⟩ edgeCoordinates174_002
        (hMaps ⟨38, by decide⟩) edge174_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node126) map000
        ⟨3, by decide⟩ edgeCoordinates174_003
        (hMaps ⟨0, by decide⟩) edge174_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node126) map116
        ⟨4, by decide⟩ edgeCoordinates174_004
        (hMaps ⟨116, by decide⟩) edge174_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node126) map006
        ⟨5, by decide⟩ edgeCoordinates174_005
        (hMaps ⟨6, by decide⟩) edge174_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node126) map129
        ⟨6, by decide⟩ edgeCoordinates174_006
        (hMaps ⟨129, by decide⟩) edge174_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node067) map000
        ⟨7, by decide⟩ edgeCoordinates174_007
        (hMaps ⟨0, by decide⟩) edge174_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node067) map290
        ⟨8, by decide⟩ edgeCoordinates174_008
        (hMaps ⟨290, by decide⟩) edge174_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node067) map027
        ⟨9, by decide⟩ edgeCoordinates174_009
        (hMaps ⟨27, by decide⟩) edge174_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node067) map038
        ⟨10, by decide⟩ edgeCoordinates174_010
        (hMaps ⟨38, by decide⟩) edge174_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node093) map398
        ⟨11, by decide⟩ edgeCoordinates174_011
        (hMaps ⟨398, by decide⟩) edge174_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node093) map360
        ⟨12, by decide⟩ edgeCoordinates174_012
        (hMaps ⟨360, by decide⟩) edge174_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node093) map399
        ⟨13, by decide⟩ edgeCoordinates174_013
        (hMaps ⟨399, by decide⟩) edge174_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node174) (decodedNode node093) map209
        ⟨14, by decide⟩ edgeCoordinates174_014
        (hMaps ⟨209, by decide⟩) edge174_014_valid⟩
  · decide
#print axioms node174_rule

theorem node175_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨175, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨175, by decide⟩
    (fun m : Fin 15 => actualChild node175 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node173) map000
        ⟨0, by decide⟩ edgeCoordinates175_000
        (hMaps ⟨0, by decide⟩) edge175_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node166) map000
        ⟨1, by decide⟩ edgeCoordinates175_001
        (hMaps ⟨0, by decide⟩) edge175_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node166) map021
        ⟨2, by decide⟩ edgeCoordinates175_002
        (hMaps ⟨21, by decide⟩) edge175_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node127) map000
        ⟨3, by decide⟩ edgeCoordinates175_003
        (hMaps ⟨0, by decide⟩) edge175_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node127) map039
        ⟨4, by decide⟩ edgeCoordinates175_004
        (hMaps ⟨39, by decide⟩) edge175_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node127) map130
        ⟨5, by decide⟩ edgeCoordinates175_005
        (hMaps ⟨130, by decide⟩) edge175_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node127) map021
        ⟨6, by decide⟩ edgeCoordinates175_006
        (hMaps ⟨21, by decide⟩) edge175_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node068) map000
        ⟨7, by decide⟩ edgeCoordinates175_007
        (hMaps ⟨0, by decide⟩) edge175_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node068) map116
        ⟨8, by decide⟩ edgeCoordinates175_008
        (hMaps ⟨116, by decide⟩) edge175_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node101) map038
        ⟨9, by decide⟩ edgeCoordinates175_009
        (hMaps ⟨38, by decide⟩) edge175_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node101) map082
        ⟨10, by decide⟩ edgeCoordinates175_010
        (hMaps ⟨82, by decide⟩) edge175_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node096) map002
        ⟨11, by decide⟩ edgeCoordinates175_011
        (hMaps ⟨2, by decide⟩) edge175_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node096) map398
        ⟨12, by decide⟩ edgeCoordinates175_012
        (hMaps ⟨398, by decide⟩) edge175_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node096) map029
        ⟨13, by decide⟩ edgeCoordinates175_013
        (hMaps ⟨29, by decide⟩) edge175_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node175) (decodedNode node096) map072
        ⟨14, by decide⟩ edgeCoordinates175_014
        (hMaps ⟨72, by decide⟩) edge175_014_valid⟩
  · decide
#print axioms node175_rule

end
end TanukiT72.InternalRank16
