import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks002
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node032_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨32, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨32, by decide⟩
    (fun m : Fin 7 => actualChild node032 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node032) (decodedNode node008) map003
        ⟨0, by decide⟩ edgeCoordinates032_000
        (hMaps ⟨3, by decide⟩) edge032_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node032) (decodedNode node005) map040
        ⟨1, by decide⟩ edgeCoordinates032_001
        (hMaps ⟨40, by decide⟩) edge032_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node032) (decodedNode node005) map029
        ⟨2, by decide⟩ edgeCoordinates032_002
        (hMaps ⟨29, by decide⟩) edge032_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node032) (decodedNode node001) map002
        ⟨3, by decide⟩ edgeCoordinates032_003
        (hMaps ⟨2, by decide⟩) edge032_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node032) (decodedNode node009) map042
        ⟨4, by decide⟩ edgeCoordinates032_004
        (hMaps ⟨42, by decide⟩) edge032_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node032) (decodedNode node003) map009
        ⟨5, by decide⟩ edgeCoordinates032_005
        (hMaps ⟨9, by decide⟩) edge032_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node032) (decodedNode node003) map043
        ⟨6, by decide⟩ edgeCoordinates032_006
        (hMaps ⟨43, by decide⟩) edge032_006_valid⟩
  · decide
#print axioms node032_rule

theorem node033_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨33, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨33, by decide⟩
    (fun m : Fin 7 => actualChild node033 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node033) (decodedNode node030) map000
        ⟨0, by decide⟩ edgeCoordinates033_000
        (hMaps ⟨0, by decide⟩) edge033_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node033) (decodedNode node005) map040
        ⟨1, by decide⟩ edgeCoordinates033_001
        (hMaps ⟨40, by decide⟩) edge033_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node033) (decodedNode node005) map044
        ⟨2, by decide⟩ edgeCoordinates033_002
        (hMaps ⟨44, by decide⟩) edge033_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node033) (decodedNode node000) map030
        ⟨3, by decide⟩ edgeCoordinates033_003
        (hMaps ⟨30, by decide⟩) edge033_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node033) (decodedNode node000) map045
        ⟨4, by decide⟩ edgeCoordinates033_004
        (hMaps ⟨45, by decide⟩) edge033_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node033) (decodedNode node000) map018
        ⟨5, by decide⟩ edgeCoordinates033_005
        (hMaps ⟨18, by decide⟩) edge033_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node033) (decodedNode node000) map046
        ⟨6, by decide⟩ edgeCoordinates033_006
        (hMaps ⟨46, by decide⟩) edge033_006_valid⟩
  · decide
#print axioms node033_rule

theorem node034_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨34, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨34, by decide⟩
    (fun m : Fin 7 => actualChild node034 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node034) (decodedNode node029) map000
        ⟨0, by decide⟩ edgeCoordinates034_000
        (hMaps ⟨0, by decide⟩) edge034_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node034) (decodedNode node019) map000
        ⟨1, by decide⟩ edgeCoordinates034_001
        (hMaps ⟨0, by decide⟩) edge034_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node034) (decodedNode node019) map006
        ⟨2, by decide⟩ edgeCoordinates034_002
        (hMaps ⟨6, by decide⟩) edge034_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node034) (decodedNode node006) map000
        ⟨3, by decide⟩ edgeCoordinates034_003
        (hMaps ⟨0, by decide⟩) edge034_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node034) (decodedNode node030) map047
        ⟨4, by decide⟩ edgeCoordinates034_004
        (hMaps ⟨47, by decide⟩) edge034_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node034) (decodedNode node012) map048
        ⟨5, by decide⟩ edgeCoordinates034_005
        (hMaps ⟨48, by decide⟩) edge034_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node034) (decodedNode node012) map003
        ⟨6, by decide⟩ edgeCoordinates034_006
        (hMaps ⟨3, by decide⟩) edge034_006_valid⟩
  · decide
#print axioms node034_rule

