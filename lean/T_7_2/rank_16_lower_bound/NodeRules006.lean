import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks006
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node096_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨96, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨96, by decide⟩
    (fun m : Fin 7 => actualChild node096 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node096) (decodedNode node091) map000
        ⟨0, by decide⟩ edgeCoordinates096_000
        (hMaps ⟨0, by decide⟩) edge096_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node096) (decodedNode node061) map038
        ⟨1, by decide⟩ edgeCoordinates096_001
        (hMaps ⟨38, by decide⟩) edge096_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node096) (decodedNode node061) map034
        ⟨2, by decide⟩ edgeCoordinates096_002
        (hMaps ⟨34, by decide⟩) edge096_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node096) (decodedNode node030) map000
        ⟨3, by decide⟩ edgeCoordinates096_003
        (hMaps ⟨0, by decide⟩) edge096_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node096) (decodedNode node030) map114
        ⟨4, by decide⟩ edgeCoordinates096_004
        (hMaps ⟨114, by decide⟩) edge096_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node096) (decodedNode node006) map209
        ⟨5, by decide⟩ edgeCoordinates096_005
        (hMaps ⟨209, by decide⟩) edge096_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node096) (decodedNode node006) map025
        ⟨6, by decide⟩ edgeCoordinates096_006
        (hMaps ⟨25, by decide⟩) edge096_006_valid⟩
  · decide
#print axioms node096_rule

theorem node097_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨97, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨97, by decide⟩
    (fun m : Fin 15 => actualChild node097 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node092) map000
        ⟨0, by decide⟩ edgeCoordinates097_000
        (hMaps ⟨0, by decide⟩) edge097_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node079) map000
        ⟨1, by decide⟩ edgeCoordinates097_001
        (hMaps ⟨0, by decide⟩) edge097_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node079) map038
        ⟨2, by decide⟩ edgeCoordinates097_002
        (hMaps ⟨38, by decide⟩) edge097_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node067) map000
        ⟨3, by decide⟩ edgeCoordinates097_003
        (hMaps ⟨0, by decide⟩) edge097_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node067) map039
        ⟨4, by decide⟩ edgeCoordinates097_004
        (hMaps ⟨39, by decide⟩) edge097_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node093) map039
        ⟨5, by decide⟩ edgeCoordinates097_005
        (hMaps ⟨39, by decide⟩) edge097_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node093) map000
        ⟨6, by decide⟩ edgeCoordinates097_006
        (hMaps ⟨0, by decide⟩) edge097_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node031) map000
        ⟨7, by decide⟩ edgeCoordinates097_007
        (hMaps ⟨0, by decide⟩) edge097_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node031) map116
        ⟨8, by decide⟩ edgeCoordinates097_008
        (hMaps ⟨116, by decide⟩) edge097_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node031) map006
        ⟨9, by decide⟩ edgeCoordinates097_009
        (hMaps ⟨6, by decide⟩) edge097_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node031) map129
        ⟨10, by decide⟩ edgeCoordinates097_010
        (hMaps ⟨129, by decide⟩) edge097_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node036) map004
        ⟨11, by decide⟩ edgeCoordinates097_011
        (hMaps ⟨4, by decide⟩) edge097_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node036) map210
        ⟨12, by decide⟩ edgeCoordinates097_012
        (hMaps ⟨210, by decide⟩) edge097_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node036) map166
        ⟨13, by decide⟩ edgeCoordinates097_013
        (hMaps ⟨166, by decide⟩) edge097_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node097) (decodedNode node036) map163
        ⟨14, by decide⟩ edgeCoordinates097_014
        (hMaps ⟨163, by decide⟩) edge097_014_valid⟩
  · decide
#print axioms node097_rule

theorem node098_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨98, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨98, by decide⟩
    (fun m : Fin 15 => actualChild node098 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node094) map000
        ⟨0, by decide⟩ edgeCoordinates098_000
        (hMaps ⟨0, by decide⟩) edge098_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node093) map039
        ⟨1, by decide⟩ edgeCoordinates098_001
        (hMaps ⟨39, by decide⟩) edge098_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node093) map004
        ⟨2, by decide⟩ edgeCoordinates098_002
        (hMaps ⟨4, by decide⟩) edge098_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node058) map027
        ⟨3, by decide⟩ edgeCoordinates098_003
        (hMaps ⟨27, by decide⟩) edge098_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node058) map211
        ⟨4, by decide⟩ edgeCoordinates098_004
        (hMaps ⟨211, by decide⟩) edge098_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node058) map006
        ⟨5, by decide⟩ edgeCoordinates098_005
        (hMaps ⟨6, by decide⟩) edge098_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node058) map210
        ⟨6, by decide⟩ edgeCoordinates098_006
        (hMaps ⟨210, by decide⟩) edge098_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node015) map052
        ⟨7, by decide⟩ edgeCoordinates098_007
        (hMaps ⟨52, by decide⟩) edge098_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node015) map212
        ⟨8, by decide⟩ edgeCoordinates098_008
        (hMaps ⟨212, by decide⟩) edge098_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node015) map206
        ⟨9, by decide⟩ edgeCoordinates098_009
        (hMaps ⟨206, by decide⟩) edge098_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node015) map213
        ⟨10, by decide⟩ edgeCoordinates098_010
        (hMaps ⟨213, by decide⟩) edge098_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node014) map214
        ⟨11, by decide⟩ edgeCoordinates098_011
        (hMaps ⟨214, by decide⟩) edge098_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node014) map215
        ⟨12, by decide⟩ edgeCoordinates098_012
        (hMaps ⟨215, by decide⟩) edge098_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node014) map216
        ⟨13, by decide⟩ edgeCoordinates098_013
        (hMaps ⟨216, by decide⟩) edge098_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node098) (decodedNode node014) map207
        ⟨14, by decide⟩ edgeCoordinates098_014
        (hMaps ⟨207, by decide⟩) edge098_014_valid⟩
  · decide
