import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck0
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck1
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck2
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck3
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck4
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck5
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck6
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck7
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck8
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck9
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck10
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck11
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck12
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck13
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck14
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck15
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck16
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck17
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck18
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck19
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck20
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck21
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck22
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck23
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck24
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck25
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck26
import sl3_F_2.semisimple_minimal12_six_completion_query18.PairCheck27

namespace Sl3Rank.Sl3.Sem12CompletionCover
open Matrix Finset Bits PC Sem12Point5 Sem12RemainderActual Sem12RemainderDomains Sem12NineRemainderDomains
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem pair_cover (i : Fin 28) : CoupledCover i (pairContexts i) := by
  fin_cases i
  exact pair_0_cover
  exact pair_1_cover
  exact pair_2_cover
  exact pair_3_cover
  exact pair_4_cover
  exact pair_5_cover
  exact pair_6_cover
  exact pair_7_cover
  exact pair_8_cover
  exact pair_9_cover
  exact pair_10_cover
  exact pair_11_cover
  exact pair_12_cover
  exact pair_13_cover
  exact pair_14_cover
  exact pair_15_cover
  exact pair_16_cover
  exact pair_17_cover
  exact pair_18_cover
  exact pair_19_cover
  exact pair_20_cover
  exact pair_21_cover
  exact pair_22_cover
  exact pair_23_cover
  exact pair_24_cover
  exact pair_25_cover
  exact pair_26_cover
  exact pair_27_cover

theorem pair_membership (i : Fin 28) : CoupledMembership i (pairContexts i) := by
  fin_cases i
  exact pair_0_membership
  exact pair_1_membership
  exact pair_2_membership
  exact pair_3_membership
  exact pair_4_membership
  exact pair_5_membership
  exact pair_6_membership
  exact pair_7_membership
  exact pair_8_membership
  exact pair_9_membership
  exact pair_10_membership
  exact pair_11_membership
  exact pair_12_membership
  exact pair_13_membership
  exact pair_14_membership
  exact pair_15_membership
  exact pair_16_membership
  exact pair_17_membership
  exact pair_18_membership
  exact pair_19_membership
  exact pair_20_membership
  exact pair_21_membership
  exact pair_22_membership
  exact pair_23_membership
  exact pair_24_membership
  exact pair_25_membership
  exact pair_26_membership
  exact pair_27_membership

theorem pair_geometry (i : Fin 28) : ∀ p : Fin 27,rankRows 8 (pairContexts i p).activeBasis5=5 ∧ (pairContexts i p).line≠0 := by
  fin_cases i
  exact pair_0_geometry
  exact pair_1_geometry
  exact pair_2_geometry
  exact pair_3_geometry
  exact pair_4_geometry
  exact pair_5_geometry
  exact pair_6_geometry
  exact pair_7_geometry
  exact pair_8_geometry
  exact pair_9_geometry
  exact pair_10_geometry
  exact pair_11_geometry
  exact pair_12_geometry
  exact pair_13_geometry
  exact pair_14_geometry
  exact pair_15_geometry
  exact pair_16_geometry
  exact pair_17_geometry
  exact pair_18_geometry
  exact pair_19_geometry
  exact pair_20_geometry
  exact pair_21_geometry
  exact pair_22_geometry
  exact pair_23_geometry
  exact pair_24_geometry
  exact pair_25_geometry
  exact pair_26_geometry
  exact pair_27_geometry

theorem pair_Wbasis (i : Fin 28) : ∀ j : Fin 4,kernel8 (semContexts i).x ((imageContexts i).Wbasis.getD j.val 0)=true := by
  fin_cases i
  exact pair_0_Wbasis
  exact pair_1_Wbasis
  exact pair_2_Wbasis
  exact pair_3_Wbasis
  exact pair_4_Wbasis
  exact pair_5_Wbasis
  exact pair_6_Wbasis
  exact pair_7_Wbasis
  exact pair_8_Wbasis
  exact pair_9_Wbasis
  exact pair_10_Wbasis
  exact pair_11_Wbasis
  exact pair_12_Wbasis
  exact pair_13_Wbasis
  exact pair_14_Wbasis
  exact pair_15_Wbasis
  exact pair_16_Wbasis
  exact pair_17_Wbasis
  exact pair_18_Wbasis
  exact pair_19_Wbasis
  exact pair_20_Wbasis
  exact pair_21_Wbasis
  exact pair_22_Wbasis
  exact pair_23_Wbasis
  exact pair_24_Wbasis
  exact pair_25_Wbasis
  exact pair_26_Wbasis
  exact pair_27_Wbasis

