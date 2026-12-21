import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks003
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node048_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨48, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨48, by decide⟩
    (fun m : Fin 15 => actualChild node048 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node040) map000
        ⟨0, by decide⟩ edgeCoordinates048_000
        (hMaps ⟨0, by decide⟩) edge048_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node034) map000
        ⟨1, by decide⟩ edgeCoordinates048_001
        (hMaps ⟨0, by decide⟩) edge048_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node034) map041
        ⟨2, by decide⟩ edgeCoordinates048_002
        (hMaps ⟨41, by decide⟩) edge048_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node025) map000
        ⟨3, by decide⟩ edgeCoordinates048_003
        (hMaps ⟨0, by decide⟩) edge048_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node025) map041
        ⟨4, by decide⟩ edgeCoordinates048_004
        (hMaps ⟨41, by decide⟩) edge048_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node042) map025
        ⟨5, by decide⟩ edgeCoordinates048_005
        (hMaps ⟨25, by decide⟩) edge048_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node042) map000
        ⟨6, by decide⟩ edgeCoordinates048_006
        (hMaps ⟨0, by decide⟩) edge048_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node013) map000
        ⟨7, by decide⟩ edgeCoordinates048_007
        (hMaps ⟨0, by decide⟩) edge048_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node035) map041
        ⟨8, by decide⟩ edgeCoordinates048_008
        (hMaps ⟨41, by decide⟩) edge048_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node013) map064
        ⟨9, by decide⟩ edgeCoordinates048_009
        (hMaps ⟨64, by decide⟩) edge048_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node035) map081
        ⟨10, by decide⟩ edgeCoordinates048_010
        (hMaps ⟨81, by decide⟩) edge048_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node013) map056
        ⟨11, by decide⟩ edgeCoordinates048_011
        (hMaps ⟨56, by decide⟩) edge048_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node035) map082
        ⟨12, by decide⟩ edgeCoordinates048_012
        (hMaps ⟨82, by decide⟩) edge048_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node035) map000
        ⟨13, by decide⟩ edgeCoordinates048_013
        (hMaps ⟨0, by decide⟩) edge048_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node048) (decodedNode node013) map003
        ⟨14, by decide⟩ edgeCoordinates048_014
        (hMaps ⟨3, by decide⟩) edge048_014_valid⟩
  · decide
#print axioms node048_rule

theorem node049_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨49, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨49, by decide⟩
    (fun m : Fin 15 => actualChild node049 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node013) map064
        ⟨0, by decide⟩ edgeCoordinates049_000
        (hMaps ⟨64, by decide⟩) edge049_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node032) map075
        ⟨1, by decide⟩ edgeCoordinates049_001
        (hMaps ⟨75, by decide⟩) edge049_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node032) map083
        ⟨2, by decide⟩ edgeCoordinates049_002
        (hMaps ⟨83, by decide⟩) edge049_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node007) map026
        ⟨3, by decide⟩ edgeCoordinates049_003
        (hMaps ⟨26, by decide⟩) edge049_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node007) map001
        ⟨4, by decide⟩ edgeCoordinates049_004
        (hMaps ⟨1, by decide⟩) edge049_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node014) map084
        ⟨5, by decide⟩ edgeCoordinates049_005
        (hMaps ⟨84, by decide⟩) edge049_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node015) map085
        ⟨6, by decide⟩ edgeCoordinates049_006
        (hMaps ⟨85, by decide⟩) edge049_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node016) map036
        ⟨7, by decide⟩ edgeCoordinates049_007
        (hMaps ⟨36, by decide⟩) edge049_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node011) map058
        ⟨8, by decide⟩ edgeCoordinates049_008
        (hMaps ⟨58, by decide⟩) edge049_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node004) map021
        ⟨9, by decide⟩ edgeCoordinates049_009
        (hMaps ⟨21, by decide⟩) edge049_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node011) map086
        ⟨10, by decide⟩ edgeCoordinates049_010
        (hMaps ⟨86, by decide⟩) edge049_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node011) map087
        ⟨11, by decide⟩ edgeCoordinates049_011
        (hMaps ⟨87, by decide⟩) edge049_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node004) map088
        ⟨12, by decide⟩ edgeCoordinates049_012
        (hMaps ⟨88, by decide⟩) edge049_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node016) map080
        ⟨13, by decide⟩ edgeCoordinates049_013
        (hMaps ⟨80, by decide⟩) edge049_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node049) (decodedNode node011) map075
        ⟨14, by decide⟩ edgeCoordinates049_014
        (hMaps ⟨75, by decide⟩) edge049_014_valid⟩
  · decide
