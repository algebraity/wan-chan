import sl3_F_2.flag_near5_six_double_quotient18.PartialGroups
import sl3_F_2.rankone_group_projection_F2.Products
import sl3_F_2.alternating_three_projection_span_floors_F2.Maps

namespace Sl3Rank.AltThree.DoubleQuotient
open Matrix Bits Finset Sat
set_option maxHeartbeats 6000000
set_option maxRecDepth 100000
abbrev V2 := Fin 2 → F2
abbrev V4 := Fin 4 → F2

def quotientRows : List (ℕ × ℕ) := [(0,0),(2,4),(1,4),(3,4),(1,2),(2,5),(1,6),(3,5)]
def quotient (a : ℕ) : Matrix (Fin 2) (Fin 3) F2 :=
  ![vec 3 ((quotientRows.getD a (0,0)).1),vec 3 ((quotientRows.getD a (0,0)).2)]

def productTwo (u v : V2) : V4 := fun k => u (Fin.ofNat 2 (k.val/2))*v (Fin.ofNat 2 (k.val%2))

def doubleMap (a b : ℕ) : V9 →ₗ[F2] V4 where
  toFun M k := ∑ i : Fin 3,∑ j : Fin 3,
    quotient a (Fin.ofNat 2 (k.val/2)) i*quotient b (Fin.ofNat 2 (k.val%2)) j*
      M (Fin.ofNat 9 (3*i.val+j.val))
  map_add' M N := by
    funext k
    simp only [Pi.add_apply,mul_add,Finset.sum_add_distrib]
  map_smul' c M := by
    funext k
    change (∑ i : Fin 3,∑ j : Fin 3,_ * _ * (c * M (Fin.ofNat 9 (3*i.val+j.val))))=
      c*(∑ i : Fin 3,∑ j : Fin 3,_ * _ * M (Fin.ofNat 9 (3*i.val+j.val)))
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring

def imagesTable : List (List ℕ) := [[0,0,6],[1,4,2],[1,4,6],[1,4,8],[2,8,6],[1,4,10],[3,12,6],[1,2,4],[0,6,0],[1,6,4],[2,4,8],[1,10,4],[2,6,8],[1,14,4],[1,2,6],[1,6,2],[0,6,6],[3,4,8],[3,10,6],[3,6,10],[2,14,6],[1,2,8],[4,2,8],[5,2,8],[6,0,0],[9,2,8],[6,2,8],[13,2,8],[4,8,6],[1,12,2],[5,12,6],[9,4,8],[6,0,6],[9,12,10],[7,4,6],[1,2,12],[4,6,8],[5,6,12],[6,4,8],[9,10,12],[6,6,0],[13,14,12],[5,10,6],[1,14,2],[4,14,6],[11,4,8],[7,2,6],[11,14,10],[6,6,6]]
def imageCodes (a b : Fin 7) : List ℕ := imagesTable.getD (7*a.val+b.val) []

theorem quotient_kernel_checked : ∀ a : Fin 7,∀ v : Fin 8,
    quotient (a.val+1)*ᵥ vec 3 v.val=0 ↔ v.val=0 ∨ v.val=a.val+1 := by decide +kernel

theorem images_checked : ∀ a b : Fin 7,∀ i : Fin 3,
    doubleMap (a.val+1) (b.val+1) (vec 9 (sliceCodes i))=vec 4 ((imageCodes a b).getD i.val 0) := by
  decide +kernel

theorem image_rank_checked : ∀ a b : Fin 7,
    (imageCodes a b).length=3 ∧ rankRows 4 (imageCodes a b)=(if a=b then 1 else 3) := by
  decide +kernel

theorem doubleMap_product (a b : ℕ) (u v : V3) :
    doubleMap a b (productVector u v)=productTwo (quotient a*ᵥ u) (quotient b*ᵥ v) := by
  funext k
  let A : Fin 3 → F2 := quotient a (Fin.ofNat 2 (k.val/2))
  let B : Fin 3 → F2 := quotient b (Fin.ofNat 2 (k.val%2))
  change (∑ i : Fin 3,∑ j : Fin 3,A i*B j*productVector u v (Fin.ofNat 9 (3*i.val+j.val)))=
    ((∑ i : Fin 3,A i*u i)*(∑ j : Fin 3,B j*v j))
  calc
    _ = ∑ i : Fin 3,∑ j : Fin 3,(A i*u i)*(B j*v j) := by
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro j _
      rw [GroupProjection.product_entry]
      ring
    _ = _ := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro i _
      rw [Finset.mul_sum]


theorem image_alt_lower (a b : Fin 7) (hab : a≠b) :
    3≤Module.finrank F2 (altSpace.map (doubleMap (a.val+1) (b.val+1))) := by
  have hs : spanL 4 (imageCodes a b)≤altSpace.map (doubleMap (a.val+1) (b.val+1)) := by
    apply spanL_le_iff.2
    intro m hm
    obtain ⟨i,hi,he⟩ := List.getElem_of_mem hm
    have hi3 : i<3 := by rw [← (image_rank_checked a b).1];exact hi
    have hEq := images_checked a b ⟨i,hi3⟩
    rw [getD_of_lt _ 0 hi,he] at hEq
    exact ⟨vec 9 (sliceCodes ⟨i,hi3⟩),ProjectedSpanFloors.slice_mem_alt _,hEq⟩
  have hd : Module.finrank F2 (spanL 4 (imageCodes a b))=3 := by
    rw [← rankRows_eq,(image_rank_checked a b).2,if_neg hab]
  have hh := Submodule.finrank_mono hs
  rwa [hd] at hh

end Sl3Rank.AltThree.DoubleQuotient
#print axioms Sl3Rank.AltThree.DoubleQuotient.image_alt_lower
