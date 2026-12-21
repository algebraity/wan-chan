import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks005
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node080_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨80, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨80, by decide⟩
    (fun m : Fin 7 => actualChild node080 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node080) (decodedNode node078) map000
        ⟨0, by decide⟩ edgeCoordinates080_000
        (hMaps ⟨0, by decide⟩) edge080_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node080) (decodedNode node057) map000
        ⟨1, by decide⟩ edgeCoordinates080_001
        (hMaps ⟨0, by decide⟩) edge080_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node080) (decodedNode node057) map038
        ⟨2, by decide⟩ edgeCoordinates080_002
        (hMaps ⟨38, by decide⟩) edge080_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node080) (decodedNode node019) map000
        ⟨3, by decide⟩ edgeCoordinates080_003
        (hMaps ⟨0, by decide⟩) edge080_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node080) (decodedNode node019) map039
        ⟨4, by decide⟩ edgeCoordinates080_004
        (hMaps ⟨39, by decide⟩) edge080_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node080) (decodedNode node019) map165
        ⟨5, by decide⟩ edgeCoordinates080_005
        (hMaps ⟨165, by decide⟩) edge080_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node080) (decodedNode node019) map166
        ⟨6, by decide⟩ edgeCoordinates080_006
        (hMaps ⟨166, by decide⟩) edge080_006_valid⟩
  · decide
#print axioms node080_rule

theorem node081_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨81, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨81, by decide⟩
    (fun m : Fin 15 => actualChild node081 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node080) map000
        ⟨0, by decide⟩ edgeCoordinates081_000
        (hMaps ⟨0, by decide⟩) edge081_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node079) map000
        ⟨1, by decide⟩ edgeCoordinates081_001
        (hMaps ⟨0, by decide⟩) edge081_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node079) map004
        ⟨2, by decide⟩ edgeCoordinates081_002
        (hMaps ⟨4, by decide⟩) edge081_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node058) map000
        ⟨3, by decide⟩ edgeCoordinates081_003
        (hMaps ⟨0, by decide⟩) edge081_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node058) map039
        ⟨4, by decide⟩ edgeCoordinates081_004
        (hMaps ⟨39, by decide⟩) edge081_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node058) map027
        ⟨5, by decide⟩ edgeCoordinates081_005
        (hMaps ⟨27, by decide⟩) edge081_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node058) map167
        ⟨6, by decide⟩ edgeCoordinates081_006
        (hMaps ⟨167, by decide⟩) edge081_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node021) map000
        ⟨7, by decide⟩ edgeCoordinates081_007
        (hMaps ⟨0, by decide⟩) edge081_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node021) map113
        ⟨8, by decide⟩ edgeCoordinates081_008
        (hMaps ⟨113, by decide⟩) edge081_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node021) map039
        ⟨9, by decide⟩ edgeCoordinates081_009
        (hMaps ⟨39, by decide⟩) edge081_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node021) map168
        ⟨10, by decide⟩ edgeCoordinates081_010
        (hMaps ⟨168, by decide⟩) edge081_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node021) map165
        ⟨11, by decide⟩ edgeCoordinates081_011
        (hMaps ⟨165, by decide⟩) edge081_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node021) map111
        ⟨12, by decide⟩ edgeCoordinates081_012
        (hMaps ⟨111, by decide⟩) edge081_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node021) map169
        ⟨13, by decide⟩ edgeCoordinates081_013
        (hMaps ⟨169, by decide⟩) edge081_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node081) (decodedNode node021) map163
        ⟨14, by decide⟩ edgeCoordinates081_014
        (hMaps ⟨163, by decide⟩) edge081_014_valid⟩
  · decide
#print axioms node081_rule

