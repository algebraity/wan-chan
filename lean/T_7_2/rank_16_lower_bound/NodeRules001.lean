import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks001
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node016_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨16, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨16, by decide⟩
    (fun m : Fin 7 => actualChild node016 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node016) (decodedNode node002) map012
        ⟨0, by decide⟩ edgeCoordinates016_000
        (hMaps ⟨12, by decide⟩) edge016_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node016) (decodedNode node001) map000
        ⟨1, by decide⟩ edgeCoordinates016_001
        (hMaps ⟨0, by decide⟩) edge016_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node016) (decodedNode node003) map020
        ⟨2, by decide⟩ edgeCoordinates016_002
        (hMaps ⟨20, by decide⟩) edge016_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node016) (decodedNode node000) map006
        ⟨3, by decide⟩ edgeCoordinates016_003
        (hMaps ⟨6, by decide⟩) edge016_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node016) (decodedNode node000) map021
        ⟨4, by decide⟩ edgeCoordinates016_004
        (hMaps ⟨21, by decide⟩) edge016_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node016) (decodedNode node000) map018
        ⟨5, by decide⟩ edgeCoordinates016_005
        (hMaps ⟨18, by decide⟩) edge016_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node016) (decodedNode node000) map014
        ⟨6, by decide⟩ edgeCoordinates016_006
        (hMaps ⟨14, by decide⟩) edge016_006_valid⟩
  · decide
#print axioms node016_rule

theorem node017_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨17, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨17, by decide⟩
    (fun m : Fin 15 => actualChild node017 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node013) map000
        ⟨0, by decide⟩ edgeCoordinates017_000
        (hMaps ⟨0, by decide⟩) edge017_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node010) map000
        ⟨1, by decide⟩ edgeCoordinates017_001
        (hMaps ⟨0, by decide⟩) edge017_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node010) map022
        ⟨2, by decide⟩ edgeCoordinates017_002
        (hMaps ⟨22, by decide⟩) edge017_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node007) map000
        ⟨3, by decide⟩ edgeCoordinates017_003
        (hMaps ⟨0, by decide⟩) edge017_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node007) map001
        ⟨4, by decide⟩ edgeCoordinates017_004
        (hMaps ⟨1, by decide⟩) edge017_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node015) map000
        ⟨5, by decide⟩ edgeCoordinates017_005
        (hMaps ⟨0, by decide⟩) edge017_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node014) map000
        ⟨6, by decide⟩ edgeCoordinates017_006
        (hMaps ⟨0, by decide⟩) edge017_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node004) map000
        ⟨7, by decide⟩ edgeCoordinates017_007
        (hMaps ⟨0, by decide⟩) edge017_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node011) map022
        ⟨8, by decide⟩ edgeCoordinates017_008
        (hMaps ⟨22, by decide⟩) edge017_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node016) map000
        ⟨9, by decide⟩ edgeCoordinates017_009
        (hMaps ⟨0, by decide⟩) edge017_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node011) map023
        ⟨10, by decide⟩ edgeCoordinates017_010
        (hMaps ⟨23, by decide⟩) edge017_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node016) map024
        ⟨11, by decide⟩ edgeCoordinates017_011
        (hMaps ⟨24, by decide⟩) edge017_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node011) map025
        ⟨12, by decide⟩ edgeCoordinates017_012
        (hMaps ⟨25, by decide⟩) edge017_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node011) map000
        ⟨13, by decide⟩ edgeCoordinates017_013
        (hMaps ⟨0, by decide⟩) edge017_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node017) (decodedNode node004) map003
        ⟨14, by decide⟩ edgeCoordinates017_014
        (hMaps ⟨3, by decide⟩) edge017_014_valid⟩
  · decide
#print axioms node017_rule

theorem node018_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨18, by decide⟩ := by
  exact NodeRule.leaf leaf018_proven
#print axioms node018_rule

theorem node019_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨19, by decide⟩ := by
  exact NodeRule.leaf leaf019_proven
#print axioms node019_rule

theorem node020_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨20, by decide⟩ := by
  exact NodeRule.leaf leaf020_proven
#print axioms node020_rule

theorem node021_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨21, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨21, by decide⟩
    (fun m : Fin 7 => actualChild node021 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node021) (decodedNode node019) map000
        ⟨0, by decide⟩ edgeCoordinates021_000
        (hMaps ⟨0, by decide⟩) edge021_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node021) (decodedNode node018) map000
        ⟨1, by decide⟩ edgeCoordinates021_001
        (hMaps ⟨0, by decide⟩) edge021_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node021) (decodedNode node020) map000
        ⟨2, by decide⟩ edgeCoordinates021_002
        (hMaps ⟨0, by decide⟩) edge021_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node021) (decodedNode node000) map000
        ⟨3, by decide⟩ edgeCoordinates021_003
        (hMaps ⟨0, by decide⟩) edge021_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node021) (decodedNode node000) map026
        ⟨4, by decide⟩ edgeCoordinates021_004
        (hMaps ⟨26, by decide⟩) edge021_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node021) (decodedNode node000) map027
        ⟨5, by decide⟩ edgeCoordinates021_005
        (hMaps ⟨27, by decide⟩) edge021_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node021) (decodedNode node000) map028
        ⟨6, by decide⟩ edgeCoordinates021_006
        (hMaps ⟨28, by decide⟩) edge021_006_valid⟩
  · decide