#print axioms node098_rule

theorem node099_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨99, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨99, by decide⟩
    (fun m : Fin 15 => actualChild node099 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node095) map000
        ⟨0, by decide⟩ edgeCoordinates099_000
        (hMaps ⟨0, by decide⟩) edge099_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node093) map039
        ⟨1, by decide⟩ edgeCoordinates099_001
        (hMaps ⟨39, by decide⟩) edge099_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node093) map141
        ⟨2, by decide⟩ edgeCoordinates099_002
        (hMaps ⟨141, by decide⟩) edge099_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node060) map064
        ⟨3, by decide⟩ edgeCoordinates099_003
        (hMaps ⟨64, by decide⟩) edge099_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node060) map217
        ⟨4, by decide⟩ edgeCoordinates099_004
        (hMaps ⟨217, by decide⟩) edge099_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node064) map135
        ⟨5, by decide⟩ edgeCoordinates099_005
        (hMaps ⟨135, by decide⟩) edge099_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node064) map185
        ⟨6, by decide⟩ edgeCoordinates099_006
        (hMaps ⟨185, by decide⟩) edge099_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node032) map000
        ⟨7, by decide⟩ edgeCoordinates099_007
        (hMaps ⟨0, by decide⟩) edge099_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node032) map116
        ⟨8, by decide⟩ edgeCoordinates099_008
        (hMaps ⟨116, by decide⟩) edge099_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node010) map218
        ⟨9, by decide⟩ edgeCoordinates099_009
        (hMaps ⟨218, by decide⟩) edge099_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node010) map199
        ⟨10, by decide⟩ edgeCoordinates099_010
        (hMaps ⟨199, by decide⟩) edge099_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node010) map030
        ⟨11, by decide⟩ edgeCoordinates099_011
        (hMaps ⟨30, by decide⟩) edge099_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node010) map138
        ⟨12, by decide⟩ edgeCoordinates099_012
        (hMaps ⟨138, by decide⟩) edge099_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node032) map106
        ⟨13, by decide⟩ edgeCoordinates099_013
        (hMaps ⟨106, by decide⟩) edge099_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node099) (decodedNode node032) map061
        ⟨14, by decide⟩ edgeCoordinates099_014
        (hMaps ⟨61, by decide⟩) edge099_014_valid⟩
  · decide
#print axioms node099_rule

theorem node100_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨100, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨100, by decide⟩
    (fun m : Fin 15 => actualChild node100 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node096) map000
        ⟨0, by decide⟩ edgeCoordinates100_000
        (hMaps ⟨0, by decide⟩) edge100_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node093) map039
        ⟨1, by decide⟩ edgeCoordinates100_001
        (hMaps ⟨39, by decide⟩) edge100_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node093) map219
        ⟨2, by decide⟩ edgeCoordinates100_002
        (hMaps ⟨219, by decide⟩) edge100_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node063) map064
        ⟨3, by decide⟩ edgeCoordinates100_003
        (hMaps ⟨64, by decide⟩) edge100_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node063) map220
        ⟨4, by decide⟩ edgeCoordinates100_004
        (hMaps ⟨220, by decide⟩) edge100_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node063) map152
        ⟨5, by decide⟩ edgeCoordinates100_005
        (hMaps ⟨152, by decide⟩) edge100_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node063) map181
        ⟨6, by decide⟩ edgeCoordinates100_006
        (hMaps ⟨181, by decide⟩) edge100_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node033) map000
        ⟨7, by decide⟩ edgeCoordinates100_007
        (hMaps ⟨0, by decide⟩) edge100_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node033) map113
        ⟨8, by decide⟩ edgeCoordinates100_008
        (hMaps ⟨113, by decide⟩) edge100_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node033) map114
        ⟨9, by decide⟩ edgeCoordinates100_009
        (hMaps ⟨114, by decide⟩) edge100_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node033) map115
        ⟨10, by decide⟩ edgeCoordinates100_010
        (hMaps ⟨115, by decide⟩) edge100_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node007) map030
        ⟨11, by decide⟩ edgeCoordinates100_011
        (hMaps ⟨30, by decide⟩) edge100_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node007) map221
        ⟨12, by decide⟩ edgeCoordinates100_012
        (hMaps ⟨221, by decide⟩) edge100_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node007) map059
        ⟨13, by decide⟩ edgeCoordinates100_013
        (hMaps ⟨59, by decide⟩) edge100_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node100) (decodedNode node007) map222
        ⟨14, by decide⟩ edgeCoordinates100_014
        (hMaps ⟨222, by decide⟩) edge100_014_valid⟩
  · decide
#print axioms node100_rule

