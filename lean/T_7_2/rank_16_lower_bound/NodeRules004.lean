import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks004
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node064_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨64, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨64, by decide⟩
    (fun m : Fin 7 => actualChild node064 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node064) (decodedNode node059) map000
        ⟨0, by decide⟩ edgeCoordinates064_000
        (hMaps ⟨0, by decide⟩) edge064_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node064) (decodedNode node056) map004
        ⟨1, by decide⟩ edgeCoordinates064_001
        (hMaps ⟨4, by decide⟩) edge064_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node064) (decodedNode node056) map082
        ⟨2, by decide⟩ edgeCoordinates064_002
        (hMaps ⟨82, by decide⟩) edge064_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node064) (decodedNode node003) map000
        ⟨3, by decide⟩ edgeCoordinates064_003
        (hMaps ⟨0, by decide⟩) edge064_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node064) (decodedNode node003) map114
        ⟨4, by decide⟩ edgeCoordinates064_004
        (hMaps ⟨114, by decide⟩) edge064_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node064) (decodedNode node003) map089
        ⟨5, by decide⟩ edgeCoordinates064_005
        (hMaps ⟨89, by decide⟩) edge064_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node064) (decodedNode node003) map124
        ⟨6, by decide⟩ edgeCoordinates064_006
        (hMaps ⟨124, by decide⟩) edge064_006_valid⟩
  · decide
#print axioms node064_rule

theorem node065_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨65, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨65, by decide⟩
    (fun m : Fin 15 => actualChild node065 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node062) map000
        ⟨0, by decide⟩ edgeCoordinates065_000
        (hMaps ⟨0, by decide⟩) edge065_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node060) map000
        ⟨1, by decide⟩ edgeCoordinates065_001
        (hMaps ⟨0, by decide⟩) edge065_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node064) map000
        ⟨2, by decide⟩ edgeCoordinates065_002
        (hMaps ⟨0, by decide⟩) edge065_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node058) map000
        ⟨3, by decide⟩ edgeCoordinates065_003
        (hMaps ⟨0, by decide⟩) edge065_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node058) map007
        ⟨4, by decide⟩ edgeCoordinates065_004
        (hMaps ⟨7, by decide⟩) edge065_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node063) map125
        ⟨5, by decide⟩ edgeCoordinates065_005
        (hMaps ⟨125, by decide⟩) edge065_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node063) map000
        ⟨6, by decide⟩ edgeCoordinates065_006
        (hMaps ⟨0, by decide⟩) edge065_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node004) map000
        ⟨7, by decide⟩ edgeCoordinates065_007
        (hMaps ⟨0, by decide⟩) edge065_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node004) map113
        ⟨8, by decide⟩ edgeCoordinates065_008
        (hMaps ⟨113, by decide⟩) edge065_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node004) map114
        ⟨9, by decide⟩ edgeCoordinates065_009
        (hMaps ⟨114, by decide⟩) edge065_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node004) map115
        ⟨10, by decide⟩ edgeCoordinates065_010
        (hMaps ⟨115, by decide⟩) edge065_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node011) map126
        ⟨11, by decide⟩ edgeCoordinates065_011
        (hMaps ⟨126, by decide⟩) edge065_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node011) map010
        ⟨12, by decide⟩ edgeCoordinates065_012
        (hMaps ⟨10, by decide⟩) edge065_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node011) map127
        ⟨13, by decide⟩ edgeCoordinates065_013
        (hMaps ⟨127, by decide⟩) edge065_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node065) (decodedNode node011) map128
        ⟨14, by decide⟩ edgeCoordinates065_014
        (hMaps ⟨128, by decide⟩) edge065_014_valid⟩
  · decide
#print axioms node065_rule

theorem node066_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨66, by decide⟩ := by
  exact NodeRule.leaf leaf066_proven
#print axioms node066_rule

