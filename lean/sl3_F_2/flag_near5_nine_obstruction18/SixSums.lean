import sl3_F_2.flag_near5_nine_obstruction18.SixCompression

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

def aggregateSix {ι : Type*} [Fintype ι] (S : Finset ι) (u w v : ι → V3)
    (a : Fin 7) (l : Fin 6) : V3 := ∑ t∈S,coefficientSix a (u t) (v t) l • w t

theorem six_weighted_sum {ι : Type*} [Fintype ι] (S : Finset ι) (u w v : ι → V3)
    (a : Fin 7) (hu : ∀ t∈S,vec 3 (a.val+1) ⬝ᵥ u t=0)
    (i j k : Fin 3) :
    (∑ t∈S,u t j*w t i*v t k)=
      ∑ l : Fin 6,aggregateSix S u w v a l i*halfLeft a l j*halfRight l k := by
  calc
    _ = ∑ t∈S,∑ l : Fin 6,coefficientSix a (u t) (v t) l*w t i*halfLeft a l j*halfRight l k := by
      apply sum_congr rfl
      intro t ht
      calc
        _ = (u t j*v t k)*w t i := by ring
        _ = (∑ l : Fin 6,coefficientSix a (u t) (v t) l*halfLeft a l j*halfRight l k)*w t i := by
          rw [six_decompose a (u t) (v t) (hu t ht) j k]
        _ = _ := by
          rw [Finset.sum_mul]
          apply sum_congr rfl
          intro l _
          ring
    _ = ∑ l : Fin 6,∑ t∈S,coefficientSix a (u t) (v t) l*w t i*halfLeft a l j*halfRight l k :=
      Finset.sum_comm
    _ = _ := by simp only [aggregateSix,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Finset.sum_mul]

end Sl3Rank.AltThree.PlaneGeometry
#print axioms Sl3Rank.AltThree.PlaneGeometry.six_weighted_sum
