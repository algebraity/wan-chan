import sl3_F_2.plane65_capacity12_18.Colors
import sl3_F_2.plane65_capacity11_19.Generic
import sl3_F_2.plane65_radical_defect19.PlaneReplacement

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1000000

noncomputable def planeColor {ι : Type*} [Fintype ι] {r : ℕ}
    (f : Fin r → ι → F2) (x y : ι → F2) (t : Fin r) : Fin 2 → F2 :=
  ![f t ⬝ᵥ x,f t ⬝ᵥ y]
def planePoint {ι : Type*} (x y : ι → F2) (i : Fin 3) : ι → F2 :=
  if i=0 then x else if i=1 then y else x+y

structure PlaneSix {ι : Type*} [Fintype ι] (τ : Tensor3 ι ι ι) (x y : ι → F2) : Prop where
  symm : τ.IsSymm
  radical_x : plane x y≤radical τ x
  radical_y : plane x y≤radical τ y
  radical_z : plane x y≤radical τ (x+y)
  rank_x : 6≤(τ.contract1 x).rank
  rank_y : 6≤(τ.contract1 y).rank
  rank_z : 6≤(τ.contract1 (x+y)).rank
  pencil : 9≤τ.rrank (plane x y) ⊤ ⊤

theorem planeColor_eval {ι : Type*} [Fintype ι] {r : ℕ}
    (f : Fin r → ι → F2) (x y : ι → F2) (t : Fin r) (i : Fin 3) :
    binaryPointEval (planeColor f x y t) i=f t ⬝ᵥ planePoint x y i := by
  fin_cases i <;> simp [planeColor,planePoint,binaryPointEval,dotProduct_add]

theorem planeColor_weight {ι : Type*} [Fintype ι] {r : ℕ}
    (D : Decomp ι ι ι r) (x y : ι → F2) (i : Fin 3) :
    binaryWeight (planeColor D.a x y) i=D.wt1 (planePoint x y i) := by
  simp only [binaryWeight,binaryActive,Decomp.wt1,planeColor_eval]

theorem planeColor_zero {ι : Type*} [Fintype ι] {r : ℕ}
    (f : Fin r → ι → F2) (x y : ι → F2) (t : Fin r) :
    planeColor f x y t=0 ↔ f t ⬝ᵥ x=0 ∧ f t ⬝ᵥ y=0 := by
  constructor
  · intro h
    exact ⟨congrFun h 0,congrFun h 1⟩
  · intro h
    ext i
    fin_cases i <;> simp [planeColor,h]

theorem planeColor_live {ι : Type*} [Fintype ι] {r : ℕ}
    (f : Fin r → ι → F2) (x y : ι → F2) :
    binaryLive (planeColor f x y)=planeLive f x y := by
  classical
  simp only [binaryLive,planeLive,ne_eq,planeColor_zero,not_and_or]

