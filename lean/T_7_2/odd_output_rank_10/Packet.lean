import T_7_2.odd_output_rank_10.Projection
import T_7_2.alternating_output_coupling.Packet

namespace TanukiT72.OddOutputRankTen
open AlternatingOutputCoupling
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def UnionClauses (x : Aux) : Prop := SubsetCardinality.allSubsetClauses x.odd 6

theorem normalized_union_of_gates (a b c : Fin 17 → Fin 128)
    (he : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) (x : Aux) (hx : Gates a b c x) : UnionClauses x := by
  rw [gates_sound a b c x hx]
  have hs := residual_odd_support _ _ _ (Residual.normalized_residual a b c he hn)
  apply (SubsetCardinality.clauses_iff_true_card _ (show 10 ≤ 15 by decide)).mpr
  simpa only [expectedAux,odd_word_exact] using hs

theorem preserve_existing_auxiliary_assignment (a b c : Fin 17 → Fin 128)
    (he : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) (x : Aux) (hx : CouplingPacket a b c x)
    (previous : Prop) (hp : previous) : previous ∧ CouplingPacket a b c x ∧ UnionClauses x :=
  ⟨hp,hx,normalized_union_of_gates a b c he hn x hx.1⟩

theorem odd_union_same_final_formula_extension
    (u v w : Fin 17 → Vec) (h : coefficientExact u v w) :
    ∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
      (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
      (out : Fin 4 → Fin 15 → Bool) (coupling : Aux),
      BilateralSocle.ShapeClauses a b c ∧
      (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
        (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
      BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
        (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
        pairs terms states ∧ ResidualProjection.TripletClauses c ∧
      ResidualSupportPacket.MonomialClauses a b c ∧ ResidualHyperplanes.InputClauses a b ∧
      ResidualSupportPacket.SmallOutputClauses (fun j : Fin 4 => j) c out ∧
      ResidualTailCaps.TailInputClauses a b ∧ ResidualOutputUnion.UnionClauses out ∧
      ResidualLowInputCaps.LowInputClauses a b ∧ ResidualInputUnion.InputUnionClauses a b ∧ CouplingPacket a b c coupling ∧ UnionClauses coupling := by
  obtain ⟨a, b, c, z, pairs, terms, states, hn, he, hz, hc⟩ :=
    BilateralSocle.same_final_formula_extension u v w h
  obtain ⟨out, hout⟩ := ResidualSupportPacket.small_output_extension (fun j : Fin 4 => j) a b c he hn
  obtain ⟨coupling,hcoupling⟩ := normalized_packet_extension a b c he hn
  exact ⟨a, b, c, z, pairs, terms, states, out, coupling, BilateralSocle.shape_of_normalized _ _ _ hn,
    hz, hc, ResidualProjection.normalized_triplet_clauses _ _ _ he hn,
    ResidualSupportPacket.monomial_clauses_of_normalized a b c he hn,
    ResidualHyperplanes.input_clauses_of_normalized a b c he hn, hout,
    ResidualTailCaps.tail_clauses_of_normalized a b c he hn,
    ResidualOutputUnion.union_clauses_of_normalized a b c he hn out hout,
    ResidualLowInputCaps.low_clauses_of_normalized a b c he hn,
    ResidualInputUnion.input_union_clauses_of_normalized a b c he hn, hcoupling,
    normalized_union_of_gates a b c he hn coupling hcoupling.1⟩

theorem ordinary_bound_iff_odd_union_packet :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec, coefficientExact u v w) ↔
      (∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
        (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
        (out : Fin 4 → Fin 15 → Bool) (coupling : Aux),
        BilateralSocle.ShapeClauses a b c ∧
        (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
          (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
        BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
          (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
          pairs terms states ∧ ResidualProjection.TripletClauses c ∧
        ResidualSupportPacket.MonomialClauses a b c ∧ ResidualHyperplanes.InputClauses a b ∧
        ResidualSupportPacket.SmallOutputClauses (fun j : Fin 4 => j) c out ∧
        ResidualTailCaps.TailInputClauses a b ∧ ResidualOutputUnion.UnionClauses out ∧
        ResidualLowInputCaps.LowInputClauses a b ∧ ResidualInputUnion.InputUnionClauses a b ∧ CouplingPacket a b c coupling ∧ UnionClauses coupling) := by
  constructor
  · rintro ⟨r, hr, u, v, w, h⟩
    obtain ⟨u', v', w', h'⟩ := ZeroPadding.extend_seventeen u v w h hr
    exact odd_union_same_final_formula_extension u' v' w' h'
  · rintro ⟨a, b, c, z, pairs, terms, states, out, coupling, _, _, hc, _, _, _, _, _, _, _, _, _, _⟩
    exact ⟨17, le_rfl, _, _, _, BooleanCircuit.circuit_sound _ _ _ _ _ _ hc⟩

theorem original_circuit_genuine (a b c : Fin 17 → Fin 128)
    (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
    (hc : BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
      (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
      pairs terms states) :
    ∀ x y : Vec, reconstructed (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)) x y =
      coordinates (fromCoordinates x * fromCoordinates y) :=
  (genuine_quotient_iff _ _ _).mpr (BooleanCircuit.circuit_sound _ _ _ _ _ _ hc)

theorem packet_clause_count : Nat.choose 15 6=5005 := by decide
theorem packet_literal_count : Nat.choose 15 6*6=30030 := by decide

#print axioms normalized_union_of_gates
#print axioms preserve_existing_auxiliary_assignment
#print axioms packet_clause_count
#print axioms packet_literal_count
#print axioms original_circuit_genuine

#print axioms odd_union_same_final_formula_extension
#print axioms ordinary_bound_iff_odd_union_packet
end
end TanukiT72.OddOutputRankTen