#print axioms node049_rule

theorem node050_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨50, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨50, by decide⟩
    (fun m : Fin 15 => actualChild node050 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node025) map041
        ⟨0, by decide⟩ edgeCoordinates050_000
        (hMaps ⟨41, by decide⟩) edge050_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node045) map000
        ⟨1, by decide⟩ edgeCoordinates050_001
        (hMaps ⟨0, by decide⟩) edge050_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node027) map000
        ⟨2, by decide⟩ edgeCoordinates050_002
        (hMaps ⟨0, by decide⟩) edge050_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node021) map053
        ⟨3, by decide⟩ edgeCoordinates050_003
        (hMaps ⟨53, by decide⟩) edge050_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node026) map077
        ⟨4, by decide⟩ edgeCoordinates050_004
        (hMaps ⟨77, by decide⟩) edge050_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node021) map019
        ⟨5, by decide⟩ edgeCoordinates050_005
        (hMaps ⟨19, by decide⟩) edge050_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node026) map089
        ⟨6, by decide⟩ edgeCoordinates050_006
        (hMaps ⟨89, by decide⟩) edge050_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node011) map023
        ⟨7, by decide⟩ edgeCoordinates050_007
        (hMaps ⟨23, by decide⟩) edge050_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node011) map090
        ⟨8, by decide⟩ edgeCoordinates050_008
        (hMaps ⟨90, by decide⟩) edge050_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node011) map091
        ⟨9, by decide⟩ edgeCoordinates050_009
        (hMaps ⟨91, by decide⟩) edge050_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node011) map092
        ⟨10, by decide⟩ edgeCoordinates050_010
        (hMaps ⟨92, by decide⟩) edge050_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node011) map003
        ⟨11, by decide⟩ edgeCoordinates050_011
        (hMaps ⟨3, by decide⟩) edge050_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node011) map086
        ⟨12, by decide⟩ edgeCoordinates050_012
        (hMaps ⟨86, by decide⟩) edge050_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node011) map093
        ⟨13, by decide⟩ edgeCoordinates050_013
        (hMaps ⟨93, by decide⟩) edge050_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node050) (decodedNode node011) map060
        ⟨14, by decide⟩ edgeCoordinates050_014
        (hMaps ⟨60, by decide⟩) edge050_014_valid⟩
  · decide
#print axioms node050_rule

theorem node051_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨51, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨51, by decide⟩
    (fun m : Fin 15 => actualChild node051 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node034) map041
        ⟨0, by decide⟩ edgeCoordinates051_000
        (hMaps ⟨41, by decide⟩) edge051_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node044) map000
        ⟨1, by decide⟩ edgeCoordinates051_001
        (hMaps ⟨0, by decide⟩) edge051_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node036) map000
        ⟨2, by decide⟩ edgeCoordinates051_002
        (hMaps ⟨0, by decide⟩) edge051_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node026) map000
        ⟨3, by decide⟩ edgeCoordinates051_003
        (hMaps ⟨0, by decide⟩) edge051_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node026) map078
        ⟨4, by decide⟩ edgeCoordinates051_004
        (hMaps ⟨78, by decide⟩) edge051_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node026) map012
        ⟨5, by decide⟩ edgeCoordinates051_005
        (hMaps ⟨12, by decide⟩) edge051_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node026) map089
        ⟨6, by decide⟩ edgeCoordinates051_006
        (hMaps ⟨89, by decide⟩) edge051_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node014) map000
        ⟨7, by decide⟩ edgeCoordinates051_007
        (hMaps ⟨0, by decide⟩) edge051_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node014) map078
        ⟨8, by decide⟩ edgeCoordinates051_008
        (hMaps ⟨78, by decide⟩) edge051_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node015) map085
        ⟨9, by decide⟩ edgeCoordinates051_009
        (hMaps ⟨85, by decide⟩) edge051_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node015) map064
        ⟨10, by decide⟩ edgeCoordinates051_010
        (hMaps ⟨64, by decide⟩) edge051_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node007) map003
        ⟨11, by decide⟩ edgeCoordinates051_011
        (hMaps ⟨3, by decide⟩) edge051_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node007) map056
        ⟨12, by decide⟩ edgeCoordinates051_012
        (hMaps ⟨56, by decide⟩) edge051_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node033) map094
        ⟨13, by decide⟩ edgeCoordinates051_013
        (hMaps ⟨94, by decide⟩) edge051_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node051) (decodedNode node033) map057
        ⟨14, by decide⟩ edgeCoordinates051_014
        (hMaps ⟨57, by decide⟩) edge051_014_valid⟩
  · decide
