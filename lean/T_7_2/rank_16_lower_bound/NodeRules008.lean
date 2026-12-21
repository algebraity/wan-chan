import T_7_2.rank_16_lower_bound.ActualNodes
import T_7_2.rank_16_lower_bound.NumericRules
import T_7_2.rank_16_lower_bound.LeafChecks
import T_7_2.rank_16_lower_bound.EdgeChecks008
open scoped BigOperators
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
theorem node128_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨128, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨128, by decide⟩
    (fun m : Fin 15 => actualChild node128 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node127) map000
        ⟨0, by decide⟩ edgeCoordinates128_000
        (hMaps ⟨0, by decide⟩) edge128_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node126) map000
        ⟨1, by decide⟩ edgeCoordinates128_001
        (hMaps ⟨0, by decide⟩) edge128_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node126) map004
        ⟨2, by decide⟩ edgeCoordinates128_002
        (hMaps ⟨4, by decide⟩) edge128_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node119) map000
        ⟨3, by decide⟩ edgeCoordinates128_003
        (hMaps ⟨0, by decide⟩) edge128_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node119) map119
        ⟨4, by decide⟩ edgeCoordinates128_004
        (hMaps ⟨119, by decide⟩) edge128_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node119) map006
        ⟨5, by decide⟩ edgeCoordinates128_005
        (hMaps ⟨6, by decide⟩) edge128_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node119) map004
        ⟨6, by decide⟩ edgeCoordinates128_006
        (hMaps ⟨4, by decide⟩) edge128_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node007) map000
        ⟨7, by decide⟩ edgeCoordinates128_007
        (hMaps ⟨0, by decide⟩) edge128_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node007) map290
        ⟨8, by decide⟩ edgeCoordinates128_008
        (hMaps ⟨290, by decide⟩) edge128_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node007) map291
        ⟨9, by decide⟩ edgeCoordinates128_009
        (hMaps ⟨291, by decide⟩) edge128_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node007) map292
        ⟨10, by decide⟩ edgeCoordinates128_010
        (hMaps ⟨292, by decide⟩) edge128_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node033) map018
        ⟨11, by decide⟩ edgeCoordinates128_011
        (hMaps ⟨18, by decide⟩) edge128_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node033) map298
        ⟨12, by decide⟩ edgeCoordinates128_012
        (hMaps ⟨298, by decide⟩) edge128_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node033) map062
        ⟨13, by decide⟩ edgeCoordinates128_013
        (hMaps ⟨62, by decide⟩) edge128_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node128) (decodedNode node033) map299
        ⟨14, by decide⟩ edgeCoordinates128_014
        (hMaps ⟨299, by decide⟩) edge128_014_valid⟩
  · decide
#print axioms node128_rule

theorem node129_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨129, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨129, by decide⟩
    (fun m : Fin 7 => actualChild node129 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node129) (decodedNode node125) map000
        ⟨0, by decide⟩ edgeCoordinates129_000
        (hMaps ⟨0, by decide⟩) edge129_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node129) (decodedNode node120) map000
        ⟨1, by decide⟩ edgeCoordinates129_001
        (hMaps ⟨0, by decide⟩) edge129_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node129) (decodedNode node120) map003
        ⟨2, by decide⟩ edgeCoordinates129_002
        (hMaps ⟨3, by decide⟩) edge129_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node129) (decodedNode node008) map000
        ⟨3, by decide⟩ edgeCoordinates129_003
        (hMaps ⟨0, by decide⟩) edge129_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node129) (decodedNode node008) map039
        ⟨4, by decide⟩ edgeCoordinates129_004
        (hMaps ⟨39, by decide⟩) edge129_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node129) (decodedNode node008) map027
        ⟨5, by decide⟩ edgeCoordinates129_005
        (hMaps ⟨27, by decide⟩) edge129_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node129) (decodedNode node008) map167
        ⟨6, by decide⟩ edgeCoordinates129_006
        (hMaps ⟨167, by decide⟩) edge129_006_valid⟩
  · decide