theorem node082_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨82, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨82, by decide⟩
    (fun m : Fin 7 => actualChild node082 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node082) (decodedNode node078) map000
        ⟨0, by decide⟩ edgeCoordinates082_000
        (hMaps ⟨0, by decide⟩) edge082_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node082) (decodedNode node059) map000
        ⟨1, by decide⟩ edgeCoordinates082_001
        (hMaps ⟨0, by decide⟩) edge082_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node082) (decodedNode node059) map021
        ⟨2, by decide⟩ edgeCoordinates082_002
        (hMaps ⟨21, by decide⟩) edge082_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node082) (decodedNode node022) map000
        ⟨3, by decide⟩ edgeCoordinates082_003
        (hMaps ⟨0, by decide⟩) edge082_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node082) (decodedNode node022) map038
        ⟨4, by decide⟩ edgeCoordinates082_004
        (hMaps ⟨38, by decide⟩) edge082_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node082) (decodedNode node039) map170
        ⟨5, by decide⟩ edgeCoordinates082_005
        (hMaps ⟨170, by decide⟩) edge082_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node082) (decodedNode node039) map003
        ⟨6, by decide⟩ edgeCoordinates082_006
        (hMaps ⟨3, by decide⟩) edge082_006_valid⟩
  · decide
#print axioms node082_rule

theorem node083_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨83, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨83, by decide⟩
    (fun m : Fin 7 => actualChild node083 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node083) (decodedNode node078) map000
        ⟨0, by decide⟩ edgeCoordinates083_000
        (hMaps ⟨0, by decide⟩) edge083_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node083) (decodedNode node056) map021
        ⟨1, by decide⟩ edgeCoordinates083_001
        (hMaps ⟨21, by decide⟩) edge083_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node083) (decodedNode node056) map171
        ⟨2, by decide⟩ edgeCoordinates083_002
        (hMaps ⟨171, by decide⟩) edge083_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node083) (decodedNode node023) map000
        ⟨3, by decide⟩ edgeCoordinates083_003
        (hMaps ⟨0, by decide⟩) edge083_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node083) (decodedNode node023) map116
        ⟨4, by decide⟩ edgeCoordinates083_004
        (hMaps ⟨116, by decide⟩) edge083_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node083) (decodedNode node020) map003
        ⟨5, by decide⟩ edgeCoordinates083_005
        (hMaps ⟨3, by decide⟩) edge083_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node083) (decodedNode node020) map172
        ⟨6, by decide⟩ edgeCoordinates083_006
        (hMaps ⟨172, by decide⟩) edge083_006_valid⟩
  · decide
#print axioms node083_rule

theorem node084_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨84, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨84, by decide⟩
    (fun m : Fin 15 => actualChild node084 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node082) map000
        ⟨0, by decide⟩ edgeCoordinates084_000
        (hMaps ⟨0, by decide⟩) edge084_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node079) map000
        ⟨1, by decide⟩ edgeCoordinates084_001
        (hMaps ⟨0, by decide⟩) edge084_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node083) map000
        ⟨2, by decide⟩ edgeCoordinates084_002
        (hMaps ⟨0, by decide⟩) edge084_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node060) map000
        ⟨3, by decide⟩ edgeCoordinates084_003
        (hMaps ⟨0, by decide⟩) edge084_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node060) map034
        ⟨4, by decide⟩ edgeCoordinates084_004
        (hMaps ⟨34, by decide⟩) edge084_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node060) map064
        ⟨5, by decide⟩ edgeCoordinates084_005
        (hMaps ⟨64, by decide⟩) edge084_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node060) map021
        ⟨6, by decide⟩ edgeCoordinates084_006
        (hMaps ⟨21, by decide⟩) edge084_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node024) map000
        ⟨7, by decide⟩ edgeCoordinates084_007
        (hMaps ⟨0, by decide⟩) edge084_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node024) map116
        ⟨8, by decide⟩ edgeCoordinates084_008
        (hMaps ⟨116, by decide⟩) edge084_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node045) map173
        ⟨9, by decide⟩ edgeCoordinates084_009
        (hMaps ⟨173, by decide⟩) edge084_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node045) map025
        ⟨10, by decide⟩ edgeCoordinates084_010
        (hMaps ⟨25, by decide⟩) edge084_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node043) map004
        ⟨11, by decide⟩ edgeCoordinates084_011
        (hMaps ⟨4, by decide⟩) edge084_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node043) map174
        ⟨12, by decide⟩ edgeCoordinates084_012
        (hMaps ⟨174, by decide⟩) edge084_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node052) map172
        ⟨13, by decide⟩ edgeCoordinates084_013
        (hMaps ⟨172, by decide⟩) edge084_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node084) (decodedNode node052) map003
        ⟨14, by decide⟩ edgeCoordinates084_014
        (hMaps ⟨3, by decide⟩) edge084_014_valid⟩
  · decide