#print axioms node051_rule

theorem node052_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨52, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨52, by decide⟩
    (fun m : Fin 7 => actualChild node052 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node052) (decodedNode node039) map000
        ⟨0, by decide⟩ edgeCoordinates052_000
        (hMaps ⟨0, by decide⟩) edge052_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node052) (decodedNode node020) map000
        ⟨1, by decide⟩ edgeCoordinates052_001
        (hMaps ⟨0, by decide⟩) edge052_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node052) (decodedNode node020) map095
        ⟨2, by decide⟩ edgeCoordinates052_002
        (hMaps ⟨95, by decide⟩) edge052_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node052) (decodedNode node001) map003
        ⟨3, by decide⟩ edgeCoordinates052_003
        (hMaps ⟨3, by decide⟩) edge052_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node052) (decodedNode node001) map096
        ⟨4, by decide⟩ edgeCoordinates052_004
        (hMaps ⟨96, by decide⟩) edge052_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node052) (decodedNode node009) map064
        ⟨5, by decide⟩ edgeCoordinates052_005
        (hMaps ⟨64, by decide⟩) edge052_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node052) (decodedNode node009) map020
        ⟨6, by decide⟩ edgeCoordinates052_006
        (hMaps ⟨20, by decide⟩) edge052_006_valid⟩
  · decide
#print axioms node052_rule

theorem node053_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨53, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨53, by decide⟩
    (fun m : Fin 15 => actualChild node053 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node042) map000
        ⟨0, by decide⟩ edgeCoordinates053_000
        (hMaps ⟨0, by decide⟩) edge053_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node041) map000
        ⟨1, by decide⟩ edgeCoordinates053_001
        (hMaps ⟨0, by decide⟩) edge053_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node052) map000
        ⟨2, by decide⟩ edgeCoordinates053_002
        (hMaps ⟨0, by decide⟩) edge053_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node021) map053
        ⟨3, by decide⟩ edgeCoordinates053_003
        (hMaps ⟨53, by decide⟩) edge053_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node026) map041
        ⟨4, by decide⟩ edgeCoordinates053_004
        (hMaps ⟨41, by decide⟩) edge053_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node021) map097
        ⟨5, by decide⟩ edgeCoordinates053_005
        (hMaps ⟨97, by decide⟩) edge053_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node026) map000
        ⟨6, by decide⟩ edgeCoordinates053_006
        (hMaps ⟨0, by decide⟩) edge053_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node004) map003
        ⟨7, by decide⟩ edgeCoordinates053_007
        (hMaps ⟨3, by decide⟩) edge053_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node016) map098
        ⟨8, by decide⟩ edgeCoordinates053_008
        (hMaps ⟨98, by decide⟩) edge053_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node016) map099
        ⟨9, by decide⟩ edgeCoordinates053_009
        (hMaps ⟨99, by decide⟩) edge053_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node004) map063
        ⟨10, by decide⟩ edgeCoordinates053_010
        (hMaps ⟨63, by decide⟩) edge053_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node011) map064
        ⟨11, by decide⟩ edgeCoordinates053_011
        (hMaps ⟨64, by decide⟩) edge053_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node011) map075
        ⟨12, by decide⟩ edgeCoordinates053_012
        (hMaps ⟨75, by decide⟩) edge053_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node011) map056
        ⟨13, by decide⟩ edgeCoordinates053_013
        (hMaps ⟨56, by decide⟩) edge053_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node053) (decodedNode node011) map100
        ⟨14, by decide⟩ edgeCoordinates053_014
        (hMaps ⟨100, by decide⟩) edge053_014_valid⟩
  · decide
