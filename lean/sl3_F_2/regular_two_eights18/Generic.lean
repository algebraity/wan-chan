import sl3_F_2.regular_two_eights18.SharedDefect
import sl3_F_2.regular_two_eights18.ActualLines
import sl3_F_2.regular_two_eights18.Parity

namespace Sl3Rank.PlaneSix
open Matrix Finset RegularTwoEights
set_option maxHeartbeats 1600000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
  {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

/-- A thirteen-live family with two weight-eight basis points forces both
opposite families to have live count fourteen and all plane weights at least9.
The ordinary decomposition may contain zero and repeated factors. -/
theorem two_eights (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (hA : planeLive D.a x y=13) (hwx : D.wt1 x=8) (hwy : D.wt1 y=8) :
    planeLive D.b x y=14 ∧ planeLive D.c x y=14 ∧
      (∀ i : Fin 3,9≤D.wt2 (planePoint x y i)) ∧
      (∀ i : Fin 3,9≤D.wt3 (planePoint x y i)) := by
  classical
  have hD12 : D.swap12.eval=τ := by rw [Decomp.eval_swap12,hD,C.symm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=τ := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,C.symm.swap23_eq,C.symm.swap12_eq]
  have hD23 : D.swap23.eval=τ := by rw [Decomp.eval_swap23,hD,C.symm.swap23_eq]
  have hLA : binaryLive (planeColor D.a x y)=13 := by rwa [planeColor_live]
  have hLX : binaryWeight (planeColor D.a x y) 0=8 := by rw [planeColor_weight];exact hwx
  have hLY : binaryWeight (planeColor D.a x y) 1=8 := by rw [planeColor_weight];exact hwy
  have hLB : 13≤binaryLive (planeColor D.b x y) := by
    rw [planeColor_live];exact C.live_thirteen D.swap12 hD12
  have hLC : 13≤binaryLive (planeColor D.c x y) := by
    rw [planeColor_live];exact C.live_thirteen D.swap23.swap12 hD312
  have hfB : ∀ i,8≤binaryWeight (planeColor D.b x y) i := by
    intro i
    have hh := C.weight_eight D.swap12 hD12 i
    rw [← planeColor_weight] at hh
    exact hh
  have hfC : ∀ i,8≤binaryWeight (planeColor D.c x y) i := by
    intro i
    have hh := C.weight_eight D.swap23.swap12 hD312 i
    rw [← planeColor_weight] at hh
    exact hh
  obtain ⟨L⟩ := make_block_lines (planeColor D.a x y) (planeColor D.b x y) (planeColor D.c x y)
    hLA hLX hLY hLB hLC hfB hfC (fun i hi => C.local_lines_b D hD i hi)
    (fun i hi => C.local_lines_b D.swap23 hD23 i hi)
  obtain ⟨hO,hH,hEcard,hFcard⟩ := block_sizes (planeColor D.a x y) hLA hLX hLY
  obtain ⟨hE,hF⟩ := L.joint_blocks hO hEcard hFcard hfB hfC
  obtain ⟨hTenB,hTenC⟩ := C.shared_color_defect_ten D hD L hE hF
  obtain ⟨hEvenE,hEvenF⟩ := L.joint_parity (C.active_outer_zero D hD 0) (C.active_outer_zero D hD 1)
  obtain ⟨hSizeE,hSizeF,hSizeO⟩ := L.counts_sizes hLA hLX hLY
  obtain ⟨hLiveB,hLiveC⟩ := L.counts_live
  obtain ⟨hBX,hBY,hBZ,hCX,hCY,hCZ⟩ := L.counts_weights
  obtain ⟨hJointE,hJointF⟩ := L.counts_joint
  have hc : Conditions L.counts := by
    refine ⟨hSizeE,hSizeF,hSizeO,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
    · rw [hJointE];exact hEvenE
    · rw [hJointF];exact hEvenF
    · rw [hLiveB];exact hLB
    · rw [hLiveC];exact hLC
    · rw [hBX];exact hfB _
    · rw [hBY];exact hfB _
    · rw [hBZ];exact hTenB
    · rw [hCX];exact hfC _
    · rw [hCY];exact hfC _
    · rw [hCZ];exact hTenC
    · intro hw
      rw [hBX] at hw
      exact histogram_lineBX L.aCode L.bCode L.cCode (C.code_line_BX D hD L hE hw)
    · intro hw
      rw [hBY] at hw
      exact histogram_lineBY L.aCode L.bCode L.cCode (C.code_line_BY D hD L hF hw)
    · intro hw
      rw [hCX] at hw
      exact histogram_lineCX L.aCode L.bCode L.cCode (C.code_line_CX D hD L hE hw)
    · intro hw
      rw [hCY] at hw
      exact histogram_lineCY L.aCode L.bCode L.cCode (C.code_line_CY D hD L hF hw)
  obtain ⟨hB14,hC14,hBX9,hBY9,hBZ10,hCX9,hCY9,hCZ10⟩ := exact_opposite_profiles L.counts hc
  have hBFloor : ∀ i,9≤binaryWeight (planeColor D.b x y) i := by
    obtain ⟨_,_,_,_,_,_,_,_,_,_,_,hcover⟩ := color_label_facts L.uE L.uF L.uE_ne L.uF_ne L.uEF_ne
    intro i
    rcases hcover i with rfl | rfl | rfl <;> omega
  have hCFloor : ∀ i,9≤binaryWeight (planeColor D.c x y) i := by
    obtain ⟨_,_,_,_,_,_,_,_,_,_,_,hcover⟩ := color_label_facts L.vE L.vF L.vE_ne L.vF_ne L.vEF_ne
    intro i
    rcases hcover i with rfl | rfl | rfl <;> omega
  rw [hLiveB,planeColor_live] at hB14
  rw [hLiveC,planeColor_live] at hC14
  refine ⟨hB14,hC14,?_,?_⟩
  · intro i
    have hh := hBFloor i
    change 9≤binaryWeight (planeColor D.swap12.a x y) i at hh
    rwa [planeColor_weight] at hh
  · intro i
    have hh := hCFloor i
    change 9≤binaryWeight (planeColor D.swap23.swap12.a x y) i at hh
    rwa [planeColor_weight] at hh

end Sl3Rank.PlaneSix
#print axioms Sl3Rank.PlaneSix.two_eights
