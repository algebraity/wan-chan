import sl3_F_2.regular_two_eights18.Generic

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1200000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem all_plane_weights_swap {r k : ℕ} (D : Decomp ι ι ι r) (x y : ι → F2)
    (h : ∀ i : Fin 3,k≤D.wt1 (planePoint y x i)) :
    ∀ i : Fin 3,k≤D.wt1 (planePoint x y i) := by
  intro i
  fin_cases i
  · simpa [planePoint] using h 1
  · simpa [planePoint] using h 0
  · simpa [planePoint,add_comm] using h 2

theorem all_plane_weights_add {r k : ℕ} (D : Decomp ι ι ι r) (x y : ι → F2)
    (h : ∀ i : Fin 3,k≤D.wt1 (planePoint x (x+y) i)) :
    ∀ i : Fin 3,k≤D.wt1 (planePoint x y i) := by
  have he : x+(x+y)=y := by
    funext j
    change x j+(x j+y j)=y j
    rw [← add_assoc,F2.add_self,zero_add]
  intro i
  fin_cases i
  · simpa [planePoint] using h 0
  · simpa [planePoint,he] using h 2
  · simpa [planePoint] using h 1

namespace PlaneSix
variable {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

/-- Every pair of distinct plane points may supply the two weight-eight inputs. -/
theorem two_eights_pair (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (hA : planeLive D.a x y=13) (i j : Fin 3) (hij : i≠j)
    (hi : D.wt1 (planePoint x y i)=8) (hj : D.wt1 (planePoint x y j)=8) :
    planeLive D.b x y=14 ∧ planeLive D.c x y=14 ∧
      (∀ k : Fin 3,9≤D.wt2 (planePoint x y k)) ∧
      (∀ k : Fin 3,9≤D.wt3 (planePoint x y k)) := by
  have h01 (hx : D.wt1 x=8) (hy : D.wt1 y=8) := C.two_eights D hD hA hx hy
  have h02 (hx : D.wt1 x=8) (hz : D.wt1 (x+y)=8) :
      planeLive D.b x y=14 ∧ planeLive D.c x y=14 ∧
        (∀ k : Fin 3,9≤D.wt2 (planePoint x y k)) ∧
        (∀ k : Fin 3,9≤D.wt3 (planePoint x y k)) := by
    obtain ⟨hb,hc,hbw,hcw⟩ := C.add.two_eights D hD (by rwa [planeLive_add]) hx hz
    rw [planeLive_add] at hb hc
    exact ⟨hb,hc,all_plane_weights_add D.swap12 x y hbw,
      all_plane_weights_add D.swap23.swap12 x y hcw⟩
  have h12 (hy : D.wt1 y=8) (hz : D.wt1 (x+y)=8) :
      planeLive D.b x y=14 ∧ planeLive D.c x y=14 ∧
        (∀ k : Fin 3,9≤D.wt2 (planePoint x y k)) ∧
        (∀ k : Fin 3,9≤D.wt3 (planePoint x y k)) := by
    obtain ⟨hb,hc,hbw,hcw⟩ := C.swap.add.two_eights D hD
      (by rwa [planeLive_add,planeLive_comm]) hy (by simpa [add_comm] using hz)
    rw [planeLive_add,planeLive_comm] at hb hc
    exact ⟨hb,hc,all_plane_weights_swap D.swap12 x y
      (all_plane_weights_add D.swap12 y x hbw),
      all_plane_weights_swap D.swap23.swap12 x y
        (all_plane_weights_add D.swap23.swap12 y x hcw)⟩
  fin_cases i <;> fin_cases j <;> simp only [planePoint,↓reduceIte] at hi hj
  all_goals first | exact (hij rfl).elim | exact h01 hi hj | exact h01 hj hi |
    exact h02 hi hj | exact h02 hj hi | exact h12 hi hj | exact h12 hj hi

end PlaneSix
end Sl3Rank
#print axioms Sl3Rank.PlaneSix.two_eights_pair
