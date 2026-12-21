import sl3_F_2.low_weight_directions18.Refinements

namespace Sl3Rank.TriangleFreeResidual
open Finset Matrix
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def bitWeight {n : ℕ} (b : Fin n → Bool) : ℕ := (univ.filter fun j => b j=true).card
def bitDistance {n : ℕ} (a b : Fin n → Bool) : ℕ := (univ.filter fun j => a j≠b j).card

theorem weight_eq_sum {n : ℕ} (b : Fin n → Bool) :
    (bitWeight b : ℤ)=∑ j,if b j=true then (1 : ℤ) else 0 := by
  unfold bitWeight
  rw [card_filter]
  simp only [Nat.cast_sum,Nat.cast_ite,Nat.cast_one,Nat.cast_zero]

theorem distance_eq_sum {n : ℕ} (a b : Fin n → Bool) :
    (bitDistance a b : ℤ)=∑ j,if a j≠b j then (1 : ℤ) else 0 := by
  unfold bitDistance
  rw [card_filter]
  simp only [Nat.cast_sum,Nat.cast_ite,Nat.cast_one,Nat.cast_zero]

/-- The integral consecutive-root bound for a column of nine binary words. -/
theorem nine_column_bound (b : Fin 9 → Bool) :
    (∑ a : Fin 9,∑ c : Fin 9,if b a≠b c then (1 : ℤ) else 0)≤
      8*(∑ a : Fin 9,if b a=true then (1 : ℤ) else 0)+12 := by
  exact (by decide +kernel : ∀ b : Fin 9 → Bool,
    (∑ a : Fin 9,∑ c : Fin 9,if b a≠b c then (1 : ℤ) else 0)≤
      8*(∑ a : Fin 9,if b a=true then (1 : ℤ) else 0)+12) b

theorem nine_weight_five_impossible (u : Fin 9 → Fin 17 → Bool)
    (hw : ∀ a,bitWeight (u a)=5)
    (hd : ∀ a c,a≠c → 8≤bitDistance (u a) (u c)) : False := by
  have lo : (576 : ℤ)≤∑ a : Fin 9,∑ c : Fin 9,(bitDistance (u a) (u c) : ℤ) := by
    have h := sum_le_sum (s := (univ : Finset (Fin 9))) fun a _ =>
      sum_le_sum (s := (univ : Finset (Fin 9))) fun c _ =>
        show (if a≠c then (8 : ℤ) else 0)≤(bitDistance (u a) (u c) : ℤ) from by
          split_ifs with hne
          · exact_mod_cast hd a c hne
          · exact_mod_cast Nat.zero_le _
    have he : (∑ a : Fin 9,∑ c : Fin 9,if a≠c then (8 : ℤ) else 0)=576 := by decide +kernel
    rwa [he] at h
  have hi : (∑ a : Fin 9,∑ c : Fin 9,(bitDistance (u a) (u c) : ℤ))≤564 := by
    simp_rw [distance_eq_sum]
    have heq : (∑ a : Fin 9,∑ c : Fin 9,∑ j : Fin 17,if u a j≠u c j then (1 : ℤ) else 0)=
        ∑ j : Fin 17,∑ a : Fin 9,∑ c : Fin 9,if u a j≠u c j then (1 : ℤ) else 0 := by
      calc
        _ = ∑ a : Fin 9,∑ j : Fin 17,∑ c : Fin 9,if u a j≠u c j then (1 : ℤ) else 0 := by
          apply sum_congr rfl
          intro a _
          exact sum_comm
        _ = _ := sum_comm
    rw [heq]
    have hb := sum_le_sum (s := (univ : Finset (Fin 17))) fun j _ => nine_column_bound (fun a => u a j)
    have he : (∑ j : Fin 17,(8*(∑ a : Fin 9,if u a j=true then (1 : ℤ) else 0)+12))=564 := by
      rw [sum_add_distrib,← mul_sum,sum_comm]
      simp_rw [← weight_eq_sum,hw]
      decide +kernel
    exact he ▸ hb
  omega

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.nine_weight_five_impossible
