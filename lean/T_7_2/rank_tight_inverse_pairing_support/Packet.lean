import T_7_2.rank_tight_inverse_pairing_support.Bounds
import T_7_2.odd_output_rank_10.Packet

namespace TanukiT72.InversePairingSupport
open AlternatingOutputCoupling
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem inverse_same_final_formula_extension
    (u v w : Fin 17 → Vec) (h : coefficientExact u v w) :
    ∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
      (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
      (out : Fin 4 → Fin 15 → Bool) (coupling : AlternatingOutputCoupling.Aux) (inverseAux : Aux),
      BilateralSocle.ShapeClauses a b c ∧
      (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
        (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
      BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
        (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
        pairs terms states ∧ ResidualProjection.TripletClauses c ∧
      ResidualSupportPacket.MonomialClauses a b c ∧ ResidualHyperplanes.InputClauses a b ∧
      ResidualSupportPacket.SmallOutputClauses (fun j : Fin 4 => j) c out ∧
      ResidualTailCaps.TailInputClauses a b ∧ ResidualOutputUnion.UnionClauses out ∧
      ResidualLowInputCaps.LowInputClauses a b ∧ ResidualInputUnion.InputUnionClauses a b ∧ CouplingPacket a b c coupling ∧ OddOutputRankTen.UnionClauses coupling ∧ InversePacket pairs c coupling inverseAux := by
  obtain ⟨a, b, c, z, pairs, terms, states, hn, he, hz, hc⟩ :=
    BilateralSocle.same_final_formula_extension u v w h
  obtain ⟨out, hout⟩ := ResidualSupportPacket.small_output_extension (fun j : Fin 4 => j) a b c he hn
  obtain ⟨coupling,hcoupling⟩ := AlternatingOutputCoupling.normalized_packet_extension a b c he hn
  obtain ⟨inverseAux,hinverse⟩ := normalized_packet_extension a b c pairs terms states hc he hn
    coupling hcoupling.1
  exact ⟨a, b, c, z, pairs, terms, states, out, coupling, inverseAux, BilateralSocle.shape_of_normalized _ _ _ hn,
    hz, hc, ResidualProjection.normalized_triplet_clauses _ _ _ he hn,
    ResidualSupportPacket.monomial_clauses_of_normalized a b c he hn,
    ResidualHyperplanes.input_clauses_of_normalized a b c he hn, hout,
    ResidualTailCaps.tail_clauses_of_normalized a b c he hn,
    ResidualOutputUnion.union_clauses_of_normalized a b c he hn out hout,
    ResidualLowInputCaps.low_clauses_of_normalized a b c he hn,
    ResidualInputUnion.input_union_clauses_of_normalized a b c he hn, hcoupling,
    OddOutputRankTen.normalized_union_of_gates a b c he hn coupling hcoupling.1,hinverse⟩

theorem ordinary_bound_iff_inverse_pairing_packet :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec, coefficientExact u v w) ↔
      (∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
        (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
        (out : Fin 4 → Fin 15 → Bool) (coupling : AlternatingOutputCoupling.Aux) (inverseAux : Aux),
        BilateralSocle.ShapeClauses a b c ∧
        (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
          (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
        BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
          (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
          pairs terms states ∧ ResidualProjection.TripletClauses c ∧
        ResidualSupportPacket.MonomialClauses a b c ∧ ResidualHyperplanes.InputClauses a b ∧
        ResidualSupportPacket.SmallOutputClauses (fun j : Fin 4 => j) c out ∧
        ResidualTailCaps.TailInputClauses a b ∧ ResidualOutputUnion.UnionClauses out ∧
        ResidualLowInputCaps.LowInputClauses a b ∧ ResidualInputUnion.InputUnionClauses a b ∧ CouplingPacket a b c coupling ∧ OddOutputRankTen.UnionClauses coupling ∧ InversePacket pairs c coupling inverseAux) := by
  constructor
  · rintro ⟨r, hr, u, v, w, h⟩
    obtain ⟨u', v', w', h'⟩ := ZeroPadding.extend_seventeen u v w h hr
    exact inverse_same_final_formula_extension u' v' w' h'
  · rintro ⟨a, b, c, z, pairs, terms, states, out, coupling, inverseAux, _, _, hc, _, _, _, _, _, _, _, _, _, _, _⟩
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

#print axioms original_circuit_genuine

#print axioms inverse_same_final_formula_extension
#print axioms ordinary_bound_iff_inverse_pairing_packet
end
end TanukiT72.InversePairingSupport
