import sl3_F_2.plane65_capacity13_18.Colors

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1500000

namespace PlaneSix
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
  {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

theorem no_seven (D : Decomp ι ι ι 18) (hD : D.eval=τ) (i : Fin 3) :
    binaryWeight (planeColor D.a x y) i≠7 := by
  classical
  intro hw
  have hD12 : D.swap12.eval=τ := by rw [Decomp.eval_swap12,hD,C.symm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=τ := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,C.symm.swap23_eq,C.symm.swap12_eq]
  have hB := C.live_twelve D.swap12 hD12
  have hC := C.live_twelve D.swap23.swap12 hD312
  rw [← planeColor_live] at hB hC
  have hzB := binaryZero_card (planeColor D.b x y)
  have hzC := binaryZero_card (planeColor D.c x y)
  change 12≤binaryLive (planeColor D.b x y) at hB
  change 12≤binaryLive (planeColor D.c x y) at hC
  rcases C.near_colors D hD i hw with hb | hc
  · have hh := card_le_card hb
    change binaryWeight (planeColor D.a x y) i≤_ at hh
    omega
  · have hh := card_le_card hc
    change binaryWeight (planeColor D.a x y) i≤_ at hh
    omega

theorem tight_opposite_eights (D : Decomp ι ι ι 18) (hD : D.eval=τ) (hw : D.wt1 x=6) :
    binaryLive (planeColor D.b x y)=12 ∧ binaryLive (planeColor D.c x y)=12 ∧
    (∀ i,binaryWeight (planeColor D.b x y) i=8) ∧
    (∀ i,binaryWeight (planeColor D.c x y) i=8) := by
  classical
  have hD12 : D.swap12.eval=τ := by rw [Decomp.eval_swap12,hD,C.symm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=τ := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,C.symm.swap23_eq,C.symm.swap12_eq]
  have hD13 : D.swap23.eval=τ := by rw [Decomp.eval_swap23,hD,C.symm.swap23_eq]
  have hA : binaryWeight (planeColor D.a x y) 0=6 := by rw [planeColor_weight];exact hw
  have hB := C.live_twelve D.swap12 hD12
  have hC := C.live_twelve D.swap23.swap12 hD312
  rw [← planeColor_live] at hB hC
  change 12≤binaryLive (planeColor D.b x y) at hB
  change 12≤binaryLive (planeColor D.c x y) at hC
  obtain ⟨hb,hc⟩ := C.tight_colors D hD 0 hA
  have hzB := binaryZero_card (planeColor D.b x y)
  have hzC := binaryZero_card (planeColor D.c x y)
  have hbc := card_le_card hb
  have hcc := card_le_card hc
  change binaryWeight (planeColor D.a x y) 0≤_ at hbc hcc
  have heB : binaryLive (planeColor D.b x y)=12 := by omega
  have heC : binaryLive (planeColor D.c x y)=12 := by omega
  have hb8 : ∀ i,8≤binaryWeight (planeColor D.b x y) i := by
    intro i
    have hf := C.colors_floor D.swap12 hD12 i
    have hn := C.no_seven D.swap12 hD12 i
    have h6 : binaryWeight (planeColor D.b x y) i≠6 :=
      fun hi => C.cross_tight_impossible (by omega) D hD 0 i hA hi
    change 6≤binaryWeight (planeColor D.b x y) i at hf
    change binaryWeight (planeColor D.b x y) i≠7 at hn
    omega
  have hc8 : ∀ i,8≤binaryWeight (planeColor D.c x y) i := by
    intro i
    have hf := C.colors_floor D.swap23.swap12 hD312 i
    have hn := C.no_seven D.swap23.swap12 hD312 i
    have h6 : binaryWeight (planeColor D.c x y) i≠6 :=
      fun hi => C.cross_tight_impossible (by omega) D.swap23 hD13 0 i hA hi
    change 6≤binaryWeight (planeColor D.c x y) i at hf
    change binaryWeight (planeColor D.c x y) i≠7 at hn
    omega
  have hsB := binary_weight_sum (planeColor D.b x y)
  have hsC := binary_weight_sum (planeColor D.c x y)
  have hb0 := hb8 0;have hb1 := hb8 1;have hb2 := hb8 2
  have hc0 := hc8 0;have hc1 := hc8 1;have hc2 := hc8 2
  refine ⟨heB,heC,?_,?_⟩
  · intro i
    fin_cases i
    · change binaryWeight (planeColor D.b x y) 0=8;omega
    · change binaryWeight (planeColor D.b x y) 1=8;omega
    · change binaryWeight (planeColor D.b x y) 2=8;omega
  · intro i
    fin_cases i
    · change binaryWeight (planeColor D.c x y) 0=8;omega
    · change binaryWeight (planeColor D.c x y) 1=8;omega
    · change binaryWeight (planeColor D.c x y) 2=8;omega

/-- A twelve-live family cannot contain a tight point: its six remaining
common-color columns have rank defect four, contradicting pencil rank nine. -/
theorem tight_twelve_x_impossible (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (hL : planeLive D.a x y=12) (hw : D.wt1 x=6) : False := by
  classical
  obtain ⟨hb,hc,hb8,hc8⟩ := C.tight_opposite_eights D hD hw
  have hA0 : binaryWeight (planeColor D.a x y) 0=6 := by rw [planeColor_weight];exact hw
  have hv := C.tight_outside_nonzero D hD 0 hA0 (by omega) (by omega)
  let G := univ.filter fun t => D.a t ⬝ᵥ x=1
  let H := planeOtherGroup D x y
  have hGH : Disjoint G H := by
    rw [disjoint_left]
    intro t ht hu
    exact one_ne_zero (((mem_filter.1 ht).2).symm.trans (mem_filter.1 hu).2.1)
  have hgu : G∪H=(univ.filter fun t => D.a t ⬝ᵥ x≠0 ∨ D.a t ⬝ᵥ y≠0) := by
    ext t
    simp only [G,H,planeOtherGroup,mem_union,mem_filter,mem_univ,true_and]
    rcases F2.eq_zero_or_eq_one (D.a t ⬝ᵥ x) with hx | hx <;>
      rcases F2.eq_zero_or_eq_one (D.a t ⬝ᵥ y) with hy | hy <;> simp [hx,hy]
  have hcard : H.card=6 := by
    have hh := card_union_of_disjoint hGH
    rw [hgu] at hh
    change planeLive D.a x y=D.wt1 x+H.card at hh
    omega
  have hn : ∀ t∈H,planeColor D.b x y t≠0 ∧ planeColor D.c x y t≠0 := by
    intro t ht
    apply hv t
    intro he
    have h1 : D.a t ⬝ᵥ x=1 := by
      simpa only [binaryActive,mem_filter,mem_univ,true_and,planeColor_eval,planePoint,↓reduceIte] using he
    exact one_ne_zero (h1.symm.trans (mem_filter.1 ht).2.1)
  have hBmat : planeRows x y*columnMatrix H D.b=
      (fun i (t : H) => planeColor D.b x y t i) := by
    ext i t
    change (planeRows x y*ᵥ D.b t) i=planeColor D.b x y t i
    rw [planeRows_mulVec]
    rfl
  have hCmat : planeRows x y*columnMatrix H D.c=
      (fun i (t : H) => planeColor D.c x y t i) := by
    ext i t
    change (planeRows x y*ᵥ D.c t) i=planeColor D.c x y t i
    rw [planeRows_mulVec]
    rfl
  have hBr := binary_large_group_rank_two (planeColor D.b x y) H (by omega) hb hb8
    (fun t ht => (hn t ht).1)
  have hCr := binary_large_group_rank_two (planeColor D.c x y) H (by omega) hc hc8
    (fun t ht => (hn t ht).2)
  obtain ⟨hleft,hright⟩ := C.other_group_radical D hD hw
  have hdef := sum_radical_defect H D.b D.c (planeRows x y) hleft hright
  rw [hBmat,hCmat,hcard] at hdef
  have hp := plane_common_group_rank_bound D x y
  rw [hD,hw] at hp
  change τ.rrank (plane x y) ⊤ ⊤≤6+(∑ t∈H,vecMulVec (D.b t) (D.c t)).rank at hp
  have hh := C.pencil
  omega

end PlaneSix
end Sl3Rank
#print axioms Sl3Rank.PlaneSix.tight_twelve_x_impossible
