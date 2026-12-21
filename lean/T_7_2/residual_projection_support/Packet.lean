import T_7_2.residual_projection_support.Projection

namespace TanukiT72.ResidualProjection
noncomputable section
set_option maxHeartbeats 0

def TripletClauses (c : Fin 17 → Fin 128) : Prop :=
  ∀ positions : Finset (Fin 15), positions.card = 3 →
    ∃ s ∈ positions, ∃ i : Fin 6, (c s.succ.succ).val.testBit i.val = true

theorem same_final_formula_extension (u v w : Fin 17 → Vec)
    (h : TanukiT72.coefficientExact u v w) :
    ∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
      (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States),
      BilateralSocle.ShapeClauses a b c ∧
      (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
        (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
      BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
        (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
        pairs terms states ∧ TripletClauses c := by
  obtain ⟨a, b, c, z, pairs, terms, states, hn, he, hz, hc⟩ :=
    BilateralSocle.same_final_formula_extension u v w h
  exact ⟨a, b, c, z, pairs, terms, states, BilateralSocle.shape_of_normalized _ _ _ hn,
    hz, hc, normalized_triplet_clauses _ _ _ he hn⟩

theorem ordinary_bound_iff_projection_packet :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec, TanukiT72.coefficientExact u v w) ↔
      (∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
        (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States),
        BilateralSocle.ShapeClauses a b c ∧
        (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
          (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
        BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
          (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
          pairs terms states ∧ TripletClauses c) := by
  constructor
  · rintro ⟨r, hr, u, v, w, h⟩
    obtain ⟨u', v', w', h'⟩ := ZeroPadding.extend_seventeen u v w h hr
    exact same_final_formula_extension u' v' w' h'
  · rintro ⟨a, b, c, z, pairs, terms, states, _, _, hc, _⟩
    exact ⟨17, le_rfl, _, _, _, BooleanCircuit.circuit_sound _ _ _ _ _ _ hc⟩

#print axioms same_final_formula_extension
#print axioms ordinary_bound_iff_projection_packet
end
end TanukiT72.ResidualProjection
