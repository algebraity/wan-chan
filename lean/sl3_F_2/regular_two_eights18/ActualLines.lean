import sl3_F_2.regular_two_eights18.JointCounts
import sl3_F_2.regular_two_eights18.Witness
import sl3_F_2.regular_two_eights18.Guards

namespace Sl3Rank.PlaneSix
open Matrix Finset RegularTwoEights
set_option maxHeartbeats 1200000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
  {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

theorem code_line_BX (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (L : BlockLines (planeColor D.a x y) (planeColor D.b x y) (planeColor D.c x y))
    (hq : ∃ q∈colorGroup (planeColor D.a x y) ![1,0],
      planeColor D.b x y q≠0 ∧ planeColor D.c x y q≠0)
    (hw : binaryWeight (planeColor D.b x y) (kernelIndex L.uF)=8) :
    ∀ t,(L.bCode t=1 ∨ L.bCode t=3) →
      L.cCode t=0 ∨ L.cCode t=1 := by
  obtain ⟨q,hq,hbq,hcq⟩ := hq
  obtain ⟨hbe,hce⟩ := L.joint_e_colors hq hbq hcq
  obtain ⟨_,_,_,_,_,_,_,hx,hy,_,_,_⟩ :=
    color_label_facts L.uE L.uF L.uE_ne L.uF_ne L.uEF_ne
  have hactq : binaryPointEval (planeColor D.b x y q) (kernelIndex L.uF)=1 := by
    rw [hbe]
    exact other_kernel_one L.uE L.uF L.uE_ne L.uF_ne L.uEF_ne
  have hswap : D.swap12.swap23.eval=τ := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,hD,C.symm.swap12_eq,C.symm.swap23_eq]
  intro t ht
  have hactt : binaryPointEval (planeColor D.b x y t) (kernelIndex L.uF)=1 :=
    (hx _).2 ht
  by_cases hn : planeColor D.c x y t=0
  · exact Or.inl ((L.c_zero t).2 hn)
  · have hh := C.local_lines_b D.swap12.swap23 hswap (kernelIndex L.uF) hw t q hactt hactq hn hcq
    change planeColor D.c x y t=planeColor D.c x y q at hh
    exact Or.inr ((L.c_first t).2 (hh.trans hce))

theorem code_line_BY (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (L : BlockLines (planeColor D.a x y) (planeColor D.b x y) (planeColor D.c x y))
    (hq : ∃ q∈colorGroup (planeColor D.a x y) ![0,1],
      planeColor D.b x y q≠0 ∧ planeColor D.c x y q≠0)
    (hw : binaryWeight (planeColor D.b x y) (kernelIndex L.uE)=8) :
    ∀ t,(L.bCode t=2 ∨ L.bCode t=3) →
      L.cCode t=0 ∨ L.cCode t=2 := by
  obtain ⟨q,hq,hbq,hcq⟩ := hq
  obtain ⟨hbe,hce⟩ := L.joint_f_colors hq hbq hcq
  obtain ⟨_,_,_,_,_,_,_,hx,hy,_,_,_⟩ :=
    color_label_facts L.uE L.uF L.uE_ne L.uF_ne L.uEF_ne
  have hactq : binaryPointEval (planeColor D.b x y q) (kernelIndex L.uE)=1 := by
    rw [hbe]
    exact other_kernel_one L.uF L.uE L.uF_ne L.uE_ne L.uEF_ne.symm
  have hswap : D.swap12.swap23.eval=τ := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,hD,C.symm.swap12_eq,C.symm.swap23_eq]
  intro t ht
  have hactt : binaryPointEval (planeColor D.b x y t) (kernelIndex L.uE)=1 :=
    (hy _).2 ht
  by_cases hn : planeColor D.c x y t=0
  · exact Or.inl ((L.c_zero t).2 hn)
  · have hh := C.local_lines_b D.swap12.swap23 hswap (kernelIndex L.uE) hw t q hactt hactq hn hcq
    change planeColor D.c x y t=planeColor D.c x y q at hh
    exact Or.inr ((L.c_second t).2 (hh.trans hce))

theorem code_line_CX (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (L : BlockLines (planeColor D.a x y) (planeColor D.b x y) (planeColor D.c x y))
    (hq : ∃ q∈colorGroup (planeColor D.a x y) ![1,0],
      planeColor D.b x y q≠0 ∧ planeColor D.c x y q≠0)
    (hw : binaryWeight (planeColor D.c x y) (kernelIndex L.vF)=8) :
    ∀ t,(L.cCode t=1 ∨ L.cCode t=3) →
      L.bCode t=0 ∨ L.bCode t=1 := by
  obtain ⟨q,hq,hbq,hcq⟩ := hq
  obtain ⟨hbe,hce⟩ := L.joint_e_colors hq hbq hcq
  obtain ⟨_,_,_,_,_,_,_,hx,hy,_,_,_⟩ :=
    color_label_facts L.vE L.vF L.vE_ne L.vF_ne L.vEF_ne
  have hactq : binaryPointEval (planeColor D.c x y q) (kernelIndex L.vF)=1 := by
    rw [hce]
    exact other_kernel_one L.vE L.vF L.vE_ne L.vF_ne L.vEF_ne
  have hswap : D.swap23.swap12.swap23.eval=τ := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,Decomp.eval_swap23,hD,C.symm.swap23_eq,C.symm.swap12_eq,C.symm.swap23_eq]
  intro t ht
  have hactt : binaryPointEval (planeColor D.c x y t) (kernelIndex L.vF)=1 :=
    (hx _).2 ht
  by_cases hn : planeColor D.b x y t=0
  · exact Or.inl ((L.b_zero t).2 hn)
  · have hh := C.local_lines_b D.swap23.swap12.swap23 hswap (kernelIndex L.vF) hw t q hactt hactq hn hbq
    change planeColor D.b x y t=planeColor D.b x y q at hh
    exact Or.inr ((L.b_first t).2 (hh.trans hbe))

theorem code_line_CY (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (L : BlockLines (planeColor D.a x y) (planeColor D.b x y) (planeColor D.c x y))
    (hq : ∃ q∈colorGroup (planeColor D.a x y) ![0,1],
      planeColor D.b x y q≠0 ∧ planeColor D.c x y q≠0)
    (hw : binaryWeight (planeColor D.c x y) (kernelIndex L.vE)=8) :
    ∀ t,(L.cCode t=2 ∨ L.cCode t=3) →
      L.bCode t=0 ∨ L.bCode t=2 := by
  obtain ⟨q,hq,hbq,hcq⟩ := hq
  obtain ⟨hbe,hce⟩ := L.joint_f_colors hq hbq hcq
  obtain ⟨_,_,_,_,_,_,_,hx,hy,_,_,_⟩ :=
    color_label_facts L.vE L.vF L.vE_ne L.vF_ne L.vEF_ne
  have hactq : binaryPointEval (planeColor D.c x y q) (kernelIndex L.vE)=1 := by
    rw [hce]
    exact other_kernel_one L.vF L.vE L.vF_ne L.vE_ne L.vEF_ne.symm
  have hswap : D.swap23.swap12.swap23.eval=τ := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,Decomp.eval_swap23,hD,C.symm.swap23_eq,C.symm.swap12_eq,C.symm.swap23_eq]
  intro t ht
  have hactt : binaryPointEval (planeColor D.c x y t) (kernelIndex L.vE)=1 :=
    (hy _).2 ht
  by_cases hn : planeColor D.b x y t=0
  · exact Or.inl ((L.b_zero t).2 hn)
  · have hh := C.local_lines_b D.swap23.swap12.swap23 hswap (kernelIndex L.vE) hw t q hactt hactq hn hbq
    change planeColor D.b x y t=planeColor D.b x y q at hh
    exact Or.inr ((L.b_second t).2 (hh.trans hbe))

end Sl3Rank.PlaneSix
#print axioms Sl3Rank.PlaneSix.code_line_BX