#print axioms node129_rule

theorem node130_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨130, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨130, by decide⟩
    (fun m : Fin 7 => actualChild node130 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node130) (decodedNode node120) map003
        ⟨0, by decide⟩ edgeCoordinates130_000
        (hMaps ⟨3, by decide⟩) edge130_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node130) (decodedNode node117) map047
        ⟨1, by decide⟩ edgeCoordinates130_001
        (hMaps ⟨47, by decide⟩) edge130_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node130) (decodedNode node117) map082
        ⟨2, by decide⟩ edgeCoordinates130_002
        (hMaps ⟨82, by decide⟩) edge130_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node130) (decodedNode node009) map000
        ⟨3, by decide⟩ edgeCoordinates130_003
        (hMaps ⟨0, by decide⟩) edge130_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node130) (decodedNode node009) map290
        ⟨4, by decide⟩ edgeCoordinates130_004
        (hMaps ⟨290, by decide⟩) edge130_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node130) (decodedNode node009) map273
        ⟨5, by decide⟩ edgeCoordinates130_005
        (hMaps ⟨273, by decide⟩) edge130_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node130) (decodedNode node009) map300
        ⟨6, by decide⟩ edgeCoordinates130_006
        (hMaps ⟨300, by decide⟩) edge130_006_valid⟩
  · decide
#print axioms node130_rule

theorem node131_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨131, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨131, by decide⟩
    (fun m : Fin 15 => actualChild node131 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node129) map000
        ⟨0, by decide⟩ edgeCoordinates131_000
        (hMaps ⟨0, by decide⟩) edge131_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node126) map000
        ⟨1, by decide⟩ edgeCoordinates131_001
        (hMaps ⟨0, by decide⟩) edge131_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node126) map301
        ⟨2, by decide⟩ edgeCoordinates131_002
        (hMaps ⟨301, by decide⟩) edge131_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node121) map000
        ⟨3, by decide⟩ edgeCoordinates131_003
        (hMaps ⟨0, by decide⟩) edge131_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node130) map302
        ⟨4, by decide⟩ edgeCoordinates131_004
        (hMaps ⟨302, by decide⟩) edge131_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node123) map147
        ⟨5, by decide⟩ edgeCoordinates131_005
        (hMaps ⟨147, by decide⟩) edge131_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node123) map003
        ⟨6, by decide⟩ edgeCoordinates131_006
        (hMaps ⟨3, by decide⟩) edge131_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node010) map000
        ⟨7, by decide⟩ edgeCoordinates131_007
        (hMaps ⟨0, by decide⟩) edge131_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node010) map290
        ⟨8, by decide⟩ edgeCoordinates131_008
        (hMaps ⟨290, by decide⟩) edge131_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node032) map040
        ⟨9, by decide⟩ edgeCoordinates131_009
        (hMaps ⟨40, by decide⟩) edge131_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node032) map277
        ⟨10, by decide⟩ edgeCoordinates131_010
        (hMaps ⟨277, by decide⟩) edge131_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node010) map027
        ⟨11, by decide⟩ edgeCoordinates131_011
        (hMaps ⟨27, by decide⟩) edge131_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node010) map303
        ⟨12, by decide⟩ edgeCoordinates131_012
        (hMaps ⟨303, by decide⟩) edge131_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node032) map062
        ⟨13, by decide⟩ edgeCoordinates131_013
        (hMaps ⟨62, by decide⟩) edge131_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node131) (decodedNode node032) map299
        ⟨14, by decide⟩ edgeCoordinates131_014
        (hMaps ⟨299, by decide⟩) edge131_014_valid⟩
  · decide
#print axioms node131_rule