namespace PlaneSix
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
  {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

theorem point_mem (i : Fin 3) : planePoint x y i∈plane x y := by
  have hx : x∈plane x y := Submodule.subset_span (by simp)
  have hy : y∈plane x y := Submodule.subset_span (by simp)
  fin_cases i <;> simp only [planePoint,↓reduceIte]
  · exact hx
  · exact hy
  · exact (plane x y).add_mem hx hy

theorem point_radical (i : Fin 3) : plane x y≤radical τ (planePoint x y i) := by
  fin_cases i <;> simp only [planePoint,↓reduceIte]
  · exact C.radical_x
  · exact C.radical_y
  · exact C.radical_z

theorem point_rank (i : Fin 3) : 6≤(τ.contract1 (planePoint x y i)).rank := by
  fin_cases i <;> simp only [planePoint,↓reduceIte]
  · exact C.rank_x
  · exact C.rank_y
  · exact C.rank_z

theorem colors_floor {r : ℕ} (D : Decomp ι ι ι r) (hD : D.eval=τ) (i : Fin 3) :
    6≤binaryWeight (planeColor D.a x y) i := by
  rw [planeColor_weight]
  exact (C.point_rank i).trans (hD ▸ D.rank_contract1_le_wt1 _)

theorem live_eleven {r : ℕ} (hr : r≤19) (D : Decomp ι ι ι r) (hD : D.eval=τ) :
    11≤binaryLive (planeColor D.a x y) := by
  rw [planeColor_live]
  exact plane_common_live_ge_eleven C.symm hr D hD x y C.radical_x C.radical_y C.radical_z
    C.rank_x C.rank_y C.rank_z (by have := C.pencil;omega)

theorem near_colors {r : ℕ} (D : Decomp ι ι ι r) (hD : D.eval=τ)
    (i : Fin 3) (hw : binaryWeight (planeColor D.a x y) i=7) :
    binaryActive (planeColor D.a x y) i⊆binaryZero (planeColor D.b x y) ∨
    binaryActive (planeColor D.a x y) i⊆binaryZero (planeColor D.c x y) := by
  classical
  have hw' : D.wt1 (planePoint x y i)=7 := by rwa [planeColor_weight] at hw
  have hnear := D.near_tight_slice (planePoint x y i) (hD ▸ C.symm.contract1_symm _)
    (by rw [hD,hw'];have := C.point_rank i;omega)
  have hx : x∈plane x y := Submodule.subset_span (by simp)
  have hy : y∈plane x y := Submodule.subset_span (by simp)
  rcases hnear with hb | hc
  · left
    intro t ht
    have ht' : D.a t ⬝ᵥ planePoint x y i=1 := by
      simpa only [binaryActive,mem_filter,mem_univ,true_and,planeColor_eval] using ht
    apply mem_filter.2
    exact ⟨mem_univ t,(planeColor_zero _ _ _ _).2 ⟨
      hb t ht' x (hD ▸ mem_radical.1 (C.point_radical i hx)),
      hb t ht' y (hD ▸ mem_radical.1 (C.point_radical i hy))⟩⟩
  · right
    intro t ht
    have ht' : D.a t ⬝ᵥ planePoint x y i=1 := by
      simpa only [binaryActive,mem_filter,mem_univ,true_and,planeColor_eval] using ht
    apply mem_filter.2
    exact ⟨mem_univ t,(planeColor_zero _ _ _ _).2 ⟨
      hc t ht' x (hD ▸ mem_radical.1 (C.point_radical i hx)),
      hc t ht' y (hD ▸ mem_radical.1 (C.point_radical i hy))⟩⟩

theorem tight_colors {r : ℕ} (D : Decomp ι ι ι r) (hD : D.eval=τ)
    (i : Fin 3) (hw : binaryWeight (planeColor D.a x y) i=6) :
    binaryActive (planeColor D.a x y) i⊆binaryZero (planeColor D.b x y) ∧
    binaryActive (planeColor D.a x y) i⊆binaryZero (planeColor D.c x y) := by
  classical
  have hw' : D.wt1 (planePoint x y i)=6 := by rwa [planeColor_weight] at hw
  have hx : x∈plane x y := Submodule.subset_span (by simp)
  have hy : y∈plane x y := Submodule.subset_span (by simp)
  have hv : ∀ t∈binaryActive (planeColor D.a x y) i,
      planeColor D.b x y t=0 ∧ planeColor D.c x y t=0 := by
    intro t ht
    have ht' : D.a t ⬝ᵥ planePoint x y i=1 := by
      simpa only [binaryActive,mem_filter,mem_univ,true_and,planeColor_eval] using ht
    have hh := D.tight_slice (planePoint x y i) (hD ▸ C.symm.contract1_symm _)
      (by rw [hD,hw'];exact C.point_rank i) t ht'
    have hvx := hh x (hD ▸ mem_radical.1 (C.point_radical i hx))
    have hvy := hh y (hD ▸ mem_radical.1 (C.point_radical i hy))
    exact ⟨(planeColor_zero _ _ _ _).2 ⟨hvx.1,hvy.1⟩,(planeColor_zero _ _ _ _).2 ⟨hvx.2,hvy.2⟩⟩
  exact ⟨fun t ht => mem_filter.2 ⟨mem_univ t,(hv t ht).1⟩,
    fun t ht => mem_filter.2 ⟨mem_univ t,(hv t ht).2⟩⟩

theorem cross_tight_impossible {r : ℕ} (hr : r≤18) (D : Decomp ι ι ι r) (hD : D.eval=τ)
    (i j : Fin 3) (ha : binaryWeight (planeColor D.a x y) i=6)
    (hb : binaryWeight (planeColor D.b x y) j=6) : False := by
  have hh := shared_radical_tight_pair_bound C.symm D hD (plane x y)
    (planePoint x y i) (planePoint x y j) (C.point_mem i) (C.point_radical i) (C.point_radical j)
    6 6 9 C.pencil (C.point_rank i) (C.point_rank j)
    (by rwa [planeColor_weight] at ha)
    (by change binaryWeight (planeColor D.swap12.a x y) j=6 at hb
        rwa [planeColor_weight] at hb)
  omega

theorem no_tight_eleven (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (hL : binaryLive (planeColor D.a x y)=11)
    (hno : ∀ i,binaryWeight (planeColor D.a x y) i≠6) : False := by
  classical
  have hD12 : D.swap12.eval=τ := by rw [Decomp.eval_swap12,hD,C.symm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=τ := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,C.symm.swap23_eq,C.symm.swap12_eq]
  have hD123 : D.swap12.swap23.eval=τ := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,hD,C.symm.swap12_eq,C.symm.swap23_eq]
  have hnoBC : (∀ i,binaryWeight (planeColor D.b x y) i≠6) ∨
      (∀ i,binaryWeight (planeColor D.c x y) i≠6) := by
    by_cases hn : ∀ i,binaryWeight (planeColor D.b x y) i≠6
    · exact Or.inl hn
    · push_neg at hn
      obtain ⟨i,hi⟩ := hn
      exact Or.inr (fun j hj => C.cross_tight_impossible (by omega) D.swap12.swap23 hD123 i j hi hj)
  exact binary_no_tight_eleven_impossible (planeColor D.a x y) (planeColor D.b x y)
    (planeColor D.c x y) hL (C.live_eleven (by omega) D.swap12 hD12)
    (C.live_eleven (by omega) D.swap23.swap12 hD312)
    (C.colors_floor D hD) (C.colors_floor D.swap12 hD12)
    (C.colors_floor D.swap23.swap12 hD312) hno hnoBC
    (C.near_colors D hD) (C.near_colors D.swap12 hD12)
    (by simpa only [Decomp.swap12,Decomp.swap23,or_comm] using C.near_colors D.swap23.swap12 hD312)

end PlaneSix
end Sl3Rank
#print axioms Sl3Rank.PlaneSix.no_tight_eleven