theorem node101_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨101, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨101, by decide⟩
    (fun m : Fin 7 => actualChild node101 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node101) (decodedNode node066) map000
        ⟨0, by decide⟩ edgeCoordinates101_000
        (hMaps ⟨0, by decide⟩) edge101_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node101) (decodedNode node057) map038
        ⟨1, by decide⟩ edgeCoordinates101_001
        (hMaps ⟨38, by decide⟩) edge101_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node101) (decodedNode node057) map223
        ⟨2, by decide⟩ edgeCoordinates101_002
        (hMaps ⟨223, by decide⟩) edge101_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node101) (decodedNode node030) map047
        ⟨3, by decide⟩ edgeCoordinates101_003
        (hMaps ⟨47, by decide⟩) edge101_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node101) (decodedNode node030) map040
        ⟨4, by decide⟩ edgeCoordinates101_004
        (hMaps ⟨40, by decide⟩) edge101_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node101) (decodedNode node030) map003
        ⟨5, by decide⟩ edgeCoordinates101_005
        (hMaps ⟨3, by decide⟩) edge101_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node101) (decodedNode node030) map206
        ⟨6, by decide⟩ edgeCoordinates101_006
        (hMaps ⟨206, by decide⟩) edge101_006_valid⟩
  · decide
#print axioms node101_rule

theorem node102_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨102, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨102, by decide⟩
    (fun m : Fin 15 => actualChild node102 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node092) map000
        ⟨0, by decide⟩ edgeCoordinates102_000
        (hMaps ⟨0, by decide⟩) edge102_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node080) map000
        ⟨1, by decide⟩ edgeCoordinates102_001
        (hMaps ⟨0, by decide⟩) edge102_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node080) map006
        ⟨2, by decide⟩ edgeCoordinates102_002
        (hMaps ⟨6, by decide⟩) edge102_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node068) map000
        ⟨3, by decide⟩ edgeCoordinates102_003
        (hMaps ⟨0, by decide⟩) edge102_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node101) map000
        ⟨4, by decide⟩ edgeCoordinates102_004
        (hMaps ⟨0, by decide⟩) edge102_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node094) map006
        ⟨5, by decide⟩ edgeCoordinates102_005
        (hMaps ⟨6, by decide⟩) edge102_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node094) map000
        ⟨6, by decide⟩ edgeCoordinates102_006
        (hMaps ⟨0, by decide⟩) edge102_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node034) map000
        ⟨7, by decide⟩ edgeCoordinates102_007
        (hMaps ⟨0, by decide⟩) edge102_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node034) map039
        ⟨8, by decide⟩ edgeCoordinates102_008
        (hMaps ⟨39, by decide⟩) edge102_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node034) map034
        ⟨9, by decide⟩ edgeCoordinates102_009
        (hMaps ⟨34, by decide⟩) edge102_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node034) map006
        ⟨10, by decide⟩ edgeCoordinates102_010
        (hMaps ⟨6, by decide⟩) edge102_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node034) map004
        ⟨11, by decide⟩ edgeCoordinates102_011
        (hMaps ⟨4, by decide⟩) edge102_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node034) map210
        ⟨12, by decide⟩ edgeCoordinates102_012
        (hMaps ⟨210, by decide⟩) edge102_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node034) map165
        ⟨13, by decide⟩ edgeCoordinates102_013
        (hMaps ⟨165, by decide⟩) edge102_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node102) (decodedNode node034) map166
        ⟨14, by decide⟩ edgeCoordinates102_014
        (hMaps ⟨166, by decide⟩) edge102_014_valid⟩
  · decide
#print axioms node102_rule

theorem node103_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨103, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨103, by decide⟩
    (fun m : Fin 15 => actualChild node103 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node095) map000
        ⟨0, by decide⟩ edgeCoordinates103_000
        (hMaps ⟨0, by decide⟩) edge103_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node094) map006
        ⟨1, by decide⟩ edgeCoordinates103_001
        (hMaps ⟨6, by decide⟩) edge103_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node096) map000
        ⟨2, by decide⟩ edgeCoordinates103_002
        (hMaps ⟨0, by decide⟩) edge103_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node062) map064
        ⟨3, by decide⟩ edgeCoordinates103_003
        (hMaps ⟨64, by decide⟩) edge103_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node062) map181
        ⟨4, by decide⟩ edgeCoordinates103_004
        (hMaps ⟨181, by decide⟩) edge103_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node062) map013
        ⟨5, by decide⟩ edgeCoordinates103_005
        (hMaps ⟨13, by decide⟩) edge103_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node062) map050
        ⟨6, by decide⟩ edgeCoordinates103_006
        (hMaps ⟨50, by decide⟩) edge103_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node035) map000
        ⟨7, by decide⟩ edgeCoordinates103_007
        (hMaps ⟨0, by decide⟩) edge103_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node035) map114
        ⟨8, by decide⟩ edgeCoordinates103_008
        (hMaps ⟨114, by decide⟩) edge103_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node035) map119
        ⟨9, by decide⟩ edgeCoordinates103_009
        (hMaps ⟨119, by decide⟩) edge103_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node035) map120
        ⟨10, by decide⟩ edgeCoordinates103_010
        (hMaps ⟨120, by decide⟩) edge103_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node013) map030
        ⟨11, by decide⟩ edgeCoordinates103_011
        (hMaps ⟨30, by decide⟩) edge103_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node013) map059
        ⟨12, by decide⟩ edgeCoordinates103_012
        (hMaps ⟨59, by decide⟩) edge103_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node013) map025
        ⟨13, by decide⟩ edgeCoordinates103_013
        (hMaps ⟨25, by decide⟩) edge103_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node103) (decodedNode node013) map097
        ⟨14, by decide⟩ edgeCoordinates103_014
        (hMaps ⟨97, by decide⟩) edge103_014_valid⟩
  · decide
