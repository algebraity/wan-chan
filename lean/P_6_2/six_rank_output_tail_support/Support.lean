import P_6_2.six_rank_output_tail_support.Functional

open scoped BigOperators
namespace TanukiP62.AlternatingMiddleOutput
open ThreeEvaluation Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

theorem packet_evaluations (u v : InputBits) (w : OutputBits) (ev : MiddleStates)
    (hp : ThreeEvaluation.Packet u v w ev) :
    ∀ a : Fin 3, ∀ s : Fin 16,
      evaluation a (fun k => value (w s k)) = if s = slot a then 1 else 0 := by
  intro a s
  have hm : middle (fun k => value (w s k)) = value (middleTarget s) := by
    have hh := (Parity.final_exact _ _ _).mp (hp.final_parities s)
    have hv := congrArg value hh
    rw [middle_chain_sum w s (ev s) (hp.chains s)] at hv
    exact hv
  fin_cases a
  · change evaluation 0 (fun k => value (w s k)) = if s = slot 0 then 1 else 0
    rw [evaluation_constant,hp.constant_units]
    simp [constantTarget,value,slot]
  · change evaluation 1 (fun k => value (w s k)) = if s = slot 1 then 1 else 0
    rw [evaluation_leading,hp.leading_units]
    simp [leadingTarget,value,slot] <;> rfl
  · change evaluation 2 (fun k => value (w s k)) = if s = slot 2 then 1 else 0
    rw [evaluation_one,hp.constant_units,hp.leading_units,hm]
    unfold constantTarget leadingTarget middleTarget value slot
    fin_cases s <;> decide +kernel

def correction (w : Fin 16 → VecOut) : Fin 3 → F2 := fun a => h (w (slot a))

theorem adjusted_prefix (w : Fin 16 → VecOut)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s) = if s = slot a then 1 else 0) :
    ∀ a : Fin 3, outputEval (adjusted (correction w)) (w (slot a)) = 0 := by
  intro a
  rw [adjusted_eval]
  simp_rw [hs]
  fin_cases a <;> simp [correction,slot,Fin.sum_univ_succ,double_zero]

theorem adjusted_tail (w : Fin 16 → VecOut)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s) = if s = slot a then 1 else 0) :
    ∀ s : Fin 13, outputEval (adjusted (correction w)) (w (InputContraction.tail s)) =
      h (w (InputContraction.tail s)) := by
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
    exact if_neg hn
  simp only [hz,mul_zero,Finset.sum_const_zero,add_zero]

theorem formula_contraction (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w) (q : VecOut) (i j : Fin 6) :
    (∑ s : Fin 16, u s i * v s j * outputEval q (w s)) = contraction q i j := by
  change (∑ s : Fin 16, u s i * v s j * outputEval q (w s)) = q ⟨i.val+j.val,by omega⟩
  unfold coefficientExact at he
  unfold outputEval
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  calc
    _ = ∑ k : Fin 11,q k * (∑ s : Fin 16,u s i * v s j * w s k) := by
      apply Finset.sum_congr rfl
      intro k hk
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro s hh
      ring
    _ = _ := by
      simp_rw [he]
      exact tensor_contraction q i j

def tailFactor (u : Fin 16 → VecIn) (w : Fin 16 → VecOut) : Matrix (Fin 13) (Fin 6) F2 :=
  fun s i => h (w (InputContraction.tail s)) * u (InputContraction.tail s) i

def tailSecond (v : Fin 16 → VecIn) : Matrix (Fin 13) (Fin 6) F2 :=
  fun s j => v (InputContraction.tail s) j

def activeTail (w : Fin 16 → VecOut) : Finset (Fin 13) :=
  Finset.univ.filter (fun s => h (w (InputContraction.tail s)) ≠ 0)

theorem tail_factorization (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s) = if s = slot a then 1 else 0) :
    contraction (adjusted (correction w)) = (tailFactor u w).transpose * tailSecond v := by
  ext i j
  rw [← formula_contraction u v w he (adjusted (correction w))]
  rw [Fin.sum_univ_add (a := 3) (b := 13)]
  have hp : (∑ a : Fin 3,u (a.castAdd 13) i * v (a.castAdd 13) j *
      outputEval (adjusted (correction w)) (w (a.castAdd 13))) = 0 := by
    apply Finset.sum_eq_zero
    intro a ha
    have ha' : a.castAdd 13 = slot a := Fin.ext rfl
    rw [ha',adjusted_prefix w hs a,mul_zero]
  rw [hp,zero_add]
  simp only [Matrix.mul_apply,Matrix.transpose_apply,tailFactor,tailSecond]
  apply Finset.sum_congr rfl
  intro s hh
  have ht : s.natAdd 3 = InputContraction.tail s := Fin.ext (by simp [InputContraction.tail]; omega)
  rw [ht,adjusted_tail w hs]
  ring

theorem tail_support (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s) = if s = slot a then 1 else 0) :
    6 ≤ (activeTail w).card := by
  have hf := tail_factorization u v w he hs
  have hh := Matrix.rank_mul_le_left (tailFactor u w).transpose (tailSecond v)
  rw [← hf,contraction_rank,Matrix.rank_transpose] at hh
  have hr : Function.support (tailFactor u w).row ⊆ activeTail w := by
    intro s hs'
    by_contra hn
    apply hs'
    have hz : h (w (InputContraction.tail s)) = 0 := by simpa [activeTail] using hn
    funext i
    simp [Matrix.row,tailFactor,hz]
  exact hh.trans (Matrix.rank_le_card_of_support_subset _ _ hr)

#print axioms packet_evaluations
#print axioms adjusted_prefix
#print axioms adjusted_tail
#print axioms tail_factorization
#print axioms tail_support
end
end TanukiP62.AlternatingMiddleOutput