theorem node035_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨35, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨35, by decide⟩
    (fun m : Fin 7 => actualChild node035 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node035) (decodedNode node008) map003
        ⟨0, by decide⟩ edgeCoordinates035_000
        (hMaps ⟨3, by decide⟩) edge035_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node035) (decodedNode node012) map048
        ⟨1, by decide⟩ edgeCoordinates035_001
        (hMaps ⟨48, by decide⟩) edge035_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node035) (decodedNode node030) map000
        ⟨2, by decide⟩ edgeCoordinates035_002
        (hMaps ⟨0, by decide⟩) edge035_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node035) (decodedNode node002) map030
        ⟨3, by decide⟩ edgeCoordinates035_003
        (hMaps ⟨30, by decide⟩) edge035_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node035) (decodedNode node002) map049
        ⟨4, by decide⟩ edgeCoordinates035_004
        (hMaps ⟨49, by decide⟩) edge035_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node035) (decodedNode node002) map013
        ⟨5, by decide⟩ edgeCoordinates035_005
        (hMaps ⟨13, by decide⟩) edge035_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node035) (decodedNode node002) map050
        ⟨6, by decide⟩ edgeCoordinates035_006
        (hMaps ⟨50, by decide⟩) edge035_006_valid⟩
  · decide
#print axioms node035_rule

theorem node036_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨36, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨36, by decide⟩
    (fun m : Fin 7 => actualChild node036 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node036) (decodedNode node029) map000
        ⟨0, by decide⟩ edgeCoordinates036_000
        (hMaps ⟨0, by decide⟩) edge036_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node036) (decodedNode node020) map000
        ⟨1, by decide⟩ edgeCoordinates036_001
        (hMaps ⟨0, by decide⟩) edge036_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node036) (decodedNode node020) map038
        ⟨2, by decide⟩ edgeCoordinates036_002
        (hMaps ⟨38, by decide⟩) edge036_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node036) (decodedNode node005) map004
        ⟨3, by decide⟩ edgeCoordinates036_003
        (hMaps ⟨4, by decide⟩) edge036_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node036) (decodedNode node005) map051
        ⟨4, by decide⟩ edgeCoordinates036_004
        (hMaps ⟨51, by decide⟩) edge036_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node036) (decodedNode node005) map003
        ⟨5, by decide⟩ edgeCoordinates036_005
        (hMaps ⟨3, by decide⟩) edge036_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node036) (decodedNode node005) map052
        ⟨6, by decide⟩ edgeCoordinates036_006
        (hMaps ⟨52, by decide⟩) edge036_006_valid⟩
  · decide
#print axioms node036_rule

theorem node037_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨37, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨37, by decide⟩
    (fun m : Fin 15 => actualChild node037 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node034) map000
        ⟨0, by decide⟩ edgeCoordinates037_000
        (hMaps ⟨0, by decide⟩) edge037_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node031) map000
        ⟨1, by decide⟩ edgeCoordinates037_001
        (hMaps ⟨0, by decide⟩) edge037_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node036) map000
        ⟨2, by decide⟩ edgeCoordinates037_002
        (hMaps ⟨0, by decide⟩) edge037_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node021) map000
        ⟨3, by decide⟩ edgeCoordinates037_003
        (hMaps ⟨0, by decide⟩) edge037_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node021) map038
        ⟨4, by decide⟩ edgeCoordinates037_004
        (hMaps ⟨38, by decide⟩) edge037_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node021) map006
        ⟨5, by decide⟩ edgeCoordinates037_005
        (hMaps ⟨6, by decide⟩) edge037_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node021) map053
        ⟨6, by decide⟩ edgeCoordinates037_006
        (hMaps ⟨53, by decide⟩) edge037_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node007) map000
        ⟨7, by decide⟩ edgeCoordinates037_007
        (hMaps ⟨0, by decide⟩) edge037_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node007) map026
        ⟨8, by decide⟩ edgeCoordinates037_008
        (hMaps ⟨26, by decide⟩) edge037_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node033) map054
        ⟨9, by decide⟩ edgeCoordinates037_009
        (hMaps ⟨54, by decide⟩) edge037_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node033) map047
        ⟨10, by decide⟩ edgeCoordinates037_010
        (hMaps ⟨47, by decide⟩) edge037_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node014) map055
        ⟨11, by decide⟩ edgeCoordinates037_011
        (hMaps ⟨55, by decide⟩) edge037_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node014) map056
        ⟨12, by decide⟩ edgeCoordinates037_012
        (hMaps ⟨56, by decide⟩) edge037_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node015) map052
        ⟨13, by decide⟩ edgeCoordinates037_013
        (hMaps ⟨52, by decide⟩) edge037_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node037) (decodedNode node015) map003
        ⟨14, by decide⟩ edgeCoordinates037_014
        (hMaps ⟨3, by decide⟩) edge037_014_valid⟩
  · decide
