import sl3_F_2.flag_near5_exclusion18.TwoModeSeparator
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Fast
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits
open Sl3.FlagFour.Finite.Leaves
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def tensorIndexEquiv : Fin 4 × (Fin 7 × Fin 7) ≃ Fin 196 :=
 (Equiv.prodCongr (Equiv.refl (Fin 4)) (finProdFinEquiv (m:=7) (n:=7))).trans
   (finProdFinEquiv (m:=4) (n:=49))

theorem tensor_index_value (k : Fin 4) (i j : Fin 7) :
 (tensorIndexEquiv (k,i,j)).val=49*k.val+7*i.val+j.val := by
 change j.val+7*i.val+49*k.val=49*k.val+7*i.val+j.val
 omega

def literalTensor196 (n : ℕ) : Tensor3 (Fin 4) (Fin 7) (Fin 7) :=
 fun k i j => bitF n (49*k.val+7*i.val+j.val)

theorem tensorFunctional_literal (mask target : ℕ) :
 tensorFunctional mask (literalTensor196 target)=vec 196 mask ⬝ᵥ vec 196 target := by
 let f (k : Fin 4) (i j : Fin 7) :=
   bitF mask (49*k.val+7*i.val+j.val)*bitF target (49*k.val+7*i.val+j.val)
 have hp : (∑ j : Fin 7,∑ i : Fin 7,∑ k : Fin 4,f k i j)=
     ∑ k : Fin 4,∑ i : Fin 7,∑ j : Fin 7,f k i j := by
   calc
    _ = ∑ j : Fin 7,∑ k : Fin 4,∑ i : Fin 7,f k i j := by
      apply sum_congr rfl;intro j _;exact sum_comm
    _ = ∑ k : Fin 4,∑ j : Fin 7,∑ i : Fin 7,f k i j := sum_comm
    _ = _ := by apply sum_congr rfl;intro k _;exact sum_comm
 have he := Fintype.sum_equiv tensorIndexEquiv
   (fun x : Fin 4 × (Fin 7 × Fin 7) => f x.1 x.2.1 x.2.2)
   (fun d : Fin 196 => bitF mask d.val*bitF target d.val) (by
     intro x;rw [tensor_index_value])
 rw [Fintype.sum_prod_type] at he
 simp_rw [Fintype.sum_prod_type] at he
 exact hp.trans he

def packedSlotTensor (q b c : ℕ) : ℕ := packBits 196 (fun d =>
 q.testBit (d/49) && b.testBit ((d/7)%7) && c.testBit (d%7))

theorem tensor_index_arithmetic : ∀ (k : Fin 4) (i j : Fin 7),
 49*k.val+7*i.val+j.val<196 ∧ (49*k.val+7*i.val+j.val)/49=k.val ∧
 ((49*k.val+7*i.val+j.val)/7)%7=i.val ∧ (49*k.val+7*i.val+j.val)%7=j.val := by
 decide +kernel

theorem packedSlotTensor_entry (q b c : ℕ) (k : Fin 4) (i j : Fin 7) :
 bitF (packedSlotTensor q b c) (49*k.val+7*i.val+j.val)=vec 4 q k*vec 7 b i*vec 7 c j := by
 obtain ⟨hlt,hk,hi,hj⟩ := tensor_index_arithmetic k i j
 unfold bitF packedSlotTensor vec
 rw [testBit_packBits,hk,hi,hj]
 simp only [decide_eq_true hlt,Bool.true_and]
 cases hq : q.testBit k.val <;> cases hb : b.testBit i.val <;> cases hc : c.testBit j.val <;>
   simp [bitF,hq,hb,hc]

theorem tensorFunctional_outer (mask : ℕ) (a : Fin 4 → F2) (b c : Fin 7 → F2) :
 tensorFunctional mask (fun k i j => a k*b i*c j)=
   b ⬝ᵥ (separatorMatrix mask a*ᵥ c) := by
 simp only [tensorFunctional,separatorMatrix,separatorRow,mulVec,dotProduct,sum_mul,mul_sum]
 rw [sum_comm]
 apply sum_congr rfl
 intro i _
 apply sum_congr rfl
 intro j _
 apply sum_congr rfl
 intro k _
 ring

/-- Kernel-checked packed Boolean pairings imply the original full bilinear
separator premise. The packed generator equation is explicit and checked. -/
theorem packed_bilinear_zero (mask q b c g : ℕ)
 (hg : g=packedSlotTensor q b c) (hz : dotBool 196 mask g=false) :
 vec 7 b ⬝ᵥ (separatorMatrix mask (vec 4 q)*ᵥ vec 7 c)=0 := by
 have hh := (dotBool_zero 196 mask g).1 hz
 rw [← tensorFunctional_literal,hg] at hh
 have hp : literalTensor196 (packedSlotTensor q b c)=
     (fun k i j => vec 4 q k*vec 7 b i*vec 7 c j) := by
   funext k i j
   exact packedSlotTensor_entry q b c k i j
 rw [hp,tensorFunctional_outer] at hh
 exact hh

theorem packed_target_one (mask target : ℕ) (h : dotBool 196 mask target=true) :
 tensorFunctional mask (literalTensor196 target)=1 := by
 rw [tensorFunctional_literal]
 exact (dotBool_one 196 mask target).1 h
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.packed_bilinear_zero
#print axioms Sl3Rank.BinaryMinor.packed_target_one
