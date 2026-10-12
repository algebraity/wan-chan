import Std

namespace TanukiP62

/-- A literal is represented by its truth value; a clause is a disjunction. -/
def Clause2 (a b : Bool) : Bool := a || b
def Clause3 (a b c : Bool) : Bool := a || b || c

/-- The exact three CNF clauses used for z ↔ (a ∧ b). -/
def AndCNF (a b z : Bool) : Bool :=
  Clause2 (!z) a && Clause2 (!z) b && Clause3 z (!a) (!b)

/-- The exact four CNF clauses used for z ↔ (a XOR b). -/
def XorCNF (a b z : Bool) : Bool :=
  Clause3 a b (!z) && Clause3 a (!b) z &&
  Clause3 (!a) b z && Clause3 (!a) (!b) (!z)

theorem and_cnf_exact : ∀ a b z : Bool, AndCNF a b z = true ↔ z = (a && b) := by
  decide

theorem xor_cnf_exact : ∀ a b z : Bool, XorCNF a b z = true ↔ z = Bool.xor a b := by
  decide

/-- A two-level encoding of a triple product introduces z and w. -/
theorem triple_product_exact (a b c z w : Bool)
    (hz : AndCNF a b z = true) (hw : AndCNF z c w = true) :
    w = (a && b && c) := by
  have h₁ := (and_cnf_exact a b z).mp hz
  have h₂ := (and_cnf_exact z c w).mp hw
  simp [h₁] at h₂
  exact h₂

#print axioms and_cnf_exact
#print axioms xor_cnf_exact
#print axioms triple_product_exact

end TanukiP62