#print axioms node037_rule

theorem node038_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨38, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨38, by decide⟩
    (fun m : Fin 15 => actualChild node038 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node035) map000
        ⟨0, by decide⟩ edgeCoordinates038_000
        (hMaps ⟨0, by decide⟩) edge038_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node032) map000
        ⟨1, by decide⟩ edgeCoordinates038_001
        (hMaps ⟨0, by decide⟩) edge038_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node010) map003
        ⟨2, by decide⟩ edgeCoordinates038_002
        (hMaps ⟨3, by decide⟩) edge038_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node014) map055
        ⟨3, by decide⟩ edgeCoordinates038_003
        (hMaps ⟨55, by decide⟩) edge038_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node015) map056
        ⟨4, by decide⟩ edgeCoordinates038_004
        (hMaps ⟨56, by decide⟩) edge038_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node033) map000
        ⟨5, by decide⟩ edgeCoordinates038_005
        (hMaps ⟨0, by decide⟩) edge038_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node033) map057
        ⟨6, by decide⟩ edgeCoordinates038_006
        (hMaps ⟨57, by decide⟩) edge038_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node004) map030
        ⟨7, by decide⟩ edgeCoordinates038_007
        (hMaps ⟨30, by decide⟩) edge038_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node011) map058
        ⟨8, by decide⟩ edgeCoordinates038_008
        (hMaps ⟨58, by decide⟩) edge038_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node016) map059
        ⟨9, by decide⟩ edgeCoordinates038_009
        (hMaps ⟨59, by decide⟩) edge038_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node011) map060
        ⟨10, by decide⟩ edgeCoordinates038_010
        (hMaps ⟨60, by decide⟩) edge038_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node016) map024
        ⟨11, by decide⟩ edgeCoordinates038_011
        (hMaps ⟨24, by decide⟩) edge038_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node011) map061
        ⟨12, by decide⟩ edgeCoordinates038_012
        (hMaps ⟨61, by decide⟩) edge038_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node011) map062
        ⟨13, by decide⟩ edgeCoordinates038_013
        (hMaps ⟨62, by decide⟩) edge038_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node038) (decodedNode node004) map063
        ⟨14, by decide⟩ edgeCoordinates038_014
        (hMaps ⟨63, by decide⟩) edge038_014_valid⟩
  · decide
#print axioms node038_rule

theorem node039_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨39, by decide⟩ := by
  exact NodeRule.leaf leaf039_proven
#print axioms node039_rule

