import P_6_2.support_averaging_lower_bound.Averaging
import P_6_2.three_evaluation_product_normalization.Packet

open scoped BigOperators
namespace TanukiP62.InputContraction
open Support ThreeEvaluation Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

def tail (s : Fin 13) : Fin 16 := s.succ.succ.succ

def prefixActivity (a : VecIn) : Nat :=
  ∑ h : Fin 3, if linearEval (selected h) a ≠ 0 then 1 else 0

def tailRows (u : Fin 16 → VecIn) : Fin 13 → VecIn := fun s => u (tail s)

theorem prefix_activity_le (a : VecIn) : prefixActivity a ≤ 3 := by
  unfold prefixActivity
  calc
    _ ≤ ∑ _ : Fin 3, (1 : Nat) := Finset.sum_le_sum (by intro h hh; split_ifs <;> omega)
    _ = 3 := by simp

theorem point_support_split (u : Fin 16 → VecIn) (a : VecIn)
    (hs : ∀ h : Fin 3, u (slot h) = selected h) :
    count u (fun _ : Fin 1 => a) = prefixActivity a + count (tailRows u) (fun _ : Fin 1 => a) := by
  rw [count_eq_sum,count_eq_sum]
  unfold prefixActivity
  rw [Fin.sum_univ_add (a := 3) (b := 13)]
  congr 1
  · apply Finset.sum_congr rfl
    intro h hh
    have hp : h.castAdd 13 = slot h := Fin.ext rfl
    simp only [Active,hp,hs,exists_const]

theorem tail_support (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w) (a : VecIn) (ha : a ≠ 0)
    (hs : ∀ h : Fin 3, u (slot h) = selected h) :
    6 ≤ prefixActivity a + count (tailRows u) (fun _ : Fin 1 => a) := by
  rw [← point_support_split u a hs]
  exact point_support u v w he a ha

theorem swap_exact {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : coefficientExact u v w) : coefficientExact v u w := by
  intro i j k
  have ht : tensor j i k = tensor i j k := by simp [tensor,Nat.add_comm]
  rw [← ht,← he j i k]
  apply Finset.sum_congr rfl
  intro s hh
  ring

/-- Every subset of 8 plus the actual prefix activity contains an active tail.
The proof leaves the independent input factors and every old auxiliary intact. -/
theorem tail_clause (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w) (a : VecIn) (ha : a ≠ 0)
    (hs : ∀ h : Fin 3, u (slot h) = selected h)
    (positions : Finset (Fin 13)) (hc : positions.card = 8 + prefixActivity a) :
    ∃ s ∈ positions, linearEval (u (tail s)) a ≠ 0 := by
  classical
  by_contra hn
  push Not at hn
  have hi : ∀ s ∈ positions, ¬Active (tailRows u) (fun _ : Fin 1 => a) s := by
    intro s hs' ⟨b,hb⟩
    exact hb (hn s hs')
  have hh := support_plus_inactive_le (tailRows u) (fun _ : Fin 1 => a) positions hi
  have hp := tail_support u v w he a ha hs
  omega

theorem decoded_selected (u : InputBits)
    (hs : ∀ h : Fin 3, ∀ i : Fin 6, u (slot h) i = encode (selected h i)) :
    ∀ h : Fin 3, (fun i => value (u (slot h) i)) = selected h := by
  intro h
  funext i
  rw [hs,value_encode]

#print axioms point_support_split
#print axioms tail_support
#print axioms swap_exact
#print axioms tail_clause
#print axioms decoded_selected
end
end TanukiP62.InputContraction
