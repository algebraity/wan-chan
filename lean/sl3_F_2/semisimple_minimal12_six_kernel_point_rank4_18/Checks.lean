import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check0
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check1
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check2
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check3
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check4
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check5
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check6
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check7
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check8
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check9
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check10
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check11
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check12
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check13
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check14
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check15
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check16
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check17
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check18
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check19
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check20
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check21
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check22
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check23
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check24
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check25
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check26
import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Check27

namespace Sl3Rank.Sl3.Sem12KernelPoint
open Bits PC Sem12Point5 CommonPlanes
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
theorem regular_contexts_ready (i : Fin 28) (j : Fin 5) : (regularContexts i j).ready=true := by
  fin_cases i
  exact regular_context_0_ready j
  exact regular_context_1_ready j
  exact regular_context_2_ready j
  exact regular_context_3_ready j
  exact regular_context_4_ready j
  exact regular_context_5_ready j
  exact regular_context_6_ready j
  exact regular_context_7_ready j
  exact regular_context_8_ready j
  exact regular_context_9_ready j
  exact regular_context_10_ready j
  exact regular_context_11_ready j
  exact regular_context_12_ready j
  exact regular_context_13_ready j
  exact regular_context_14_ready j
  exact regular_context_15_ready j
  exact regular_context_16_ready j
  exact regular_context_17_ready j
  exact regular_context_18_ready j
  exact regular_context_19_ready j
  exact regular_context_20_ready j
  exact regular_context_21_ready j
  exact regular_context_22_ready j
  exact regular_context_23_ready j
  exact regular_context_24_ready j
  exact regular_context_25_ready j
  exact regular_context_26_ready j
  exact regular_context_27_ready j

theorem regular_contexts_cover (i : Fin 28) (y : Fin 256) (hy0 : y.val≠0) (hyr : y.val∉rank4)
    (hyW : kernel8 (semContexts i).x y.val=true) : ∃ j : Fin 5,y.val∈(regularContexts i j).regular := by
  fin_cases i
  exact regular_context_0_cover y hy0 hyr hyW
  exact regular_context_1_cover y hy0 hyr hyW
  exact regular_context_2_cover y hy0 hyr hyW
  exact regular_context_3_cover y hy0 hyr hyW
  exact regular_context_4_cover y hy0 hyr hyW
  exact regular_context_5_cover y hy0 hyr hyW
  exact regular_context_6_cover y hy0 hyr hyW
  exact regular_context_7_cover y hy0 hyr hyW
  exact regular_context_8_cover y hy0 hyr hyW
  exact regular_context_9_cover y hy0 hyr hyW
  exact regular_context_10_cover y hy0 hyr hyW
  exact regular_context_11_cover y hy0 hyr hyW
  exact regular_context_12_cover y hy0 hyr hyW
  exact regular_context_13_cover y hy0 hyr hyW
  exact regular_context_14_cover y hy0 hyr hyW
  exact regular_context_15_cover y hy0 hyr hyW
  exact regular_context_16_cover y hy0 hyr hyW
  exact regular_context_17_cover y hy0 hyr hyW
  exact regular_context_18_cover y hy0 hyr hyW
  exact regular_context_19_cover y hy0 hyr hyW
  exact regular_context_20_cover y hy0 hyr hyW
  exact regular_context_21_cover y hy0 hyr hyW
  exact regular_context_22_cover y hy0 hyr hyW
  exact regular_context_23_cover y hy0 hyr hyW
  exact regular_context_24_cover y hy0 hyr hyW
  exact regular_context_25_cover y hy0 hyr hyW
  exact regular_context_26_cover y hy0 hyr hyW
  exact regular_context_27_cover y hy0 hyr hyW

end Sl3Rank.Sl3.Sem12KernelPoint
#print axioms Sl3Rank.Sl3.Sem12KernelPoint.regular_contexts_ready
#print axioms Sl3Rank.Sl3.Sem12KernelPoint.regular_contexts_cover
