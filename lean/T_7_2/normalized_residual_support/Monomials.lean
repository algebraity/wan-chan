import T_7_2.normalized_residual_support.Selections

open scoped BigOperators
namespace TanukiT72.ResidualSupportPacket
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def MonomialClauses (a b c : Fin 17 → Fin 128) : Prop :=
  (∀ i : Fin 6, SubsetCardinality.allSubsetClauses
    (fun s : Fin 15 => (a s.succ.succ).val.testBit i.val) (15 - inputMonomialLower i + 1)) ∧
  (∀ i : Fin 6, SubsetCardinality.allSubsetClauses
    (fun s : Fin 15 => (b s.succ.succ).val.testBit i.val) (15 - inputMonomialLower i + 1)) ∧
  (∀ i : Fin 7, SubsetCardinality.allSubsetClauses
    (fun s : Fin 15 => (c s.succ.succ).val.testBit i.val) (15 - outputMonomialLower i + 1))

theorem monomial_clauses_of_normalized (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) : MonomialClauses a b c :=
  ⟨first_monomial_clauses a b c h hn, second_monomial_clauses a b c h hn,
    output_monomial_clauses a b c h hn⟩

theorem monomial_clause_count :
    2 * (∑ i : Fin 6, Nat.choose 15 (15 - inputMonomialLower i + 1)) +
      (∑ i : Fin 7, Nat.choose 15 (15 - outputMonomialLower i + 1)) = 22201 := by
  decide +kernel

theorem monomial_same_final_formula_extension (u v w : Fin 17 → Vec)
    (h : TanukiT72.coefficientExact u v w) :
    ∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
      (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States),
      BilateralSocle.ShapeClauses a b c ∧
      (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
        (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
      BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
        (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
        pairs terms states ∧ ResidualProjection.TripletClauses c ∧ MonomialClauses a b c := by
  obtain ⟨a, b, c, z, pairs, terms, states, hn, he, hz, hc⟩ :=
    BilateralSocle.same_final_formula_extension u v w h
  exact ⟨a, b, c, z, pairs, terms, states, BilateralSocle.shape_of_normalized _ _ _ hn,
    hz, hc, ResidualProjection.normalized_triplet_clauses _ _ _ he hn,
    monomial_clauses_of_normalized a b c he hn⟩

theorem ordinary_bound_iff_monomial_packet :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec, TanukiT72.coefficientExact u v w) ↔
      (∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
        (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States),
        BilateralSocle.ShapeClauses a b c ∧
        (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
          (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
        BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
          (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
          pairs terms states ∧ ResidualProjection.TripletClauses c ∧ MonomialClauses a b c) := by
  constructor
  · rintro ⟨r, hr, u, v, w, h⟩
    obtain ⟨u', v', w', h'⟩ := ZeroPadding.extend_seventeen u v w h hr
    exact monomial_same_final_formula_extension u' v' w' h'
  · rintro ⟨a, b, c, z, pairs, terms, states, _, _, hc, _, _⟩
    exact ⟨17, le_rfl, _, _, _, BooleanCircuit.circuit_sound _ _ _ _ _ _ hc⟩

#print axioms monomial_clauses_of_normalized
#print axioms monomial_clause_count
#print axioms monomial_same_final_formula_extension
#print axioms ordinary_bound_iff_monomial_packet
end
end TanukiT72.ResidualSupportPacket
