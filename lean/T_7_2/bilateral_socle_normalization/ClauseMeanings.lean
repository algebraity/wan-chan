import T_7_2.bilateral_socle_normalization.Packet

namespace TanukiT72.BilateralSocle
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def fixedBits (m n : Fin 128) : Prop :=
  ∀ i : Fin 7, m.val.testBit i.val = n.val.testBit i.val

theorem fixed_bits_exact (m n : Fin 128) : fixedBits m n ↔ m = n := by
  constructor
  · intro h
    apply Masks.mask_injective
    ext i
    simp only [Masks.mask, h i]
  · rintro rfl
    exact fun _ => rfl

def positiveLow (m : Fin 128) : Bool :=
  (List.ofFn (fun i : Fin 6 => m.val.testBit i.val)).foldl Bool.or false
def tailClause (m : Fin 128) : Bool := !m.val.testBit 6 && positiveLow m

theorem tail_clause_exact : ∀ m : Fin 128,
    tailClause m = true ↔ 1 ≤ m.val ∧ m.val < 64 := by decide +kernel

def ShapeClauses (a b c : Fin 17 → Fin 128) : Prop :=
  fixedBits (a 0) 64 ∧ fixedBits (b 0) 1 ∧ fixedBits (c 0) 64 ∧
  fixedBits (a 1) 1 ∧ fixedBits (b 1) 64 ∧ fixedBits (c 1) 64 ∧
  ∀ s : Fin 15, tailClause (a s.succ.succ) = true ∧ tailClause (b s.succ.succ) = true

theorem shape_of_normalized (a b c : Fin 17 → Fin 128) (h : Normalized a b c) :
    ShapeClauses a b c := by
  refine ⟨(fixed_bits_exact _ _).mpr h.a0, (fixed_bits_exact _ _).mpr h.b0,
    (fixed_bits_exact _ _).mpr h.c0, (fixed_bits_exact _ _).mpr h.a1,
    (fixed_bits_exact _ _).mpr h.b1, (fixed_bits_exact _ _).mpr h.c1, ?_⟩
  intro s
  exact ⟨(tail_clause_exact _).mpr (h.first_range s),
    (tail_clause_exact _).mpr (h.second_range s)⟩

/-- Exact ordinary-bound equivalence for the shape/comparator packet and the
rebuilt original coefficient circuit; no global sorting predicate is assumed. -/
theorem ordinary_bound_iff_shape_packet :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec, coefficientExact u v w) ↔
      (∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
        (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States),
        ShapeClauses a b c ∧
        (∀ i : Fin 14, Comparator.constraints (lowWord (a i.castSucc.succ.succ))
          (lowWord (a i.succ.succ.succ)) (comparators i)) ∧
        BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
          (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
          pairs terms states) := by
  constructor
  · intro h
    obtain ⟨a, b, c, z, pairs, terms, states, hn, hz, hc⟩ :=
      ordinary_bound_iff_normalized_circuit.mp h
    exact ⟨a, b, c, z, pairs, terms, states, shape_of_normalized _ _ _ hn, hz, hc⟩
  · rintro ⟨a, b, c, z, pairs, terms, states, _, _, hc⟩
    exact ⟨17, le_rfl, _, _, _, BooleanCircuit.circuit_sound _ _ _ _ _ _ hc⟩

#print axioms fixed_bits_exact
#print axioms tail_clause_exact
#print axioms shape_of_normalized
#print axioms ordinary_bound_iff_shape_packet
end
end TanukiT72.BilateralSocle
