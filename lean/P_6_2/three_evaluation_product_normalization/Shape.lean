import P_6_2.three_evaluation_product_normalization.Prefix

open scoped BigOperators
namespace TanukiP62.ThreeEvaluation
noncomputable section
set_option maxHeartbeats 0

def Shape (u v : Rows) (w : Outputs) : Prop :=
  (∀ a : Fin 3, u (slot a) = selected a ∧ v (slot a) = selected a) ∧
  (∀ s, u s ≠ 0 ∧ v s ≠ 0) ∧
  (∀ a : Fin 3, ∀ s, evaluation a (w s) = if s = slot a then 1 else 0)

theorem selected_nonzero : ∀ a : Fin 3, selected a ≠ 0 := by
  unfold selected
  decide +kernel

def ZeroInputs (u v : Rows) (s : Fin 16) : Prop := u s = 0 ∨ v s = 0

def cleanInput (u v : Rows) : Rows := by
  classical
  exact fun s => if ZeroInputs u v s then selected 1 else u s

def cleanOutput (u v : Rows) (w : Outputs) : Outputs := by
  classical
  exact fun s => if ZeroInputs u v s then 0 else w s

theorem clean_contribution (u v : Rows) (w : Outputs) (s : Fin 16)
    (i j : Fin 6) (k : Fin 11) :
    cleanInput u v s i * cleanInput v u s j * cleanOutput u v w s k =
      u s i * v s j * w s k := by
  by_cases hs : ZeroInputs u v s
  · have hsym : ZeroInputs v u s := Or.symm hs
    simp only [cleanInput,cleanOutput,ite_eq_left hs,ite_eq_left hsym,Pi.zero_apply,mul_zero]
    rcases hs with hu | hv
    · rw [hu,Pi.zero_apply,zero_mul,zero_mul]
    · rw [hv,Pi.zero_apply,mul_zero,zero_mul]
  · have hsym : ¬ZeroInputs v u s := fun h => hs (Or.symm h)
    simp only [cleanInput,cleanOutput,ite_eq_right hs,ite_eq_right hsym]

theorem clean_exact (u v : Rows) (w : Outputs) (he : coefficientExact u v w) :
    coefficientExact (cleanInput u v) (cleanInput v u) (cleanOutput u v w) := by
  intro i j k
  simp only [clean_contribution]
  exact he i j k

theorem clean_nonzero (u v : Rows) : ∀ s, cleanInput u v s ≠ 0 := by
  intro s
  by_cases hs : ZeroInputs u v s
  · simpa only [cleanInput,ite_eq_left hs] using selected_nonzero 1
  · simp only [cleanInput,ite_eq_right hs]
    exact fun hz => hs (Or.inl hz)

theorem clean_three (u v : Rows) (w : Outputs)
    (hh : ∀ a : Fin 3, u (slot a) = selected a ∧ v (slot a) = selected a ∧
      ∀ s, evaluation a (w s) = if s = slot a then 1 else 0) :
    ∀ a : Fin 3, cleanInput u v (slot a) = selected a ∧ cleanInput v u (slot a) = selected a ∧
      ∀ s, evaluation a (cleanOutput u v w s) = if s = slot a then 1 else 0 := by
  intro a
  have hs : ¬ZeroInputs u v (slot a) := by
    intro hz
    rcases hz with hu | hv
    · exact selected_nonzero a ((hh a).1.symm.trans hu)
    · exact selected_nonzero a ((hh a).2.1.symm.trans hv)
  have hsym : ¬ZeroInputs v u (slot a) := fun hz => hs (Or.symm hz)
  refine ⟨?_,?_,?_⟩
  · simpa only [cleanInput,ite_eq_left hs,ite_eq_right hs] using (hh a).1
  · simpa only [cleanInput,ite_eq_right hsym] using (hh a).2.1
  · intro s
    by_cases hz : ZeroInputs u v s
    · have hne : s ≠ slot a := by intro heq; subst s; exact hs hz
      simp only [cleanOutput,ite_eq_left hz,ite_eq_right hne,evaluation,outputEval,
        Pi.zero_apply,mul_zero,Finset.sum_const_zero]
    · simpa only [cleanOutput,ite_eq_right hz] using (hh a).2.2 s

theorem shape_exists (u v : Rows) (w : Outputs) (he : coefficientExact u v w) :
    ∃ u' v' : Rows, ∃ w' : Outputs, coefficientExact u' v' w' ∧ Shape u' v' w' := by
  obtain ⟨ua,va,wa,hea,hfa⟩ := three_fixed_exists u v w he
  have hc := clean_three ua va wa hfa
  refine ⟨cleanInput ua va,cleanInput va ua,cleanOutput ua va wa,
    clean_exact ua va wa hea,?_,?_,?_⟩
  · intro a
    exact ⟨(hc a).1,(hc a).2.1⟩
  · intro s
    exact ⟨clean_nonzero ua va s,clean_nonzero va ua s⟩
  · intro a s
    exact (hc a).2.2 s

#print axioms selected_nonzero
#print axioms clean_contribution
#print axioms clean_exact
#print axioms clean_three
#print axioms shape_exists
end
end TanukiP62.ThreeEvaluation