#print axioms node084_rule

theorem node085_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨85, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨85, by decide⟩
    (fun m : Fin 7 => actualChild node085 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node085) (decodedNode node078) map000
        ⟨0, by decide⟩ edgeCoordinates085_000
        (hMaps ⟨0, by decide⟩) edge085_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node085) (decodedNode node061) map000
        ⟨1, by decide⟩ edgeCoordinates085_001
        (hMaps ⟨0, by decide⟩) edge085_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node085) (decodedNode node061) map038
        ⟨2, by decide⟩ edgeCoordinates085_002
        (hMaps ⟨38, by decide⟩) edge085_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node085) (decodedNode node019) map002
        ⟨3, by decide⟩ edgeCoordinates085_003
        (hMaps ⟨2, by decide⟩) edge085_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node085) (decodedNode node019) map025
        ⟨4, by decide⟩ edgeCoordinates085_004
        (hMaps ⟨25, by decide⟩) edge085_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node085) (decodedNode node019) map003
        ⟨5, by decide⟩ edgeCoordinates085_005
        (hMaps ⟨3, by decide⟩) edge085_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node085) (decodedNode node019) map032
        ⟨6, by decide⟩ edgeCoordinates085_006
        (hMaps ⟨32, by decide⟩) edge085_006_valid⟩
  · decide
#print axioms node085_rule

theorem node086_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨86, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨86, by decide⟩
    (fun m : Fin 15 => actualChild node086 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node082) map000
        ⟨0, by decide⟩ edgeCoordinates086_000
        (hMaps ⟨0, by decide⟩) edge086_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node080) map000
        ⟨1, by decide⟩ edgeCoordinates086_001
        (hMaps ⟨0, by decide⟩) edge086_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node085) map000
        ⟨2, by decide⟩ edgeCoordinates086_002
        (hMaps ⟨0, by decide⟩) edge086_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node062) map000
        ⟨3, by decide⟩ edgeCoordinates086_003
        (hMaps ⟨0, by decide⟩) edge086_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node062) map038
        ⟨4, by decide⟩ edgeCoordinates086_004
        (hMaps ⟨38, by decide⟩) edge086_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node062) map064
        ⟨5, by decide⟩ edgeCoordinates086_005
        (hMaps ⟨64, by decide⟩) edge086_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node062) map151
        ⟨6, by decide⟩ edgeCoordinates086_006
        (hMaps ⟨151, by decide⟩) edge086_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node025) map000
        ⟨7, by decide⟩ edgeCoordinates086_007
        (hMaps ⟨0, by decide⟩) edge086_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node025) map114
        ⟨8, by decide⟩ edgeCoordinates086_008
        (hMaps ⟨114, by decide⟩) edge086_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node025) map038
        ⟨9, by decide⟩ edgeCoordinates086_009
        (hMaps ⟨38, by decide⟩) edge086_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node025) map175
        ⟨10, by decide⟩ edgeCoordinates086_010
        (hMaps ⟨175, by decide⟩) edge086_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node042) map004
        ⟨11, by decide⟩ edgeCoordinates086_011
        (hMaps ⟨4, by decide⟩) edge086_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node042) map176
        ⟨12, by decide⟩ edgeCoordinates086_012
        (hMaps ⟨176, by decide⟩) edge086_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node042) map177
        ⟨13, by decide⟩ edgeCoordinates086_013
        (hMaps ⟨177, by decide⟩) edge086_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node086) (decodedNode node042) map178
        ⟨14, by decide⟩ edgeCoordinates086_014
        (hMaps ⟨178, by decide⟩) edge086_014_valid⟩
  · decide
#print axioms node086_rule