theorem node132_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨132, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨132, by decide⟩
    (fun m : Fin 15 => actualChild node132 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node122) map003
        ⟨0, by decide⟩ edgeCoordinates132_000
        (hMaps ⟨3, by decide⟩) edge132_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node123) map147
        ⟨1, by decide⟩ edgeCoordinates132_001
        (hMaps ⟨147, by decide⟩) edge132_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node130) map000
        ⟨2, by decide⟩ edgeCoordinates132_002
        (hMaps ⟨0, by decide⟩) edge132_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node119) map006
        ⟨3, by decide⟩ edgeCoordinates132_003
        (hMaps ⟨6, by decide⟩) edge132_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node119) map304
        ⟨4, by decide⟩ edgeCoordinates132_004
        (hMaps ⟨304, by decide⟩) edge132_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node119) map002
        ⟨5, by decide⟩ edgeCoordinates132_005
        (hMaps ⟨2, by decide⟩) edge132_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node119) map305
        ⟨6, by decide⟩ edgeCoordinates132_006
        (hMaps ⟨305, by decide⟩) edge132_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node011) map000
        ⟨7, by decide⟩ edgeCoordinates132_007
        (hMaps ⟨0, by decide⟩) edge132_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node011) map290
        ⟨8, by decide⟩ edgeCoordinates132_008
        (hMaps ⟨290, by decide⟩) edge132_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node011) map291
        ⟨9, by decide⟩ edgeCoordinates132_009
        (hMaps ⟨291, by decide⟩) edge132_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node011) map292
        ⟨10, by decide⟩ edgeCoordinates132_010
        (hMaps ⟨292, by decide⟩) edge132_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node011) map054
        ⟨11, by decide⟩ edgeCoordinates132_011
        (hMaps ⟨54, by decide⟩) edge132_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node011) map306
        ⟨12, by decide⟩ edgeCoordinates132_012
        (hMaps ⟨306, by decide⟩) edge132_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node011) map307
        ⟨13, by decide⟩ edgeCoordinates132_013
        (hMaps ⟨307, by decide⟩) edge132_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node132) (decodedNode node011) map308
        ⟨14, by decide⟩ edgeCoordinates132_014
        (hMaps ⟨308, by decide⟩) edge132_014_valid⟩
  · decide
#print axioms node132_rule

theorem node133_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨133, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨133, by decide⟩
    (fun m : Fin 7 => actualChild node133 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node133) (decodedNode node125) map000
        ⟨0, by decide⟩ edgeCoordinates133_000
        (hMaps ⟨0, by decide⟩) edge133_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node133) (decodedNode node118) map003
        ⟨1, by decide⟩ edgeCoordinates133_001
        (hMaps ⟨3, by decide⟩) edge133_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node133) (decodedNode node118) map047
        ⟨2, by decide⟩ edgeCoordinates133_002
        (hMaps ⟨47, by decide⟩) edge133_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node133) (decodedNode node012) map000
        ⟨3, by decide⟩ edgeCoordinates133_003
        (hMaps ⟨0, by decide⟩) edge133_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node133) (decodedNode node012) map116
        ⟨4, by decide⟩ edgeCoordinates133_004
        (hMaps ⟨116, by decide⟩) edge133_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node133) (decodedNode node012) map178
        ⟨5, by decide⟩ edgeCoordinates133_005
        (hMaps ⟨178, by decide⟩) edge133_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node133) (decodedNode node012) map309
        ⟨6, by decide⟩ edgeCoordinates133_006
        (hMaps ⟨309, by decide⟩) edge133_006_valid⟩
  · decide
#print axioms node133_rule