theorem node040_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨40, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨40, by decide⟩
    (fun m : Fin 7 => actualChild node040 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node040) (decodedNode node029) map000
        ⟨0, by decide⟩ edgeCoordinates040_000
        (hMaps ⟨0, by decide⟩) edge040_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node040) (decodedNode node022) map000
        ⟨1, by decide⟩ edgeCoordinates040_001
        (hMaps ⟨0, by decide⟩) edge040_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node040) (decodedNode node039) map000
        ⟨2, by decide⟩ edgeCoordinates040_002
        (hMaps ⟨0, by decide⟩) edge040_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node040) (decodedNode node008) map000
        ⟨3, by decide⟩ edgeCoordinates040_003
        (hMaps ⟨0, by decide⟩) edge040_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node040) (decodedNode node008) map064
        ⟨4, by decide⟩ edgeCoordinates040_004
        (hMaps ⟨64, by decide⟩) edge040_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node040) (decodedNode node008) map029
        ⟨5, by decide⟩ edgeCoordinates040_005
        (hMaps ⟨29, by decide⟩) edge040_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node040) (decodedNode node008) map003
        ⟨6, by decide⟩ edgeCoordinates040_006
        (hMaps ⟨3, by decide⟩) edge040_006_valid⟩
  · decide
#print axioms node040_rule

theorem node041_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨41, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨41, by decide⟩
    (fun m : Fin 7 => actualChild node041 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node041) (decodedNode node039) map000
        ⟨0, by decide⟩ edgeCoordinates041_000
        (hMaps ⟨0, by decide⟩) edge041_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node041) (decodedNode node018) map038
        ⟨1, by decide⟩ edgeCoordinates041_001
        (hMaps ⟨38, by decide⟩) edge041_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node041) (decodedNode node023) map000
        ⟨2, by decide⟩ edgeCoordinates041_002
        (hMaps ⟨0, by decide⟩) edge041_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node041) (decodedNode node003) map003
        ⟨3, by decide⟩ edgeCoordinates041_003
        (hMaps ⟨3, by decide⟩) edge041_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node041) (decodedNode node003) map043
        ⟨4, by decide⟩ edgeCoordinates041_004
        (hMaps ⟨43, by decide⟩) edge041_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node041) (decodedNode node003) map065
        ⟨5, by decide⟩ edgeCoordinates041_005
        (hMaps ⟨65, by decide⟩) edge041_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node041) (decodedNode node003) map066
        ⟨6, by decide⟩ edgeCoordinates041_006
        (hMaps ⟨66, by decide⟩) edge041_006_valid⟩
  · decide
#print axioms node041_rule

theorem node042_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨42, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨42, by decide⟩
    (fun m : Fin 7 => actualChild node042 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node042) (decodedNode node039) map000
        ⟨0, by decide⟩ edgeCoordinates042_000
        (hMaps ⟨0, by decide⟩) edge042_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node042) (decodedNode node019) map006
        ⟨1, by decide⟩ edgeCoordinates042_001
        (hMaps ⟨6, by decide⟩) edge042_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node042) (decodedNode node019) map002
        ⟨2, by decide⟩ edgeCoordinates042_002
        (hMaps ⟨2, by decide⟩) edge042_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node042) (decodedNode node002) map003
        ⟨3, by decide⟩ edgeCoordinates042_003
        (hMaps ⟨3, by decide⟩) edge042_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node042) (decodedNode node002) map050
        ⟨4, by decide⟩ edgeCoordinates042_004
        (hMaps ⟨50, by decide⟩) edge042_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node042) (decodedNode node002) map067
        ⟨5, by decide⟩ edgeCoordinates042_005
        (hMaps ⟨67, by decide⟩) edge042_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node042) (decodedNode node002) map068
        ⟨6, by decide⟩ edgeCoordinates042_006
        (hMaps ⟨68, by decide⟩) edge042_006_valid⟩
  · decide
#print axioms node042_rule

theorem node043_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨43, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨43, by decide⟩
    (fun m : Fin 7 => actualChild node043 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node043) (decodedNode node039) map000
        ⟨0, by decide⟩ edgeCoordinates043_000
        (hMaps ⟨0, by decide⟩) edge043_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node043) (decodedNode node020) map038
        ⟨1, by decide⟩ edgeCoordinates043_001
        (hMaps ⟨38, by decide⟩) edge043_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node043) (decodedNode node020) map002
        ⟨2, by decide⟩ edgeCoordinates043_002
        (hMaps ⟨2, by decide⟩) edge043_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node043) (decodedNode node009) map000
        ⟨3, by decide⟩ edgeCoordinates043_003
        (hMaps ⟨0, by decide⟩) edge043_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node043) (decodedNode node009) map062
        ⟨4, by decide⟩ edgeCoordinates043_004
        (hMaps ⟨62, by decide⟩) edge043_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node043) (decodedNode node001) map069
        ⟨5, by decide⟩ edgeCoordinates043_005
        (hMaps ⟨69, by decide⟩) edge043_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node043) (decodedNode node001) map070
        ⟨6, by decide⟩ edgeCoordinates043_006
        (hMaps ⟨70, by decide⟩) edge043_006_valid⟩
  · decide