theorem node087_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨87, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨87, by decide⟩
    (fun m : Fin 15 => actualChild node087 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node085) map000
        ⟨0, by decide⟩ edgeCoordinates087_000
        (hMaps ⟨0, by decide⟩) edge087_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node083) map000
        ⟨1, by decide⟩ edgeCoordinates087_001
        (hMaps ⟨0, by decide⟩) edge087_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node079) map004
        ⟨2, by decide⟩ edgeCoordinates087_002
        (hMaps ⟨4, by decide⟩) edge087_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node063) map000
        ⟨3, by decide⟩ edgeCoordinates087_003
        (hMaps ⟨0, by decide⟩) edge087_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node063) map179
        ⟨4, by decide⟩ edgeCoordinates087_004
        (hMaps ⟨179, by decide⟩) edge087_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node063) map027
        ⟨5, by decide⟩ edgeCoordinates087_005
        (hMaps ⟨27, by decide⟩) edge087_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node063) map063
        ⟨6, by decide⟩ edgeCoordinates087_006
        (hMaps ⟨63, by decide⟩) edge087_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node026) map000
        ⟨7, by decide⟩ edgeCoordinates087_007
        (hMaps ⟨0, by decide⟩) edge087_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node026) map113
        ⟨8, by decide⟩ edgeCoordinates087_008
        (hMaps ⟨113, by decide⟩) edge087_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node026) map114
        ⟨9, by decide⟩ edgeCoordinates087_009
        (hMaps ⟨114, by decide⟩) edge087_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node026) map179
        ⟨10, by decide⟩ edgeCoordinates087_010
        (hMaps ⟨179, by decide⟩) edge087_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node021) map003
        ⟨11, by decide⟩ edgeCoordinates087_011
        (hMaps ⟨3, by decide⟩) edge087_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node021) map121
        ⟨12, by decide⟩ edgeCoordinates087_012
        (hMaps ⟨121, by decide⟩) edge087_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node021) map032
        ⟨13, by decide⟩ edgeCoordinates087_013
        (hMaps ⟨32, by decide⟩) edge087_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node087) (decodedNode node021) map180
        ⟨14, by decide⟩ edgeCoordinates087_014
        (hMaps ⟨180, by decide⟩) edge087_014_valid⟩
  · decide
#print axioms node087_rule

theorem node088_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨88, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨88, by decide⟩
    (fun m : Fin 15 => actualChild node088 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node082) map000
        ⟨0, by decide⟩ edgeCoordinates088_000
        (hMaps ⟨0, by decide⟩) edge088_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node079) map004
        ⟨1, by decide⟩ edgeCoordinates088_001
        (hMaps ⟨4, by decide⟩) edge088_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node083) map069
        ⟨2, by decide⟩ edgeCoordinates088_002
        (hMaps ⟨69, by decide⟩) edge088_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node064) map000
        ⟨3, by decide⟩ edgeCoordinates088_003
        (hMaps ⟨0, by decide⟩) edge088_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node064) map027
        ⟨4, by decide⟩ edgeCoordinates088_004
        (hMaps ⟨27, by decide⟩) edge088_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node064) map181
        ⟨5, by decide⟩ edgeCoordinates088_005
        (hMaps ⟨181, by decide⟩) edge088_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node064) map182
        ⟨6, by decide⟩ edgeCoordinates088_006
        (hMaps ⟨182, by decide⟩) edge088_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node027) map000
        ⟨7, by decide⟩ edgeCoordinates088_007
        (hMaps ⟨0, by decide⟩) edge088_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node027) map114
        ⟨8, by decide⟩ edgeCoordinates088_008
        (hMaps ⟨114, by decide⟩) edge088_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node027) map089
        ⟨9, by decide⟩ edgeCoordinates088_009
        (hMaps ⟨89, by decide⟩) edge088_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node027) map101
        ⟨10, by decide⟩ edgeCoordinates088_010
        (hMaps ⟨101, by decide⟩) edge088_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node041) map183
        ⟨11, by decide⟩ edgeCoordinates088_011
        (hMaps ⟨183, by decide⟩) edge088_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node041) map184
        ⟨12, by decide⟩ edgeCoordinates088_012
        (hMaps ⟨184, by decide⟩) edge088_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node041) map177
        ⟨13, by decide⟩ edgeCoordinates088_013
        (hMaps ⟨177, by decide⟩) edge088_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node088) (decodedNode node041) map083
        ⟨14, by decide⟩ edgeCoordinates088_014
        (hMaps ⟨83, by decide⟩) edge088_014_valid⟩
  · decide
