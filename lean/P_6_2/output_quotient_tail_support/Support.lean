import P_6_2.output_quotient_tail_support.Interfaces

open scoped BigOperators
namespace TanukiP62.OutputQuotientSupport
open ThreeEvaluation Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

def outputEvaluation (i : Fin 255) (w : VecOut) : F2 := outputEval (representative i) w

def correction (i : Fin 255) (w : Fin 16 → VecOut) : Fin 3 → F2 :=
  fun a => outputEvaluation i (w (slot a))

theorem adjusted_eval (i : Fin 255) (c : Fin 3 → F2) (w : VecOut) :
    outputEval (adjusted i c) w = outputEvaluation i w + ∑ a : Fin 3,c a * evaluation a w := by
  unfold adjusted outputEval outputEvaluation
  simp only [add_mul,Finset.sum_mul,Finset.sum_add_distrib]
  rw [Finset.sum_comm]
  congr 1
  unfold evaluation outputEval
  apply Finset.sum_congr rfl
  intro a ha
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k hk
  ring

theorem adjusted_prefix (i : Fin 255) (w : Fin 16 → VecOut)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s) = if s = slot a then 1 else 0) :
    ∀ a : Fin 3, outputEval (adjusted i (correction i w)) (w (slot a)) = 0 := by
  intro a
  rw [adjusted_eval]
  simp_rw [hs]
  fin_cases a <;> simp [correction,slot,Fin.sum_univ_succ,AlternatingMiddleOutput.double_zero]

theorem adjusted_tail (i : Fin 255) (w : Fin 16 → VecOut)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s) = if s = slot a then 1 else 0) :
    ∀ s : Fin 13, outputEval (adjusted i (correction i w)) (w (InputContraction.tail s)) =
      outputEvaluation i (w (InputContraction.tail s)) := by
  intro s
  rw [adjusted_eval]
  have hz : ∀ a : Fin 3, evaluation a (w (InputContraction.tail s)) = 0 := by
    intro a
    rw [hs]
    have hn : InputContraction.tail s ≠ slot a := by
      intro heq
      have hv := congrArg Fin.val heq
      change s.val + 3 = a.val at hv
      omega
    exact ite_eq_right hn
  simp only [hz,mul_zero,Finset.sum_const_zero,add_zero]

def tailFactor (i : Fin 255) (u : Fin 16 → VecIn) (w : Fin 16 → VecOut) : Matrix (Fin 13) (Fin 6) F2 :=
  fun s j => outputEvaluation i (w (InputContraction.tail s)) * u (InputContraction.tail s) j

def activeTail (i : Fin 255) (w : Fin 16 → VecOut) : Finset (Fin 13) :=
  Finset.univ.filter (fun s => outputEvaluation i (w (InputContraction.tail s)) ≠ 0)

theorem tail_factorization (i : Fin 255) (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s) = if s = slot a then 1 else 0) :
    AlternatingMiddleOutput.contraction (adjusted i (correction i w)) =
      (tailFactor i u w).transpose * AlternatingMiddleOutput.tailSecond v := by
  ext j k
  rw [← AlternatingMiddleOutput.formula_contraction u v w he (adjusted i (correction i w))]
  rw [Fin.sum_univ_add (a := 3) (b := 13)]
  have hp : (∑ a : Fin 3,u (a.castAdd 13) j * v (a.castAdd 13) k *
      outputEval (adjusted i (correction i w)) (w (a.castAdd 13))) = 0 := by
    apply Finset.sum_eq_zero
    intro a ha
    have ha' : a.castAdd 13 = slot a := Fin.ext rfl
    rw [ha',adjusted_prefix i w hs a,mul_zero]
  rw [hp,zero_add]
  simp only [Matrix.mul_apply,Matrix.transpose_apply,tailFactor,AlternatingMiddleOutput.tailSecond]
  apply Finset.sum_congr rfl
  intro s hh
  have ht : s.natAdd 3 = InputContraction.tail s := Fin.ext (by simp [InputContraction.tail]; omega)
  rw [ht,adjusted_tail i w hs]
  ring

theorem tail_support (i : Fin 255) (hn : NatValid i) (hm : MaskValid i)
    (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut) (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s) = if s = slot a then 1 else 0) :
    (bound i).lower ≤ (activeTail i w).card := by
  have hf := tail_factorization i u v w he hs
  have hh := Matrix.rank_mul_le_left (tailFactor i u w).transpose (AlternatingMiddleOutput.tailSecond v)
  rw [← hf,Matrix.rank_transpose] at hh
  have hr : Function.support (tailFactor i u w).row ⊆ activeTail i w := by
    intro s hs'
    by_contra hn'
    apply hs'
    have hz : outputEvaluation i (w (InputContraction.tail s)) = 0 := by simpa [activeTail] using hn'
    funext j
    simp [Matrix.row,tailFactor,hz]
  exact (rank_lower i hn hm (correction i w)).trans
    (hh.trans (Matrix.rank_le_card_of_support_subset _ _ hr))

#print axioms adjusted_eval
#print axioms adjusted_prefix
#print axioms adjusted_tail
#print axioms tail_factorization
#print axioms tail_support
end
end TanukiP62.OutputQuotientSupport
