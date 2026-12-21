import sl3_F_2.rankone_group_projection_F2.Products

namespace Sl3Rank.AltThree.DoubleQuotient
open Matrix Finset
set_option maxHeartbeats 2200000
set_option maxRecDepth 100000

noncomputable def lineCoeff (a c : V3) : F2 := by
  classical
  exact if a=0 ∨ c=0 then 0 else 1

theorem product_zero_left (c : V3) : productVector 0 c=0 := by funext i;exact zero_mul _
theorem product_zero_right (a : V3) : productVector a 0=0 := by funext i;exact mul_zero _

theorem line_product (α γ a c : V3) (hA : a=0 ∨ a=α) (hC : c=0 ∨ c=γ) :
    productVector a c=lineCoeff a c • productVector α γ := by
  classical
  by_cases ha : a=0
  · rw [ha,product_zero_left]
    simp [lineCoeff]
  by_cases hc : c=0
  · rw [hc,product_zero_right]
    simp [lineCoeff]
  have heA := hA.resolve_left ha
  have heC := hC.resolve_left hc
  have hm : lineCoeff a c=1 := by simp only [lineCoeff,ha,hc,or_self,ite_false]
  rw [hm,one_smul,heA,heC]

noncomputable def aggregate {ι : Type*} [DecidableEq ι] (S : Finset ι)
    (a c b : ι → V3) : V3 := ∑ t∈S,lineCoeff (a t) (c t) • b t

theorem line_weighted_sum {ι : Type*} [DecidableEq ι] (S : Finset ι)
    (a c b : ι → V3) (α γ : V3) (hA : ∀ t∈S,a t=0 ∨ a t=α) (hC : ∀ t∈S,c t=0 ∨ c t=γ)
    (i j k : Fin 3) :
    (∑ t∈S,a t i*b t j*c t k)=α i*aggregate S a c b j*γ k := by
  classical
  unfold aggregate
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
  rw [Finset.mul_sum,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro t ht
  have hh := congrFun (line_product α γ (a t) (c t) (hA t ht) (hC t ht))
    (Fin.ofNat 9 (3*i.val+k.val))
  simp only [GroupProjection.product_entry,Pi.smul_apply,smul_eq_mul] at hh
  calc
    _ = (a t i*c t k)*b t j := by ring
    _ = _ := by rw [hh];ring

end Sl3Rank.AltThree.DoubleQuotient
#print axioms Sl3Rank.AltThree.DoubleQuotient.line_weighted_sum