theorem node134_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨134, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨134, by decide⟩
    (fun m : Fin 15 => actualChild node134 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node129) map000
        ⟨0, by decide⟩ edgeCoordinates134_000
        (hMaps ⟨0, by decide⟩) edge134_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node127) map000
        ⟨1, by decide⟩ edgeCoordinates134_001
        (hMaps ⟨0, by decide⟩) edge134_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node133) map000
        ⟨2, by decide⟩ edgeCoordinates134_002
        (hMaps ⟨0, by decide⟩) edge134_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node122) map000
        ⟨3, by decide⟩ edgeCoordinates134_003
        (hMaps ⟨0, by decide⟩) edge134_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node122) map006
        ⟨4, by decide⟩ edgeCoordinates134_004
        (hMaps ⟨6, by decide⟩) edge134_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node122) map013
        ⟨5, by decide⟩ edgeCoordinates134_005
        (hMaps ⟨13, by decide⟩) edge134_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node122) map003
        ⟨6, by decide⟩ edgeCoordinates134_006
        (hMaps ⟨3, by decide⟩) edge134_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node013) map000
        ⟨7, by decide⟩ edgeCoordinates134_007
        (hMaps ⟨0, by decide⟩) edge134_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node013) map116
        ⟨8, by decide⟩ edgeCoordinates134_008
        (hMaps ⟨116, by decide⟩) edge134_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node013) map026
        ⟨9, by decide⟩ edgeCoordinates134_009
        (hMaps ⟨26, by decide⟩) edge134_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node013) map294
        ⟨10, by decide⟩ edgeCoordinates134_010
        (hMaps ⟨294, by decide⟩) edge134_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node035) map310
        ⟨11, by decide⟩ edgeCoordinates134_011
        (hMaps ⟨310, by decide⟩) edge134_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node035) map216
        ⟨12, by decide⟩ edgeCoordinates134_012
        (hMaps ⟨216, by decide⟩) edge134_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node035) map311
        ⟨13, by decide⟩ edgeCoordinates134_013
        (hMaps ⟨311, by decide⟩) edge134_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node134) (decodedNode node035) map062
        ⟨14, by decide⟩ edgeCoordinates134_014
        (hMaps ⟨62, by decide⟩) edge134_014_valid⟩
  · decide
#print axioms node134_rule

theorem node135_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨135, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨135, by decide⟩
    (fun m : Fin 15 => actualChild node135 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node133) map000
        ⟨0, by decide⟩ edgeCoordinates135_000
        (hMaps ⟨0, by decide⟩) edge135_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node126) map301
        ⟨1, by decide⟩ edgeCoordinates135_001
        (hMaps ⟨301, by decide⟩) edge135_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node126) map004
        ⟨2, by decide⟩ edgeCoordinates135_002
        (hMaps ⟨4, by decide⟩) edge135_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node119) map003
        ⟨3, by decide⟩ edgeCoordinates135_003
        (hMaps ⟨3, by decide⟩) edge135_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node119) map305
        ⟨4, by decide⟩ edgeCoordinates135_004
        (hMaps ⟨305, by decide⟩) edge135_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node119) map047
        ⟨5, by decide⟩ edgeCoordinates135_005
        (hMaps ⟨47, by decide⟩) edge135_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node119) map015
        ⟨6, by decide⟩ edgeCoordinates135_006
        (hMaps ⟨15, by decide⟩) edge135_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node014) map000
        ⟨7, by decide⟩ edgeCoordinates135_007
        (hMaps ⟨0, by decide⟩) edge135_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node014) map290
        ⟨8, by decide⟩ edgeCoordinates135_008
        (hMaps ⟨290, by decide⟩) edge135_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node014) map291
        ⟨9, by decide⟩ edgeCoordinates135_009
        (hMaps ⟨291, by decide⟩) edge135_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node014) map292
        ⟨10, by decide⟩ edgeCoordinates135_010
        (hMaps ⟨292, by decide⟩) edge135_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node015) map312
        ⟨11, by decide⟩ edgeCoordinates135_011
        (hMaps ⟨312, by decide⟩) edge135_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node015) map230
        ⟨12, by decide⟩ edgeCoordinates135_012
        (hMaps ⟨230, by decide⟩) edge135_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node015) map313
        ⟨13, by decide⟩ edgeCoordinates135_013
        (hMaps ⟨313, by decide⟩) edge135_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node135) (decodedNode node015) map314
        ⟨14, by decide⟩ edgeCoordinates135_014
        (hMaps ⟨314, by decide⟩) edge135_014_valid⟩
  · decide
#print axioms node135_rule

