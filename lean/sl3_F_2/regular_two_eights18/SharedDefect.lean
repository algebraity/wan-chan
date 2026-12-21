import sl3_F_2.regular_two_eights18.Witness
import sl3_F_2.regular_two_eights18.Defect

namespace Sl3Rank.PlaneSix
open Matrix Finset RegularTwoEights
set_option maxHeartbeats 1200000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
  {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

theorem shared_color_defect_ten (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (L : BlockLines (planeColor D.a x y) (planeColor D.b x y) (planeColor D.c x y))
    (hE : ∃ t∈colorGroup (planeColor D.a x y) ![1,0],
      planeColor D.b x y t≠0 ∧ planeColor D.c x y t≠0)
    (hF : ∃ t∈colorGroup (planeColor D.a x y) ![0,1],
      planeColor D.b x y t≠0 ∧ planeColor D.c x y t≠0) :
    10≤binaryWeight (planeColor D.b x y) (sharedIndex L.uE L.uF) ∧
      10≤binaryWeight (planeColor D.c x y) (sharedIndex L.vE L.vF) := by
  classical
  obtain ⟨s,hs,hbs,hcs⟩ := hE
  obtain ⟨t,ht,hbt,hct⟩ := hF
  obtain ⟨hbE,hcE⟩ := L.joint_e_colors hs hbs hcs
  obtain ⟨hbF,hcF⟩ := L.joint_f_colors ht hbt hct
  have haE : planeColor D.a x y s=![1,0] := (mem_filter.1 hs).2
  have haF : planeColor D.a x y t=![0,1] := (mem_filter.1 ht).2
  have haEn : planeColor D.a x y s≠0 := by rw [haE];decide
  have haFn : planeColor D.a x y t≠0 := by rw [haF];decide
  have haEF : planeColor D.a x y s≠planeColor D.a x y t := by rw [haE,haF];decide
  obtain ⟨_,_,hbSE,hbSF,_,_,_,_,_,_,_,_⟩ :=
    color_label_facts L.uE L.uF L.uE_ne L.uF_ne L.uEF_ne
  obtain ⟨_,_,hcSE,hcSF,_,_,_,_,_,_,_,_⟩ :=
    color_label_facts L.vE L.vF L.vE_ne L.vF_ne L.vEF_ne
  have hD12 : D.swap12.eval=τ := by rw [Decomp.eval_swap12,hD,C.symm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=τ := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,C.symm.swap23_eq,C.symm.swap12_eq]
  constructor
  · let i := sharedIndex L.uE L.uF
    let S := binaryActive (planeColor D.b x y) i
    have hsS : s∈S := mem_filter.2 ⟨mem_univ s,by rw [hbE];exact hbSE⟩
    have htS : t∈S := mem_filter.2 ⟨mem_univ t,by rw [hbF];exact hbSF⟩
    have hrA := plane_columns_rank_two D.a x y S s t hsS htS haEn haFn haEF
    have hrC := plane_columns_rank_two D.c x y S s t hsS htS hcs hct
      (by rw [hcE,hcF];exact L.vEF_ne)
    have hd := C.active_defect D.swap12 hD12 i
    change 6+(planeRows x y*columnMatrix S D.a).rank+
      (planeRows x y*columnMatrix S D.c).rank≤binaryWeight (planeColor D.b x y) i at hd
    change 10≤binaryWeight (planeColor D.b x y) i
    omega
  · let i := sharedIndex L.vE L.vF
    let S := binaryActive (planeColor D.c x y) i
    have hsS : s∈S := mem_filter.2 ⟨mem_univ s,by rw [hcE];exact hcSE⟩
    have htS : t∈S := mem_filter.2 ⟨mem_univ t,by rw [hcF];exact hcSF⟩
    have hrA := plane_columns_rank_two D.a x y S s t hsS htS haEn haFn haEF
    have hrB := plane_columns_rank_two D.b x y S s t hsS htS hbs hbt
      (by rw [hbE,hbF];exact L.uEF_ne)
    have hd := C.active_defect D.swap23.swap12 hD312 i
    change 6+(planeRows x y*columnMatrix S D.a).rank+
      (planeRows x y*columnMatrix S D.b).rank≤binaryWeight (planeColor D.c x y) i at hd
    change 10≤binaryWeight (planeColor D.c x y) i
    omega

end Sl3Rank.PlaneSix
#print axioms Sl3Rank.PlaneSix.shared_color_defect_ten
