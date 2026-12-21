import sl3_F_2.multiset_floor_chain.PointFormat

namespace Sl3Rank.Sl3
open Matrix Bits
set_option maxHeartbeats 4000000

private theorem ann_span_two (x y : Fin 8 → F2) (g : Fin 8 → F2)
    (hx : g ⬝ᵥ x = 0) (hy : g ⬝ᵥ y = 0) (q : Fin 4) :
    (bitF q 0 • x + bitF q 1 • y) ⬝ᵥ g = 0 := by
  rw [add_dotProduct,smul_dotProduct,smul_dotProduct,dotProduct_comm x g,
    dotProduct_comm y g,hx,hy]
  simp

theorem pointProjection_inverse (p : PointProjection) (hok : pointProjectionOK p = true)
    (g : Fin 8 → F2) (hx : g ⬝ᵥ vec 8 p.x = 0) (hy : g ⬝ᵥ vec 8 p.y = 0) :
    p.N *ᵥ (p.M *ᵥ g) = g := by
  have hr : ∀ i : Fin 8, ∃ q : Fin 4,
      ((p.N*p.M)-(1 : Matrix (Fin 8) (Fin 8) F2)) i =
        bitF q 0 • vec 8 p.x + bitF q 1 • vec 8 p.y := by
    simp only [pointProjectionOK,Bool.and_eq_true] at hok
    exact of_decide_eq_true hok.1
  have hz : ((p.N*p.M)-(1 : Matrix (Fin 8) (Fin 8) F2)) *ᵥ g = 0 := by
    funext i
    obtain ⟨q,hq⟩ := hr i
    change (((p.N*p.M)-(1 : Matrix (Fin 8) (Fin 8) F2)) i) ⬝ᵥ g = 0
    rw [hq]
    exact ann_span_two _ _ g hx hy q
  rw [Matrix.sub_mulVec,Matrix.one_mulVec] at hz
  have he : (p.N*p.M) *ᵥ g = g := sub_eq_zero.mp hz
  rw [Matrix.mulVec_mulVec]
  exact he

theorem pointProjection_evaluation (p : PointProjection) (hok : pointProjectionOK p = true)
    (c : PointCover) (hc : c ∈ p.covers) (g : Fin 8 → F2)
    (hx : g ⬝ᵥ vec 8 p.x = 0) (hy : g ⬝ᵥ vec 8 p.y = 0) :
    (p.M *ᵥ g) ⬝ᵥ vec 6 c.mask = g ⬝ᵥ vec 8 c.y := by
  simp only [pointProjectionOK,Bool.and_eq_true] at hok
  have hall := List.all_eq_true.mp hok.2 c hc
  simp only [Bool.and_eq_true] at hall
  have hq : ∃ q : Fin 4, p.Mᵀ *ᵥ vec 6 c.mask - vec 8 c.y =
      bitF q 0 • vec 8 p.x + bitF q 1 • vec 8 p.y := by
    exact of_decide_eq_true hall.1.2
  obtain ⟨q,hq⟩ := hq
  have hz : (p.Mᵀ *ᵥ vec 6 c.mask - vec 8 c.y) ⬝ᵥ g = 0 := by
    rw [hq]
    exact ann_span_two _ _ g hx hy q
  rw [sub_dotProduct] at hz
  have he := sub_eq_zero.mp hz
  rw [dotProduct_comm,Matrix.dotProduct_mulVec,← Matrix.mulVec_transpose,he,
    dotProduct_comm]

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.pointProjection_inverse
#print axioms Sl3Rank.Sl3.pointProjection_evaluation