#print axioms node088_rule

theorem node089_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨89, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨89, by decide⟩
    (fun m : Fin 15 => actualChild node089 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node080) map000
        ⟨0, by decide⟩ edgeCoordinates089_000
        (hMaps ⟨0, by decide⟩) edge089_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node083) map000
        ⟨1, by decide⟩ edgeCoordinates089_001
        (hMaps ⟨0, by decide⟩) edge089_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node083) map069
        ⟨2, by decide⟩ edgeCoordinates089_002
        (hMaps ⟨69, by decide⟩) edge089_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node058) map007
        ⟨3, by decide⟩ edgeCoordinates089_003
        (hMaps ⟨7, by decide⟩) edge089_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node058) map185
        ⟨4, by decide⟩ edgeCoordinates089_004
        (hMaps ⟨185, by decide⟩) edge089_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node058) map076
        ⟨5, by decide⟩ edgeCoordinates089_005
        (hMaps ⟨76, by decide⟩) edge089_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node058) map082
        ⟨6, by decide⟩ edgeCoordinates089_006
        (hMaps ⟨82, by decide⟩) edge089_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node026) map002
        ⟨7, by decide⟩ edgeCoordinates089_007
        (hMaps ⟨2, by decide⟩) edge089_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node026) map186
        ⟨8, by decide⟩ edgeCoordinates089_008
        (hMaps ⟨186, by decide⟩) edge089_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node026) map187
        ⟨9, by decide⟩ edgeCoordinates089_009
        (hMaps ⟨187, by decide⟩) edge089_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node026) map188
        ⟨10, by decide⟩ edgeCoordinates089_010
        (hMaps ⟨188, by decide⟩) edge089_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node026) map189
        ⟨11, by decide⟩ edgeCoordinates089_011
        (hMaps ⟨189, by decide⟩) edge089_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node026) map177
        ⟨12, by decide⟩ edgeCoordinates089_012
        (hMaps ⟨177, by decide⟩) edge089_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node026) map190
        ⟨13, by decide⟩ edgeCoordinates089_013
        (hMaps ⟨190, by decide⟩) edge089_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node089) (decodedNode node026) map191
        ⟨14, by decide⟩ edgeCoordinates089_014
        (hMaps ⟨191, by decide⟩) edge089_014_valid⟩
  · decide
#print axioms node089_rule