#print axioms node043_rule

theorem node044_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨44, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨44, by decide⟩
    (fun m : Fin 7 => actualChild node044 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node044) (decodedNode node029) map000
        ⟨0, by decide⟩ edgeCoordinates044_000
        (hMaps ⟨0, by decide⟩) edge044_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node044) (decodedNode node023) map000
        ⟨1, by decide⟩ edgeCoordinates044_001
        (hMaps ⟨0, by decide⟩) edge044_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node044) (decodedNode node023) map071
        ⟨2, by decide⟩ edgeCoordinates044_002
        (hMaps ⟨71, by decide⟩) edge044_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node044) (decodedNode node005) map007
        ⟨3, by decide⟩ edgeCoordinates044_003
        (hMaps ⟨7, by decide⟩) edge044_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node044) (decodedNode node005) map064
        ⟨4, by decide⟩ edgeCoordinates044_004
        (hMaps ⟨64, by decide⟩) edge044_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node044) (decodedNode node005) map072
        ⟨5, by decide⟩ edgeCoordinates044_005
        (hMaps ⟨72, by decide⟩) edge044_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node044) (decodedNode node005) map029
        ⟨6, by decide⟩ edgeCoordinates044_006
        (hMaps ⟨29, by decide⟩) edge044_006_valid⟩
  · decide
#print axioms node044_rule

theorem node045_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨45, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨45, by decide⟩
    (fun m : Fin 7 => actualChild node045 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node045) (decodedNode node022) map000
        ⟨0, by decide⟩ edgeCoordinates045_000
        (hMaps ⟨0, by decide⟩) edge045_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node045) (decodedNode node018) map038
        ⟨1, by decide⟩ edgeCoordinates045_001
        (hMaps ⟨38, by decide⟩) edge045_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node045) (decodedNode node023) map071
        ⟨2, by decide⟩ edgeCoordinates045_002
        (hMaps ⟨71, by decide⟩) edge045_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node045) (decodedNode node009) map008
        ⟨3, by decide⟩ edgeCoordinates045_003
        (hMaps ⟨8, by decide⟩) edge045_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node045) (decodedNode node009) map073
        ⟨4, by decide⟩ edgeCoordinates045_004
        (hMaps ⟨73, by decide⟩) edge045_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node045) (decodedNode node009) map003
        ⟨5, by decide⟩ edgeCoordinates045_005
        (hMaps ⟨3, by decide⟩) edge045_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node045) (decodedNode node009) map042
        ⟨6, by decide⟩ edgeCoordinates045_006
        (hMaps ⟨42, by decide⟩) edge045_006_valid⟩
  · decide
#print axioms node045_rule