theorem node136_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨136, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨136, by decide⟩
    (fun m : Fin 31 => actualChild node136 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node134) map000
        ⟨0, by decide⟩ edgeCoordinates136_000
        (hMaps ⟨0, by decide⟩) edge136_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node131) map000
        ⟨1, by decide⟩ edgeCoordinates136_001
        (hMaps ⟨0, by decide⟩) edge136_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node131) map050
        ⟨2, by decide⟩ edgeCoordinates136_002
        (hMaps ⟨50, by decide⟩) edge136_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node128) map000
        ⟨3, by decide⟩ edgeCoordinates136_003
        (hMaps ⟨0, by decide⟩) edge136_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node128) map107
        ⟨4, by decide⟩ edgeCoordinates136_004
        (hMaps ⟨107, by decide⟩) edge136_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node135) map178
        ⟨5, by decide⟩ edgeCoordinates136_005
        (hMaps ⟨178, by decide⟩) edge136_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node135) map000
        ⟨6, by decide⟩ edgeCoordinates136_006
        (hMaps ⟨0, by decide⟩) edge136_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node124) map000
        ⟨7, by decide⟩ edgeCoordinates136_007
        (hMaps ⟨0, by decide⟩) edge136_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node132) map315
        ⟨8, by decide⟩ edgeCoordinates136_008
        (hMaps ⟨315, by decide⟩) edge136_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node124) map006
        ⟨9, by decide⟩ edgeCoordinates136_009
        (hMaps ⟨6, by decide⟩) edge136_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node132) map316
        ⟨10, by decide⟩ edgeCoordinates136_010
        (hMaps ⟨316, by decide⟩) edge136_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node124) map317
        ⟨11, by decide⟩ edgeCoordinates136_011
        (hMaps ⟨317, by decide⟩) edge136_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node132) map025
        ⟨12, by decide⟩ edgeCoordinates136_012
        (hMaps ⟨25, by decide⟩) edge136_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node132) map000
        ⟨13, by decide⟩ edgeCoordinates136_013
        (hMaps ⟨0, by decide⟩) edge136_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node124) map003
        ⟨14, by decide⟩ edgeCoordinates136_014
        (hMaps ⟨3, by decide⟩) edge136_014_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node017) map000
        ⟨15, by decide⟩ edgeCoordinates136_015
        (hMaps ⟨0, by decide⟩) edge136_015_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node017) map290
        ⟨16, by decide⟩ edgeCoordinates136_016
        (hMaps ⟨290, by decide⟩) edge136_016_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node017) map291
        ⟨17, by decide⟩ edgeCoordinates136_017
        (hMaps ⟨291, by decide⟩) edge136_017_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node017) map292
        ⟨18, by decide⟩ edgeCoordinates136_018
        (hMaps ⟨292, by decide⟩) edge136_018_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node049) map064
        ⟨19, by decide⟩ edgeCoordinates136_019
        (hMaps ⟨64, by decide⟩) edge136_019_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node049) map318
        ⟨20, by decide⟩ edgeCoordinates136_020
        (hMaps ⟨318, by decide⟩) edge136_020_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node049) map319
        ⟨21, by decide⟩ edgeCoordinates136_021
        (hMaps ⟨319, by decide⟩) edge136_021_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node049) map320
        ⟨22, by decide⟩ edgeCoordinates136_022
        (hMaps ⟨320, by decide⟩) edge136_022_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node038) map321
        ⟨23, by decide⟩ edgeCoordinates136_023
        (hMaps ⟨321, by decide⟩) edge136_023_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node038) map322
        ⟨24, by decide⟩ edgeCoordinates136_024
        (hMaps ⟨322, by decide⟩) edge136_024_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node038) map216
        ⟨25, by decide⟩ edgeCoordinates136_025
        (hMaps ⟨216, by decide⟩) edge136_025_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node038) map323
        ⟨26, by decide⟩ edgeCoordinates136_026
        (hMaps ⟨323, by decide⟩) edge136_026_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node038) map018
        ⟨27, by decide⟩ edgeCoordinates136_027
        (hMaps ⟨18, by decide⟩) edge136_027_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node038) map324
        ⟨28, by decide⟩ edgeCoordinates136_028
        (hMaps ⟨324, by decide⟩) edge136_028_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node038) map062
        ⟨29, by decide⟩ edgeCoordinates136_029
        (hMaps ⟨62, by decide⟩) edge136_029_valid⟩
    · exact ⟨coverOfEquations (decodedNode node136) (decodedNode node038) map299
        ⟨30, by decide⟩ edgeCoordinates136_030
        (hMaps ⟨299, by decide⟩) edge136_030_valid⟩
  · decide