theorem node090_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨90, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨90, by decide⟩
    (fun m : Fin 31 => actualChild node090 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node086) map000
        ⟨0, by decide⟩ edgeCoordinates090_000
        (hMaps ⟨0, by decide⟩) edge090_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node084) map000
        ⟨1, by decide⟩ edgeCoordinates090_001
        (hMaps ⟨0, by decide⟩) edge090_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node088) map000
        ⟨2, by decide⟩ edgeCoordinates090_002
        (hMaps ⟨0, by decide⟩) edge090_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node081) map000
        ⟨3, by decide⟩ edgeCoordinates090_003
        (hMaps ⟨0, by decide⟩) edge090_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node089) map000
        ⟨4, by decide⟩ edgeCoordinates090_004
        (hMaps ⟨0, by decide⟩) edge090_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node087) map069
        ⟨5, by decide⟩ edgeCoordinates090_005
        (hMaps ⟨69, by decide⟩) edge090_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node087) map000
        ⟨6, by decide⟩ edgeCoordinates090_006
        (hMaps ⟨0, by decide⟩) edge090_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node065) map000
        ⟨7, by decide⟩ edgeCoordinates090_007
        (hMaps ⟨0, by decide⟩) edge090_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node074) map013
        ⟨8, by decide⟩ edgeCoordinates090_008
        (hMaps ⟨13, by decide⟩) edge090_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node065) map027
        ⟨9, by decide⟩ edgeCoordinates090_009
        (hMaps ⟨27, by decide⟩) edge090_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node074) map192
        ⟨10, by decide⟩ edgeCoordinates090_010
        (hMaps ⟨192, by decide⟩) edge090_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node065) map064
        ⟨11, by decide⟩ edgeCoordinates090_011
        (hMaps ⟨64, by decide⟩) edge090_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node074) map193
        ⟨12, by decide⟩ edgeCoordinates090_012
        (hMaps ⟨193, by decide⟩) edge090_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node065) map194
        ⟨13, by decide⟩ edgeCoordinates090_013
        (hMaps ⟨194, by decide⟩) edge090_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node074) map195
        ⟨14, by decide⟩ edgeCoordinates090_014
        (hMaps ⟨195, by decide⟩) edge090_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node028) map000
        ⟨15, by decide⟩ edgeCoordinates090_015
        (hMaps ⟨0, by decide⟩) edge090_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node028) map113
        ⟨16, by decide⟩ edgeCoordinates090_016
        (hMaps ⟨113, by decide⟩) edge090_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node028) map114
        ⟨17, by decide⟩ edgeCoordinates090_017
        (hMaps ⟨114, by decide⟩) edge090_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node028) map115
        ⟨18, by decide⟩ edgeCoordinates090_018
        (hMaps ⟨115, by decide⟩) edge090_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node050) map196
        ⟨19, by decide⟩ edgeCoordinates090_019
        (hMaps ⟨196, by decide⟩) edge090_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node050) map197
        ⟨20, by decide⟩ edgeCoordinates090_020
        (hMaps ⟨197, by decide⟩) edge090_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node050) map198
        ⟨21, by decide⟩ edgeCoordinates090_021
        (hMaps ⟨198, by decide⟩) edge090_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node050) map199
        ⟨22, by decide⟩ edgeCoordinates090_022
        (hMaps ⟨199, by decide⟩) edge090_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node047) map004
        ⟨23, by decide⟩ edgeCoordinates090_023
        (hMaps ⟨4, by decide⟩) edge090_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node047) map200
        ⟨24, by decide⟩ edgeCoordinates090_024
        (hMaps ⟨200, by decide⟩) edge090_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node047) map201
        ⟨25, by decide⟩ edgeCoordinates090_025
        (hMaps ⟨201, by decide⟩) edge090_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node047) map202
        ⟨26, by decide⟩ edgeCoordinates090_026
        (hMaps ⟨202, by decide⟩) edge090_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node053) map177
        ⟨27, by decide⟩ edgeCoordinates090_027
        (hMaps ⟨177, by decide⟩) edge090_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node053) map058
        ⟨28, by decide⟩ edgeCoordinates090_028
        (hMaps ⟨58, by decide⟩) edge090_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node053) map125
        ⟨29, by decide⟩ edgeCoordinates090_029
        (hMaps ⟨125, by decide⟩) edge090_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node090) (decodedNode node053) map203
        ⟨30, by decide⟩ edgeCoordinates090_030
        (hMaps ⟨203, by decide⟩) edge090_030_valid⟩
  · decide
#print axioms node090_rule

theorem node091_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨91, by decide⟩ := by
  exact NodeRule.leaf leaf091_proven
#print axioms node091_rule

theorem node092_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨92, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨92, by decide⟩
    (fun m : Fin 7 => actualChild node092 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node092) (decodedNode node078) map000
        ⟨0, by decide⟩ edgeCoordinates092_000
        (hMaps ⟨0, by decide⟩) edge092_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node092) (decodedNode node066) map000
        ⟨1, by decide⟩ edgeCoordinates092_001
        (hMaps ⟨0, by decide⟩) edge092_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node092) (decodedNode node091) map000
        ⟨2, by decide⟩ edgeCoordinates092_002
        (hMaps ⟨0, by decide⟩) edge092_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node092) (decodedNode node029) map000
        ⟨3, by decide⟩ edgeCoordinates092_003
        (hMaps ⟨0, by decide⟩) edge092_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node092) (decodedNode node029) map006
        ⟨4, by decide⟩ edgeCoordinates092_004
        (hMaps ⟨6, by decide⟩) edge092_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node092) (decodedNode node029) map047
        ⟨5, by decide⟩ edgeCoordinates092_005
        (hMaps ⟨47, by decide⟩) edge092_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node092) (decodedNode node029) map003
        ⟨6, by decide⟩ edgeCoordinates092_006
        (hMaps ⟨3, by decide⟩) edge092_006_valid⟩
  · decide