#print axioms node103_rule

theorem node104_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨104, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨104, by decide⟩
    (fun m : Fin 15 => actualChild node104 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node101) map000
        ⟨0, by decide⟩ edgeCoordinates104_000
        (hMaps ⟨0, by decide⟩) edge104_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node067) map039
        ⟨1, by decide⟩ edgeCoordinates104_001
        (hMaps ⟨39, by decide⟩) edge104_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node067) map004
        ⟨2, by decide⟩ edgeCoordinates104_002
        (hMaps ⟨4, by decide⟩) edge104_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node058) map167
        ⟨3, by decide⟩ edgeCoordinates104_003
        (hMaps ⟨167, by decide⟩) edge104_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node058) map211
        ⟨4, by decide⟩ edgeCoordinates104_004
        (hMaps ⟨211, by decide⟩) edge104_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node058) map069
        ⟨5, by decide⟩ edgeCoordinates104_005
        (hMaps ⟨69, by decide⟩) edge104_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node058) map089
        ⟨6, by decide⟩ edgeCoordinates104_006
        (hMaps ⟨89, by decide⟩) edge104_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node033) map047
        ⟨7, by decide⟩ edgeCoordinates104_007
        (hMaps ⟨47, by decide⟩) edge104_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node033) map224
        ⟨8, by decide⟩ edgeCoordinates104_008
        (hMaps ⟨224, by decide⟩) edge104_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node033) map225
        ⟨9, by decide⟩ edgeCoordinates104_009
        (hMaps ⟨225, by decide⟩) edge104_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node033) map199
        ⟨10, by decide⟩ edgeCoordinates104_010
        (hMaps ⟨199, by decide⟩) edge104_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node033) map003
        ⟨11, by decide⟩ edgeCoordinates104_011
        (hMaps ⟨3, by decide⟩) edge104_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node033) map121
        ⟨12, by decide⟩ edgeCoordinates104_012
        (hMaps ⟨121, by decide⟩) edge104_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node033) map122
        ⟨13, by decide⟩ edgeCoordinates104_013
        (hMaps ⟨122, by decide⟩) edge104_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node104) (decodedNode node033) map226
        ⟨14, by decide⟩ edgeCoordinates104_014
        (hMaps ⟨226, by decide⟩) edge104_014_valid⟩
  · decide
#print axioms node104_rule

theorem node105_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨105, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨105, by decide⟩
    (fun m : Fin 31 => actualChild node105 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node102) map000
        ⟨0, by decide⟩ edgeCoordinates105_000
        (hMaps ⟨0, by decide⟩) edge105_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node097) map000
        ⟨1, by decide⟩ edgeCoordinates105_001
        (hMaps ⟨0, by decide⟩) edge105_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node097) map004
        ⟨2, by decide⟩ edgeCoordinates105_002
        (hMaps ⟨4, by decide⟩) edge105_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node081) map000
        ⟨3, by decide⟩ edgeCoordinates105_003
        (hMaps ⟨0, by decide⟩) edge105_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node081) map038
        ⟨4, by decide⟩ edgeCoordinates105_004
        (hMaps ⟨38, by decide⟩) edge105_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node081) map006
        ⟨5, by decide⟩ edgeCoordinates105_005
        (hMaps ⟨6, by decide⟩) edge105_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node081) map223
        ⟨6, by decide⟩ edgeCoordinates105_006
        (hMaps ⟨223, by decide⟩) edge105_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node069) map000
        ⟨7, by decide⟩ edgeCoordinates105_007
        (hMaps ⟨0, by decide⟩) edge105_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node069) map039
        ⟨8, by decide⟩ edgeCoordinates105_008
        (hMaps ⟨39, by decide⟩) edge105_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node104) map039
        ⟨9, by decide⟩ edgeCoordinates105_009
        (hMaps ⟨39, by decide⟩) edge105_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node104) map000
        ⟨10, by decide⟩ edgeCoordinates105_010
        (hMaps ⟨0, by decide⟩) edge105_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node098) map006
        ⟨11, by decide⟩ edgeCoordinates105_011
        (hMaps ⟨6, by decide⟩) edge105_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node098) map034
        ⟨12, by decide⟩ edgeCoordinates105_012
        (hMaps ⟨34, by decide⟩) edge105_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node098) map000
        ⟨13, by decide⟩ edgeCoordinates105_013
        (hMaps ⟨0, by decide⟩) edge105_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node098) map039
        ⟨14, by decide⟩ edgeCoordinates105_014
        (hMaps ⟨39, by decide⟩) edge105_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map000
        ⟨15, by decide⟩ edgeCoordinates105_015
        (hMaps ⟨0, by decide⟩) edge105_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map113
        ⟨16, by decide⟩ edgeCoordinates105_016
        (hMaps ⟨113, by decide⟩) edge105_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map039
        ⟨17, by decide⟩ edgeCoordinates105_017
        (hMaps ⟨39, by decide⟩) edge105_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map168
        ⟨18, by decide⟩ edgeCoordinates105_018
        (hMaps ⟨168, by decide⟩) edge105_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map034
        ⟨19, by decide⟩ edgeCoordinates105_019
        (hMaps ⟨34, by decide⟩) edge105_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map227
        ⟨20, by decide⟩ edgeCoordinates105_020
        (hMaps ⟨227, by decide⟩) edge105_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map006
        ⟨21, by decide⟩ edgeCoordinates105_021
        (hMaps ⟨6, by decide⟩) edge105_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map133
        ⟨22, by decide⟩ edgeCoordinates105_022
        (hMaps ⟨133, by decide⟩) edge105_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map004
        ⟨23, by decide⟩ edgeCoordinates105_023
        (hMaps ⟨4, by decide⟩) edge105_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map228
        ⟨24, by decide⟩ edgeCoordinates105_024
        (hMaps ⟨228, by decide⟩) edge105_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map229
        ⟨25, by decide⟩ edgeCoordinates105_025
        (hMaps ⟨229, by decide⟩) edge105_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map210
        ⟨26, by decide⟩ edgeCoordinates105_026
        (hMaps ⟨210, by decide⟩) edge105_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map165
        ⟨27, by decide⟩ edgeCoordinates105_027
        (hMaps ⟨165, by decide⟩) edge105_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map193
        ⟨28, by decide⟩ edgeCoordinates105_028
        (hMaps ⟨193, by decide⟩) edge105_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map166
        ⟨29, by decide⟩ edgeCoordinates105_029
        (hMaps ⟨166, by decide⟩) edge105_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node105) (decodedNode node037) map163
        ⟨30, by decide⟩ edgeCoordinates105_030
        (hMaps ⟨163, by decide⟩) edge105_030_valid⟩
  · decide
