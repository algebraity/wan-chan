import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin

namespace TanukiC62.CRTCardinalityCountBridge
open scoped BigOperators
set_option maxHeartbeats 0
set_option maxRecDepth 100000

 theorem count_ofFn_sum {n : Nat} (f : Fin n → Bool) (a : Bool) :
    (List.ofFn f).count a = ∑ i, if f i = a then 1 else 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.ofFn_succ, List.count_cons, Fin.sum_univ_succ, ih]
    simp only [beq_iff_eq, Nat.add_comm]

 theorem card_as_count {n : Nat} (f : Fin n → Bool) (a : Bool) :
    Fintype.card {s : Fin n // f s = a} = (List.ofFn f).count a := by
  rw [count_ofFn_sum, Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter]

 def dualMember (word : Fin 64) : Bool := decide (word.val ∈ [21,42,63])

 theorem true_count_masks (alpha : Fin 11 → Fin 64) :
    (List.ofFn (fun s => dualMember (alpha s))).count true =
      Fintype.card {s : Fin 11 // (alpha s).val ∈ [21,42,63]} := by
   rw [← card_as_count]
   simp only [dualMember, decide_eq_true_eq]

 theorem false_count_masks (alpha : Fin 11 → Fin 64) :
    (List.ofFn (fun s => dualMember (alpha s))).count false =
      Fintype.card {s : Fin 11 // (alpha s).val ∉ [21,42,63]} := by
   rw [← card_as_count]
   simp only [dualMember, decide_eq_false_iff_not]

#print axioms true_count_masks
#print axioms false_count_masks
end TanukiC62.CRTCardinalityCountBridge