theorem node067_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨67, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨67, by decide⟩
    (fun m : Fin 7 => actualChild node067 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node067) (decodedNode node066) map000
        ⟨0, by decide⟩ edgeCoordinates067_000
        (hMaps ⟨0, by decide⟩) edge067_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node067) (decodedNode node056) map000
        ⟨1, by decide⟩ edgeCoordinates067_001
        (hMaps ⟨0, by decide⟩) edge067_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node067) (decodedNode node056) map038
        ⟨2, by decide⟩ edgeCoordinates067_002
        (hMaps ⟨38, by decide⟩) edge067_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node067) (decodedNode node005) map000
        ⟨3, by decide⟩ edgeCoordinates067_003
        (hMaps ⟨0, by decide⟩) edge067_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node067) (decodedNode node005) map116
        ⟨4, by decide⟩ edgeCoordinates067_004
        (hMaps ⟨116, by decide⟩) edge067_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node067) (decodedNode node005) map006
        ⟨5, by decide⟩ edgeCoordinates067_005
        (hMaps ⟨6, by decide⟩) edge067_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node067) (decodedNode node005) map129
        ⟨6, by decide⟩ edgeCoordinates067_006
        (hMaps ⟨129, by decide⟩) edge067_006_valid⟩
  · decide
#print axioms node067_rule

theorem node068_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨68, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨68, by decide⟩
    (fun m : Fin 7 => actualChild node068 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node068) (decodedNode node066) map000
        ⟨0, by decide⟩ edgeCoordinates068_000
        (hMaps ⟨0, by decide⟩) edge068_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node068) (decodedNode node057) map000
        ⟨1, by decide⟩ edgeCoordinates068_001
        (hMaps ⟨0, by decide⟩) edge068_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node068) (decodedNode node057) map021
        ⟨2, by decide⟩ edgeCoordinates068_002
        (hMaps ⟨21, by decide⟩) edge068_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node068) (decodedNode node006) map000
        ⟨3, by decide⟩ edgeCoordinates068_003
        (hMaps ⟨0, by decide⟩) edge068_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node068) (decodedNode node006) map039
        ⟨4, by decide⟩ edgeCoordinates068_004
        (hMaps ⟨39, by decide⟩) edge068_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node068) (decodedNode node006) map130
        ⟨5, by decide⟩ edgeCoordinates068_005
        (hMaps ⟨130, by decide⟩) edge068_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node068) (decodedNode node006) map021
        ⟨6, by decide⟩ edgeCoordinates068_006
        (hMaps ⟨21, by decide⟩) edge068_006_valid⟩
  · decide
#print axioms node068_rule

theorem node069_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨69, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨69, by decide⟩
    (fun m : Fin 15 => actualChild node069 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node068) map000
        ⟨0, by decide⟩ edgeCoordinates069_000
        (hMaps ⟨0, by decide⟩) edge069_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node067) map000
        ⟨1, by decide⟩ edgeCoordinates069_001
        (hMaps ⟨0, by decide⟩) edge069_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node067) map004
        ⟨2, by decide⟩ edgeCoordinates069_002
        (hMaps ⟨4, by decide⟩) edge069_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node058) map000
        ⟨3, by decide⟩ edgeCoordinates069_003
        (hMaps ⟨0, by decide⟩) edge069_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node058) map005
        ⟨4, by decide⟩ edgeCoordinates069_004
        (hMaps ⟨5, by decide⟩) edge069_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node058) map006
        ⟨5, by decide⟩ edgeCoordinates069_005
        (hMaps ⟨6, by decide⟩) edge069_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node058) map004
        ⟨6, by decide⟩ edgeCoordinates069_006
        (hMaps ⟨4, by decide⟩) edge069_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node007) map000
        ⟨7, by decide⟩ edgeCoordinates069_007
        (hMaps ⟨0, by decide⟩) edge069_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node007) map113
        ⟨8, by decide⟩ edgeCoordinates069_008
        (hMaps ⟨113, by decide⟩) edge069_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node007) map114
        ⟨9, by decide⟩ edgeCoordinates069_009
        (hMaps ⟨114, by decide⟩) edge069_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node007) map115
        ⟨10, by decide⟩ edgeCoordinates069_010
        (hMaps ⟨115, by decide⟩) edge069_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node007) map131
        ⟨11, by decide⟩ edgeCoordinates069_011
        (hMaps ⟨131, by decide⟩) edge069_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node007) map132
        ⟨12, by decide⟩ edgeCoordinates069_012
        (hMaps ⟨132, by decide⟩) edge069_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node007) map006
        ⟨13, by decide⟩ edgeCoordinates069_013
        (hMaps ⟨6, by decide⟩) edge069_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node069) (decodedNode node007) map133
        ⟨14, by decide⟩ edgeCoordinates069_014
        (hMaps ⟨133, by decide⟩) edge069_014_valid⟩
  · decide
