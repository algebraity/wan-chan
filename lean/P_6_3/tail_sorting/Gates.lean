import P_6_3.encoding_semantics.Gates

namespace TanukiP63.Lex
open Ternary
noncomputable section
set_option maxHeartbeats 0

def relation (a b : Nat) : Fin 3 := if a<b then 0 else if a=b then 1 else 2

def digitRelation (a b : Fin 3) : Fin 3 := relation a.val b.val

def nextRelation (old a b : Fin 3) : Fin 3 := if old=1 then digitRelation a b else old

def StepCNF (old x y z : Trit) : Prop :=
  ∀ q a b : Fin 3, ((!old q) || (!x a) || (!y b) || z (nextRelation q a b))=true

theorem initial_digits_exact : ∀ a b c : Fin 3,
    TableCNF digitRelation (oneHot a) (oneHot b) (oneHot c) ↔ c=digitRelation a b := by
  unfold TableCNF digitRelation relation oneHot
  decide +kernel

theorem step_digits_exact : ∀ old a b c : Fin 3,
    StepCNF (oneHot old) (oneHot a) (oneHot b) (oneHot c) ↔ c=nextRelation old a b := by
  unfold StepCNF nextRelation digitRelation relation oneHot
  decide +kernel

theorem initial_exact (x y z : Trit) (hx : Domain x) (hy : Domain y) (hz : Domain z) :
    TableCNF digitRelation x y z ↔ decode z=digitRelation (decode x) (decode y) := by
  rw [(domain_exact x).mp hx,(domain_exact y).mp hy,(domain_exact z).mp hz]
  simp only [decode_oneHot]
  exact initial_digits_exact _ _ _

theorem step_exact (old x y z : Trit) (ho : Domain old) (hx : Domain x)
    (hy : Domain y) (hz : Domain z) :
    StepCNF old x y z ↔ decode z=nextRelation (decode old) (decode x) (decode y) := by
  rw [(domain_exact old).mp ho,(domain_exact x).mp hx,(domain_exact y).mp hy,(domain_exact z).mp hz]
  simp only [decode_oneHot]
  exact step_digits_exact _ _ _ _

theorem digit_false_exact : ∀ x : Trit, Domain x → ∀ d : Fin 3,
    x d=false ↔ decode x≠d := by
  unfold Domain decode
  decide +kernel

/-- Appending one base3digit preserves an earlier strict comparison. Only
an equal prefix needs the new digit comparison. -/
theorem next_relation_value (a b : Nat) (x y : Fin 3) :
    nextRelation (relation a b) x y=relation (3*a+x.val) (3*b+y.val) := by
  have hx := x.isLt
  have hy := y.isLt
  by_cases hab : a<b
  · have hnew : 3*a+x.val<3*b+y.val := by omega
    simp [nextRelation,relation,hab,hnew]
  · by_cases heq : a=b
    · subst b
      unfold nextRelation digitRelation relation
      simp only [lt_self_iff_false,ite_false,ite_true]
      have hlt : 3*a+x.val<3*a+y.val ↔ x.val<y.val := by omega
      have heq' : 3*a+x.val=3*a+y.val ↔ x.val=y.val := by omega
      simp only [hlt,heq']
    · have hgt : b<a := by omega
      have hnlt : ¬3*a+x.val<3*b+y.val := by omega
      have hneq : 3*a+x.val≠3*b+y.val := by omega
      simp [nextRelation,relation,hab,heq,hnlt,hneq]

theorem not_greater_exact (a b : Nat) : relation a b≠2 ↔ a≤b := by
  unfold relation
  split_ifs <;> simp_all <;> omega

#print axioms initial_exact
#print axioms step_exact
#print axioms digit_false_exact
#print axioms next_relation_value
#print axioms not_greater_exact
end
end TanukiP63.Lex