#print axioms node136_rule

theorem node137_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨137, by decide⟩ := by
  exact NodeRule.leaf leaf137_proven
#print axioms node137_rule

theorem node138_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨138, by decide⟩ := by
  apply numeric_injectivity_rule_of_nonempty actualNodes ⟨138, by decide⟩
    (clippedCoordinates 3 4) (by decide) (by decide)
    (fun m : Fin 7 => actualChild node138 (m.val - 3))
  · decide
  · intro m hm
    fin_cases m
    · have hx : dot (positiveCovector 3 ⟨0, by decide⟩).val (clippedCoordinates 3 4) ≠ 1 := by decide
      exact (hx hm).elim
    · have hx : dot (positiveCovector 3 ⟨1, by decide⟩).val (clippedCoordinates 3 4) ≠ 1 := by decide
      exact (hx hm).elim
    · have hx : dot (positiveCovector 3 ⟨2, by decide⟩).val (clippedCoordinates 3 4) ≠ 1 := by decide
      exact (hx hm).elim
    · exact ⟨coverOfEquations (decodedNode node138) (decodedNode node018) map000
        ⟨3, by decide⟩ edgeCoordinates138_000
        (hMaps ⟨0, by decide⟩) edge138_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node138) (decodedNode node018) map290
        ⟨4, by decide⟩ edgeCoordinates138_001
        (hMaps ⟨290, by decide⟩) edge138_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node138) (decodedNode node023) map130
        ⟨5, by decide⟩ edgeCoordinates138_002
        (hMaps ⟨130, by decide⟩) edge138_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node138) (decodedNode node023) map021
        ⟨6, by decide⟩ edgeCoordinates138_003
        (hMaps ⟨21, by decide⟩) edge138_003_valid⟩
  · decide
#print axioms node138_rule

theorem node139_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨139, by decide⟩ := by
  apply numeric_injectivity_rule_of_nonempty actualNodes ⟨139, by decide⟩
    (clippedCoordinates 3 4) (by decide) (by decide)
    (fun m : Fin 7 => actualChild node139 (m.val - 3))
  · decide
  · intro m hm
    fin_cases m
    · have hx : dot (positiveCovector 3 ⟨0, by decide⟩).val (clippedCoordinates 3 4) ≠ 1 := by decide
      exact (hx hm).elim
    · have hx : dot (positiveCovector 3 ⟨1, by decide⟩).val (clippedCoordinates 3 4) ≠ 1 := by decide
      exact (hx hm).elim
    · have hx : dot (positiveCovector 3 ⟨2, by decide⟩).val (clippedCoordinates 3 4) ≠ 1 := by decide
      exact (hx hm).elim
    · exact ⟨coverOfEquations (decodedNode node139) (decodedNode node019) map000
        ⟨3, by decide⟩ edgeCoordinates139_000
        (hMaps ⟨0, by decide⟩) edge139_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node139) (decodedNode node019) map116
        ⟨4, by decide⟩ edgeCoordinates139_001
        (hMaps ⟨116, by decide⟩) edge139_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node139) (decodedNode node019) map272
        ⟨5, by decide⟩ edgeCoordinates139_002
        (hMaps ⟨272, by decide⟩) edge139_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node139) (decodedNode node019) map151
        ⟨6, by decide⟩ edgeCoordinates139_003
        (hMaps ⟨151, by decide⟩) edge139_003_valid⟩
  · decide
#print axioms node139_rule