#print axioms node021_rule

theorem node022_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨22, by decide⟩ := by
  exact NodeRule.leaf leaf022_proven
#print axioms node022_rule

theorem node023_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨23, by decide⟩ := by
  exact NodeRule.leaf leaf023_proven
#print axioms node023_rule

theorem node024_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨24, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨24, by decide⟩
    (fun m : Fin 7 => actualChild node024 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node024) (decodedNode node022) map000
        ⟨0, by decide⟩ edgeCoordinates024_000
        (hMaps ⟨0, by decide⟩) edge024_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node024) (decodedNode node018) map000
        ⟨1, by decide⟩ edgeCoordinates024_001
        (hMaps ⟨0, by decide⟩) edge024_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node024) (decodedNode node023) map000
        ⟨2, by decide⟩ edgeCoordinates024_002
        (hMaps ⟨0, by decide⟩) edge024_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node024) (decodedNode node001) map000
        ⟨3, by decide⟩ edgeCoordinates024_003
        (hMaps ⟨0, by decide⟩) edge024_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node024) (decodedNode node001) map029
        ⟨4, by decide⟩ edgeCoordinates024_004
        (hMaps ⟨29, by decide⟩) edge024_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node024) (decodedNode node001) map002
        ⟨5, by decide⟩ edgeCoordinates024_005
        (hMaps ⟨2, by decide⟩) edge024_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node024) (decodedNode node001) map021
        ⟨6, by decide⟩ edgeCoordinates024_006
        (hMaps ⟨21, by decide⟩) edge024_006_valid⟩
  · decide
#print axioms node024_rule

theorem node025_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨25, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨25, by decide⟩
    (fun m : Fin 7 => actualChild node025 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node025) (decodedNode node022) map000
        ⟨0, by decide⟩ edgeCoordinates025_000
        (hMaps ⟨0, by decide⟩) edge025_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node025) (decodedNode node019) map000
        ⟨1, by decide⟩ edgeCoordinates025_001
        (hMaps ⟨0, by decide⟩) edge025_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node025) (decodedNode node019) map002
        ⟨2, by decide⟩ edgeCoordinates025_002
        (hMaps ⟨2, by decide⟩) edge025_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node025) (decodedNode node002) map000
        ⟨3, by decide⟩ edgeCoordinates025_003
        (hMaps ⟨0, by decide⟩) edge025_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node025) (decodedNode node002) map027
        ⟨4, by decide⟩ edgeCoordinates025_004
        (hMaps ⟨27, by decide⟩) edge025_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node025) (decodedNode node002) map030
        ⟨5, by decide⟩ edgeCoordinates025_005
        (hMaps ⟨30, by decide⟩) edge025_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node025) (decodedNode node002) map002
        ⟨6, by decide⟩ edgeCoordinates025_006
        (hMaps ⟨2, by decide⟩) edge025_006_valid⟩
  · decide
#print axioms node025_rule

theorem node026_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨26, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨26, by decide⟩
    (fun m : Fin 7 => actualChild node026 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node026) (decodedNode node019) map002
        ⟨0, by decide⟩ edgeCoordinates026_000
        (hMaps ⟨2, by decide⟩) edge026_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node026) (decodedNode node023) map000
        ⟨1, by decide⟩ edgeCoordinates026_001
        (hMaps ⟨0, by decide⟩) edge026_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node026) (decodedNode node020) map000
        ⟨2, by decide⟩ edgeCoordinates026_002
        (hMaps ⟨0, by decide⟩) edge026_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node026) (decodedNode node000) map003
        ⟨3, by decide⟩ edgeCoordinates026_003
        (hMaps ⟨3, by decide⟩) edge026_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node026) (decodedNode node000) map031
        ⟨4, by decide⟩ edgeCoordinates026_004
        (hMaps ⟨31, by decide⟩) edge026_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node026) (decodedNode node000) map032
        ⟨5, by decide⟩ edgeCoordinates026_005
        (hMaps ⟨32, by decide⟩) edge026_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node026) (decodedNode node000) map033
        ⟨6, by decide⟩ edgeCoordinates026_006
        (hMaps ⟨33, by decide⟩) edge026_006_valid⟩
  · decide
#print axioms node026_rule

