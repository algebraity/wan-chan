import T_7_2.normalized_residual_support.Evaluation
import T_7_2.contraction_support.SelectedXor
import T_7_2.residual_projection_support.Packet

namespace TanukiT72.ResidualSupportPacket
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

inductive Query where
  | first (mask : Fin 63)
  | second (mask : Fin 63)
  | output (mask : Fin 127)

def threshold : Query → Nat
  | .first m | .second m => min 6 (7 - ResidualContraction.leastSet (m.val + 1))
  | .output m => ResidualContraction.outputLower (m.val + 1)

def inputs (a b c : Fin 17 → Fin 128) (q : Query) (s : Fin 15) : List Bool :=
  match q with
  | .first m => ResidualEvaluation.selectedBits
      (fun i : Fin 6 => (a s.succ.succ).val.testBit i.val) (m.val + 1)
  | .second m => ResidualEvaluation.selectedBits
      (fun i : Fin 6 => (b s.succ.succ).val.testBit i.val) (m.val + 1)
  | .output m => ResidualEvaluation.selectedBits
      (fun i : Fin 7 => (c s.succ.succ).val.testBit i.val) (m.val + 1)

def flags (a b c : Fin 17 → Fin 128) (q : Query) (s : Fin 15) : Bool :=
  (inputs a b c q s).foldl Bool.xor false

theorem threshold_bounds (q : Query) : 1 ≤ threshold q ∧ threshold q ≤ 15 := by
  cases q with
  | first m => exact (by decide +kernel : ∀ m : Fin 63,
      1 ≤ threshold (.first m) ∧ threshold (.first m) ≤ 15) m
  | second m => exact (by decide +kernel : ∀ m : Fin 63,
      1 ≤ threshold (.second m) ∧ threshold (.second m) ≤ 15) m
  | output m => exact (by decide +kernel : ∀ m : Fin 127,
      1 ≤ threshold (.output m) ∧ threshold (.output m) ≤ 15) m

theorem inputs_nonempty (a b c : Fin 17 → Fin 128) (q : Query) (s : Fin 15) :
    inputs a b c q s ≠ [] := by
  cases q with
  | first m =>
    exact ResidualEvaluation.selected_bits_nonempty _ _ (ResidualEvaluation.input_indices_nonempty m)
  | second m =>
    exact ResidualEvaluation.selected_bits_nonempty _ _ (ResidualEvaluation.input_indices_nonempty m)
  | output m =>
    exact ResidualEvaluation.selected_bits_nonempty _ _ (ResidualEvaluation.output_indices_nonempty m)

theorem true_card_input (words : Fin 15 → Fin 128) (m : Fin 63) :
    (SubsetCardinality.trueSet (fun s => ResidualEvaluation.parity
      (fun i : Fin 6 => (words s).val.testBit i.val) (m.val + 1))).card =
      Fintype.card {s : Fin 15 // Residual.linearEval (Residual.projected (Masks.mask (words s)))
        (ResidualContraction.inputMask (m.val + 1)) = 1} := by
  rw [Fintype.card_subtype]
  congr 1
  ext s
  simp only [SubsetCardinality.trueSet, Finset.mem_filter, Finset.mem_univ, true_and]
  exact ResidualEvaluation.input_parity_exact _ _

theorem true_card_output (words : Fin 15 → Fin 128) (m : Fin 127) :
    (SubsetCardinality.trueSet (fun s => ResidualEvaluation.parity
      (fun i : Fin 7 => (words s).val.testBit i.val) (m.val + 1))).card =
      Fintype.card {s : Fin 15 // TanukiT72.linearEval
        (ResidualContraction.outputMask (m.val + 1)) (Masks.mask (words s)) = 1} := by
  rw [Fintype.card_subtype]
  congr 1
  ext s
  simp only [SubsetCardinality.trueSet, Finset.mem_filter, Finset.mem_univ, true_and]
  exact ResidualEvaluation.output_parity_exact _ _

theorem all_counts (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) (q : Query) :
    threshold q ≤ (SubsetCardinality.trueSet (flags a b c q)).card := by
  have hr := Residual.normalized_residual a b c h hn
  cases q with
  | first m =>
    change min 6 (7 - ResidualContraction.leastSet (m.val + 1)) ≤
      (SubsetCardinality.trueSet (fun s => ResidualEvaluation.parity
        (fun i : Fin 6 => (a s.succ.succ).val.testBit i.val) (m.val + 1))).card
    rw [true_card_input]
    exact ResidualContraction.first_support _ _ _ hr m
  | second m =>
    change min 6 (7 - ResidualContraction.leastSet (m.val + 1)) ≤
      (SubsetCardinality.trueSet (fun s => ResidualEvaluation.parity
        (fun i : Fin 6 => (b s.succ.succ).val.testBit i.val) (m.val + 1))).card
    rw [true_card_input]
    exact ResidualContraction.second_support _ _ _ hr m
  | output m =>
    change ResidualContraction.outputLower (m.val + 1) ≤
      (SubsetCardinality.trueSet (fun s => ResidualEvaluation.parity
        (fun i : Fin 7 => (c s.succ.succ).val.testBit i.val) (m.val + 1))).card
    rw [true_card_output]
    exact ResidualContraction.output_support _ _ _ hr m