#print axioms node105_rule

theorem node106_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨106, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨106, by decide⟩
    (fun m : Fin 31 => actualChild node106 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node103) map000
        ⟨0, by decide⟩ edgeCoordinates106_000
        (hMaps ⟨0, by decide⟩) edge106_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node099) map000
        ⟨1, by decide⟩ edgeCoordinates106_001
        (hMaps ⟨0, by decide⟩) edge106_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node099) map004
        ⟨2, by decide⟩ edgeCoordinates106_002
        (hMaps ⟨4, by decide⟩) edge106_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node098) map006
        ⟨3, by decide⟩ edgeCoordinates106_003
        (hMaps ⟨6, by decide⟩) edge106_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node098) map230
        ⟨4, by decide⟩ edgeCoordinates106_004
        (hMaps ⟨230, by decide⟩) edge106_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node100) map000
        ⟨5, by decide⟩ edgeCoordinates106_005
        (hMaps ⟨0, by decide⟩) edge106_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node100) map231
        ⟨6, by decide⟩ edgeCoordinates106_006
        (hMaps ⟨231, by decide⟩) edge106_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node065) map064
        ⟨7, by decide⟩ edgeCoordinates106_007
        (hMaps ⟨64, by decide⟩) edge106_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node074) map163
        ⟨8, by decide⟩ edgeCoordinates106_008
        (hMaps ⟨163, by decide⟩) edge106_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node074) map232
        ⟨9, by decide⟩ edgeCoordinates106_009
        (hMaps ⟨232, by decide⟩) edge106_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node065) map181
        ⟨10, by decide⟩ edgeCoordinates106_010
        (hMaps ⟨181, by decide⟩) edge106_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node074) map005
        ⟨11, by decide⟩ edgeCoordinates106_011
        (hMaps ⟨5, by decide⟩) edge106_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node065) map185
        ⟨12, by decide⟩ edgeCoordinates106_012
        (hMaps ⟨185, by decide⟩) edge106_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node074) map074
        ⟨13, by decide⟩ edgeCoordinates106_013
        (hMaps ⟨74, by decide⟩) edge106_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node065) map063
        ⟨14, by decide⟩ edgeCoordinates106_014
        (hMaps ⟨63, by decide⟩) edge106_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node038) map000
        ⟨15, by decide⟩ edgeCoordinates106_015
        (hMaps ⟨0, by decide⟩) edge106_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node038) map113
        ⟨16, by decide⟩ edgeCoordinates106_016
        (hMaps ⟨113, by decide⟩) edge106_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node038) map114
        ⟨17, by decide⟩ edgeCoordinates106_017
        (hMaps ⟨114, by decide⟩) edge106_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node038) map115
        ⟨18, by decide⟩ edgeCoordinates106_018
        (hMaps ⟨115, by decide⟩) edge106_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node038) map233
        ⟨19, by decide⟩ edgeCoordinates106_019
        (hMaps ⟨233, by decide⟩) edge106_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node038) map193
        ⟨20, by decide⟩ edgeCoordinates106_020
        (hMaps ⟨193, by decide⟩) edge106_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node038) map234
        ⟨21, by decide⟩ edgeCoordinates106_021
        (hMaps ⟨234, by decide⟩) edge106_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node038) map080
        ⟨22, by decide⟩ edgeCoordinates106_022
        (hMaps ⟨80, by decide⟩) edge106_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node017) map030
        ⟨23, by decide⟩ edgeCoordinates106_023
        (hMaps ⟨30, by decide⟩) edge106_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node017) map235
        ⟨24, by decide⟩ edgeCoordinates106_024
        (hMaps ⟨235, by decide⟩) edge106_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node017) map059
        ⟨25, by decide⟩ edgeCoordinates106_025
        (hMaps ⟨59, by decide⟩) edge106_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node017) map236
        ⟨26, by decide⟩ edgeCoordinates106_026
        (hMaps ⟨236, by decide⟩) edge106_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node049) map237
        ⟨27, by decide⟩ edgeCoordinates106_027
        (hMaps ⟨237, by decide⟩) edge106_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node049) map238
        ⟨28, by decide⟩ edgeCoordinates106_028
        (hMaps ⟨238, by decide⟩) edge106_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node049) map239
        ⟨29, by decide⟩ edgeCoordinates106_029
        (hMaps ⟨239, by decide⟩) edge106_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node106) (decodedNode node049) map240
        ⟨30, by decide⟩ edgeCoordinates106_030
        (hMaps ⟨240, by decide⟩) edge106_030_valid⟩
  · decide