theorem node027_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨27, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨27, by decide⟩
    (fun m : Fin 7 => actualChild node027 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node027) (decodedNode node022) map000
        ⟨0, by decide⟩ edgeCoordinates027_000
        (hMaps ⟨0, by decide⟩) edge027_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node027) (decodedNode node020) map000
        ⟨1, by decide⟩ edgeCoordinates027_001
        (hMaps ⟨0, by decide⟩) edge027_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node027) (decodedNode node020) map002
        ⟨2, by decide⟩ edgeCoordinates027_002
        (hMaps ⟨2, by decide⟩) edge027_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node027) (decodedNode node003) map000
        ⟨3, by decide⟩ edgeCoordinates027_003
        (hMaps ⟨0, by decide⟩) edge027_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node027) (decodedNode node003) map027
        ⟨4, by decide⟩ edgeCoordinates027_004
        (hMaps ⟨27, by decide⟩) edge027_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node027) (decodedNode node003) map030
        ⟨5, by decide⟩ edgeCoordinates027_005
        (hMaps ⟨30, by decide⟩) edge027_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node027) (decodedNode node003) map002
        ⟨6, by decide⟩ edgeCoordinates027_006
        (hMaps ⟨2, by decide⟩) edge027_006_valid⟩
  · decide
#print axioms node027_rule

theorem node028_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨28, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨28, by decide⟩
    (fun m : Fin 15 => actualChild node028 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node025) map000
        ⟨0, by decide⟩ edgeCoordinates028_000
        (hMaps ⟨0, by decide⟩) edge028_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node024) map000
        ⟨1, by decide⟩ edgeCoordinates028_001
        (hMaps ⟨0, by decide⟩) edge028_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node027) map000
        ⟨2, by decide⟩ edgeCoordinates028_002
        (hMaps ⟨0, by decide⟩) edge028_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node021) map000
        ⟨3, by decide⟩ edgeCoordinates028_003
        (hMaps ⟨0, by decide⟩) edge028_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node026) map002
        ⟨4, by decide⟩ edgeCoordinates028_004
        (hMaps ⟨2, by decide⟩) edge028_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node021) map002
        ⟨5, by decide⟩ edgeCoordinates028_005
        (hMaps ⟨2, by decide⟩) edge028_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node026) map000
        ⟨6, by decide⟩ edgeCoordinates028_006
        (hMaps ⟨0, by decide⟩) edge028_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node004) map000
        ⟨7, by decide⟩ edgeCoordinates028_007
        (hMaps ⟨0, by decide⟩) edge028_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node016) map034
        ⟨8, by decide⟩ edgeCoordinates028_008
        (hMaps ⟨34, by decide⟩) edge028_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node004) map027
        ⟨9, by decide⟩ edgeCoordinates028_009
        (hMaps ⟨27, by decide⟩) edge028_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node016) map035
        ⟨10, by decide⟩ edgeCoordinates028_010
        (hMaps ⟨35, by decide⟩) edge028_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node004) map030
        ⟨11, by decide⟩ edgeCoordinates028_011
        (hMaps ⟨30, by decide⟩) edge028_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node016) map036
        ⟨12, by decide⟩ edgeCoordinates028_012
        (hMaps ⟨36, by decide⟩) edge028_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node004) map002
        ⟨13, by decide⟩ edgeCoordinates028_013
        (hMaps ⟨2, by decide⟩) edge028_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node028) (decodedNode node016) map037
        ⟨14, by decide⟩ edgeCoordinates028_014
        (hMaps ⟨37, by decide⟩) edge028_014_valid⟩
  · decide
#print axioms node028_rule

theorem node029_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨29, by decide⟩ := by
  exact NodeRule.leaf leaf029_proven
#print axioms node029_rule

theorem node030_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨30, by decide⟩ := by
  exact NodeRule.leaf leaf030_proven
#print axioms node030_rule

theorem node031_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨31, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨31, by decide⟩
    (fun m : Fin 7 => actualChild node031 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node031) (decodedNode node029) map000
        ⟨0, by decide⟩ edgeCoordinates031_000
        (hMaps ⟨0, by decide⟩) edge031_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node031) (decodedNode node018) map000
        ⟨1, by decide⟩ edgeCoordinates031_001
        (hMaps ⟨0, by decide⟩) edge031_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node031) (decodedNode node018) map038
        ⟨2, by decide⟩ edgeCoordinates031_002
        (hMaps ⟨38, by decide⟩) edge031_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node031) (decodedNode node005) map000
        ⟨3, by decide⟩ edgeCoordinates031_003
        (hMaps ⟨0, by decide⟩) edge031_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node031) (decodedNode node005) map039
        ⟨4, by decide⟩ edgeCoordinates031_004
        (hMaps ⟨39, by decide⟩) edge031_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node031) (decodedNode node005) map040
        ⟨5, by decide⟩ edgeCoordinates031_005
        (hMaps ⟨40, by decide⟩) edge031_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node031) (decodedNode node005) map041
        ⟨6, by decide⟩ edgeCoordinates031_006
        (hMaps ⟨41, by decide⟩) edge031_006_valid⟩
  · decide
#print axioms node031_rule

end
end TanukiT72.InternalRank16