theorem node046_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨46, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨46, by decide⟩
    (fun m : Fin 15 => actualChild node046 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node040) map000
        ⟨0, by decide⟩ edgeCoordinates046_000
        (hMaps ⟨0, by decide⟩) edge046_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node031) map000
        ⟨1, by decide⟩ edgeCoordinates046_001
        (hMaps ⟨0, by decide⟩) edge046_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node044) map000
        ⟨2, by decide⟩ edgeCoordinates046_002
        (hMaps ⟨0, by decide⟩) edge046_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node024) map000
        ⟨3, by decide⟩ edgeCoordinates046_003
        (hMaps ⟨0, by decide⟩) edge046_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node045) map000
        ⟨4, by decide⟩ edgeCoordinates046_004
        (hMaps ⟨0, by decide⟩) edge046_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node041) map074
        ⟨5, by decide⟩ edgeCoordinates046_005
        (hMaps ⟨74, by decide⟩) edge046_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node041) map000
        ⟨6, by decide⟩ edgeCoordinates046_006
        (hMaps ⟨0, by decide⟩) edge046_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node010) map000
        ⟨7, by decide⟩ edgeCoordinates046_007
        (hMaps ⟨0, by decide⟩) edge046_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node032) map041
        ⟨8, by decide⟩ edgeCoordinates046_008
        (hMaps ⟨41, by decide⟩) edge046_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node010) map064
        ⟨9, by decide⟩ edgeCoordinates046_009
        (hMaps ⟨64, by decide⟩) edge046_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node032) map075
        ⟨10, by decide⟩ edgeCoordinates046_010
        (hMaps ⟨75, by decide⟩) edge046_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node032) map076
        ⟨11, by decide⟩ edgeCoordinates046_011
        (hMaps ⟨76, by decide⟩) edge046_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node010) map029
        ⟨12, by decide⟩ edgeCoordinates046_012
        (hMaps ⟨29, by decide⟩) edge046_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node032) map000
        ⟨13, by decide⟩ edgeCoordinates046_013
        (hMaps ⟨0, by decide⟩) edge046_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node046) (decodedNode node010) map041
        ⟨14, by decide⟩ edgeCoordinates046_014
        (hMaps ⟨41, by decide⟩) edge046_014_valid⟩
  · decide
#print axioms node046_rule

theorem node047_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨47, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨47, by decide⟩
    (fun m : Fin 15 => actualChild node047 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node042) map000
        ⟨0, by decide⟩ edgeCoordinates047_000
        (hMaps ⟨0, by decide⟩) edge047_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node041) map074
        ⟨1, by decide⟩ edgeCoordinates047_001
        (hMaps ⟨74, by decide⟩) edge047_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node043) map000
        ⟨2, by decide⟩ edgeCoordinates047_002
        (hMaps ⟨0, by decide⟩) edge047_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node021) map006
        ⟨3, by decide⟩ edgeCoordinates047_003
        (hMaps ⟨6, by decide⟩) edge047_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node026) map077
        ⟨4, by decide⟩ edgeCoordinates047_004
        (hMaps ⟨77, by decide⟩) edge047_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node021) map002
        ⟨5, by decide⟩ edgeCoordinates047_005
        (hMaps ⟨2, by decide⟩) edge047_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node026) map078
        ⟨6, by decide⟩ edgeCoordinates047_006
        (hMaps ⟨78, by decide⟩) edge047_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node011) map000
        ⟨7, by decide⟩ edgeCoordinates047_007
        (hMaps ⟨0, by decide⟩) edge047_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node011) map041
        ⟨8, by decide⟩ edgeCoordinates047_008
        (hMaps ⟨41, by decide⟩) edge047_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node011) map062
        ⟨9, by decide⟩ edgeCoordinates047_009
        (hMaps ⟨62, by decide⟩) edge047_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node011) map079
        ⟨10, by decide⟩ edgeCoordinates047_010
        (hMaps ⟨79, by decide⟩) edge047_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node004) map067
        ⟨11, by decide⟩ edgeCoordinates047_011
        (hMaps ⟨67, by decide⟩) edge047_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node016) map080
        ⟨12, by decide⟩ edgeCoordinates047_012
        (hMaps ⟨80, by decide⟩) edge047_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node016) map070
        ⟨13, by decide⟩ edgeCoordinates047_013
        (hMaps ⟨70, by decide⟩) edge047_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node047) (decodedNode node004) map068
        ⟨14, by decide⟩ edgeCoordinates047_014
        (hMaps ⟨68, by decide⟩) edge047_014_valid⟩
  · decide
#print axioms node047_rule

end
end TanukiT72.InternalRank16
