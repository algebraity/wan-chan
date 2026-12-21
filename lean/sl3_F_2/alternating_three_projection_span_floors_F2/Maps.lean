import sl3_F_2.alternating_three_projection_span_floors_F2.Two
import sl3_F_2.alternating_three_projection_rank2_F2.Main

namespace Sl3Rank.AltThree.ProjectedSpanFloors
open Matrix Bits Finset
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

def twoRowMap (a b : V3) : V9 →ₗ[F2] V6 where
  toFun M j := ∑ k : Fin 3, (if j.val<3 then a k else b k)*M (Fin.ofNat 9 (3*k.val+j.val%3))
  map_add' M N := by
    funext j
    simp [mul_add,Finset.sum_add_distrib]
  map_smul' c M := by
    funext j
    simp [smul_eq_mul,Finset.mul_sum,mul_left_comm]

def oneRowMap (a : V3) : V9 →ₗ[F2] V3 where
  toFun M j := ∑ k : Fin 3,a k*M (Fin.ofNat 9 (3*k.val+j.val))
  map_add' M N := by
    funext j
    simp [mul_add,Finset.sum_add_distrib]
  map_smul' c M := by
    funext j
    simp [smul_eq_mul,Finset.mul_sum,mul_left_comm]

theorem two_products_checked : ∀ a b u v : Fin 8,
    twoRowMap (vec 3 a.val) (vec 3 b.val) (productVector (vec 3 u.val) (vec 3 v.val))=
      ProjectionTwo.product ![vec 3 a.val ⬝ᵥ vec 3 u.val,vec 3 b.val ⬝ᵥ vec 3 u.val] (vec 3 v.val) := by
  decide +kernel

theorem one_products_checked : ∀ a u v : Fin 8,
    oneRowMap (vec 3 a.val) (productVector (vec 3 u.val) (vec 3 v.val))=
      (vec 3 a.val ⬝ᵥ vec 3 u.val) • vec 3 v.val := by
  decide +kernel

theorem twoRowMap_product (a b u v : V3) :
    twoRowMap a b (productVector u v)=ProjectionTwo.product ![a ⬝ᵥ u,b ⬝ᵥ u] v := by
  obtain ⟨a,ha,rfl⟩ := Sl3.exists_vec 3 a
  obtain ⟨b,hb,rfl⟩ := Sl3.exists_vec 3 b
  obtain ⟨u,hu,rfl⟩ := Sl3.exists_vec 3 u
  obtain ⟨v,hv,rfl⟩ := Sl3.exists_vec 3 v
  exact two_products_checked ⟨a,ha⟩ ⟨b,hb⟩ ⟨u,hu⟩ ⟨v,hv⟩

theorem oneRowMap_product (a u v : V3) : oneRowMap a (productVector u v)=(a ⬝ᵥ u) • v := by
  obtain ⟨a,ha,rfl⟩ := Sl3.exists_vec 3 a
  obtain ⟨u,hu,rfl⟩ := Sl3.exists_vec 3 u
  obtain ⟨v,hv,rfl⟩ := Sl3.exists_vec 3 v
  exact one_products_checked ⟨a,ha⟩ ⟨u,hu⟩ ⟨v,hv⟩

theorem two_slices_checked : ∀ a b : Fin 8,∀ i : Fin 3,
    twoRowMap (vec 3 a.val) (vec 3 b.val) (vec 9 (sliceCodes i))=
      ProjectionTwo.slice (ProjectionTwo.projectedTensor a.val b.val) i := by
  decide +kernel

theorem one_slices_checked : ∀ a : Fin 8,∀ i : Fin 3,
    oneRowMap (vec 3 a.val) (vec 9 (sliceCodes i))=vec 3 (ProjectionOne.contractionRows a.val i) := by
  decide +kernel

theorem slice_mem_alt (i : Fin 3) : vec 9 (sliceCodes i)∈altSpace := by
  apply vec_mem_spanL
  fin_cases i <;> simp [sliceCodes,altCodes]

end Sl3Rank.AltThree.ProjectedSpanFloors
#print axioms Sl3Rank.AltThree.ProjectedSpanFloors.twoRowMap_product
#print axioms Sl3Rank.AltThree.ProjectedSpanFloors.two_slices_checked
