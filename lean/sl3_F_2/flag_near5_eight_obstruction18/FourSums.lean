import sl3_F_2.flag_near5_eight_obstruction18.FourCompression

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

def aggregateFour {ι : Type*} [Fintype ι] (S : Finset ι) (u w v : ι → V3)
    (a b : Fin 7) (l : Fin 4) : V3 := ∑ t∈S,coefficientFour a b (u t) (v t) l • w t

theorem four_weighted_sum {ι : Type*} [Fintype ι] (S : Finset ι) (u w v : ι → V3)
    (a b : Fin 7) (hu : ∀ t∈S,vec 3 (a.val+1) ⬝ᵥ u t=0)
    (hv : ∀ t∈S,vec 3 (b.val+1) ⬝ᵥ v t=0) (i j k : Fin 3) :
    (∑ t∈S,u t j*w t i*v t k)=
      ∑ l : Fin 4,aggregateFour S u w v a b l i*tensorLeft a l j*tensorRight b l k := by
  calc
    _ = ∑ t∈S,∑ l : Fin 4,coefficientFour a b (u t) (v t) l*w t i*tensorLeft a l j*tensorRight b l k := by
      apply sum_congr rfl
      intro t ht
      calc
        _ = (u t j*v t k)*w t i := by ring
        _ = (∑ l : Fin 4,coefficientFour a b (u t) (v t) l*tensorLeft a l j*tensorRight b l k)*w t i := by
          rw [four_decompose a b (u t) (v t) (hu t ht) (hv t ht) j k]
        _ = _ := by
          rw [Finset.sum_mul]
          apply sum_congr rfl
          intro l _
          ring
    _ = ∑ l : Fin 4,∑ t∈S,coefficientFour a b (u t) (v t) l*w t i*tensorLeft a l j*tensorRight b l k :=
      Finset.sum_comm
    _ = _ := by simp only [aggregateFour,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Finset.sum_mul]

end Sl3Rank.AltThree.PlaneGeometry
#print axioms Sl3Rank.AltThree.PlaneGeometry.four_weighted_sum
