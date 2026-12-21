import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check0
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check1
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check2
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check3
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check4
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check5
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check6
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check7
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check8
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check9
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check10
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check11
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check12
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check13
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check14
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check15
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check16
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check17
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check18
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check19
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check20
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check21
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check22
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check23
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check24
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check25
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check26
import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Check27

namespace Sl3Rank.Sl3.Sem12RemainderActual
open Matrix Finset Bits PC Sem12Point5
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem actual_witness_cover (i : Fin 28) : ∀ a : Fin 256,bitDot a.val (semContexts i).x=false →
    (∃ j : Fin 16,bitDot a.val ((semContexts i).codes j)=true) →
    ∃ t : Fin 7,(actualTriples i t).eligible a.val := by
  fin_cases i
  exact actual_witness_0_cover
  exact actual_witness_1_cover
  exact actual_witness_2_cover
  exact actual_witness_3_cover
  exact actual_witness_4_cover
  exact actual_witness_5_cover
  exact actual_witness_6_cover
  exact actual_witness_7_cover
  exact actual_witness_8_cover
  exact actual_witness_9_cover
  exact actual_witness_10_cover
  exact actual_witness_11_cover
  exact actual_witness_12_cover
  exact actual_witness_13_cover
  exact actual_witness_14_cover
  exact actual_witness_15_cover
  exact actual_witness_16_cover
  exact actual_witness_17_cover
  exact actual_witness_18_cover
  exact actual_witness_19_cover
  exact actual_witness_20_cover
  exact actual_witness_21_cover
  exact actual_witness_22_cover
  exact actual_witness_23_cover
  exact actual_witness_24_cover
  exact actual_witness_25_cover
  exact actual_witness_26_cover
  exact actual_witness_27_cover

theorem actual_witness_positive (i : Fin 28) : ∀ t : Fin 7,(actualTriples i t).positive (semContexts i).x := by
  fin_cases i
  exact actual_witness_0_positive
  exact actual_witness_1_positive
  exact actual_witness_2_positive
  exact actual_witness_3_positive
  exact actual_witness_4_positive
  exact actual_witness_5_positive
  exact actual_witness_6_positive
  exact actual_witness_7_positive
  exact actual_witness_8_positive
  exact actual_witness_9_positive
  exact actual_witness_10_positive
  exact actual_witness_11_positive
  exact actual_witness_12_positive
  exact actual_witness_13_positive
  exact actual_witness_14_positive
  exact actual_witness_15_positive
  exact actual_witness_16_positive
  exact actual_witness_17_positive
  exact actual_witness_18_positive
  exact actual_witness_19_positive
  exact actual_witness_20_positive
  exact actual_witness_21_positive
  exact actual_witness_22_positive
  exact actual_witness_23_positive
  exact actual_witness_24_positive
  exact actual_witness_25_positive
  exact actual_witness_26_positive
  exact actual_witness_27_positive

end Sl3Rank.Sl3.Sem12RemainderActual
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.actual_witness_cover
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.actual_witness_positive
