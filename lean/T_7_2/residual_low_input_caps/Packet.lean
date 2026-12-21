import T_7_2.residual_low_input_caps.Core
import T_7_2.residual_output_contractions.Packet

namespace TanukiT72.ResidualLowInputCaps
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def LowInputClauses (a b : Fin 17 → Fin 128) : Prop :=
  (∀ m : Fin 3, SubsetCardinality.allSubsetClauses
    (fun s : Fin 15 => ResidualHyperplanes.differentLow (a s.succ.succ) (lowQuery m)) 4) ∧
  (∀ m : Fin 3, SubsetCardinality.allSubsetClauses
    (fun s : Fin 15 => ResidualHyperplanes.differentLow (b s.succ.succ) (lowQuery m)) 4)

theorem low_clauses_of_normalized (a b c : Fin 17 → Fin 128)
    (he : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) : LowInputClauses a b := by
  constructor
  · intro m
    apply clauses_of_support a m
    · simpa only [hn.a0, hn.a1] using first_prefix_count m
    · exact hn.first_range
    · exact low_first_support _ _ _ he m
  · intro m
    apply clauses_of_support b m
    · simpa only [hn.b0, hn.b1] using second_prefix_count m
    · exact hn.second_range
    · exact low_second_support _ _ _ he m

theorem low_clause_count : 2 * 3 * Nat.choose 15 4 = 8190 := by decide
theorem low_literal_count : 8190 * 24 = 196560 := by decide

theorem low_same_final_formula_extension
    (u v w : Fin 17 → Vec) (h : coefficientExact u v w) :
    ∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
      (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
      (out : Fin 4 → Fin 15 → Bool),
      BilateralSocle.ShapeClauses a b c ∧
      (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
        (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
      BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
        (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
        pairs terms states ∧ ResidualProjection.TripletClauses c ∧
      ResidualSupportPacket.MonomialClauses a b c ∧ ResidualHyperplanes.InputClauses a b ∧
      ResidualSupportPacket.SmallOutputClauses (fun j : Fin 4 => j) c out ∧
      ResidualTailCaps.TailInputClauses a b ∧ ResidualOutputUnion.UnionClauses out ∧
      LowInputClauses a b := by
  obtain ⟨a, b, c, z, pairs, terms, states, hn, he, hz, hc⟩ :=
    BilateralSocle.same_final_formula_extension u v w h
  obtain ⟨out, hout⟩ := ResidualSupportPacket.small_output_extension (fun j : Fin 4 => j) a b c he hn
  exact ⟨a, b, c, z, pairs, terms, states, out, BilateralSocle.shape_of_normalized _ _ _ hn,
    hz, hc, ResidualProjection.normalized_triplet_clauses _ _ _ he hn,
    ResidualSupportPacket.monomial_clauses_of_normalized a b c he hn,
    ResidualHyperplanes.input_clauses_of_normalized a b c he hn, hout,
    ResidualTailCaps.tail_clauses_of_normalized a b c he hn,
    ResidualOutputUnion.union_clauses_of_normalized a b c he hn out hout,
    low_clauses_of_normalized a b c he hn⟩

theorem ordinary_bound_iff_low_input_packet :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec, coefficientExact u v w) ↔
      (∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
        (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
        (out : Fin 4 → Fin 15 → Bool),
        BilateralSocle.ShapeClauses a b c ∧
        (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
          (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
        BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
          (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
          pairs terms states ∧ ResidualProjection.TripletClauses c ∧
        ResidualSupportPacket.MonomialClauses a b c ∧ ResidualHyperplanes.InputClauses a b ∧
        ResidualSupportPacket.SmallOutputClauses (fun j : Fin 4 => j) c out ∧
        ResidualTailCaps.TailInputClauses a b ∧ ResidualOutputUnion.UnionClauses out ∧
        LowInputClauses a b) := by
  constructor
  · rintro ⟨r, hr, u, v, w, h⟩
    obtain ⟨u', v', w', h'⟩ := ZeroPadding.extend_seventeen u v w h hr
    exact low_same_final_formula_extension u' v' w' h'
  · rintro ⟨a, b, c, z, pairs, terms, states, out, _, _, hc, _, _, _, _, _, _, _⟩
    exact ⟨17, le_rfl, _, _, _, BooleanCircuit.circuit_sound _ _ _ _ _ _ hc⟩

#print axioms low_clauses_of_normalized
#print axioms low_clause_count
#print axioms low_literal_count
#print axioms low_same_final_formula_extension
#print axioms ordinary_bound_iff_low_input_packet
end
end TanukiT72.ResidualLowInputCaps
