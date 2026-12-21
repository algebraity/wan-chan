import sl3_F_2.plane65_capacity12_18.Five

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1000000

theorem planeLive_comm {ι : Type*} [Fintype ι] {r : ℕ} (f : Fin r → ι → F2) (x y : ι → F2) :
    planeLive f y x=planeLive f x y := by
  classical
  simp only [planeLive,or_comm]

theorem planeLive_add {ι : Type*} [Fintype ι] {r : ℕ} (f : Fin r → ι → F2) (x y : ι → F2) :
    planeLive f x (x+y)=planeLive f x y := by
  classical
  unfold planeLive
  congr 1
  ext t
  simp only [mem_filter,mem_univ,true_and,dotProduct_add]
  rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ x) with hx | hx <;>
    rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ y) with hy | hy <;> simp [hx,hy]

namespace PlaneSix
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
  {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

theorem swap : PlaneSix τ y x := by
  have hp : plane y x=plane x y := Sl3.plane_comm _ _
  refine ⟨C.symm,?_,?_,?_,C.rank_y,C.rank_x,?_,?_⟩
  · rw [hp];exact C.radical_y
  · rw [hp];exact C.radical_x
  · rw [hp,add_comm y x];exact C.radical_z
  · rw [add_comm y x];exact C.rank_z
  · rw [hp];exact C.pencil

theorem add : PlaneSix τ x (x+y) := by
  have hp : plane x (x+y)=plane x y := Sl3.plane_add _ _
  have he : x+(x+y)=y := by
    funext i
    change x i+(x i+y i)=y i
    rw [← add_assoc,F2.add_self,zero_add]
  refine ⟨C.symm,?_,?_,?_,C.rank_x,C.rank_z,?_,?_⟩
  · rw [hp];exact C.radical_x
  · rw [hp];exact C.radical_z
  · rw [hp,he];exact C.radical_y
  · rw [he];exact C.rank_y
  · rw [hp];exact C.pencil

theorem tight_eleven_x_impossible (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (hL : planeLive D.a x y=11) (hw : D.wt1 x=6) : False := by
  classical
  have hD12 : D.swap12.eval=τ := by rw [Decomp.eval_swap12,hD,C.symm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=τ := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,C.symm.swap23_eq,C.symm.swap12_eq]
  have hD13 : D.swap23.eval=τ := by rw [Decomp.eval_swap23,hD,C.symm.swap23_eq]
  have hA0 : binaryWeight (planeColor D.a x y) 0=6 := by
    rw [planeColor_weight];exact hw
  have hBno : ∀ i,binaryWeight (planeColor D.b x y) i≠6 :=
    fun i hi => C.cross_tight_impossible (by omega) D hD 0 i hA0 hi
  have hCno : ∀ i,binaryWeight (planeColor D.c x y) i≠6 :=
    fun i hi => C.cross_tight_impossible (by omega) D.swap23 hD13 0 i hA0 hi
  have hB12 : 12≤binaryLive (planeColor D.b x y) := by
    have hf := C.live_eleven (by omega) D.swap12 hD12
    change 11≤binaryLive (planeColor D.b x y) at hf
    by_contra hn
    exact C.no_tight_eleven D.swap12 hD12 (by change binaryLive (planeColor D.b x y)=11;omega) hBno
  have hC12 : 12≤binaryLive (planeColor D.c x y) := by
    have hf := C.live_eleven (by omega) D.swap23.swap12 hD312
    change 11≤binaryLive (planeColor D.c x y) at hf
    by_contra hn
    exact C.no_tight_eleven D.swap23.swap12 hD312 (by change binaryLive (planeColor D.c x y)=11;omega) hCno
  have hv := C.tight_outside_nonzero D hD 0 hA0 hB12 hC12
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
  have hcard : H.card=5 := by
    have hh := card_union_of_disjoint hGH
    rw [hgu] at hh
    change planeLive D.a x y=D.wt1 x+H.card at hh
    omega
  have hp := plane_common_group_rank_bound D x y
  rw [hD,hw] at hp
  change τ.rrank (plane x y) ⊤ ⊤≤6+(∑ t∈H,vecMulVec (D.b t) (D.c t)).rank at hp
  have hN : 3≤(∑ t∈H,vecMulVec (D.b t) (D.c t)).rank := by
    have := C.pencil;omega
  obtain ⟨hleft,hright⟩ := C.other_group_radical D hD hw
  apply five_radical_sum_impossible H D.b D.c (planeRows x y) hcard hleft hright
  · intro t ht
    rw [planeRows_mulVec]
    change planeColor D.b x y t≠0
    exact (hv t (by
      intro he
      have h1 : D.a t ⬝ᵥ x=1 := by simpa only [binaryActive,mem_filter,mem_univ,true_and,planeColor_eval,planePoint,↓reduceIte] using he
      exact one_ne_zero (h1.symm.trans (mem_filter.1 ht).2.1))).1
  · intro t ht
    rw [planeRows_mulVec]
    change planeColor D.c x y t≠0
    exact (hv t (by
      intro he
      have h1 : D.a t ⬝ᵥ x=1 := by simpa only [binaryActive,mem_filter,mem_univ,true_and,planeColor_eval,planePoint,↓reduceIte] using he
      exact one_ne_zero (h1.symm.trans (mem_filter.1 ht).2.1))).2
  · exact hN

/-- Universal twelve-live bound on a binary common radical plane with pencil
rank at least nine, for ordinary decompositions in eighteen slots. -/
theorem live_twelve (D : Decomp ι ι ι 18) (hD : D.eval=τ) : 12≤planeLive D.a x y := by
  classical
  have hf := C.live_eleven (by omega) D hD
  rw [planeColor_live] at hf
  by_contra hn
  have hL : planeLive D.a x y=11 := by omega
  by_cases hno : ∀ i,binaryWeight (planeColor D.a x y) i≠6
  · exact C.no_tight_eleven D hD (by rwa [planeColor_live]) hno
  · push Not at hno
    obtain ⟨i,hi⟩ := hno
    rw [planeColor_weight] at hi
    fin_cases i
    · exact C.tight_eleven_x_impossible D hD hL hi
    · exact C.swap.tight_eleven_x_impossible D hD (by rwa [planeLive_comm]) hi
    · exact C.add.swap.tight_eleven_x_impossible D hD
        (by rwa [planeLive_comm,planeLive_add]) hi

end PlaneSix
end Sl3Rank
#print axioms Sl3Rank.PlaneSix.live_twelve