#print axioms node053_rule

theorem node054_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨54, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨54, by decide⟩
    (fun m : Fin 15 => actualChild node054 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node040) map000
        ⟨0, by decide⟩ edgeCoordinates054_000
        (hMaps ⟨0, by decide⟩) edge054_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node036) map000
        ⟨1, by decide⟩ edgeCoordinates054_001
        (hMaps ⟨0, by decide⟩) edge054_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node036) map101
        ⟨2, by decide⟩ edgeCoordinates054_002
        (hMaps ⟨101, by decide⟩) edge054_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node027) map000
        ⟨3, by decide⟩ edgeCoordinates054_003
        (hMaps ⟨0, by decide⟩) edge054_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node027) map041
        ⟨4, by decide⟩ edgeCoordinates054_004
        (hMaps ⟨41, by decide⟩) edge054_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node052) map000
        ⟨5, by decide⟩ edgeCoordinates054_005
        (hMaps ⟨0, by decide⟩) edge054_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node043) map000
        ⟨6, by decide⟩ edgeCoordinates054_006
        (hMaps ⟨0, by decide⟩) edge054_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node010) map022
        ⟨7, by decide⟩ edgeCoordinates054_007
        (hMaps ⟨22, by decide⟩) edge054_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node032) map102
        ⟨8, by decide⟩ edgeCoordinates054_008
        (hMaps ⟨102, by decide⟩) edge054_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node010) map103
        ⟨9, by decide⟩ edgeCoordinates054_009
        (hMaps ⟨103, by decide⟩) edge054_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node032) map083
        ⟨10, by decide⟩ edgeCoordinates054_010
        (hMaps ⟨83, by decide⟩) edge054_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node032) map082
        ⟨11, by decide⟩ edgeCoordinates054_011
        (hMaps ⟨82, by decide⟩) edge054_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node010) map104
        ⟨12, by decide⟩ edgeCoordinates054_012
        (hMaps ⟨104, by decide⟩) edge054_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node010) map003
        ⟨13, by decide⟩ edgeCoordinates054_013
        (hMaps ⟨3, by decide⟩) edge054_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node054) (decodedNode node032) map105
        ⟨14, by decide⟩ edgeCoordinates054_014
        (hMaps ⟨105, by decide⟩) edge054_014_valid⟩
  · decide
#print axioms node054_rule

