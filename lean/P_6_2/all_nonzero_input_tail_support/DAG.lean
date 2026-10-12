import P_6_2.all_nonzero_input_tail_support.Masks

open scoped BigOperators
namespace TanukiP62.AllInputTail
open InputContraction ThreeEvaluation Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

abbrev States := Fin 13 → Fin 57 → Bool

def atom (u : InputBits) (states : States) (s : Fin 13) (a : Fin 63) : Bool :=
  if singleton a then u (InputContraction.tail s) (lowIndex a) else states s (auxiliaryIndex a)

def DAG (u : InputBits) (states : States) : Prop :=
  ∀ s : Fin 13, ∀ g : Fin 57,
    XorCNF (atom u states s (previous (nonsingleton g)))
      (u (InputContraction.tail s) (lowIndex (nonsingleton g))) (states s g) = true

def actualRows (u : InputBits) : Fin 16 → VecIn := fun s i => value (u s i)

theorem eval_add (u a b : VecIn) : linearEval u (a+b) = linearEval u a + linearEval u b := by
  simp only [linearEval,Pi.add_apply,mul_add,Finset.sum_add_distrib]

theorem actual_step (u : InputBits) (s : Fin 13) (a : Fin 63) (ha : singleton a = false) :
    linearEval (actualRows u (InputContraction.tail s)) (point a) =
      linearEval (actualRows u (InputContraction.tail s)) (point (previous a)) +
        value (u (InputContraction.tail s) (lowIndex a)) := by
  rw [point_step a ha,eval_add,Support.eval_single]
  rfl

/-- Induction follows the checked strictly smaller actual mask predecessor. -/
theorem dag_sound (u : InputBits) (states : States) (hd : DAG u states) :
    ∀ s : Fin 13, ∀ a : Fin 63, value (atom u states s a) =
      linearEval (actualRows u (InputContraction.tail s)) (point a) := by
  intro s
  have h : ∀ n : Nat, ∀ a : Fin 63, a.val = n → value (atom u states s a) =
      linearEval (actualRows u (InputContraction.tail s)) (point a) := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro a han
      cases hs : singleton a with
      | true =>
        rw [singleton_point a hs,Support.eval_single]
        simp only [atom,hs,ite_true,actualRows]
      | false =>
        have hprev := ih (previous a).val (by rw [← han]; exact previous_lt a hs) (previous a) rfl
        have hg := hd s (auxiliaryIndex a)
        rw [nonsingleton_index a hs] at hg
        have hx := (xor_cnf_exact _ _ _).mp hg
        simp only [atom,hs,Bool.false_eq_true,ite_false]
        rw [hx,xor_is_addition,hprev,← actual_step u s a hs]
  intro a
  exact h a.val a rfl

def actualStates (u : InputBits) : States := fun s g =>
  encode (linearEval (actualRows u (InputContraction.tail s)) (point (nonsingleton g)))

theorem actual_atom (u : InputBits) (s : Fin 13) (a : Fin 63) :
    value (atom u (actualStates u) s a) =
      linearEval (actualRows u (InputContraction.tail s)) (point a) := by
  cases hs : singleton a with
  | true =>
    rw [singleton_point a hs,Support.eval_single]
    simp only [atom,hs,ite_true,actualRows]
  | false =>
    simp only [atom,hs,Bool.false_eq_true,ite_false,actualStates,value_encode,nonsingleton_index a hs]

theorem dag_extension (u : InputBits) : DAG u (actualStates u) := by
  intro s g
  apply (xor_cnf_exact _ _ _).mpr
  apply value_injective
  rw [xor_is_addition,actual_atom]
  change value (encode _) = _
  rw [value_encode,actual_step u s (nonsingleton g) (nonsingleton_false g)]

#print axioms dag_sound
#print axioms actual_atom
#print axioms dag_extension
end
end TanukiP62.AllInputTail