theorem node140_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨140, by decide⟩ := by
  apply numeric_injectivity_rule_of_nonempty actualNodes ⟨140, by decide⟩
    (clippedCoordinates 3 4) (by decide) (by decide)
    (fun m : Fin 7 => actualChild node140 (m.val - 3))
  · decide
  · intro m hm
    fin_cases m
    · have hx : dot (positiveCovector 3 ⟨0, by decide⟩).val (clippedCoordinates 3 4) ≠ 1 := by decide
      exact (hx hm).elim
    · have hx : dot (positiveCovector 3 ⟨1, by decide⟩).val (clippedCoordinates 3 4) ≠ 1 := by decide
      exact (hx hm).elim
    · have hx : dot (positiveCovector 3 ⟨2, by decide⟩).val (clippedCoordinates 3 4) ≠ 1 := by decide
      exact (hx hm).elim
    · exact ⟨coverOfEquations (decodedNode node140) (decodedNode node020) map000
        ⟨3, by decide⟩ edgeCoordinates140_000
        (hMaps ⟨0, by decide⟩) edge140_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node140) (decodedNode node020) map290
        ⟨4, by decide⟩ edgeCoordinates140_001
        (hMaps ⟨290, by decide⟩) edge140_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node140) (decodedNode node020) map325
        ⟨5, by decide⟩ edgeCoordinates140_002
        (hMaps ⟨325, by decide⟩) edge140_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node140) (decodedNode node020) map295
        ⟨6, by decide⟩ edgeCoordinates140_003
        (hMaps ⟨295, by decide⟩) edge140_003_valid⟩
  · decide
#print axioms node140_rule

theorem node141_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨141, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨141, by decide⟩
    (fun m : Fin 15 => actualChild node141 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node139) map000
        ⟨0, by decide⟩ edgeCoordinates141_000
        (hMaps ⟨0, by decide⟩) edge141_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node138) map000
        ⟨1, by decide⟩ edgeCoordinates141_001
        (hMaps ⟨0, by decide⟩) edge141_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node140) map000
        ⟨2, by decide⟩ edgeCoordinates141_002
        (hMaps ⟨0, by decide⟩) edge141_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node119) map000
        ⟨3, by decide⟩ edgeCoordinates141_003
        (hMaps ⟨0, by decide⟩) edge141_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node119) map026
        ⟨4, by decide⟩ edgeCoordinates141_004
        (hMaps ⟨26, by decide⟩) edge141_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node119) map027
        ⟨5, by decide⟩ edgeCoordinates141_005
        (hMaps ⟨27, by decide⟩) edge141_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node119) map028
        ⟨6, by decide⟩ edgeCoordinates141_006
        (hMaps ⟨28, by decide⟩) edge141_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node021) map000
        ⟨7, by decide⟩ edgeCoordinates141_007
        (hMaps ⟨0, by decide⟩) edge141_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node021) map290
        ⟨8, by decide⟩ edgeCoordinates141_008
        (hMaps ⟨290, by decide⟩) edge141_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node021) map291
        ⟨9, by decide⟩ edgeCoordinates141_009
        (hMaps ⟨291, by decide⟩) edge141_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node021) map292
        ⟨10, by decide⟩ edgeCoordinates141_010
        (hMaps ⟨292, by decide⟩) edge141_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node026) map326
        ⟨11, by decide⟩ edgeCoordinates141_011
        (hMaps ⟨326, by decide⟩) edge141_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node026) map295
        ⟨12, by decide⟩ edgeCoordinates141_012
        (hMaps ⟨295, by decide⟩) edge141_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node026) map261
        ⟨13, by decide⟩ edgeCoordinates141_013
        (hMaps ⟨261, by decide⟩) edge141_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node141) (decodedNode node026) map327
        ⟨14, by decide⟩ edgeCoordinates141_014
        (hMaps ⟨327, by decide⟩) edge141_014_valid⟩
  · decide
#print axioms node141_rule

