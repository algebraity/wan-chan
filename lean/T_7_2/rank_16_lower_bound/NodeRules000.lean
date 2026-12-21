import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks000
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node000_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨0, by decide⟩ := by
  exact NodeRule.leaf leaf000_proven
#print axioms node000_rule

theorem node001_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨1, by decide⟩ := by
  exact NodeRule.leaf leaf001_proven
#print axioms node001_rule

theorem node002_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨2, by decide⟩ := by
  exact NodeRule.leaf leaf002_proven
#print axioms node002_rule

theorem node003_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨3, by decide⟩ := by
  exact NodeRule.leaf leaf003_proven
#print axioms node003_rule

theorem node004_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨4, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨4, by decide⟩
    (fun m : Fin 7 => actualChild node004 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node004) (decodedNode node002) map000
        ⟨0, by decide⟩ edgeCoordinates004_000
        (hMaps ⟨0, by decide⟩) edge004_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node004) (decodedNode node001) map000
        ⟨1, by decide⟩ edgeCoordinates004_001
        (hMaps ⟨0, by decide⟩) edge004_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node004) (decodedNode node003) map000
        ⟨2, by decide⟩ edgeCoordinates004_002
        (hMaps ⟨0, by decide⟩) edge004_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node004) (decodedNode node000) map000
        ⟨3, by decide⟩ edgeCoordinates004_003
        (hMaps ⟨0, by decide⟩) edge004_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node004) (decodedNode node000) map001
        ⟨4, by decide⟩ edgeCoordinates004_004
        (hMaps ⟨1, by decide⟩) edge004_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node004) (decodedNode node000) map002
        ⟨5, by decide⟩ edgeCoordinates004_005
        (hMaps ⟨2, by decide⟩) edge004_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node004) (decodedNode node000) map003
        ⟨6, by decide⟩ edgeCoordinates004_006
        (hMaps ⟨3, by decide⟩) edge004_006_valid⟩
  · decide
#print axioms node004_rule

theorem node005_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨5, by decide⟩ := by
  exact NodeRule.leaf leaf005_proven
#print axioms node005_rule

theorem node006_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨6, by decide⟩ := by
  exact NodeRule.leaf leaf006_proven
#print axioms node006_rule

theorem node007_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨7, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨7, by decide⟩
    (fun m : Fin 7 => actualChild node007 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node007) (decodedNode node006) map000
        ⟨0, by decide⟩ edgeCoordinates007_000
        (hMaps ⟨0, by decide⟩) edge007_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node007) (decodedNode node005) map000
        ⟨1, by decide⟩ edgeCoordinates007_001
        (hMaps ⟨0, by decide⟩) edge007_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node007) (decodedNode node005) map004
        ⟨2, by decide⟩ edgeCoordinates007_002
        (hMaps ⟨4, by decide⟩) edge007_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node007) (decodedNode node000) map000
        ⟨3, by decide⟩ edgeCoordinates007_003
        (hMaps ⟨0, by decide⟩) edge007_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node007) (decodedNode node000) map005
        ⟨4, by decide⟩ edgeCoordinates007_004
        (hMaps ⟨5, by decide⟩) edge007_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node007) (decodedNode node000) map006
        ⟨5, by decide⟩ edgeCoordinates007_005
        (hMaps ⟨6, by decide⟩) edge007_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node007) (decodedNode node000) map004
        ⟨6, by decide⟩ edgeCoordinates007_006
        (hMaps ⟨4, by decide⟩) edge007_006_valid⟩
  · decide
#print axioms node007_rule

theorem node008_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨8, by decide⟩ := by
  exact NodeRule.leaf leaf008_proven
#print axioms node008_rule

theorem node009_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨9, by decide⟩ := by
  exact NodeRule.leaf leaf009_proven
#print axioms node009_rule

theorem node010_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨10, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨10, by decide⟩
    (fun m : Fin 7 => actualChild node010 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node010) (decodedNode node008) map000
        ⟨0, by decide⟩ edgeCoordinates010_000
        (hMaps ⟨0, by decide⟩) edge010_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node010) (decodedNode node005) map000
        ⟨1, by decide⟩ edgeCoordinates010_001
        (hMaps ⟨0, by decide⟩) edge010_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node010) (decodedNode node005) map007
        ⟨2, by decide⟩ edgeCoordinates010_002
        (hMaps ⟨7, by decide⟩) edge010_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node010) (decodedNode node001) map000
        ⟨3, by decide⟩ edgeCoordinates010_003
        (hMaps ⟨0, by decide⟩) edge010_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node010) (decodedNode node009) map008
        ⟨4, by decide⟩ edgeCoordinates010_004
        (hMaps ⟨8, by decide⟩) edge010_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node010) (decodedNode node003) map009
        ⟨5, by decide⟩ edgeCoordinates010_005
        (hMaps ⟨9, by decide⟩) edge010_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node010) (decodedNode node003) map003
        ⟨6, by decide⟩ edgeCoordinates010_006
        (hMaps ⟨3, by decide⟩) edge010_006_valid⟩
  · decide
#print axioms node010_rule