theorem pair_basisProfiles (i : Fin 28) : ∀ p : Fin 27,∀ j : Fin 5,fullProfile i ((pairContexts i p).activeBasis5.getD j.val 0)=
    if j.val=4 then (pairContexts i p).line else 0 := by
  fin_cases i
  exact pair_0_basisProfiles
  exact pair_1_basisProfiles
  exact pair_2_basisProfiles
  exact pair_3_basisProfiles
  exact pair_4_basisProfiles
  exact pair_5_basisProfiles
  exact pair_6_basisProfiles
  exact pair_7_basisProfiles
  exact pair_8_basisProfiles
  exact pair_9_basisProfiles
  exact pair_10_basisProfiles
  exact pair_11_basisProfiles
  exact pair_12_basisProfiles
  exact pair_13_basisProfiles
  exact pair_14_basisProfiles
  exact pair_15_basisProfiles
  exact pair_16_basisProfiles
  exact pair_17_basisProfiles
  exact pair_18_basisProfiles
  exact pair_19_basisProfiles
  exact pair_20_basisProfiles
  exact pair_21_basisProfiles
  exact pair_22_basisProfiles
  exact pair_23_basisProfiles
  exact pair_24_basisProfiles
  exact pair_25_basisProfiles
  exact pair_26_basisProfiles
  exact pair_27_basisProfiles

theorem pair_zeroProfile (i : Fin 28) : ∀ a : Fin 256,fullProfile i a.val=0 →
    ∀ j : Fin 16,bitDot a.val ((semContexts i).codes j)=false := by
  fin_cases i
  exact pair_0_zeroProfile
  exact pair_1_zeroProfile
  exact pair_2_zeroProfile
  exact pair_3_zeroProfile
  exact pair_4_zeroProfile
  exact pair_5_zeroProfile
  exact pair_6_zeroProfile
  exact pair_7_zeroProfile
  exact pair_8_zeroProfile
  exact pair_9_zeroProfile
  exact pair_10_zeroProfile
  exact pair_11_zeroProfile
  exact pair_12_zeroProfile
  exact pair_13_zeroProfile
  exact pair_14_zeroProfile
  exact pair_15_zeroProfile
  exact pair_16_zeroProfile
  exact pair_17_zeroProfile
  exact pair_18_zeroProfile
  exact pair_19_zeroProfile
  exact pair_20_zeroProfile
  exact pair_21_zeroProfile
  exact pair_22_zeroProfile
  exact pair_23_zeroProfile
  exact pair_24_zeroProfile
  exact pair_25_zeroProfile
  exact pair_26_zeroProfile
  exact pair_27_zeroProfile

theorem pair_distinct (i : Fin 28) : ∀ p q : Fin 27,p≠q →
    (pairContexts i p).line≠(pairContexts i q).line ∨ (pairContexts i p).domain≠(pairContexts i q).domain := by
  fin_cases i
  exact pair_0_distinct
  exact pair_1_distinct
  exact pair_2_distinct
  exact pair_3_distinct
  exact pair_4_distinct
  exact pair_5_distinct
  exact pair_6_distinct
  exact pair_7_distinct
  exact pair_8_distinct
  exact pair_9_distinct
  exact pair_10_distinct
  exact pair_11_distinct
  exact pair_12_distinct
  exact pair_13_distinct
  exact pair_14_distinct
  exact pair_15_distinct
  exact pair_16_distinct
  exact pair_17_distinct
  exact pair_18_distinct
  exact pair_19_distinct
  exact pair_20_distinct
  exact pair_21_distinct
  exact pair_22_distinct
  exact pair_23_distinct
  exact pair_24_distinct
  exact pair_25_distinct
  exact pair_26_distinct
  exact pair_27_distinct

end Sl3Rank.Sl3.Sem12CompletionCover
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.pair_cover
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.pair_membership
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.pair_geometry
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.pair_Wbasis
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.pair_basisProfiles
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.pair_zeroProfile
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.pair_distinct
