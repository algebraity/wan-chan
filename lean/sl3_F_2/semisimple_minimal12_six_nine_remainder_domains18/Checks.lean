import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check0
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check1
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check2
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check3
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check4
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check5
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check6
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check7
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check8
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check9
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check10
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check11
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check12
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check13
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check14
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check15
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check16
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check17
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check18
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check19
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check20
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check21
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check22
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check23
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check24
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check25
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check26
import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Check27

namespace Sl3Rank.Sl3.Sem12NineRemainderDomains
open Matrix Finset Bits PC Sem12Point5 Sem12RemainderDomains
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem nine_cover (i : Fin 28) : NineCover i (nineContexts i) := by
  fin_cases i
  exact nine_0_cover
  exact nine_1_cover
  exact nine_2_cover
  exact nine_3_cover
  exact nine_4_cover
  exact nine_5_cover
  exact nine_6_cover
  exact nine_7_cover
  exact nine_8_cover
  exact nine_9_cover
  exact nine_10_cover
  exact nine_11_cover
  exact nine_12_cover
  exact nine_13_cover
  exact nine_14_cover
  exact nine_15_cover
  exact nine_16_cover
  exact nine_17_cover
  exact nine_18_cover
  exact nine_19_cover
  exact nine_20_cover
  exact nine_21_cover
  exact nine_22_cover
  exact nine_23_cover
  exact nine_24_cover
  exact nine_25_cover
  exact nine_26_cover
  exact nine_27_cover

theorem nine_geometry (i : Fin 28) : NineGeometry i (nineContexts i) := by
  fin_cases i
  exact nine_0_geometry
  exact nine_1_geometry
  exact nine_2_geometry
  exact nine_3_geometry
  exact nine_4_geometry
  exact nine_5_geometry
  exact nine_6_geometry
  exact nine_7_geometry
  exact nine_8_geometry
  exact nine_9_geometry
  exact nine_10_geometry
  exact nine_11_geometry
  exact nine_12_geometry
  exact nine_13_geometry
  exact nine_14_geometry
  exact nine_15_geometry
  exact nine_16_geometry
  exact nine_17_geometry
  exact nine_18_geometry
  exact nine_19_geometry
  exact nine_20_geometry
  exact nine_21_geometry
  exact nine_22_geometry
  exact nine_23_geometry
  exact nine_24_geometry
  exact nine_25_geometry
  exact nine_26_geometry
  exact nine_27_geometry

theorem nine_points (i : Fin 28) : ∀ k : Fin 9,(nineContexts i k).y<256 ∧ (nineContexts i k).y≠0 ∧
    (nineContexts i k).y≠(semContexts i).x ∧ kernel8 (semContexts i).x (nineContexts i k).y=true ∧
    rankRows 8 (List.ofFn (contrRows (nineContexts i k).y))=4 := by
  fin_cases i
  exact nine_0_points
  exact nine_1_points
  exact nine_2_points
  exact nine_3_points
  exact nine_4_points
  exact nine_5_points
  exact nine_6_points
  exact nine_7_points
  exact nine_8_points
  exact nine_9_points
  exact nine_10_points
  exact nine_11_points
  exact nine_12_points
  exact nine_13_points
  exact nine_14_points
  exact nine_15_points
  exact nine_16_points
  exact nine_17_points
  exact nine_18_points
  exact nine_19_points
  exact nine_20_points
  exact nine_21_points
  exact nine_22_points
  exact nine_23_points
  exact nine_24_points
  exact nine_25_points
  exact nine_26_points
  exact nine_27_points

theorem nine_distinct (i : Fin 28) : ∀ k l : Fin 9,k≠l →
    5<rankRows 8 ((nineContexts i k).basis5++(nineContexts i l).basis5) := by
  fin_cases i
  exact nine_0_distinct
  exact nine_1_distinct
  exact nine_2_distinct
  exact nine_3_distinct
  exact nine_4_distinct
  exact nine_5_distinct
  exact nine_6_distinct
  exact nine_7_distinct
  exact nine_8_distinct
  exact nine_9_distinct
  exact nine_10_distinct
  exact nine_11_distinct
  exact nine_12_distinct
  exact nine_13_distinct
  exact nine_14_distinct
  exact nine_15_distinct
  exact nine_16_distinct
  exact nine_17_distinct
  exact nine_18_distinct
  exact nine_19_distinct
  exact nine_20_distinct
  exact nine_21_distinct
  exact nine_22_distinct
  exact nine_23_distinct
  exact nine_24_distinct
  exact nine_25_distinct
  exact nine_26_distinct
  exact nine_27_distinct

end Sl3Rank.Sl3.Sem12NineRemainderDomains
#print axioms Sl3Rank.Sl3.Sem12NineRemainderDomains.nine_cover
#print axioms Sl3Rank.Sl3.Sem12NineRemainderDomains.nine_geometry
#print axioms Sl3Rank.Sl3.Sem12NineRemainderDomains.nine_points
#print axioms Sl3Rank.Sl3.Sem12NineRemainderDomains.nine_distinct