#print axioms node069_rule

theorem node070_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨70, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨70, by decide⟩
    (fun m : Fin 7 => actualChild node070 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node070) (decodedNode node066) map000
        ⟨0, by decide⟩ edgeCoordinates070_000
        (hMaps ⟨0, by decide⟩) edge070_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node070) (decodedNode node059) map000
        ⟨1, by decide⟩ edgeCoordinates070_001
        (hMaps ⟨0, by decide⟩) edge070_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node070) (decodedNode node059) map134
        ⟨2, by decide⟩ edgeCoordinates070_002
        (hMaps ⟨134, by decide⟩) edge070_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node070) (decodedNode node008) map000
        ⟨3, by decide⟩ edgeCoordinates070_003
        (hMaps ⟨0, by decide⟩) edge070_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node070) (decodedNode node008) map119
        ⟨4, by decide⟩ edgeCoordinates070_004
        (hMaps ⟨119, by decide⟩) edge070_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node070) (decodedNode node008) map034
        ⟨5, by decide⟩ edgeCoordinates070_005
        (hMaps ⟨34, by decide⟩) edge070_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node070) (decodedNode node008) map013
        ⟨6, by decide⟩ edgeCoordinates070_006
        (hMaps ⟨13, by decide⟩) edge070_006_valid⟩
  · decide
#print axioms node070_rule

theorem node071_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨71, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨71, by decide⟩
    (fun m : Fin 15 => actualChild node071 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node070) map000
        ⟨0, by decide⟩ edgeCoordinates071_000
        (hMaps ⟨0, by decide⟩) edge071_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node067) map000
        ⟨1, by decide⟩ edgeCoordinates071_001
        (hMaps ⟨0, by decide⟩) edge071_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node067) map021
        ⟨2, by decide⟩ edgeCoordinates071_002
        (hMaps ⟨21, by decide⟩) edge071_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node060) map000
        ⟨3, by decide⟩ edgeCoordinates071_003
        (hMaps ⟨0, by decide⟩) edge071_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node060) map038
        ⟨4, by decide⟩ edgeCoordinates071_004
        (hMaps ⟨38, by decide⟩) edge071_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node064) map135
        ⟨5, by decide⟩ edgeCoordinates071_005
        (hMaps ⟨135, by decide⟩) edge071_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node064) map136
        ⟨6, by decide⟩ edgeCoordinates071_006
        (hMaps ⟨136, by decide⟩) edge071_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node010) map000
        ⟨7, by decide⟩ edgeCoordinates071_007
        (hMaps ⟨0, by decide⟩) edge071_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node010) map116
        ⟨8, by decide⟩ edgeCoordinates071_008
        (hMaps ⟨116, by decide⟩) edge071_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node010) map005
        ⟨9, by decide⟩ edgeCoordinates071_009
        (hMaps ⟨5, by decide⟩) edge071_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node010) map137
        ⟨10, by decide⟩ edgeCoordinates071_010
        (hMaps ⟨137, by decide⟩) edge071_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node032) map030
        ⟨11, by decide⟩ edgeCoordinates071_011
        (hMaps ⟨30, by decide⟩) edge071_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node032) map138
        ⟨12, by decide⟩ edgeCoordinates071_012
        (hMaps ⟨138, by decide⟩) edge071_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node032) map139
        ⟨13, by decide⟩ edgeCoordinates071_013
        (hMaps ⟨139, by decide⟩) edge071_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node071) (decodedNode node032) map025
        ⟨14, by decide⟩ edgeCoordinates071_014
        (hMaps ⟨25, by decide⟩) edge071_014_valid⟩
  · decide
#print axioms node071_rule