theorem node055_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨55, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨55, by decide⟩
    (fun m : Fin 31 => actualChild node055 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node048) map000
        ⟨0, by decide⟩ edgeCoordinates055_000
        (hMaps ⟨0, by decide⟩) edge055_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node046) map000
        ⟨1, by decide⟩ edgeCoordinates055_001
        (hMaps ⟨0, by decide⟩) edge055_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node054) map000
        ⟨2, by decide⟩ edgeCoordinates055_002
        (hMaps ⟨0, by decide⟩) edge055_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node037) map000
        ⟨3, by decide⟩ edgeCoordinates055_003
        (hMaps ⟨0, by decide⟩) edge055_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node051) map041
        ⟨4, by decide⟩ edgeCoordinates055_004
        (hMaps ⟨41, by decide⟩) edge055_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node037) map041
        ⟨5, by decide⟩ edgeCoordinates055_005
        (hMaps ⟨41, by decide⟩) edge055_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node051) map000
        ⟨6, by decide⟩ edgeCoordinates055_006
        (hMaps ⟨0, by decide⟩) edge055_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node028) map000
        ⟨7, by decide⟩ edgeCoordinates055_007
        (hMaps ⟨0, by decide⟩) edge055_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node050) map041
        ⟨8, by decide⟩ edgeCoordinates055_008
        (hMaps ⟨41, by decide⟩) edge055_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node028) map041
        ⟨9, by decide⟩ edgeCoordinates055_009
        (hMaps ⟨41, by decide⟩) edge055_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node050) map000
        ⟨10, by decide⟩ edgeCoordinates055_010
        (hMaps ⟨0, by decide⟩) edge055_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node053) map106
        ⟨11, by decide⟩ edgeCoordinates055_011
        (hMaps ⟨106, by decide⟩) edge055_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node047) map025
        ⟨12, by decide⟩ edgeCoordinates055_012
        (hMaps ⟨25, by decide⟩) edge055_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node047) map000
        ⟨13, by decide⟩ edgeCoordinates055_013
        (hMaps ⟨0, by decide⟩) edge055_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node053) map000
        ⟨14, by decide⟩ edgeCoordinates055_014
        (hMaps ⟨0, by decide⟩) edge055_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node017) map000
        ⟨15, by decide⟩ edgeCoordinates055_015
        (hMaps ⟨0, by decide⟩) edge055_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node049) map107
        ⟨16, by decide⟩ edgeCoordinates055_016
        (hMaps ⟨107, by decide⟩) edge055_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node038) map108
        ⟨17, by decide⟩ edgeCoordinates055_017
        (hMaps ⟨108, by decide⟩) edge055_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node038) map041
        ⟨18, by decide⟩ edgeCoordinates055_018
        (hMaps ⟨41, by decide⟩) edge055_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node017) map064
        ⟨19, by decide⟩ edgeCoordinates055_019
        (hMaps ⟨64, by decide⟩) edge055_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node049) map000
        ⟨20, by decide⟩ edgeCoordinates055_020
        (hMaps ⟨0, by decide⟩) edge055_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node038) map081
        ⟨21, by decide⟩ edgeCoordinates055_021
        (hMaps ⟨81, by decide⟩) edge055_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node038) map109
        ⟨22, by decide⟩ edgeCoordinates055_022
        (hMaps ⟨109, by decide⟩) edge055_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node049) map041
        ⟨23, by decide⟩ edgeCoordinates055_023
        (hMaps ⟨41, by decide⟩) edge055_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node017) map056
        ⟨24, by decide⟩ edgeCoordinates055_024
        (hMaps ⟨56, by decide⟩) edge055_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node038) map110
        ⟨25, by decide⟩ edgeCoordinates055_025
        (hMaps ⟨110, by decide⟩) edge055_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node038) map082
        ⟨26, by decide⟩ edgeCoordinates055_026
        (hMaps ⟨82, by decide⟩) edge055_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node038) map000
        ⟨27, by decide⟩ edgeCoordinates055_027
        (hMaps ⟨0, by decide⟩) edge055_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node038) map111
        ⟨28, by decide⟩ edgeCoordinates055_028
        (hMaps ⟨111, by decide⟩) edge055_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node049) map112
        ⟨29, by decide⟩ edgeCoordinates055_029
        (hMaps ⟨112, by decide⟩) edge055_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node055) (decodedNode node017) map003
        ⟨30, by decide⟩ edgeCoordinates055_030
        (hMaps ⟨3, by decide⟩) edge055_030_valid⟩
  · decide
#print axioms node055_rule

theorem node056_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨56, by decide⟩ := by
  exact NodeRule.leaf leaf056_proven
#print axioms node056_rule

theorem node057_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨57, by decide⟩ := by
  exact NodeRule.leaf leaf057_proven
#print axioms node057_rule

theorem node058_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨58, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨58, by decide⟩
    (fun m : Fin 7 => actualChild node058 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node058) (decodedNode node057) map000
        ⟨0, by decide⟩ edgeCoordinates058_000
        (hMaps ⟨0, by decide⟩) edge058_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node058) (decodedNode node056) map000
        ⟨1, by decide⟩ edgeCoordinates058_001
        (hMaps ⟨0, by decide⟩) edge058_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node058) (decodedNode node056) map004
        ⟨2, by decide⟩ edgeCoordinates058_002
        (hMaps ⟨4, by decide⟩) edge058_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node058) (decodedNode node000) map000
        ⟨3, by decide⟩ edgeCoordinates058_003
        (hMaps ⟨0, by decide⟩) edge058_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node058) (decodedNode node000) map113
        ⟨4, by decide⟩ edgeCoordinates058_004
        (hMaps ⟨113, by decide⟩) edge058_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node058) (decodedNode node000) map114
        ⟨5, by decide⟩ edgeCoordinates058_005
        (hMaps ⟨114, by decide⟩) edge058_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node058) (decodedNode node000) map115
        ⟨6, by decide⟩ edgeCoordinates058_006
        (hMaps ⟨115, by decide⟩) edge058_006_valid⟩
  · decide
