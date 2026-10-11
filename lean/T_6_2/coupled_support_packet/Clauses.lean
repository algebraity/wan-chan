import T_6_2.local_factor_restriction.SubsetCardinality

namespace TanukiT62.CoupledClauses
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def any4 (a : Fin 16) : Bool :=
  a.val.testBit 0 || a.val.testBit 1 || a.val.testBit 2 || a.val.testBit 3

/-- Exactly two five-literal clauses and sixteen three-literal clauses. -/
def flagClauses (a b : Fin 16) (flag : Bool) : Prop :=
  (!flag || any4 a) = true ∧ (!flag || any4 b) = true ∧
  ∀ i j : Fin 4,
    (flag || !(a.val.testBit i.val) || !(b.val.testBit j.val)) = true

instance (a b : Fin 16) (flag : Bool) : Decidable (flagClauses a b flag) := by
  unfold flagClauses
  infer_instance

theorem flagClauses_exact : ∀ (a b : Fin 16) (flag : Bool),
    flagClauses a b flag ↔ flag = decide (a.val ≠ 0 ∧ b.val ≠ 0) := by decide +kernel

def lowWord (a : Fin 64) : Fin 16 := ⟨a.val % 16, Nat.mod_lt _ (by decide)⟩

theorem lowWord_bits : ∀ (a : Fin 64) (i : Fin 4),
    (lowWord a).val.testBit i.val = a.val.testBit i.val := by decide

theorem canonical_flag (a b : Fin 64) :
    flagClauses (lowWord a) (lowWord b) (decide (a.val%16 ≠ 0 ∧ b.val%16 ≠ 0)) :=
  (flagClauses_exact _ _ _).mpr rfl

theorem five_clause_sound (flags : Fin 12 → Bool)
    (h : 8 ≤ (SubsetCardinality.trueSet flags).card)
    (s : Finset (Fin 12)) (hs : s.card = 5) :
    ∃ i ∈ s, flags i = true :=
  (SubsetCardinality.twelve_five_iff_eight flags).mpr h s hs

#print axioms flagClauses_exact
#print axioms lowWord_bits
#print axioms canonical_flag
#print axioms five_clause_sound
end TanukiT62.CoupledClauses
