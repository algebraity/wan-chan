import P_6_2.output_quotient_tail_support.Masks
import P_6_2.output_quotient_tail_support.Support

open scoped BigOperators
namespace TanukiP62.OutputQuotientSupport
open ThreeEvaluation Binary BooleanField AlternatingMiddleOutput
noncomputable section
set_option maxHeartbeats 0

abbrev States := Fin 13 → Fin 247 → Bool

def atom (w : OutputBits) (states : States) (s : Fin 13) (a : Fin 255) : Bool :=
  if singleton a then w (InputContraction.tail s) (singletonCoordinate a) else states s (auxiliaryIndex a)

def DAG (w : OutputBits) (states : States) : Prop :=
  ∀ s : Fin 13, ∀ g : Fin 247,
    XorCNF (atom w states s (previous (nonsingleton g)))
      (w (InputContraction.tail s) (singletonCoordinate (nonsingleton g))) (states s g) = true

theorem output_eval_single (w : VecOut) (k : Fin 11) : outputEval (Pi.single k 1) w = w k := by
  simp [outputEval,Pi.single_apply,ite_mul]

theorem eval_add (a b w : VecOut) : outputEval (a+b) w = outputEval a w + outputEval b w := by
  simp only [outputEval,Pi.add_apply,add_mul,Finset.sum_add_distrib]

theorem actual_step (w : OutputBits) (s : Fin 13) (a : Fin 255) (ha : singleton a = false) :
    outputEvaluation a (actualOutputs w (InputContraction.tail s)) =
      outputEvaluation (previous a) (actualOutputs w (InputContraction.tail s)) +
        value (w (InputContraction.tail s) (singletonCoordinate a)) := by
  unfold outputEvaluation
  rw [representative_step a ha,eval_add,output_eval_single]
  rfl

theorem dag_sound (w : OutputBits) (states : States) (hd : DAG w states) :
    ∀ s : Fin 13, ∀ a : Fin 255, value (atom w states s a) =
      outputEvaluation a (actualOutputs w (InputContraction.tail s)) := by
  intro s
  have h : ∀ n : Nat, ∀ a : Fin 255, a.val = n → value (atom w states s a) =
      outputEvaluation a (actualOutputs w (InputContraction.tail s)) := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro a han
      cases hs : singleton a with
      | true =>
        unfold outputEvaluation
        rw [singleton_representative a hs,output_eval_single]
        simp only [atom,hs,ite_true,actualOutputs]
      | false =>
        have hprev := ih (previous a).val (by rw [← han]; exact previous_lt a hs) (previous a) rfl
        have hg := hd s (auxiliaryIndex a)
        rw [nonsingleton_index a hs] at hg
        have hx := (xor_cnf_exact _ _ _).mp hg
        simp only [atom,hs,Bool.false_eq_true,ite_false]
        rw [hx,xor_is_addition,hprev,← actual_step w s a hs]
  intro a
  exact h a.val a rfl

def actualStates (w : OutputBits) : States := fun s g =>
  encode (outputEvaluation (nonsingleton g) (actualOutputs w (InputContraction.tail s)))

theorem actual_atom (w : OutputBits) (s : Fin 13) (a : Fin 255) :
    value (atom w (actualStates w) s a) =
      outputEvaluation a (actualOutputs w (InputContraction.tail s)) := by
  cases hs : singleton a with
  | true =>
    unfold outputEvaluation
    rw [singleton_representative a hs,output_eval_single]
    simp only [atom,hs,ite_true,actualOutputs]
  | false =>
    simp only [atom,hs,Bool.false_eq_true,ite_false,actualStates,value_encode,nonsingleton_index a hs]

theorem dag_extension (w : OutputBits) : DAG w (actualStates w) := by
  intro s g
  apply (xor_cnf_exact _ _ _).mpr
  apply value_injective
  rw [xor_is_addition,actual_atom]
  change value (encode _) = _
  rw [value_encode,actual_step w s (nonsingleton g) (nonsingleton_false g)]

#print axioms dag_sound
#print axioms actual_atom
#print axioms dag_extension
end
end TanukiP62.OutputQuotientSupport
