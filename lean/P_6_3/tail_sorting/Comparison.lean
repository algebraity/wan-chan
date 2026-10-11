import P_6_3.tail_sorting.Gates
import P_6_3.tail_sorting.Shape

open scoped BigOperators
namespace TanukiP63.Lex
open Ternary
noncomputable section
set_option maxHeartbeats 0

abbrev Word := Fin 6 → Trit
abbrev Digits := Fin 6 → Fin 3
abbrev States := Fin 6 → Trit

def p0 (d : Digits) : Nat := (d 5).val
def p1 (d : Digits) : Nat := 3*p0 d+(d 4).val
def p2 (d : Digits) : Nat := 3*p1 d+(d 3).val
def p3 (d : Digits) : Nat := 3*p2 d+(d 2).val
def p4 (d : Digits) : Nat := 3*p3 d+(d 1).val
def p5 (d : Digits) : Nat := 3*p4 d+(d 0).val

def prefixValue (d : Digits) : Fin 6 → Nat := ![p0 d,p1 d,p2 d,p3 d,p4 d,p5 d]
def value (d : Digits) : Nat := p5 d

def coordinate (q : Fin 5) : Fin 6 := ⟨4-q.val,by omega⟩

def stateRelation (x y : Word) (q : Fin 6) : Fin 3 :=
  relation (prefixValue (fun i => decode (x i)) q) (prefixValue (fun i => decode (y i)) q)

theorem prefix_next (d : Digits) (q : Fin 5) :
    prefixValue d q.succ=3*prefixValue d q.castSucc+(d (coordinate q)).val := by
  fin_cases q <;> rfl

theorem state_initial (x y : Word) : stateRelation x y 0=digitRelation (decode (x 5)) (decode (y 5)) := rfl

theorem state_next (x y : Word) (q : Fin 5) :
    stateRelation x y q.succ=nextRelation (stateRelation x y q.castSucc)
      (decode (x (coordinate q))) (decode (y (coordinate q))) := by
  unfold stateRelation
  rw [prefix_next,prefix_next]
  exact (next_relation_value _ _ _ _).symm

theorem value_sum (d : Digits) : value d=∑ i : Fin 6,(d i).val*3^i.val := by
  simp only [value,p5,p4,p3,p2,p1,p0,Fin.sum_univ_succ]
  simp
  ring

theorem digit_read_decode (x : Trit) : LinearForms.scalarEquiv.symm (read x)=decode x := by
  change LinearForms.scalarEquiv.symm ((decode x).val : F3)=decode x
  rw [← LinearForms.scalarEquiv_apply]
  exact LinearForms.scalarEquiv.symm_apply_apply _

theorem value_key (x : Word) : value (fun i => decode (x i))=FourEvaluation.key (fun i => read (x i)) := by
  rw [value_sum]
  simp only [FourEvaluation.key,digit_read_decode]

/-- Six fresh comparator trits: one9implication initial comparison, then
five27implication refinements in coordinates4,3,2,1,0, and negativeGTunit. -/
structure Comparison (x y : Word) (states : States) : Prop where
  domains : ∀ q,Domain (states q)
  initial : TableCNF digitRelation (x 5) (y 5) (states 0)
  steps : ∀ q : Fin 5,StepCNF (states q.castSucc) (x (coordinate q))
    (y (coordinate q)) (states q.succ)
  final_unit : states 5 2=false

theorem comparison_states (x y : Word) (states : States)
    (hx : ∀ i,Domain (x i)) (hy : ∀ i,Domain (y i)) (hc : Comparison x y states) :
    ∀ q,decode (states q)=stateRelation x y q := by
  intro q
  refine Fin.induction ?_ ?_ q
  · exact ((initial_exact _ _ _ (hx 5) (hy 5) (hc.domains 0)).mp hc.initial).trans (state_initial x y).symm
  · intro i hi
    have hh := (step_exact _ _ _ _ (hc.domains i.castSucc) (hx (coordinate i))
      (hy (coordinate i)) (hc.domains i.succ)).mp (hc.steps i)
    rw [hi] at hh
    exact hh.trans (state_next x y i).symm

theorem comparison_sound (x y : Word) (states : States)
    (hx : ∀ i,Domain (x i)) (hy : ∀ i,Domain (y i)) (hc : Comparison x y states) :
    value (fun i => decode (x i))≤value (fun i => decode (y i)) := by
  have hf := (digit_false_exact _ (hc.domains 5) 2).mp hc.final_unit
  rw [comparison_states x y states hx hy hc 5] at hf
  exact (not_greater_exact _ _).mp hf

theorem comparison_extension (x y : Word) (hx : ∀ i,Domain (x i)) (hy : ∀ i,Domain (y i))
    (ho : value (fun i => decode (x i))≤value (fun i => decode (y i))) :
    ∃ states,Comparison x y states := by
  let states : States := fun q => oneHot (stateRelation x y q)
  refine ⟨states,⟨fun q => domain_oneHot _,?_,?_,?_⟩⟩
  · apply (initial_exact _ _ _ (hx 5) (hy 5) (domain_oneHot _)).mpr
    rw [decode_oneHot]
    exact state_initial x y
  · intro q
    apply (step_exact _ _ _ _ (domain_oneHot _) (hx (coordinate q)) (hy (coordinate q))
      (domain_oneHot _)).mpr
    simp only [decode_oneHot]
    exact state_next x y q
  · apply (digit_false_exact _ (domain_oneHot _) 2).mpr
    rw [decode_oneHot]
    exact (not_greater_exact _ _).mpr ho

theorem comparison_iff (x y : Word) (hx : ∀ i,Domain (x i)) (hy : ∀ i,Domain (y i)) :
    (∃ states,Comparison x y states) ↔ value (fun i => decode (x i))≤value (fun i => decode (y i)) := by
  constructor
  · rintro ⟨states,hc⟩
    exact comparison_sound x y states hx hy hc
  · intro ho
    exact comparison_extension x y hx hy ho

#print axioms value_sum
#print axioms value_key
#print axioms comparison_states
#print axioms comparison_sound
#print axioms comparison_extension
#print axioms comparison_iff
end
end TanukiP63.Lex