theorem node072_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨72, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨72, by decide⟩
    (fun m : Fin 7 => actualChild node072 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node072) (decodedNode node066) map000
        ⟨0, by decide⟩ edgeCoordinates072_000
        (hMaps ⟨0, by decide⟩) edge072_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node072) (decodedNode node061) map000
        ⟨1, by decide⟩ edgeCoordinates072_001
        (hMaps ⟨0, by decide⟩) edge072_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node072) (decodedNode node061) map034
        ⟨2, by decide⟩ edgeCoordinates072_002
        (hMaps ⟨34, by decide⟩) edge072_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node072) (decodedNode node012) map000
        ⟨3, by decide⟩ edgeCoordinates072_003
        (hMaps ⟨0, by decide⟩) edge072_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node072) (decodedNode node012) map114
        ⟨4, by decide⟩ edgeCoordinates072_004
        (hMaps ⟨114, by decide⟩) edge072_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node072) (decodedNode node012) map034
        ⟨5, by decide⟩ edgeCoordinates072_005
        (hMaps ⟨34, by decide⟩) edge072_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node072) (decodedNode node012) map129
        ⟨6, by decide⟩ edgeCoordinates072_006
        (hMaps ⟨129, by decide⟩) edge072_006_valid⟩
  · decide
#print axioms node072_rule

theorem node073_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨73, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨73, by decide⟩
    (fun m : Fin 15 => actualChild node073 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node070) map000
        ⟨0, by decide⟩ edgeCoordinates073_000
        (hMaps ⟨0, by decide⟩) edge073_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node068) map000
        ⟨1, by decide⟩ edgeCoordinates073_001
        (hMaps ⟨0, by decide⟩) edge073_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node072) map000
        ⟨2, by decide⟩ edgeCoordinates073_002
        (hMaps ⟨0, by decide⟩) edge073_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node062) map000
        ⟨3, by decide⟩ edgeCoordinates073_003
        (hMaps ⟨0, by decide⟩) edge073_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node062) map034
        ⟨4, by decide⟩ edgeCoordinates073_004
        (hMaps ⟨34, by decide⟩) edge073_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node062) map013
        ⟨5, by decide⟩ edgeCoordinates073_005
        (hMaps ⟨13, by decide⟩) edge073_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node062) map022
        ⟨6, by decide⟩ edgeCoordinates073_006
        (hMaps ⟨22, by decide⟩) edge073_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node013) map000
        ⟨7, by decide⟩ edgeCoordinates073_007
        (hMaps ⟨0, by decide⟩) edge073_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node013) map114
        ⟨8, by decide⟩ edgeCoordinates073_008
        (hMaps ⟨114, by decide⟩) edge073_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node013) map119
        ⟨9, by decide⟩ edgeCoordinates073_009
        (hMaps ⟨119, by decide⟩) edge073_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node013) map120
        ⟨10, by decide⟩ edgeCoordinates073_010
        (hMaps ⟨120, by decide⟩) edge073_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node013) map034
        ⟨11, by decide⟩ edgeCoordinates073_011
        (hMaps ⟨34, by decide⟩) edge073_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node013) map012
        ⟨12, by decide⟩ edgeCoordinates073_012
        (hMaps ⟨12, by decide⟩) edge073_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node013) map013
        ⟨13, by decide⟩ edgeCoordinates073_013
        (hMaps ⟨13, by decide⟩) edge073_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node073) (decodedNode node013) map098
        ⟨14, by decide⟩ edgeCoordinates073_014
        (hMaps ⟨98, by decide⟩) edge073_014_valid⟩
  · decide
#print axioms node073_rule