#print axioms node106_rule

theorem node107_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨107, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨107, by decide⟩
    (fun m : Fin 15 => actualChild node107 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node092) map000
        ⟨0, by decide⟩ edgeCoordinates107_000
        (hMaps ⟨0, by decide⟩) edge107_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node082) map000
        ⟨1, by decide⟩ edgeCoordinates107_001
        (hMaps ⟨0, by decide⟩) edge107_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node082) map004
        ⟨2, by decide⟩ edgeCoordinates107_002
        (hMaps ⟨4, by decide⟩) edge107_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node070) map000
        ⟨3, by decide⟩ edgeCoordinates107_003
        (hMaps ⟨0, by decide⟩) edge107_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node070) map021
        ⟨4, by decide⟩ edgeCoordinates107_004
        (hMaps ⟨21, by decide⟩) edge107_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node095) map082
        ⟨5, by decide⟩ edgeCoordinates107_005
        (hMaps ⟨82, by decide⟩) edge107_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node095) map000
        ⟨6, by decide⟩ edgeCoordinates107_006
        (hMaps ⟨0, by decide⟩) edge107_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node040) map000
        ⟨7, by decide⟩ edgeCoordinates107_007
        (hMaps ⟨0, by decide⟩) edge107_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node040) map119
        ⟨8, by decide⟩ edgeCoordinates107_008
        (hMaps ⟨119, by decide⟩) edge107_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node040) map034
        ⟨9, by decide⟩ edgeCoordinates107_009
        (hMaps ⟨34, by decide⟩) edge107_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node040) map025
        ⟨10, by decide⟩ edgeCoordinates107_010
        (hMaps ⟨25, by decide⟩) edge107_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node040) map004
        ⟨11, by decide⟩ edgeCoordinates107_011
        (hMaps ⟨4, by decide⟩) edge107_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node040) map177
        ⟨12, by decide⟩ edgeCoordinates107_012
        (hMaps ⟨177, by decide⟩) edge107_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node040) map208
        ⟨13, by decide⟩ edgeCoordinates107_013
        (hMaps ⟨208, by decide⟩) edge107_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node107) (decodedNode node040) map003
        ⟨14, by decide⟩ edgeCoordinates107_014
        (hMaps ⟨3, by decide⟩) edge107_014_valid⟩
  · decide
#print axioms node107_rule

theorem node108_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨108, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨108, by decide⟩
    (fun m : Fin 15 => actualChild node108 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node070) map021
        ⟨0, by decide⟩ edgeCoordinates108_000
        (hMaps ⟨21, by decide⟩) edge108_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node101) map000
        ⟨1, by decide⟩ edgeCoordinates108_001
        (hMaps ⟨0, by decide⟩) edge108_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node072) map000
        ⟨2, by decide⟩ edgeCoordinates108_002
        (hMaps ⟨0, by decide⟩) edge108_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node062) map151
        ⟨3, by decide⟩ edgeCoordinates108_003
        (hMaps ⟨151, by decide⟩) edge108_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node062) map181
        ⟨4, by decide⟩ edgeCoordinates108_004
        (hMaps ⟨181, by decide⟩) edge108_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node062) map241
        ⟨5, by decide⟩ edgeCoordinates108_005
        (hMaps ⟨241, by decide⟩) edge108_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node062) map069
        ⟨6, by decide⟩ edgeCoordinates108_006
        (hMaps ⟨69, by decide⟩) edge108_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node035) map081
        ⟨7, by decide⟩ edgeCoordinates108_007
        (hMaps ⟨81, by decide⟩) edge108_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node035) map177
        ⟨8, by decide⟩ edgeCoordinates108_008
        (hMaps ⟨177, by decide⟩) edge108_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node035) map242
        ⟨9, by decide⟩ edgeCoordinates108_009
        (hMaps ⟨242, by decide⟩) edge108_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node035) map015
        ⟨10, by decide⟩ edgeCoordinates108_010
        (hMaps ⟨15, by decide⟩) edge108_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node035) map003
        ⟨11, by decide⟩ edgeCoordinates108_011
        (hMaps ⟨3, by decide⟩) edge108_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node035) map122
        ⟨12, by decide⟩ edgeCoordinates108_012
        (hMaps ⟨122, by decide⟩) edge108_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node035) map208
        ⟨13, by decide⟩ edgeCoordinates108_013
        (hMaps ⟨208, by decide⟩) edge108_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node108) (decodedNode node035) map243
        ⟨14, by decide⟩ edgeCoordinates108_014
        (hMaps ⟨243, by decide⟩) edge108_014_valid⟩
  · decide
#print axioms node108_rule

