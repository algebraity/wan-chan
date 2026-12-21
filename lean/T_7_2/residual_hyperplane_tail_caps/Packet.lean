import T_7_2.residual_hyperplane_tail_caps.Core

namespace TanukiT72.ResidualTailCaps
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def TailInputClauses (a b : Fin 17 → Fin 128) : Prop :=
  (∀ m : Fin 56, SubsetCardinality.allSubsetClauses
    (fun s : Fin 15 => ResidualHyperplanes.differentLow (a s.succ.succ) (highQuery m)) 3) ∧
  (∀ m : Fin 56, SubsetCardinality.allSubsetClauses
    (fun s : Fin 15 => ResidualHyperplanes.differentLow (b s.succ.succ) (highQuery m)) 3)

theorem tail_clauses_of_normalized (a b c : Fin 17 → Fin 128)
    (he : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) : TailInputClauses a b := by
  constructor
  · intro m
    apply clauses_of_support a m
    · rw [hn.a0]
      exact (canonical_good m).1
    · rw [hn.a1]
      exact (canonical_good m).2
    · exact hn.first_range
    · exact high_first_support _ _ _ he m
  · intro m
    apply clauses_of_support b m
    · rw [hn.b0]
      exact (canonical_good m).2
    · rw [hn.b1]
      exact (canonical_good m).1
    · exact hn.second_range
    · exact high_second_support _ _ _ he m

theorem tail_clause_count : 2 * 56 * Nat.choose 15 3 = 50960 := by decide
theorem tail_literal_count : 50960 * 18 = 917280 := by decide

theorem tail_same_final_formula_extension {n : Nat} (chosen : Fin n → Fin 4)
    (u v w : Fin 17 → Vec) (h : coefficientExact u v w) :
    ∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
      (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
      (out : Fin n → Fin 15 → Bool),
      BilateralSocle.ShapeClauses a b c ∧
      (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
        (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
      BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
        (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
        pairs terms states ∧ ResidualProjection.TripletClauses c ∧
      ResidualSupportPacket.MonomialClauses a b c ∧ ResidualHyperplanes.InputClauses a b ∧
      ResidualSupportPacket.SmallOutputClauses chosen c out ∧ TailInputClauses a b := by
  obtain ⟨a, b, c, z, pairs, terms, states, hn, he, hz, hc⟩ :=
    BilateralSocle.same_final_formula_extension u v w h
  obtain ⟨out, hout⟩ := ResidualSupportPacket.small_output_extension chosen a b c he hn
  exact ⟨a, b, c, z, pairs, terms, states, out, BilateralSocle.shape_of_normalized _ _ _ hn,
    hz, hc, ResidualProjection.normalized_triplet_clauses _ _ _ he hn,
    ResidualSupportPacket.monomial_clauses_of_normalized a b c he hn,
    ResidualHyperplanes.input_clauses_of_normalized a b c he hn, hout,
    tail_clauses_of_normalized a b c he hn⟩

theorem ordinary_bound_iff_tail_packet {n : Nat} (chosen : Fin n → Fin 4) :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec, coefficientExact u v w) ↔
      (∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
        (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
        (out : Fin n → Fin 15 → Bool),
        BilateralSocle.ShapeClauses a b c ∧
        (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
          (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
        BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
          (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
          pairs terms states ∧ ResidualProjection.TripletClauses c ∧
        ResidualSupportPacket.MonomialClauses a b c ∧ ResidualHyperplanes.InputClauses a b ∧
        ResidualSupportPacket.SmallOutputClauses chosen c out ∧ TailInputClauses a b) := by
  constructor
  · rintro ⟨r, hr, u, v, w, h⟩
    obtain ⟨u', v', w', h'⟩ := ZeroPadding.extend_seventeen u v w h hr
    exact tail_same_final_formula_extension chosen u' v' w' h'
  · rintro ⟨a, b, c, z, pairs, terms, states, out, _, _, hc, _, _, _, _, _⟩
    exact ⟨17, le_rfl, _, _, _, BooleanCircuit.circuit_sound _ _ _ _ _ _ hc⟩

#print axioms tail_clauses_of_normalized
#print axioms tail_clause_count
#print axioms tail_literal_count
#print axioms tail_same_final_formula_extension
#print axioms ordinary_bound_iff_tail_packet
end
end TanukiT72.ResidualTailCaps