theorem node074_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨74, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨74, by decide⟩
    (fun m : Fin 15 => actualChild node074 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node062) map013
        ⟨0, by decide⟩ edgeCoordinates074_000
        (hMaps ⟨13, by decide⟩) edge074_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node064) map136
        ⟨1, by decide⟩ edgeCoordinates074_001
        (hMaps ⟨136, by decide⟩) edge074_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node060) map140
        ⟨2, by decide⟩ edgeCoordinates074_002
        (hMaps ⟨140, by decide⟩) edge074_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node058) map005
        ⟨3, by decide⟩ edgeCoordinates074_003
        (hMaps ⟨5, by decide⟩) edge074_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node058) map007
        ⟨4, by decide⟩ edgeCoordinates074_004
        (hMaps ⟨7, by decide⟩) edge074_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node063) map141
        ⟨5, by decide⟩ edgeCoordinates074_005
        (hMaps ⟨141, by decide⟩) edge074_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node063) map142
        ⟨6, by decide⟩ edgeCoordinates074_006
        (hMaps ⟨142, by decide⟩) edge074_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node011) map025
        ⟨7, by decide⟩ edgeCoordinates074_007
        (hMaps ⟨25, by decide⟩) edge074_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node011) map143
        ⟨8, by decide⟩ edgeCoordinates074_008
        (hMaps ⟨143, by decide⟩) edge074_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node011) map097
        ⟨9, by decide⟩ edgeCoordinates074_009
        (hMaps ⟨97, by decide⟩) edge074_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node011) map144
        ⟨10, by decide⟩ edgeCoordinates074_010
        (hMaps ⟨144, by decide⟩) edge074_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node016) map145
        ⟨11, by decide⟩ edgeCoordinates074_011
        (hMaps ⟨145, by decide⟩) edge074_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node016) map010
        ⟨12, by decide⟩ edgeCoordinates074_012
        (hMaps ⟨10, by decide⟩) edge074_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node016) map146
        ⟨13, by decide⟩ edgeCoordinates074_013
        (hMaps ⟨146, by decide⟩) edge074_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node074) (decodedNode node016) map128
        ⟨14, by decide⟩ edgeCoordinates074_014
        (hMaps ⟨128, by decide⟩) edge074_014_valid⟩
  · decide
#print axioms node074_rule

theorem node075_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨75, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨75, by decide⟩
    (fun m : Fin 15 => actualChild node075 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node072) map000
        ⟨0, by decide⟩ edgeCoordinates075_000
        (hMaps ⟨0, by decide⟩) edge075_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node067) map021
        ⟨1, by decide⟩ edgeCoordinates075_001
        (hMaps ⟨21, by decide⟩) edge075_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node067) map004
        ⟨2, by decide⟩ edgeCoordinates075_002
        (hMaps ⟨4, by decide⟩) edge075_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node063) map000
        ⟨3, by decide⟩ edgeCoordinates075_003
        (hMaps ⟨0, by decide⟩) edge075_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node063) map005
        ⟨4, by decide⟩ edgeCoordinates075_004
        (hMaps ⟨5, by decide⟩) edge075_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node063) map142
        ⟨5, by decide⟩ edgeCoordinates075_005
        (hMaps ⟨142, by decide⟩) edge075_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node063) map147
        ⟨6, by decide⟩ edgeCoordinates075_006
        (hMaps ⟨147, by decide⟩) edge075_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node014) map000
        ⟨7, by decide⟩ edgeCoordinates075_007
        (hMaps ⟨0, by decide⟩) edge075_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node014) map113
        ⟨8, by decide⟩ edgeCoordinates075_008
        (hMaps ⟨113, by decide⟩) edge075_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node014) map114
        ⟨9, by decide⟩ edgeCoordinates075_009
        (hMaps ⟨114, by decide⟩) edge075_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node014) map005
        ⟨10, by decide⟩ edgeCoordinates075_010
        (hMaps ⟨5, by decide⟩) edge075_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node014) map148
        ⟨11, by decide⟩ edgeCoordinates075_011
        (hMaps ⟨148, by decide⟩) edge075_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node014) map147
        ⟨12, by decide⟩ edgeCoordinates075_012
        (hMaps ⟨147, by decide⟩) edge075_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node014) map149
        ⟨13, by decide⟩ edgeCoordinates075_013
        (hMaps ⟨149, by decide⟩) edge075_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node075) (decodedNode node014) map142
        ⟨14, by decide⟩ edgeCoordinates075_014
        (hMaps ⟨142, by decide⟩) edge075_014_valid⟩
  · decide
#print axioms node075_rule

