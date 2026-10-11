import P_6_3.sparse_product_minor_check.NatMatrixEquality
import P_6_3.plane_support_transport_cover.PlaneTransportCover

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

/-- The natural row-product identity has the exact vector orientation needed
for any dimensional support-list cover. -/
theorem input_list_inclusion_of_nat_check {d m : Nat}
    (p : Matrix (Fin 6) (Fin 6) F3) (source : Fin m → VecIn) (target : Fin d → VecIn)
    (coefficients : Matrix (Fin m) (Fin d) F3)
    (h : NatProductsEqual (natMatrix m 6 source) (natMatrix 6 6 p.transpose)
      (natMatrix m d coefficients) (natMatrix d 6 target)) :
    ∀ a,p.mulVec (source a)=combine target (coefficients a) := by
  have hm := matrix_products_equal_of_nat_check source p.transpose coefficients target h
  intro a
  funext i
  have he := congrFun (congrFun hm a) i
  change (∑ j : Fin 6,source a j*p i j) = (∑ j : Fin d,coefficients a j*target j i) at he
  calc
    (p.mulVec (source a)) i = ∑ j : Fin 6,source a j*p i j := by
      unfold Matrix.mulVec dotProduct
      apply Finset.sum_congr rfl
      intro j _
      ring
    _ = ∑ j : Fin d,coefficients a j*target j i := he
    _ = combine target (coefficients a) i := rfl

/-- A modular cover identity transfers an arbitrary source support lower
bound. The source bound must hold for every ordinary length14 formula. -/
theorem nat_included_transport_lower {d m : Nat}
    (p : Matrix (Fin 6) (Fin 6) F3) (q inv : Matrix (Fin 11) (Fin 11) F3)
    (ht : ProductTransport p q) (hi : inv*q=1)
    (source : Fin m → VecIn) (target : Fin d → VecIn)
    (coefficients : Matrix (Fin m) (Fin d) F3)
    (h : NatProductsEqual (natMatrix m 6 source) (natMatrix 6 6 p.transpose)
      (natMatrix m d coefficients) (natMatrix d 6 target))
    (sourceLower targetLower : Nat) (hle : targetLower≤sourceLower)
    (hl : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut),
      coefficientExact u v w → sourceLower≤count u source)
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    targetLower≤count u target :=
  transported_included_weaker_lower p q inv ht hi source target coefficients
    (input_list_inclusion_of_nat_check p source target coefficients h)
    sourceLower targetLower hle hl u v w he

#print axioms input_list_inclusion_of_nat_check
#print axioms nat_included_transport_lower
end
end TanukiP63.Support