theorem node109_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨109, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨109, by decide⟩
    (fun m : Fin 15 => actualChild node109 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node092) map000
        ⟨0, by decide⟩ edgeCoordinates109_000
        (hMaps ⟨0, by decide⟩) edge109_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node083) map000
        ⟨1, by decide⟩ edgeCoordinates109_001
        (hMaps ⟨0, by decide⟩) edge109_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node083) map038
        ⟨2, by decide⟩ edgeCoordinates109_002
        (hMaps ⟨38, by decide⟩) edge109_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node067) map021
        ⟨3, by decide⟩ edgeCoordinates109_003
        (hMaps ⟨21, by decide⟩) edge109_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node067) map244
        ⟨4, by decide⟩ edgeCoordinates109_004
        (hMaps ⟨244, by decide⟩) edge109_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node093) map245
        ⟨5, by decide⟩ edgeCoordinates109_005
        (hMaps ⟨245, by decide⟩) edge109_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node093) map141
        ⟨6, by decide⟩ edgeCoordinates109_006
        (hMaps ⟨141, by decide⟩) edge109_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node044) map000
        ⟨7, by decide⟩ edgeCoordinates109_007
        (hMaps ⟨0, by decide⟩) edge109_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node044) map116
        ⟨8, by decide⟩ edgeCoordinates109_008
        (hMaps ⟨116, by decide⟩) edge109_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node044) map034
        ⟨9, by decide⟩ edgeCoordinates109_009
        (hMaps ⟨34, by decide⟩) edge109_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node044) map209
        ⟨10, by decide⟩ edgeCoordinates109_010
        (hMaps ⟨209, by decide⟩) edge109_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node036) map190
        ⟨11, by decide⟩ edgeCoordinates109_011
        (hMaps ⟨190, by decide⟩) edge109_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node036) map177
        ⟨12, by decide⟩ edgeCoordinates109_012
        (hMaps ⟨177, by decide⟩) edge109_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node036) map003
        ⟨13, by decide⟩ edgeCoordinates109_013
        (hMaps ⟨3, by decide⟩) edge109_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node109) (decodedNode node036) map172
        ⟨14, by decide⟩ edgeCoordinates109_014
        (hMaps ⟨172, by decide⟩) edge109_014_valid⟩
  · decide
#print axioms node109_rule

theorem node110_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨110, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨110, by decide⟩
    (fun m : Fin 31 => actualChild node110 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node107) map000
        ⟨0, by decide⟩ edgeCoordinates110_000
        (hMaps ⟨0, by decide⟩) edge110_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node097) map000
        ⟨1, by decide⟩ edgeCoordinates110_001
        (hMaps ⟨0, by decide⟩) edge110_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node109) map000
        ⟨2, by decide⟩ edgeCoordinates110_002
        (hMaps ⟨0, by decide⟩) edge110_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node084) map000
        ⟨3, by decide⟩ edgeCoordinates110_003
        (hMaps ⟨0, by decide⟩) edge110_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node084) map038
        ⟨4, by decide⟩ edgeCoordinates110_004
        (hMaps ⟨38, by decide⟩) edge110_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node088) map164
        ⟨5, by decide⟩ edgeCoordinates110_005
        (hMaps ⟨164, by decide⟩) edge110_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node088) map004
        ⟨6, by decide⟩ edgeCoordinates110_006
        (hMaps ⟨4, by decide⟩) edge110_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node071) map000
        ⟨7, by decide⟩ edgeCoordinates110_007
        (hMaps ⟨0, by decide⟩) edge110_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node071) map034
        ⟨8, by decide⟩ edgeCoordinates110_008
        (hMaps ⟨34, by decide⟩) edge110_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node071) map064
        ⟨9, by decide⟩ edgeCoordinates110_009
        (hMaps ⟨64, by decide⟩) edge110_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node071) map021
        ⟨10, by decide⟩ edgeCoordinates110_010
        (hMaps ⟨21, by decide⟩) edge110_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node099) map076
        ⟨11, by decide⟩ edgeCoordinates110_011
        (hMaps ⟨76, by decide⟩) edge110_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node099) map171
        ⟨12, by decide⟩ edgeCoordinates110_012
        (hMaps ⟨171, by decide⟩) edge110_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node099) map000
        ⟨13, by decide⟩ edgeCoordinates110_013
        (hMaps ⟨0, by decide⟩) edge110_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node099) map034
        ⟨14, by decide⟩ edgeCoordinates110_014
        (hMaps ⟨34, by decide⟩) edge110_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node046) map000
        ⟨15, by decide⟩ edgeCoordinates110_015
        (hMaps ⟨0, by decide⟩) edge110_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node046) map116
        ⟨16, by decide⟩ edgeCoordinates110_016
        (hMaps ⟨116, by decide⟩) edge110_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node046) map005
        ⟨17, by decide⟩ edgeCoordinates110_017
        (hMaps ⟨5, by decide⟩) edge110_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node046) map137
        ⟨18, by decide⟩ edgeCoordinates110_018
        (hMaps ⟨137, by decide⟩) edge110_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node046) map034
        ⟨19, by decide⟩ edgeCoordinates110_019
        (hMaps ⟨34, by decide⟩) edge110_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node046) map246
        ⟨20, by decide⟩ edgeCoordinates110_020
        (hMaps ⟨246, by decide⟩) edge110_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node046) map139
        ⟨21, by decide⟩ edgeCoordinates110_021
        (hMaps ⟨139, by decide⟩) edge110_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node046) map025
        ⟨22, by decide⟩ edgeCoordinates110_022
        (hMaps ⟨25, by decide⟩) edge110_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node054) map004
        ⟨23, by decide⟩ edgeCoordinates110_023
        (hMaps ⟨4, by decide⟩) edge110_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node054) map247
        ⟨24, by decide⟩ edgeCoordinates110_024
        (hMaps ⟨247, by decide⟩) edge110_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node054) map177
        ⟨25, by decide⟩ edgeCoordinates110_025
        (hMaps ⟨177, by decide⟩) edge110_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node054) map248
        ⟨26, by decide⟩ edgeCoordinates110_026
        (hMaps ⟨248, by decide⟩) edge110_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node054) map249
        ⟨27, by decide⟩ edgeCoordinates110_027
        (hMaps ⟨249, by decide⟩) edge110_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node054) map250
        ⟨28, by decide⟩ edgeCoordinates110_028
        (hMaps ⟨250, by decide⟩) edge110_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node054) map172
        ⟨29, by decide⟩ edgeCoordinates110_029
        (hMaps ⟨172, by decide⟩) edge110_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node110) (decodedNode node054) map003
        ⟨30, by decide⟩ edgeCoordinates110_030
        (hMaps ⟨3, by decide⟩) edge110_030_valid⟩
  · decide
