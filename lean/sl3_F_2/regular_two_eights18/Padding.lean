import sl3_F_2.regular_two_eights18.Pairs
import sl3_F_2.plane65_capacity13_18.Padding

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1200000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem Decomp.liveB_castLength {r s : ℕ} (h : r=s) (D : Decomp ι ι ι r) (x y : ι → F2) :
    planeLive (D.castLength h).b x y=planeLive D.b x y := by
  unfold Decomp.castLength;cases h;rfl

theorem Decomp.liveC_castLength {r s : ℕ} (h : r=s) (D : Decomp ι ι ι r) (x y : ι → F2) :
    planeLive (D.castLength h).c x y=planeLive D.c x y := by
  unfold Decomp.castLength;cases h;rfl

theorem Decomp.wt2_castLength {r s : ℕ} (h : r=s) (D : Decomp ι ι ι r) (x : ι → F2) :
    (D.castLength h).wt2 x=D.wt2 x := by
  unfold Decomp.castLength;cases h;rfl

theorem Decomp.wt3_castLength {r s : ℕ} (h : r=s) (D : Decomp ι ι ι r) (x : ι → F2) :
    (D.castLength h).wt3 x=D.wt3 x := by
  unfold Decomp.castLength;cases h;rfl

theorem Decomp.wt2_pad {r : ℕ} (D : Decomp ι ι ι r) (s : ℕ) (x : ι → F2) :
    (D.pad s).wt2 x=D.wt2 x := D.swap12.wt1_pad s x

theorem Decomp.wt3_pad {r : ℕ} (D : Decomp ι ι ι r) (s : ℕ) (x : ι → F2) :
    (D.pad s).wt3 x=D.wt3 x := D.swap23.swap12.wt1_pad s x

namespace PlaneSix
variable {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

/-- Zero padding makes the implication valid for every ordinary decomposition
with at most eighteen summands. -/
theorem two_eights_pair_le18 {r : ℕ} (hr : r≤18) (D : Decomp ι ι ι r) (hD : D.eval=τ)
    (hA : planeLive D.a x y=13) (i j : Fin 3) (hij : i≠j)
    (hi : D.wt1 (planePoint x y i)=8) (hj : D.wt1 (planePoint x y j)=8) :
    planeLive D.b x y=14 ∧ planeLive D.c x y=14 ∧
      (∀ k : Fin 3,9≤D.wt2 (planePoint x y k)) ∧
      (∀ k : Fin 3,9≤D.wt3 (planePoint x y k)) := by
  have he : r+(18-r)=18 := by omega
  let E : Decomp ι ι ι 18 := (D.pad (18-r)).castLength he
  have hE : E.eval=τ := (Decomp.eval_castLength he _).trans ((D.eval_pad _).trans hD)
  have hEA : planeLive E.a x y=13 := by
    change planeLive ((D.pad (18-r)).castLength he).a x y=13
    rw [Decomp.live_castLength]
    change planeLive (Fin.append D.a (0 : Fin (18-r) → ι → F2)) x y=13
    rw [planeLive_append_zero];exact hA
  have hEi : E.wt1 (planePoint x y i)=8 := by
    change ((D.pad (18-r)).castLength he).wt1 (planePoint x y i)=8
    rw [Decomp.wt1_castLength,Decomp.wt1_pad];exact hi
  have hEj : E.wt1 (planePoint x y j)=8 := by
    change ((D.pad (18-r)).castLength he).wt1 (planePoint x y j)=8
    rw [Decomp.wt1_castLength,Decomp.wt1_pad];exact hj
  obtain ⟨hb,hc,hbw,hcw⟩ := C.two_eights_pair E hE hEA i j hij hEi hEj
  change planeLive ((D.pad (18-r)).castLength he).b x y=14 at hb
  change planeLive ((D.pad (18-r)).castLength he).c x y=14 at hc
  rw [Decomp.liveB_castLength] at hb
  rw [Decomp.liveC_castLength] at hc
  change planeLive (Fin.append D.b (0 : Fin (18-r) → ι → F2)) x y=14 at hb
  change planeLive (Fin.append D.c (0 : Fin (18-r) → ι → F2)) x y=14 at hc
  rw [planeLive_append_zero] at hb hc
  refine ⟨hb,hc,?_,?_⟩
  · intro k
    have hh := hbw k
    change 9≤((D.pad (18-r)).castLength he).wt2 (planePoint x y k) at hh
    rwa [Decomp.wt2_castLength,Decomp.wt2_pad] at hh
  · intro k
    have hh := hcw k
    change 9≤((D.pad (18-r)).castLength he).wt3 (planePoint x y k) at hh
    rwa [Decomp.wt3_castLength,Decomp.wt3_pad] at hh

end PlaneSix
end Sl3Rank
#print axioms Sl3Rank.PlaneSix.two_eights_pair_le18