theorem all_clauses (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) (q : Query) :
    SubsetCardinality.allSubsetClauses (flags a b c q) (15 - threshold q + 1) :=
  (SubsetCardinality.clauses_iff_true_card _ (threshold_bounds q).2).mpr (all_counts a b c h hn q)

def Packet {n : Nat} (queries : Fin n → Query) (a b c : Fin 17 → Fin 128)
    (out : Fin n → Fin 15 → Bool) (aux : Fin n → Fin 15 → List Bool) : Prop :=
  (∀ j s, SelectedXor.SelectedChain (inputs a b c (queries j) s) (aux j s) (out j s)) ∧
  (∀ j, SubsetCardinality.allSubsetClauses (out j) (15 - threshold (queries j) + 1))

theorem packet_extension {n : Nat} (queries : Fin n → Query) (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) :
    ∃ (out : Fin n → Fin 15 → Bool) (aux : Fin n → Fin 15 → List Bool),
      Packet queries a b c out aux ∧
      (∀ j s, (aux j s).length + 1 = (inputs a b c (queries j) s).length) := by
  have hx : ∀ j s, ∃ zs : List Bool,
      SelectedXor.SelectedChain (inputs a b c (queries j) s) zs (flags a b c (queries j) s) ∧
        zs.length + 1 = (inputs a b c (queries j) s).length := by
    intro j s
    exact SelectedXor.selected_extension _ (inputs_nonempty a b c _ s)
  choose aux haux using hx
  exact ⟨(fun j => flags a b c (queries j)), aux,
    ⟨(fun j s => (haux j s).1), (fun j => all_clauses a b c h hn (queries j))⟩,
    (fun j s => (haux j s).2)⟩

theorem packet_flags {n : Nat} (queries : Fin n → Query) (a b c : Fin 17 → Fin 128)
    (out : Fin n → Fin 15 → Bool) (aux : Fin n → Fin 15 → List Bool)
    (h : Packet queries a b c out aux) : ∀ j s, out j s = flags a b c (queries j) s := by
  intro j s
  exact SelectedXor.selected_sound _ _ _ (h.1 j s)

theorem same_final_formula_extension {n : Nat} (queries : Fin n → Query)
    (u v w : Fin 17 → Vec) (h : TanukiT72.coefficientExact u v w) :
    ∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
      (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
      (out : Fin n → Fin 15 → Bool) (aux : Fin n → Fin 15 → List Bool),
      BilateralSocle.ShapeClauses a b c ∧
      (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
        (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
      BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
        (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
        pairs terms states ∧ ResidualProjection.TripletClauses c ∧ Packet queries a b c out aux := by
  obtain ⟨a, b, c, z, pairs, terms, states, hn, he, hz, hc⟩ :=
    BilateralSocle.same_final_formula_extension u v w h
  obtain ⟨out, aux, hp, _⟩ := packet_extension queries a b c he hn
  exact ⟨a, b, c, z, pairs, terms, states, out, aux,
    BilateralSocle.shape_of_normalized _ _ _ hn, hz, hc,
    ResidualProjection.normalized_triplet_clauses _ _ _ he hn, hp⟩

theorem ordinary_bound_iff_support_packet {n : Nat} (queries : Fin n → Query) :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec, TanukiT72.coefficientExact u v w) ↔
      (∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
        (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
        (out : Fin n → Fin 15 → Bool) (aux : Fin n → Fin 15 → List Bool),
        BilateralSocle.ShapeClauses a b c ∧
        (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
          (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
        BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
          (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
          pairs terms states ∧ ResidualProjection.TripletClauses c ∧ Packet queries a b c out aux) := by
  constructor
  · rintro ⟨r, hr, u, v, w, h⟩
    obtain ⟨u', v', w', h'⟩ := ZeroPadding.extend_seventeen u v w h hr
    exact same_final_formula_extension queries u' v' w' h'
  · rintro ⟨a, b, c, z, pairs, terms, states, out, aux, _, _, hc, _, _⟩
    exact ⟨17, le_rfl, _, _, _, BooleanCircuit.circuit_sound _ _ _ _ _ _ hc⟩

#print axioms threshold_bounds
#print axioms all_counts
#print axioms all_clauses
#print axioms packet_extension
#print axioms packet_flags
#print axioms same_final_formula_extension
#print axioms ordinary_bound_iff_support_packet
end
end TanukiT72.ResidualSupportPacket
