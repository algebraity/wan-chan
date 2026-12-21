import sl3_F_2.plane65_capacity13_18.Lines

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 800000

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem planeLive_append_zero {r s : ℕ} (f : Fin r → ι → F2) (x y : ι → F2) :
    planeLive (Fin.append f (0 : Fin s → ι → F2)) x y=planeLive f x y := by
  classical
  simp only [planeLive,card_filter]
  rw [Fin.sum_univ_add]
  simp [Fin.append_left,Fin.append_right]

theorem Decomp.wt1_pad {r : ℕ} (D : Decomp ι ι ι r) (s : ℕ) (x : ι → F2) :
    (D.pad s).wt1 x=D.wt1 x := by
  classical
  change (univ.filter fun t => Fin.append D.a (0 : Fin s → ι → F2) t ⬝ᵥ x=1).card=
    (univ.filter fun t => D.a t ⬝ᵥ x=1).card
  simp only [card_filter]
  rw [Fin.sum_univ_add]
  simp [Fin.append_left,Fin.append_right]

noncomputable def Decomp.castLength {r s : ℕ} (h : r=s) (D : Decomp ι ι ι r) : Decomp ι ι ι s := h ▸ D

theorem Decomp.eval_castLength {r s : ℕ} (h : r=s) (D : Decomp ι ι ι r) :
    (D.castLength h).eval=D.eval := by cases h;rfl

theorem Decomp.live_castLength {r s : ℕ} (h : r=s) (D : Decomp ι ι ι r) (x y : ι → F2) :
    planeLive (D.castLength h).a x y=planeLive D.a x y := by cases h;rfl

theorem Decomp.wt1_castLength {r s : ℕ} (h : r=s) (D : Decomp ι ι ι r) (x : ι → F2) :
    (D.castLength h).wt1 x=D.wt1 x := by cases h;rfl

attribute [irreducible] Decomp.castLength

namespace PlaneSix
variable {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

theorem live_thirteen_le18 {r : ℕ} (hr : r≤18) (D : Decomp ι ι ι r) (hD : D.eval=τ) :
    13≤planeLive D.a x y := by
  have he : r+(18-r)=18 := by omega
  let E : Decomp ι ι ι 18 := (D.pad (18-r)).castLength he
  have hE : E.eval=τ := (Decomp.eval_castLength he _).trans ((D.eval_pad _).trans hD)
  have hh := C.live_thirteen E hE
  change 13≤planeLive ((D.pad (18-r)).castLength he).a x y at hh
  rw [Decomp.live_castLength] at hh
  exact hh.trans_eq (planeLive_append_zero D.a x y)

theorem weight_eight_le18 {r : ℕ} (hr : r≤18) (D : Decomp ι ι ι r) (hD : D.eval=τ) (i : Fin 3) :
    8≤D.wt1 (planePoint x y i) := by
  have he : r+(18-r)=18 := by omega
  let E : Decomp ι ι ι 18 := (D.pad (18-r)).castLength he
  have hE : E.eval=τ := (Decomp.eval_castLength he _).trans ((D.eval_pad _).trans hD)
  have hh := C.weight_eight E hE i
  change 8≤((D.pad (18-r)).castLength he).wt1 (planePoint x y i) at hh
  rw [Decomp.wt1_castLength,Decomp.wt1_pad] at hh
  exact hh

end PlaneSix
end Sl3Rank
#print axioms Sl3Rank.PlaneSix.live_thirteen_le18
