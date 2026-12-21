import sl3_F_2.flag_near5_eight_obstruction18.PlaneSpaces

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits Superspaces
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

def fixedLeft (u : V3) : V3 →ₗ[F2] V9 where
  toFun v := productVector u v
  map_add' v w := by funext i;simp [productVector,mul_add]
  map_smul' c v := by funext i;simp [productVector,smul_eq_mul,mul_left_comm]

theorem plane_bounds : ∀ a : Fin 7,((planeCodes a).all fun x => decide (x<8))=true := by decide +kernel

theorem product_basis_mem (a b : Fin 7) (x y : ℕ) (hx : x∈planeCodes a) (hy : y∈planeCodes b) :
    productVector (vec 3 x) (vec 3 y)∈tensorSpace a b := by
  have hx8 : x<8 := of_decide_eq_true (List.all_eq_true.1 (plane_bounds a) x hx)
  have hy8 : y<8 := of_decide_eq_true (List.all_eq_true.1 (plane_bounds b) y hy)
  rw [← product_code_checked ⟨x,hx8⟩ ⟨y,hy8⟩]
  apply vec_mem_spanL
  exact List.mem_flatMap.2 ⟨x,hx,List.mem_map.2 ⟨y,hy,rfl⟩⟩

/-- Tensor products of arbitrary vectors in the two planes lie in their
four-generator tensor space. -/
theorem product_mem (a b : Fin 7) (u v : V3) (hu : u∈planeSpace a) (hv : v∈planeSpace b) :
    productVector u v∈tensorSpace a b := by
  have hright (x : ℕ) (hx : x∈planeCodes a) :
      planeSpace b≤(tensorSpace a b).comap (fixedLeft (vec 3 x)) := by
    apply spanL_le_iff.2
    intro y hy
    exact product_basis_mem a b x y hx hy
  have hleft : planeSpace a≤(tensorSpace a b).comap (GroupProjection.fixedRight v) := by
    apply spanL_le_iff.2
    intro x hx
    exact hright x hx hv
  exact hleft hu

end Sl3Rank.AltThree.PlaneGeometry
#print axioms Sl3Rank.AltThree.PlaneGeometry.product_mem