theorem node076_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨76, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨76, by decide⟩
    (fun m : Fin 15 => actualChild node076 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node072) map000
        ⟨0, by decide⟩ edgeCoordinates076_000
        (hMaps ⟨0, by decide⟩) edge076_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node067) map000
        ⟨1, by decide⟩ edgeCoordinates076_001
        (hMaps ⟨0, by decide⟩) edge076_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node067) map150
        ⟨2, by decide⟩ edgeCoordinates076_002
        (hMaps ⟨150, by decide⟩) edge076_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node063) map125
        ⟨3, by decide⟩ edgeCoordinates076_003
        (hMaps ⟨125, by decide⟩) edge076_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node063) map151
        ⟨4, by decide⟩ edgeCoordinates076_004
        (hMaps ⟨151, by decide⟩) edge076_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node063) map152
        ⟨5, by decide⟩ edgeCoordinates076_005
        (hMaps ⟨152, by decide⟩) edge076_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node063) map141
        ⟨6, by decide⟩ edgeCoordinates076_006
        (hMaps ⟨141, by decide⟩) edge076_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node015) map000
        ⟨7, by decide⟩ edgeCoordinates076_007
        (hMaps ⟨0, by decide⟩) edge076_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node015) map113
        ⟨8, by decide⟩ edgeCoordinates076_008
        (hMaps ⟨113, by decide⟩) edge076_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node015) map114
        ⟨9, by decide⟩ edgeCoordinates076_009
        (hMaps ⟨114, by decide⟩) edge076_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node015) map115
        ⟨10, by decide⟩ edgeCoordinates076_010
        (hMaps ⟨115, by decide⟩) edge076_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node015) map153
        ⟨11, by decide⟩ edgeCoordinates076_011
        (hMaps ⟨153, by decide⟩) edge076_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node015) map154
        ⟨12, by decide⟩ edgeCoordinates076_012
        (hMaps ⟨154, by decide⟩) edge076_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node015) map155
        ⟨13, by decide⟩ edgeCoordinates076_013
        (hMaps ⟨155, by decide⟩) edge076_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node076) (decodedNode node015) map129
        ⟨14, by decide⟩ edgeCoordinates076_014
        (hMaps ⟨129, by decide⟩) edge076_014_valid⟩
  · decide
#print axioms node076_rule

