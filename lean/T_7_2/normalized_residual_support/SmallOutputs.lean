import T_7_2.normalized_residual_support.Monomials

namespace TanukiT72.ResidualSupportPacket
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def SmallOutputClauses {n : Nat} (chosen : Fin n → Fin 4) (c : Fin 17 → Fin 128)
    (out : Fin n → Fin 15 → Bool) : Prop :=
  (∀ j s, TanukiT72.XorCNF ((c s.succ.succ).val.testBit (smallOutputBit (chosen j)).val)
    ((c s.succ.succ).val.testBit 6) (out j s) = true) ∧
  (∀ j, SubsetCardinality.allSubsetClauses (out j) 10)

theorem small_output_extension {n : Nat} (chosen : Fin n → Fin 4) (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) :
    ∃ out : Fin n → Fin 15 → Bool, SmallOutputClauses chosen c out := by
  obtain ⟨out, aux, hp, _⟩ := packet_extension
    (fun j => Query.output (smallOutput (chosen j))) a b c h hn
  refine ⟨out, ?_, ?_⟩
  · intro j s
    apply (TanukiT72.xor_cnf_exact _ _ _).mpr
    have hx := SelectedXor.selected_sound _ _ _ (hp.1 j s)
    simpa only [inputs, small_output_selection, List.foldl_cons,
      Bool.false_xor, List.foldl_nil] using hx
  · intro j
    simpa only [small_output_threshold] using hp.2 j

theorem small_output_same_final_formula_extension {n : Nat} (chosen : Fin n → Fin 4)
    (u v w : Fin 17 → Vec) (h : TanukiT72.coefficientExact u v w) :
    ∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
      (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
      (out : Fin n → Fin 15 → Bool),
      BilateralSocle.ShapeClauses a b c ∧
      (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
        (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
      BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
        (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
        pairs terms states ∧ ResidualProjection.TripletClauses c ∧ MonomialClauses a b c ∧
      SmallOutputClauses chosen c out := by
  obtain ⟨a, b, c, z, pairs, terms, states, hn, he, hz, hc⟩ :=
    BilateralSocle.same_final_formula_extension u v w h
  obtain ⟨out, hout⟩ := small_output_extension chosen a b c he hn
  exact ⟨a, b, c, z, pairs, terms, states, out, BilateralSocle.shape_of_normalized _ _ _ hn,
    hz, hc, ResidualProjection.normalized_triplet_clauses _ _ _ he hn,
    monomial_clauses_of_normalized a b c he hn, hout⟩

theorem ordinary_bound_iff_small_output_packet {n : Nat} (chosen : Fin n → Fin 4) :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec, TanukiT72.coefficientExact u v w) ↔
      (∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
        (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
        (out : Fin n → Fin 15 → Bool),
        BilateralSocle.ShapeClauses a b c ∧
        (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
          (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
        BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
          (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
          pairs terms states ∧ ResidualProjection.TripletClauses c ∧ MonomialClauses a b c ∧
        SmallOutputClauses chosen c out) := by
  constructor
  · rintro ⟨r, hr, u, v, w, h⟩
    obtain ⟨u', v', w', h'⟩ := ZeroPadding.extend_seventeen u v w h hr
    exact small_output_same_final_formula_extension chosen u' v' w' h'
  · rintro ⟨a, b, c, z, pairs, terms, states, out, _, _, hc, _, _, _⟩
    exact ⟨17, le_rfl, _, _, _, BooleanCircuit.circuit_sound _ _ _ _ _ _ hc⟩

#print axioms small_output_extension
#print axioms small_output_same_final_formula_extension
#print axioms ordinary_bound_iff_small_output_packet
end
end TanukiT72.ResidualSupportPacket