#print axioms node058_rule

theorem node059_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨59, by decide⟩ := by
  exact NodeRule.leaf leaf059_proven
#print axioms node059_rule

theorem node060_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨60, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨60, by decide⟩
    (fun m : Fin 7 => actualChild node060 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node060) (decodedNode node059) map000
        ⟨0, by decide⟩ edgeCoordinates060_000
        (hMaps ⟨0, by decide⟩) edge060_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node060) (decodedNode node056) map000
        ⟨1, by decide⟩ edgeCoordinates060_001
        (hMaps ⟨0, by decide⟩) edge060_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node060) (decodedNode node056) map021
        ⟨2, by decide⟩ edgeCoordinates060_002
        (hMaps ⟨21, by decide⟩) edge060_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node060) (decodedNode node001) map000
        ⟨3, by decide⟩ edgeCoordinates060_003
        (hMaps ⟨0, by decide⟩) edge060_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node060) (decodedNode node001) map116
        ⟨4, by decide⟩ edgeCoordinates060_004
        (hMaps ⟨116, by decide⟩) edge060_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node060) (decodedNode node009) map117
        ⟨5, by decide⟩ edgeCoordinates060_005
        (hMaps ⟨117, by decide⟩) edge060_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node060) (decodedNode node009) map118
        ⟨6, by decide⟩ edgeCoordinates060_006
        (hMaps ⟨118, by decide⟩) edge060_006_valid⟩
  · decide
#print axioms node060_rule

theorem node061_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨61, by decide⟩ := by
  exact NodeRule.leaf leaf061_proven
#print axioms node061_rule

theorem node062_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨62, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨62, by decide⟩
    (fun m : Fin 7 => actualChild node062 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node062) (decodedNode node059) map000
        ⟨0, by decide⟩ edgeCoordinates062_000
        (hMaps ⟨0, by decide⟩) edge062_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node062) (decodedNode node057) map000
        ⟨1, by decide⟩ edgeCoordinates062_001
        (hMaps ⟨0, by decide⟩) edge062_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node062) (decodedNode node061) map000
        ⟨2, by decide⟩ edgeCoordinates062_002
        (hMaps ⟨0, by decide⟩) edge062_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node062) (decodedNode node002) map000
        ⟨3, by decide⟩ edgeCoordinates062_003
        (hMaps ⟨0, by decide⟩) edge062_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node062) (decodedNode node002) map114
        ⟨4, by decide⟩ edgeCoordinates062_004
        (hMaps ⟨114, by decide⟩) edge062_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node062) (decodedNode node002) map119
        ⟨5, by decide⟩ edgeCoordinates062_005
        (hMaps ⟨119, by decide⟩) edge062_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node062) (decodedNode node002) map120
        ⟨6, by decide⟩ edgeCoordinates062_006
        (hMaps ⟨120, by decide⟩) edge062_006_valid⟩
  · decide
#print axioms node062_rule

theorem node063_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨63, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨63, by decide⟩
    (fun m : Fin 7 => actualChild node063 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node063) (decodedNode node061) map000
        ⟨0, by decide⟩ edgeCoordinates063_000
        (hMaps ⟨0, by decide⟩) edge063_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node063) (decodedNode node056) map021
        ⟨1, by decide⟩ edgeCoordinates063_001
        (hMaps ⟨21, by decide⟩) edge063_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node063) (decodedNode node056) map004
        ⟨2, by decide⟩ edgeCoordinates063_002
        (hMaps ⟨4, by decide⟩) edge063_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node063) (decodedNode node000) map003
        ⟨3, by decide⟩ edgeCoordinates063_003
        (hMaps ⟨3, by decide⟩) edge063_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node063) (decodedNode node000) map121
        ⟨4, by decide⟩ edgeCoordinates063_004
        (hMaps ⟨121, by decide⟩) edge063_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node063) (decodedNode node000) map122
        ⟨5, by decide⟩ edgeCoordinates063_005
        (hMaps ⟨122, by decide⟩) edge063_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node063) (decodedNode node000) map123
        ⟨6, by decide⟩ edgeCoordinates063_006
        (hMaps ⟨123, by decide⟩) edge063_006_valid⟩
  · decide
#print axioms node063_rule

end
end TanukiT72.InternalRank16
