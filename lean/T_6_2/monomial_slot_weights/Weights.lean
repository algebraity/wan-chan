import T_6_2.contraction_rank_constraints.Contraction
import Mathlib.Tactic

open scoped BigOperators
namespace TanukiT62.MonomialWeights
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

def rows (i : Fin 6) : Fin (6-i.val) → Fin 6 := fun t => ⟨i.val+t.val, by omega⟩
def cols (i : Fin 6) : Fin (6-i.val) → Fin 6 := fun t => ⟨t.val, by omega⟩

theorem monomial_minor : ∀ i : Fin 6,
    (Contraction.matrix (Pi.single i 1)).submatrix (rows i) (cols i) =
      (1 : Matrix (Fin (6-i.val)) (Fin (6-i.val)) F2) := by decide +kernel

theorem monomial_rank_lower (i : Fin 6) :
    6-i.val ≤ (Contraction.matrix (Pi.single i 1)).rank := by
  apply Contraction.minor_rank_lower _ (rows i) (cols i) 1
  rw [monomial_minor, Matrix.one_mul]

theorem linear_eval_single (a : Vec) (i : Fin 6) : linearEval a (Pi.single i 1) = a i := by
  simp [linearEval, Pi.single_apply, mul_ite]

theorem first_slot_weights {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) (i : Fin 6) :
    6-i.val ≤ Fintype.card {s : Fin r // u s i = 1} := by
  have hb := (monomial_rank_lower i).trans
    (Contraction.contraction_rank_bound u v w h (Pi.single i 1))
  simpa only [linear_eval_single] using hb

theorem swap_inputs {r : Nat} (u v w : Fin r → Vec) (h : coefficientExact u v w) :
    coefficientExact v u w := by
  intro i j k
  calc
    _ = ∑ s : Fin r, u s j * v s i * w s k := by
      apply Finset.sum_congr rfl
      intro s _
      ac_rfl
    _ = tensor j i k := h j i k
    _ = _ := by simp [tensor, Nat.add_comm]

theorem second_slot_weights {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) (i : Fin 6) :
    6-i.val ≤ Fintype.card {s : Fin r // v s i = 1} :=
  first_slot_weights v u w (swap_inputs u v w h) i

def rev (i : Fin 6) : Fin 6 := ⟨5-i.val, by omega⟩

theorem rev_involution : ∀ i : Fin 6, rev (rev i) = i := by decide
theorem tensor_flip : ∀ i j k : Fin 6,
    tensor (rev k) j (rev i) = tensor i j k := by decide

theorem coefficient_flip {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) :
    coefficientExact (fun s i => w s (rev i)) v (fun s k => u s (rev k)) := by
  intro i j k
  calc
    _ = ∑ s : Fin r, u s (rev k) * v s j * w s (rev i) := by
      apply Finset.sum_congr rfl
      intro s _
      change w s (rev i) * v s j * u s (rev k) =
        u s (rev k) * v s j * w s (rev i)
      ac_rfl
    _ = tensor (rev k) j (rev i) := h (rev k) j (rev i)
    _ = _ := tensor_flip i j k

theorem output_slot_weights {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) (k : Fin 6) :
    k.val+1 ≤ Fintype.card {s : Fin r // w s k = 1} := by
  have hb := first_slot_weights _ _ _ (coefficient_flip u v w h) (rev k)
  have hn : 6-(rev k).val = k.val+1 := by
    change 6-(5-k.val) = k.val+1
    have hk := k.isLt
    omega
  simpa only [hn, rev_involution] using hb

#print axioms monomial_minor
#print axioms first_slot_weights
#print axioms second_slot_weights
#print axioms coefficient_flip
#print axioms output_slot_weights
end
end TanukiT62.MonomialWeights