theorem node011_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨11, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨11, by decide⟩
    (fun m : Fin 7 => actualChild node011 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node011) (decodedNode node002) map003
        ⟨0, by decide⟩ edgeCoordinates011_000
        (hMaps ⟨3, by decide⟩) edge011_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node011) (decodedNode node003) map009
        ⟨1, by decide⟩ edgeCoordinates011_001
        (hMaps ⟨9, by decide⟩) edge011_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node011) (decodedNode node009) map000
        ⟨2, by decide⟩ edgeCoordinates011_002
        (hMaps ⟨0, by decide⟩) edge011_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node011) (decodedNode node000) map006
        ⟨3, by decide⟩ edgeCoordinates011_003
        (hMaps ⟨6, by decide⟩) edge011_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node011) (decodedNode node000) map010
        ⟨4, by decide⟩ edgeCoordinates011_004
        (hMaps ⟨10, by decide⟩) edge011_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node011) (decodedNode node000) map002
        ⟨5, by decide⟩ edgeCoordinates011_005
        (hMaps ⟨2, by decide⟩) edge011_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node011) (decodedNode node000) map011
        ⟨6, by decide⟩ edgeCoordinates011_006
        (hMaps ⟨11, by decide⟩) edge011_006_valid⟩
  · decide
#print axioms node011_rule

theorem node012_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨12, by decide⟩ := by
  exact NodeRule.leaf leaf012_proven
#print axioms node012_rule

theorem node013_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨13, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨13, by decide⟩
    (fun m : Fin 7 => actualChild node013 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node013) (decodedNode node008) map000
        ⟨0, by decide⟩ edgeCoordinates013_000
        (hMaps ⟨0, by decide⟩) edge013_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node013) (decodedNode node006) map000
        ⟨1, by decide⟩ edgeCoordinates013_001
        (hMaps ⟨0, by decide⟩) edge013_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node013) (decodedNode node012) map000
        ⟨2, by decide⟩ edgeCoordinates013_002
        (hMaps ⟨0, by decide⟩) edge013_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node013) (decodedNode node002) map000
        ⟨3, by decide⟩ edgeCoordinates013_003
        (hMaps ⟨0, by decide⟩) edge013_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node013) (decodedNode node002) map012
        ⟨4, by decide⟩ edgeCoordinates013_004
        (hMaps ⟨12, by decide⟩) edge013_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node013) (decodedNode node002) map013
        ⟨5, by decide⟩ edgeCoordinates013_005
        (hMaps ⟨13, by decide⟩) edge013_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node013) (decodedNode node002) map003
        ⟨6, by decide⟩ edgeCoordinates013_006
        (hMaps ⟨3, by decide⟩) edge013_006_valid⟩
  · decide
#print axioms node013_rule

theorem node014_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨14, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨14, by decide⟩
    (fun m : Fin 7 => actualChild node014 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node014) (decodedNode node012) map000
        ⟨0, by decide⟩ edgeCoordinates014_000
        (hMaps ⟨0, by decide⟩) edge014_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node014) (decodedNode node005) map007
        ⟨1, by decide⟩ edgeCoordinates014_001
        (hMaps ⟨7, by decide⟩) edge014_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node014) (decodedNode node005) map004
        ⟨2, by decide⟩ edgeCoordinates014_002
        (hMaps ⟨4, by decide⟩) edge014_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node014) (decodedNode node000) map003
        ⟨3, by decide⟩ edgeCoordinates014_003
        (hMaps ⟨3, by decide⟩) edge014_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node014) (decodedNode node000) map011
        ⟨4, by decide⟩ edgeCoordinates014_004
        (hMaps ⟨11, by decide⟩) edge014_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node014) (decodedNode node000) map014
        ⟨5, by decide⟩ edgeCoordinates014_005
        (hMaps ⟨14, by decide⟩) edge014_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node014) (decodedNode node000) map015
        ⟨6, by decide⟩ edgeCoordinates014_006
        (hMaps ⟨15, by decide⟩) edge014_006_valid⟩
  · decide
#print axioms node014_rule

theorem node015_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨15, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨15, by decide⟩
    (fun m : Fin 7 => actualChild node015 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node015) (decodedNode node012) map000
        ⟨0, by decide⟩ edgeCoordinates015_000
        (hMaps ⟨0, by decide⟩) edge015_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node015) (decodedNode node005) map000
        ⟨1, by decide⟩ edgeCoordinates015_001
        (hMaps ⟨0, by decide⟩) edge015_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node015) (decodedNode node005) map016
        ⟨2, by decide⟩ edgeCoordinates015_002
        (hMaps ⟨16, by decide⟩) edge015_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node015) (decodedNode node000) map002
        ⟨3, by decide⟩ edgeCoordinates015_003
        (hMaps ⟨2, by decide⟩) edge015_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node015) (decodedNode node000) map017
        ⟨4, by decide⟩ edgeCoordinates015_004
        (hMaps ⟨17, by decide⟩) edge015_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node015) (decodedNode node000) map018
        ⟨5, by decide⟩ edgeCoordinates015_005
        (hMaps ⟨18, by decide⟩) edge015_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node015) (decodedNode node000) map019
        ⟨6, by decide⟩ edgeCoordinates015_006
        (hMaps ⟨19, by decide⟩) edge015_006_valid⟩
  · decide
#print axioms node015_rule

end
end TanukiT72.InternalRank16