#print axioms node092_rule

theorem node093_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨93, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨93, by decide⟩
    (fun m : Fin 7 => actualChild node093 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node093) (decodedNode node091) map000
        ⟨0, by decide⟩ edgeCoordinates093_000
        (hMaps ⟨0, by decide⟩) edge093_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node093) (decodedNode node056) map039
        ⟨1, by decide⟩ edgeCoordinates093_001
        (hMaps ⟨39, by decide⟩) edge093_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node093) (decodedNode node056) map038
        ⟨2, by decide⟩ edgeCoordinates093_002
        (hMaps ⟨38, by decide⟩) edge093_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node093) (decodedNode node005) map041
        ⟨3, by decide⟩ edgeCoordinates093_003
        (hMaps ⟨41, by decide⟩) edge093_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node093) (decodedNode node005) map204
        ⟨4, by decide⟩ edgeCoordinates093_004
        (hMaps ⟨204, by decide⟩) edge093_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node093) (decodedNode node005) map205
        ⟨5, by decide⟩ edgeCoordinates093_005
        (hMaps ⟨205, by decide⟩) edge093_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node093) (decodedNode node005) map025
        ⟨6, by decide⟩ edgeCoordinates093_006
        (hMaps ⟨25, by decide⟩) edge093_006_valid⟩
  · decide
#print axioms node093_rule

theorem node094_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨94, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨94, by decide⟩
    (fun m : Fin 7 => actualChild node094 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node094) (decodedNode node091) map000
        ⟨0, by decide⟩ edgeCoordinates094_000
        (hMaps ⟨0, by decide⟩) edge094_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node094) (decodedNode node057) map038
        ⟨1, by decide⟩ edgeCoordinates094_001
        (hMaps ⟨38, by decide⟩) edge094_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node094) (decodedNode node057) map021
        ⟨2, by decide⟩ edgeCoordinates094_002
        (hMaps ⟨21, by decide⟩) edge094_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node094) (decodedNode node012) map003
        ⟨3, by decide⟩ edgeCoordinates094_003
        (hMaps ⟨3, by decide⟩) edge094_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node094) (decodedNode node012) map206
        ⟨4, by decide⟩ edgeCoordinates094_004
        (hMaps ⟨206, by decide⟩) edge094_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node094) (decodedNode node012) map065
        ⟨5, by decide⟩ edgeCoordinates094_005
        (hMaps ⟨65, by decide⟩) edge094_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node094) (decodedNode node012) map207
        ⟨6, by decide⟩ edgeCoordinates094_006
        (hMaps ⟨207, by decide⟩) edge094_006_valid⟩
  · decide
#print axioms node094_rule

theorem node095_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨95, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨95, by decide⟩
    (fun m : Fin 7 => actualChild node095 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node095) (decodedNode node091) map000
        ⟨0, by decide⟩ edgeCoordinates095_000
        (hMaps ⟨0, by decide⟩) edge095_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node095) (decodedNode node059) map021
        ⟨1, by decide⟩ edgeCoordinates095_001
        (hMaps ⟨21, by decide⟩) edge095_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node095) (decodedNode node059) map134
        ⟨2, by decide⟩ edgeCoordinates095_002
        (hMaps ⟨134, by decide⟩) edge095_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node095) (decodedNode node008) map003
        ⟨3, by decide⟩ edgeCoordinates095_003
        (hMaps ⟨3, by decide⟩) edge095_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node095) (decodedNode node008) map208
        ⟨4, by decide⟩ edgeCoordinates095_004
        (hMaps ⟨208, by decide⟩) edge095_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node095) (decodedNode node008) map030
        ⟨5, by decide⟩ edgeCoordinates095_005
        (hMaps ⟨30, by decide⟩) edge095_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node095) (decodedNode node008) map025
        ⟨6, by decide⟩ edgeCoordinates095_006
        (hMaps ⟨25, by decide⟩) edge095_006_valid⟩
  · decide
#print axioms node095_rule

end
end TanukiT72.InternalRank16
