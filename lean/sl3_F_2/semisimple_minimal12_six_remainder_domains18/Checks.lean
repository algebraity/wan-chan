import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check0
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check1
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check2
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check3
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check4
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check5
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check6
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check7
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check8
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check9
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check10
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check11
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check12
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check13
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check14
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check15
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check16
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check17
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check18
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check19
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check20
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check21
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check22
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check23
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check24
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check25
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check26
import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Check27

namespace Sl3Rank.Sl3.Sem12RemainderDomains
open Matrix Finset Bits PC Sem12Point5 Sem12RemainderActual
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem image_cover (i : Fin 28) : (imageContexts i).cover i := by
  fin_cases i
  exact image_0_cover
  exact image_1_cover
  exact image_2_cover
  exact image_3_cover
  exact image_4_cover
  exact image_5_cover
  exact image_6_cover
  exact image_7_cover
  exact image_8_cover
  exact image_9_cover
  exact image_10_cover
  exact image_11_cover
  exact image_12_cover
  exact image_13_cover
  exact image_14_cover
  exact image_15_cover
  exact image_16_cover
  exact image_17_cover
  exact image_18_cover
  exact image_19_cover
  exact image_20_cover
  exact image_21_cover
  exact image_22_cover
  exact image_23_cover
  exact image_24_cover
  exact image_25_cover
  exact image_26_cover
  exact image_27_cover

theorem image_geometry (i : Fin 28) : (imageContexts i).geometry (semContexts i).x := by
  fin_cases i
  exact image_0_geometry
  exact image_1_geometry
  exact image_2_geometry
  exact image_3_geometry
  exact image_4_geometry
  exact image_5_geometry
  exact image_6_geometry
  exact image_7_geometry
  exact image_8_geometry
  exact image_9_geometry
  exact image_10_geometry
  exact image_11_geometry
  exact image_12_geometry
  exact image_13_geometry
  exact image_14_geometry
  exact image_15_geometry
  exact image_16_geometry
  exact image_17_geometry
  exact image_18_geometry
  exact image_19_geometry
  exact image_20_geometry
  exact image_21_geometry
  exact image_22_geometry
  exact image_23_geometry
  exact image_24_geometry
  exact image_25_geometry
  exact image_26_geometry
  exact image_27_geometry

theorem image_full (i : Fin 28) : ∀ j l : Fin 16,reduce (echelon 8 (imageContexts i).basis3)
    (packedOutput ((semContexts i).codes j) ((semContexts i).codes l))=0 := by
  fin_cases i
  exact image_0_full
  exact image_1_full
  exact image_2_full
  exact image_3_full
  exact image_4_full
  exact image_5_full
  exact image_6_full
  exact image_7_full
  exact image_8_full
  exact image_9_full
  exact image_10_full
  exact image_11_full
  exact image_12_full
  exact image_13_full
  exact image_14_full
  exact image_15_full
  exact image_16_full
  exact image_17_full
  exact image_18_full
  exact image_19_full
  exact image_20_full
  exact image_21_full
  exact image_22_full
  exact image_23_full
  exact image_24_full
  exact image_25_full
  exact image_26_full
  exact image_27_full

theorem image_rank (i : Fin 28) : rankRows 8 (imageContexts i).basis3=3 := by
  fin_cases i
  exact image_0_rank
  exact image_1_rank
  exact image_2_rank
  exact image_3_rank
  exact image_4_rank
  exact image_5_rank
  exact image_6_rank
  exact image_7_rank
  exact image_8_rank
  exact image_9_rank
  exact image_10_rank
  exact image_11_rank
  exact image_12_rank
  exact image_13_rank
  exact image_14_rank
  exact image_15_rank
  exact image_16_rank
  exact image_17_rank
  exact image_18_rank
  exact image_19_rank
  exact image_20_rank
  exact image_21_rank
  exact image_22_rank
  exact image_23_rank
  exact image_24_rank
  exact image_25_rank
  exact image_26_rank
  exact image_27_rank

theorem image_common (i : Fin 28) : ∀ a : Fin 256,kernel8 (semContexts i).x a.val=true →
    (∀ d∈(imageContexts i).basis3,bitDot d a.val=false) → a.val=0 ∨ a.val=(semContexts i).x := by
  fin_cases i
  exact image_0_common
  exact image_1_common
  exact image_2_common
  exact image_3_common
  exact image_4_common
  exact image_5_common
  exact image_6_common
  exact image_7_common
  exact image_8_common
  exact image_9_common
  exact image_10_common
  exact image_11_common
  exact image_12_common
  exact image_13_common
  exact image_14_common
  exact image_15_common
  exact image_16_common
  exact image_17_common
  exact image_18_common
  exact image_19_common
  exact image_20_common
  exact image_21_common
  exact image_22_common
  exact image_23_common
  exact image_24_common
  exact image_25_common
  exact image_26_common
  exact image_27_common

end Sl3Rank.Sl3.Sem12RemainderDomains
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.image_cover
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.image_geometry
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.image_full
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.image_rank
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.image_common
