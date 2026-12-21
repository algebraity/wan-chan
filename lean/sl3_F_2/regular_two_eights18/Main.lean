import sl3_F_2.regular_two_eights18.Padding
import sl3_F_2.plane65_capacity13_18.Main

namespace Sl3Rank.PlaneSix
open Matrix
set_option maxHeartbeats 1200000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
  {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

/-- Positive guard form: if the first three threshold literals are false,
both opposite live14 literals and all opposite point9 literals hold. -/
theorem two_eights_guard_le18 {r : ℕ} (hr : r≤18) (D : Decomp ι ι ι r) (hD : D.eval=τ)
    (i j : Fin 3) (hij : i≠j) :
    14≤planeLive D.a x y ∨ 9≤D.wt1 (planePoint x y i) ∨
      9≤D.wt1 (planePoint x y j) ∨
      (14≤planeLive D.b x y ∧ 14≤planeLive D.c x y ∧
        (∀ k : Fin 3,9≤D.wt2 (planePoint x y k)) ∧
        (∀ k : Fin 3,9≤D.wt3 (planePoint x y k))) := by
  by_cases ha : 14≤planeLive D.a x y
  · exact Or.inl ha
  by_cases hi : 9≤D.wt1 (planePoint x y i)
  · exact Or.inr (Or.inl hi)
  by_cases hj : 9≤D.wt1 (planePoint x y j)
  · exact Or.inr (Or.inr (Or.inl hj))
  have hla := C.live_thirteen_le18 hr D hD
  have hwi := C.weight_eight_le18 hr D hD i
  have hwj := C.weight_eight_le18 hr D hD j
  obtain ⟨hb,hc,hbw,hcw⟩ := C.two_eights_pair_le18 hr D hD (by omega) i j hij
    (by omega) (by omega)
  exact Or.inr (Or.inr (Or.inr ⟨by omega,by omega,hbw,hcw⟩))

end Sl3Rank.PlaneSix

namespace Sl3Rank.Sl3.CommonPlanes
open Bits Matrix
set_option maxHeartbeats 2000000

/-- Actual tau, all eight regular common planes, every pair of distinct plane
points, and every ordinary decomposition of length at most eighteen. Applying
the theorem to a color permutation gives the same implication in each mode. -/
theorem Rec.plane65_two_eights_le18 (p : Rec) (hp : p∈commonPlanes) (h65 : p.plane65=true)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hA : planeLive D.a (vec 8 p.planeRec.x) (vec 8 p.planeRec.y)=13)
    (i j : Fin 3) (hij : i≠j)
    (hi : D.wt1 (planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) i)=8)
    (hj : D.wt1 (planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) j)=8) :
    planeLive D.b (vec 8 p.planeRec.x) (vec 8 p.planeRec.y)=14 ∧
    planeLive D.c (vec 8 p.planeRec.x) (vec 8 p.planeRec.y)=14 ∧
      (∀ k : Fin 3,9≤D.wt2 (planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) k)) ∧
      (∀ k : Fin 3,9≤D.wt3 (planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) k)) :=
  (p.planeSix hp h65).two_eights_pair_le18 hr D hD hA i j hij hi hj

theorem Rec.plane65_two_eights_guard_le18 (p : Rec) (hp : p∈commonPlanes) (h65 : p.plane65=true)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (i j : Fin 3) (hij : i≠j) :
    14≤planeLive D.a (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ∨
      9≤D.wt1 (planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) i) ∨
      9≤D.wt1 (planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) j) ∨
      (14≤planeLive D.b (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ∧
        14≤planeLive D.c (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ∧
        (∀ k : Fin 3,9≤D.wt2 (planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) k)) ∧
        (∀ k : Fin 3,9≤D.wt3 (planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) k))) :=
  (p.planeSix hp h65).two_eights_guard_le18 hr D hD i j hij

end Sl3Rank.Sl3.CommonPlanes
#print axioms Sl3Rank.PlaneSix.two_eights_guard_le18
#print axioms Sl3Rank.Sl3.CommonPlanes.Rec.plane65_two_eights_le18
#print axioms Sl3Rank.Sl3.CommonPlanes.Rec.plane65_two_eights_guard_le18