theorem node142_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨142, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨142, by decide⟩
    (fun m : Fin 7 => actualChild node142 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node142) (decodedNode node137) map000
        ⟨0, by decide⟩ edgeCoordinates142_000
        (hMaps ⟨0, by decide⟩) edge142_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node142) (decodedNode node120) map000
        ⟨1, by decide⟩ edgeCoordinates142_001
        (hMaps ⟨0, by decide⟩) edge142_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node142) (decodedNode node120) map021
        ⟨2, by decide⟩ edgeCoordinates142_002
        (hMaps ⟨21, by decide⟩) edge142_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node142) (decodedNode node022) map000
        ⟨3, by decide⟩ edgeCoordinates142_003
        (hMaps ⟨0, by decide⟩) edge142_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node142) (decodedNode node022) map039
        ⟨4, by decide⟩ edgeCoordinates142_004
        (hMaps ⟨39, by decide⟩) edge142_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node142) (decodedNode node022) map130
        ⟨5, by decide⟩ edgeCoordinates142_005
        (hMaps ⟨130, by decide⟩) edge142_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node142) (decodedNode node022) map021
        ⟨6, by decide⟩ edgeCoordinates142_006
        (hMaps ⟨21, by decide⟩) edge142_006_valid⟩
  · decide
#print axioms node142_rule

theorem node143_rule (hMaps : ∀ j : Fin 441, IsotopyPreserved (getMap j.val)) :
    NodeRule actualNodes ⟨143, by decide⟩ := by
  apply numeric_average_rule_of_nonempty actualNodes ⟨143, by decide⟩
    (fun m : Fin 15 => actualChild node143 m.val)
  · decide
  · intro m
    fin_cases m
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node142) map000
        ⟨0, by decide⟩ edgeCoordinates143_000
        (hMaps ⟨0, by decide⟩) edge143_000_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node138) map000
        ⟨1, by decide⟩ edgeCoordinates143_001
        (hMaps ⟨0, by decide⟩) edge143_001_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node138) map021
        ⟨2, by decide⟩ edgeCoordinates143_002
        (hMaps ⟨21, by decide⟩) edge143_002_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node121) map000
        ⟨3, by decide⟩ edgeCoordinates143_003
        (hMaps ⟨0, by decide⟩) edge143_003_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node121) map039
        ⟨4, by decide⟩ edgeCoordinates143_004
        (hMaps ⟨39, by decide⟩) edge143_004_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node121) map002
        ⟨5, by decide⟩ edgeCoordinates143_005
        (hMaps ⟨2, by decide⟩) edge143_005_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node121) map021
        ⟨6, by decide⟩ edgeCoordinates143_006
        (hMaps ⟨21, by decide⟩) edge143_006_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node024) map000
        ⟨7, by decide⟩ edgeCoordinates143_007
        (hMaps ⟨0, by decide⟩) edge143_007_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node024) map290
        ⟨8, by decide⟩ edgeCoordinates143_008
        (hMaps ⟨290, by decide⟩) edge143_008_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node024) map039
        ⟨9, by decide⟩ edgeCoordinates143_009
        (hMaps ⟨39, by decide⟩) edge143_009_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node024) map328
        ⟨10, by decide⟩ edgeCoordinates143_010
        (hMaps ⟨328, by decide⟩) edge143_010_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node024) map130
        ⟨11, by decide⟩ edgeCoordinates143_011
        (hMaps ⟨130, by decide⟩) edge143_011_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node024) map029
        ⟨12, by decide⟩ edgeCoordinates143_012
        (hMaps ⟨29, by decide⟩) edge143_012_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node024) map329
        ⟨13, by decide⟩ edgeCoordinates143_013
        (hMaps ⟨329, by decide⟩) edge143_013_valid⟩
    · exact ⟨coverOfEquations (decodedNode node143) (decodedNode node024) map021
        ⟨14, by decide⟩ edgeCoordinates143_014
        (hMaps ⟨21, by decide⟩) edge143_014_valid⟩
  · decide
#print axioms node143_rule

end
end TanukiT72.InternalRank16
