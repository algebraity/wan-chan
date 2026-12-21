import sl3_F_2.flag_near5_tight_four_obstruction18.Partition

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

theorem quotient_zero_on_I (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (t : Fin 18) (ht : t∈activeSlots D.a (vec 8 1)) : quotientRows *ᵥ D.b t=0 := by
  classical
  have hs := shared_five_block D hD 1 (by decide +kernel) ha hc
  rw [hs.1] at ht
  exact quotient_zero_of_vanish _ (mem_filter.1 ht).2

theorem quotient_zero_on_K (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hb : D.wt2 (vec 8 1)=4) (t : Fin 18) (ht : t∈activeSlots D.b (vec 8 1)) :
    quotientRows *ᵥ D.a t=0 ∧ quotientRows *ᵥ D.c t=0 := by
  classical
  have hs := tight_four_block D hD 1 (by decide +kernel) hb
  have hta : t∈zeroSlots D.a (radical tau (vec 8 1)) := by rw [hs.1];exact ht
  have htc : t∈zeroSlots D.c (radical tau (vec 8 1)) := by rw [hs.2.1];exact ht
  exact ⟨quotient_zero_of_vanish _ (mem_filter.1 hta).2,quotient_zero_of_vanish _ (mem_filter.1 htc).2⟩

theorem quotient_common_on_I (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (s t : Fin 18) (hs : s∈activeSlots D.a (vec 8 1)) (ht : t∈activeSlots D.a (vec 8 1)) :
    quotientRows *ᵥ D.a s=quotientRows *ᵥ D.a t ∧ quotientRows *ᵥ D.c s=quotientRows *ᵥ D.c t := by
  have hh (i : Fin 3) := frame_common_both D hD ha hc _ (quotientRows_mem i) s t hs ht
  constructor
  · funext i
    change quotientRows i ⬝ᵥ D.a s=quotientRows i ⬝ᵥ D.a t
    simpa only [dotProduct_comm] using (hh i).1
  · funext i
    change quotientRows i ⬝ᵥ D.c s=quotientRows i ⬝ᵥ D.c t
    simpa only [dotProduct_comm] using (hh i).2

/-- The full B lift in the common five-slot block contributes zero to every
AC-restricted coefficient. -/
theorem ac_sum_I_zero (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (i j k : Fin 3) :
    ∑ t∈activeSlots D.a (vec 8 1),
      (sliceRows *ᵥ D.b t) i*(quotientRows *ᵥ D.a t) j*(quotientRows *ᵥ D.c t) k=0 := by
  classical
  let I := activeSlots D.a (vec 8 1)
  have hI : I.Nonempty := card_pos.1 (by change 0<D.wt1 (vec 8 1);omega)
  obtain ⟨s,hs⟩ := hI
  have hz := congrFun (congrArg sliceRows.mulVecLin (frame_middle_sum_zero D hD ha hc)) i
  simp only [map_sum,map_zero,Finset.sum_apply,Pi.zero_apply,Matrix.mulVecLin_apply] at hz
  have he : (∑ t∈I,(sliceRows *ᵥ D.b t) i*(quotientRows *ᵥ D.a t) j*(quotientRows *ᵥ D.c t) k)=
      ∑ t∈I,(sliceRows *ᵥ D.b t) i*(quotientRows *ᵥ D.a s) j*(quotientRows *ᵥ D.c s) k := by
    apply sum_congr rfl
    intro t ht
    have hh := quotient_common_on_I D hD ha hc t s ht hs
    rw [hh.1,hh.2]
  rw [he,← Finset.sum_mul,← Finset.sum_mul]
  rw [hz]
  simp

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.ac_sum_I_zero
