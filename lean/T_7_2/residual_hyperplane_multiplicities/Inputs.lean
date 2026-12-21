import T_7_2.residual_hyperplane_multiplicities.Core

namespace TanukiT72.ResidualHyperplanes
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def InputClauses (a b : Fin 17 → Fin 128) : Prop :=
  (∀ m : Fin 4, SubsetCardinality.allSubsetClauses
    (fun s : Fin 15 => differentLow (a s.succ.succ) (inputForbidden m)) 3) ∧
  (∀ m : Fin 4, SubsetCardinality.allSubsetClauses
    (fun s : Fin 15 => differentLow (b s.succ.succ) (inputForbidden m)) 3)

theorem input_clauses_of_normalized (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) : InputClauses a b :=
  ⟨normalized_first_clauses a b c h hn, normalized_second_clauses a b c h hn⟩

theorem input_clause_count : 2 * 4 * Nat.choose 15 3 = 3640 := by decide +kernel

theorem input_same_final_formula_extension (u v w : Fin 17 → Vec)
    (h : TanukiT72.coefficientExact u v w) :
    ∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
      (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States),
      BilateralSocle.ShapeClauses a b c ∧
      (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
        (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
      BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
        (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
        pairs terms states ∧ ResidualProjection.TripletClauses c ∧
      ResidualSupportPacket.MonomialClauses a b c ∧ InputClauses a b := by
  obtain ⟨a, b, c, z, pairs, terms, states, hn, he, hz, hc⟩ :=
    BilateralSocle.same_final_formula_extension u v w h
  exact ⟨a, b, c, z, pairs, terms, states, BilateralSocle.shape_of_normalized _ _ _ hn,
    hz, hc, ResidualProjection.normalized_triplet_clauses _ _ _ he hn,
    ResidualSupportPacket.monomial_clauses_of_normalized a b c he hn,
    input_clauses_of_normalized a b c he hn⟩

theorem ordinary_bound_iff_input_packet :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec, TanukiT72.coefficientExact u v w) ↔
      (∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
        (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States),
        BilateralSocle.ShapeClauses a b c ∧
        (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
          (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
        BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
          (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
          pairs terms states ∧ ResidualProjection.TripletClauses c ∧
        ResidualSupportPacket.MonomialClauses a b c ∧ InputClauses a b) := by
  constructor
  · rintro ⟨r, hr, u, v, w, h⟩
    obtain ⟨u', v', w', h'⟩ := ZeroPadding.extend_seventeen u v w h hr
    exact input_same_final_formula_extension u' v' w' h'
  · rintro ⟨a, b, c, z, pairs, terms, states, _, _, hc, _, _, _⟩
    exact ⟨17, le_rfl, _, _, _, BooleanCircuit.circuit_sound _ _ _ _ _ _ hc⟩

#print axioms input_clauses_of_normalized
#print axioms input_clause_count
#print axioms input_same_final_formula_extension
#print axioms ordinary_bound_iff_input_packet
end
end TanukiT72.ResidualHyperplanes