#print axioms node110_rule

theorem node111_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨111, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨111, by decide⟩
    (fun m : Fin 31 => actualChild node111 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node108) map000
        ⟨0, by decide⟩ edgeCoordinates111_000
        (hMaps ⟨0, by decide⟩) edge111_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node071) map064
        ⟨1, by decide⟩ edgeCoordinates111_001
        (hMaps ⟨64, by decide⟩) edge111_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node071) map163
        ⟨2, by decide⟩ edgeCoordinates111_002
        (hMaps ⟨163, by decide⟩) edge111_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node104) map039
        ⟨3, by decide⟩ edgeCoordinates111_003
        (hMaps ⟨39, by decide⟩) edge111_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node104) map251
        ⟨4, by decide⟩ edgeCoordinates111_004
        (hMaps ⟨251, by decide⟩) edge111_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node076) map000
        ⟨5, by decide⟩ edgeCoordinates111_005
        (hMaps ⟨0, by decide⟩) edge111_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node075) map034
        ⟨6, by decide⟩ edgeCoordinates111_006
        (hMaps ⟨34, by decide⟩) edge111_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node065) map194
        ⟨7, by decide⟩ edgeCoordinates111_007
        (hMaps ⟨194, by decide⟩) edge111_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node065) map151
        ⟨8, by decide⟩ edgeCoordinates111_008
        (hMaps ⟨151, by decide⟩) edge111_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node074) map232
        ⟨9, by decide⟩ edgeCoordinates111_009
        (hMaps ⟨232, by decide⟩) edge111_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node074) map252
        ⟨10, by decide⟩ edgeCoordinates111_010
        (hMaps ⟨252, by decide⟩) edge111_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node065) map253
        ⟨11, by decide⟩ edgeCoordinates111_011
        (hMaps ⟨253, by decide⟩) edge111_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node065) map254
        ⟨12, by decide⟩ edgeCoordinates111_012
        (hMaps ⟨254, by decide⟩) edge111_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node074) map255
        ⟨13, by decide⟩ edgeCoordinates111_013
        (hMaps ⟨255, by decide⟩) edge111_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node074) map256
        ⟨14, by decide⟩ edgeCoordinates111_014
        (hMaps ⟨256, by decide⟩) edge111_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map081
        ⟨15, by decide⟩ edgeCoordinates111_015
        (hMaps ⟨81, by decide⟩) edge111_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map257
        ⟨16, by decide⟩ edgeCoordinates111_016
        (hMaps ⟨257, by decide⟩) edge111_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map177
        ⟨17, by decide⟩ edgeCoordinates111_017
        (hMaps ⟨177, by decide⟩) edge111_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map058
        ⟨18, by decide⟩ edgeCoordinates111_018
        (hMaps ⟨58, by decide⟩) edge111_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map099
        ⟨19, by decide⟩ edgeCoordinates111_019
        (hMaps ⟨99, by decide⟩) edge111_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map258
        ⟨20, by decide⟩ edgeCoordinates111_020
        (hMaps ⟨258, by decide⟩) edge111_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map259
        ⟨21, by decide⟩ edgeCoordinates111_021
        (hMaps ⟨259, by decide⟩) edge111_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map260
        ⟨22, by decide⟩ edgeCoordinates111_022
        (hMaps ⟨260, by decide⟩) edge111_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map261
        ⟨23, by decide⟩ edgeCoordinates111_023
        (hMaps ⟨261, by decide⟩) edge111_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map262
        ⟨24, by decide⟩ edgeCoordinates111_024
        (hMaps ⟨262, by decide⟩) edge111_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map263
        ⟨25, by decide⟩ edgeCoordinates111_025
        (hMaps ⟨263, by decide⟩) edge111_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map264
        ⟨26, by decide⟩ edgeCoordinates111_026
        (hMaps ⟨264, by decide⟩) edge111_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map265
        ⟨27, by decide⟩ edgeCoordinates111_027
        (hMaps ⟨265, by decide⟩) edge111_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map266
        ⟨28, by decide⟩ edgeCoordinates111_028
        (hMaps ⟨266, by decide⟩) edge111_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map267
        ⟨29, by decide⟩ edgeCoordinates111_029
        (hMaps ⟨267, by decide⟩) edge111_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node111) (decodedNode node038) map268
        ⟨30, by decide⟩ edgeCoordinates111_030
        (hMaps ⟨268, by decide⟩) edge111_030_valid⟩
  · decide
#print axioms node111_rule

end
end TanukiT72.InternalRank16