theorem node077_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨77, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨77, by decide⟩
    (fun m : Fin 31 => actualChild node077 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node073) map000
        ⟨0, by decide⟩ edgeCoordinates077_000
        (hMaps ⟨0, by decide⟩) edge077_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node071) map000
        ⟨1, by decide⟩ edgeCoordinates077_001
        (hMaps ⟨0, by decide⟩) edge077_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node071) map016
        ⟨2, by decide⟩ edgeCoordinates077_002
        (hMaps ⟨16, by decide⟩) edge077_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node069) map000
        ⟨3, by decide⟩ edgeCoordinates077_003
        (hMaps ⟨0, by decide⟩) edge077_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node069) map021
        ⟨4, by decide⟩ edgeCoordinates077_004
        (hMaps ⟨21, by decide⟩) edge077_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node076) map000
        ⟨5, by decide⟩ edgeCoordinates077_005
        (hMaps ⟨0, by decide⟩) edge077_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node075) map000
        ⟨6, by decide⟩ edgeCoordinates077_006
        (hMaps ⟨0, by decide⟩) edge077_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node065) map000
        ⟨7, by decide⟩ edgeCoordinates077_007
        (hMaps ⟨0, by decide⟩) edge077_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node065) map005
        ⟨8, by decide⟩ edgeCoordinates077_008
        (hMaps ⟨5, by decide⟩) edge077_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node074) map128
        ⟨9, by decide⟩ edgeCoordinates077_009
        (hMaps ⟨128, by decide⟩) edge077_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node074) map022
        ⟨10, by decide⟩ edgeCoordinates077_010
        (hMaps ⟨22, by decide⟩) edge077_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node074) map005
        ⟨11, by decide⟩ edgeCoordinates077_011
        (hMaps ⟨5, by decide⟩) edge077_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node074) map000
        ⟨12, by decide⟩ edgeCoordinates077_012
        (hMaps ⟨0, by decide⟩) edge077_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node065) map128
        ⟨13, by decide⟩ edgeCoordinates077_013
        (hMaps ⟨128, by decide⟩) edge077_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node065) map022
        ⟨14, by decide⟩ edgeCoordinates077_014
        (hMaps ⟨22, by decide⟩) edge077_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node017) map000
        ⟨15, by decide⟩ edgeCoordinates077_015
        (hMaps ⟨0, by decide⟩) edge077_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node017) map113
        ⟨16, by decide⟩ edgeCoordinates077_016
        (hMaps ⟨113, by decide⟩) edge077_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node017) map114
        ⟨17, by decide⟩ edgeCoordinates077_017
        (hMaps ⟨114, by decide⟩) edge077_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node017) map115
        ⟨18, by decide⟩ edgeCoordinates077_018
        (hMaps ⟨115, by decide⟩) edge077_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node017) map005
        ⟨19, by decide⟩ edgeCoordinates077_019
        (hMaps ⟨5, by decide⟩) edge077_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node017) map156
        ⟨20, by decide⟩ edgeCoordinates077_020
        (hMaps ⟨156, by decide⟩) edge077_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node017) map157
        ⟨21, by decide⟩ edgeCoordinates077_021
        (hMaps ⟨157, by decide⟩) edge077_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node017) map128
        ⟨22, by decide⟩ edgeCoordinates077_022
        (hMaps ⟨128, by decide⟩) edge077_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node049) map130
        ⟨23, by decide⟩ edgeCoordinates077_023
        (hMaps ⟨130, by decide⟩) edge077_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node049) map158
        ⟨24, by decide⟩ edgeCoordinates077_024
        (hMaps ⟨158, by decide⟩) edge077_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node049) map159
        ⟨25, by decide⟩ edgeCoordinates077_025
        (hMaps ⟨159, by decide⟩) edge077_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node049) map160
        ⟨26, by decide⟩ edgeCoordinates077_026
        (hMaps ⟨160, by decide⟩) edge077_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node049) map161
        ⟨27, by decide⟩ edgeCoordinates077_027
        (hMaps ⟨161, by decide⟩) edge077_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node049) map162
        ⟨28, by decide⟩ edgeCoordinates077_028
        (hMaps ⟨162, by decide⟩) edge077_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node049) map086
        ⟨29, by decide⟩ edgeCoordinates077_029
        (hMaps ⟨86, by decide⟩) edge077_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node077) (decodedNode node049) map163
        ⟨30, by decide⟩ edgeCoordinates077_030
        (hMaps ⟨163, by decide⟩) edge077_030_valid⟩
  · decide
#print axioms node077_rule

theorem node078_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨78, by decide⟩ := by
  exact NodeRule.leaf leaf078_proven
#print axioms node078_rule

theorem node079_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨79, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨79, by decide⟩
    (fun m : Fin 7 => actualChild node079 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node079) (decodedNode node078) map000
        ⟨0, by decide⟩ edgeCoordinates079_000
        (hMaps ⟨0, by decide⟩) edge079_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node079) (decodedNode node056) map000
        ⟨1, by decide⟩ edgeCoordinates079_001
        (hMaps ⟨0, by decide⟩) edge079_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node079) (decodedNode node056) map039
        ⟨2, by decide⟩ edgeCoordinates079_002
        (hMaps ⟨39, by decide⟩) edge079_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node079) (decodedNode node018) map000
        ⟨3, by decide⟩ edgeCoordinates079_003
        (hMaps ⟨0, by decide⟩) edge079_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node079) (decodedNode node018) map116
        ⟨4, by decide⟩ edgeCoordinates079_004
        (hMaps ⟨116, by decide⟩) edge079_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node079) (decodedNode node020) map069
        ⟨5, by decide⟩ edgeCoordinates079_005
        (hMaps ⟨69, by decide⟩) edge079_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node079) (decodedNode node020) map164
        ⟨6, by decide⟩ edgeCoordinates079_006
        (hMaps ⟨164, by decide⟩) edge079_006_valid⟩
  · decide
#print axioms node079_rule

end
end TanukiT72.InternalRank16
