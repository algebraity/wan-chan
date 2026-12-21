import T_7_2.rank_tight_inverse_pairing_support.Semantics

namespace TanukiT72.InversePairingSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def Clauses (c : Fin 17 → Fin 128) (old : AlternatingOutputCoupling.Aux) (x : Aux) : Prop :=
  ∀ q : Fin 4, SubsetCardinality.allSubsetClauses (outputBit c old q) 10 ∧
    (∀ s : Finset (Fin 15), s.card=9 → x.triggers q=false ∨ ∃ i ∈ s, outputBit c old q i=true)
theorem clauses_iff_counts (c : Fin 17 → Fin 128) (old : AlternatingOutputCoupling.Aux) (x : Aux) :
    Clauses c old x ↔ ∀ q : Fin 4,
      6 ≤ (SubsetCardinality.trueSet (outputBit c old q)).card ∧
      (x.triggers q=true → 7 ≤ (SubsetCardinality.trueSet (outputBit c old q)).card) := by
  constructor
  · intro h q
    obtain ⟨h6,h7⟩ := h q
    refine ⟨(SubsetCardinality.clauses_iff_true_card _ (show 6 ≤ 15 by decide)).mp h6,?_⟩
    intro ht
    apply (SubsetCardinality.clauses_iff_true_card _ (show 7 ≤ 15 by decide)).mp
    intro s hs
    rcases h7 s hs with hn|ha
    · rw [ht] at hn; contradiction
    · exact ha
  · intro h q
    obtain ⟨h6,h7⟩ := h q
    refine ⟨(SubsetCardinality.clauses_iff_true_card _ (show 6 ≤ 15 by decide)).mpr h6,?_⟩
    intro s hs
    cases ht : x.triggers q
    · exact Or.inl rfl
    · exact Or.inr ((SubsetCardinality.clauses_iff_true_card _ (show 7 ≤ 15 by decide)).mpr (h7 ht) s hs)
def InversePacket (pairs : BooleanCircuit.Pairs) (c : Fin 17 → Fin 128)
    (old : AlternatingOutputCoupling.Aux) (x : Aux) : Prop := Gates pairs c old x ∧ Clauses c old x
theorem normalized_packet_extension (a b c : Fin 17 → Fin 128)
    (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
    (hc : BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
      (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val) pairs terms states)
    (he : coefficientExact (fun s => Masks.mask (a s)) (fun s => Masks.mask (b s))
      (fun s => Masks.mask (c s))) (hn : BilateralSocle.Normalized a b c)
    (old : AlternatingOutputCoupling.Aux) (ho : AlternatingOutputCoupling.Gates a b c old) :
    ∃ x : Aux, InversePacket pairs c old x := by
  refine ⟨expectedAux pairs c old,gates_extension pairs c old,?_⟩
  apply (clauses_iff_counts c old _).mpr
  exact normalized_support_counts a b c pairs terms states hc he hn old ho _ (gates_extension pairs c old)
theorem preserves_existing_assignments (a b c : Fin 17 → Fin 128)
    (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
    (hc : BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
      (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val) pairs terms states)
    (he : coefficientExact (fun s => Masks.mask (a s)) (fun s => Masks.mask (b s))
      (fun s => Masks.mask (c s))) (hn : BilateralSocle.Normalized a b c)
    (old : AlternatingOutputCoupling.Aux) (ho : AlternatingOutputCoupling.Gates a b c old)
    (previous : Prop) (hp : previous) : ∃ x : Aux, previous ∧ InversePacket pairs c old x := by
  obtain ⟨x,hx⟩ := normalized_packet_extension a b c pairs terms states hc he hn old ho
  exact ⟨x,hp,hx⟩
theorem packet_clause_count : 964+4*Nat.choose 15 10+4*Nat.choose 15 9=32996 := by decide
theorem packet_literal_count : 2764+4*Nat.choose 15 10*10+4*Nat.choose 15 9*10=323084 := by decide
theorem output_variable_ceiling : 12645+244=12889 := by decide

#print axioms clauses_iff_counts
#print axioms normalized_packet_extension
#print axioms preserves_existing_assignments
#print axioms packet_clause_count
#print axioms packet_literal_count
#print axioms output_variable_ceiling
end
end TanukiT72.InversePairingSupport
