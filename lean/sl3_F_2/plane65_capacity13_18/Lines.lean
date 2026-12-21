import sl3_F_2.plane65_capacity13_18.Generic

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1500000

namespace PlaneSix
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
  {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

theorem active_restrictions_rank_one (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (i : Fin 3) (hw : binaryWeight (planeColor D.a x y) i=8) :
    (planeRows x y*columnMatrix (binaryActive (planeColor D.a x y) i) D.b).rank≤1 ∧
    (planeRows x y*columnMatrix (binaryActive (planeColor D.a x y) i) D.c).rank≤1 := by
  classical
  let S := binaryActive (planeColor D.a x y) i
  have hs : S.card=8 := hw
  have hM : (∑ t∈S,vecMulVec (D.b t) (D.c t))=D.eval.contract1 (planePoint x y i) := by
    symm
    rw [Decomp.contract1_eval_active]
    congr 1
    ext t
    simp only [S,binaryActive,mem_filter,mem_univ,true_and,planeColor_eval]
  have hx : x∈plane x y := Submodule.subset_span (by simp)
  have hy : y∈plane x y := Submodule.subset_span (by simp)
  obtain ⟨hleft,hright⟩ := planeRows_radical (D.eval.contract1 (planePoint x y i)) x y
    (hD ▸ C.symm.contract1_symm _)
    (hD ▸ mem_radical.1 (C.point_radical i hx)) (hD ▸ mem_radical.1 (C.point_radical i hy))
  have hdef := sum_radical_defect S D.b D.c (planeRows x y) (by rwa [hM]) (by rwa [hM])
  have hfloor : 6≤(∑ t∈S,vecMulVec (D.b t) (D.c t)).rank := by rw [hM,hD];exact C.point_rank i
  have hD12 : D.swap12.eval=τ := by rw [Decomp.eval_swap12,hD,C.symm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=τ := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,C.symm.swap23_eq,C.symm.swap12_eq]
  have hB := C.live_twelve D.swap12 hD12
  have hC := C.live_twelve D.swap23.swap12 hD312
  rw [← planeColor_live] at hB hC
  obtain ⟨s,hsS,hbs⟩ := binary_group_nonzero (planeColor D.b x y) S (by omega) hB
  obtain ⟨t,htS,hct⟩ := binary_group_nonzero (planeColor D.c x y) S (by omega) hC
  have hbpos := matrix_rank_positive_column (planeRows x y*columnMatrix S D.b) (⟨s,hsS⟩ : S) (by
    change planeRows x y*ᵥ D.b s≠0
    rw [planeRows_mulVec]
    exact hbs)
  have hcpos := matrix_rank_positive_column (planeRows x y*columnMatrix S D.c) (⟨t,htS⟩ : S) (by
    change planeRows x y*ᵥ D.c t≠0
    rw [planeRows_mulVec]
    exact hct)
  rw [hs] at hdef
  change (planeRows x y*columnMatrix S D.b).rank≤1 ∧ (planeRows x y*columnMatrix S D.c).rank≤1
  omega

theorem local_lines_b (D : Decomp ι ι ι 18) (hD : D.eval=τ) (i : Fin 3)
    (hw : binaryWeight (planeColor D.a x y) i=8) (s t : Fin 18)
    (hs : binaryPointEval (planeColor D.a x y s) i=1)
    (ht : binaryPointEval (planeColor D.a x y t) i=1)
    (hbs : planeColor D.b x y s≠0) (hbt : planeColor D.b x y t≠0) :
    planeColor D.b x y s=planeColor D.b x y t := by
  classical
  let S := binaryActive (planeColor D.a x y) i
  let B := planeRows x y*columnMatrix S D.b
  have hsS : s∈S := mem_filter.2 ⟨mem_univ s,hs⟩
  have htS : t∈S := mem_filter.2 ⟨mem_univ t,ht⟩
  have hcol : ∀ q : S,(fun j => B j q)=planeColor D.b x y q := by
    intro q
    change planeRows x y*ᵥ D.b q=planeColor D.b x y q
    rw [planeRows_mulVec]
    rfl
  have hh := binary_rank_one_columns_equal B (C.active_restrictions_rank_one D hD i hw).1
    (⟨s,hsS⟩ : S) (⟨t,htS⟩ : S) (by rwa [hcol]) (by rwa [hcol])
  simpa only [hcol] using hh

/-- The 8,8,8 profile forces two opposite tight directions on the same plane. -/
theorem no_tight_twelve (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (hL : planeLive D.a x y=12) (hno : ∀ i,binaryWeight (planeColor D.a x y) i≠6) : False := by
  have hD12 : D.swap12.eval=τ := by rw [Decomp.eval_swap12,hD,C.symm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=τ := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,C.symm.swap23_eq,C.symm.swap12_eq]
  have hD13 : D.swap23.eval=τ := by rw [Decomp.eval_swap23,hD,C.symm.swap23_eq]
  have hD123 : D.swap12.swap23.eval=τ := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,hD,C.symm.swap12_eq,C.symm.swap23_eq]
  have hA : binaryLive (planeColor D.a x y)=12 := by rwa [planeColor_live]
  have hs := binary_weight_sum (planeColor D.a x y)
  have hl : ∀ i,8≤binaryWeight (planeColor D.a x y) i := by
    intro i
    have hf := C.colors_floor D hD i
    have h6 := hno i
    have h7 := C.no_seven D hD i
    omega
  have h0 := hl 0;have h1 := hl 1;have h2 := hl 2
  have hw : ∀ i,binaryWeight (planeColor D.a x y) i=8 := by
    intro i
    fin_cases i
    · change binaryWeight (planeColor D.a x y) 0=8;omega
    · change binaryWeight (planeColor D.a x y) 1=8;omega
    · change binaryWeight (planeColor D.a x y) 2=8;omega
  obtain ⟨i,hi⟩ := binary_tight_of_local_lines (planeColor D.a x y) (planeColor D.b x y) hA
    (by rw [planeColor_live];exact C.live_twelve D.swap12 hD12)
    (C.colors_floor D.swap12 hD12) (fun i => C.local_lines_b D hD i (hw i))
  obtain ⟨j,hj⟩ := binary_tight_of_local_lines (planeColor D.a x y) (planeColor D.c x y) hA
    (by rw [planeColor_live];exact C.live_twelve D.swap23.swap12 hD312)
    (C.colors_floor D.swap23.swap12 hD312) (fun j => C.local_lines_b D.swap23 hD13 j (hw j))
  exact C.cross_tight_impossible (by omega) D.swap12.swap23 hD123 i j hi hj

/-- Every family has at least thirteen live factors on a common rank-six
binary radical plane with restricted pencil rank at least nine. -/
theorem live_thirteen (D : Decomp ι ι ι 18) (hD : D.eval=τ) : 13≤planeLive D.a x y := by
  classical
  have hf := C.live_twelve D hD
  by_contra hn
  have hL : planeLive D.a x y=12 := by omega
  by_cases hno : ∀ i,binaryWeight (planeColor D.a x y) i≠6
  · exact C.no_tight_twelve D hD hL hno
  · push Not at hno
    obtain ⟨i,hi⟩ := hno
    rw [planeColor_weight] at hi
    fin_cases i
    · exact C.tight_twelve_x_impossible D hD hL hi
    · exact C.swap.tight_twelve_x_impossible D hD (by rwa [planeLive_comm]) hi
    · exact C.add.swap.tight_twelve_x_impossible D hD (by rwa [planeLive_comm,planeLive_add]) hi

theorem weight_eight (D : Decomp ι ι ι 18) (hD : D.eval=τ) (i : Fin 3) :
    8≤D.wt1 (planePoint x y i) := by
  classical
  have hf := C.colors_floor D hD i
  have h7 := C.no_seven D hD i
  have h6 : binaryWeight (planeColor D.a x y) i≠6 := by
    intro hw
    have hD12 : D.swap12.eval=τ := by rw [Decomp.eval_swap12,hD,C.symm.swap12_eq]
    have hB := C.live_thirteen D.swap12 hD12
    rw [← planeColor_live] at hB
    change 13≤binaryLive (planeColor D.b x y) at hB
    have hz := binaryZero_card (planeColor D.b x y)
    have hh := card_le_card (C.tight_colors D hD i hw).1
    change binaryWeight (planeColor D.a x y) i≤_ at hh
    omega
  rw [← planeColor_weight]
  omega

end PlaneSix
end Sl3Rank
#print axioms Sl3Rank.PlaneSix.live_thirteen
#print axioms Sl3Rank.PlaneSix.weight_eight
