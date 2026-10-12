import P_6_2.three_evaluation_product_normalization.Middle

namespace TanukiP62.ThreeEvaluation
open Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

abbrev MiddleStates := Fin 16 → List Bool

def middleInputs (w : OutputBits) (s : Fin 16) : List Bool :=
  [w s 2,w s 3,w s 4,w s 5,w s 6,w s 7,w s 8]

structure Packet (u v : InputBits) (w : OutputBits) (ev : MiddleStates) : Prop where
  first_selected : ∀ a : Fin 3, ∀ i : Fin 6, u (slot a) i = encode (selected a i)
  second_selected : ∀ a : Fin 3, ∀ i : Fin 6, v (slot a) i = encode (selected a i)
  constant_units : ∀ s, w s 0 = constantTarget s
  leading_units : ∀ s, w s 10 = leadingTarget s
  state_lengths : ∀ s, (ev s).length = 7
  chains : ∀ s, Parity.Chain (w s 1) (middleInputs w s) (ev s)
  final_parities : ∀ s, Parity.FinalCNF (Parity.lastState (w s 1) (ev s))
    (w s 9) (middleTarget s) = true
  first_nonzero : ∀ s, ∃ i, u s i = true
  second_nonzero : ∀ s, ∃ i, v s i = true

theorem nonzero_clause_exact (word : Fin 6 → Bool) :
    (∃ i, word i = true) ↔ (fun i => value (word i)) ≠ 0 := by
  constructor
  · rintro ⟨i,hi⟩ hz
    have h := congrFun hz i
    simp [hi,value] at h
  · intro hz
    by_contra hn
    push Not at hn
    apply hz
    funext i
    cases hb : word i with
    | false => simp [hb,value]
    | true => exact False.elim (hn i hb)

theorem middle_chain_sum (w : OutputBits) (s : Fin 16) (ev : List Bool)
    (hc : Parity.Chain (w s 1) (middleInputs w s) ev) :
    value (Bool.xor (Parity.lastState (w s 1) ev) (w s 9)) =
      middle (fun k => value (w s k)) := by
  rw [xor_is_addition,Parity.chain_sound _ _ _ hc,fold_is_sum]
  simp only [middleInputs,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  unfold middle
  ring

theorem middle_packet_extension (u v : Rows) (w : Outputs) (hs : Shape u v w) :
    ∃ ev, Packet (fun s i => encode (u s i)) (fun s j => encode (v s j))
      (fun s k => encode (w s k)) ev := by
  let ue : InputBits := fun s i => encode (u s i)
  let ve : InputBits := fun s i => encode (v s i)
  let we : OutputBits := fun s k => encode (w s k)
  have hex : ∀ s : Fin 16, ∃ states, Parity.Chain (we s 1) (middleInputs we s) states := by
    intro s
    exact Parity.chain_exists _ _
  let ev : MiddleStates := fun s => Classical.choose (hex s)
  have hc : ∀ s, Parity.Chain (we s 1) (middleInputs we s) (ev s) :=
    fun s => Classical.choose_spec (hex s)
  have hw := shape_output_values u v w hs
  refine ⟨ev,⟨?_,?_,?_,?_,?_,hc,?_,?_,?_⟩⟩
  · intro a i
    rw [(hs.1 a).1]
  · intro a i
    rw [(hs.1 a).2]
  · intro s
    apply value_injective
    exact (value_encode _).trans (hw s).1
  · intro s
    apply value_injective
    exact (value_encode _).trans (hw s).2.1
  · intro s
    simpa only [middleInputs,List.length_cons,List.length_nil] using Parity.chain_length _ _ _ (hc s)
  · intro s
    apply (Parity.final_exact _ _ _).mpr
    apply value_injective
    rw [middle_chain_sum we s (ev s) (hc s)]
    simpa only [we,value_encode] using (hw s).2.2
  · intro s
    apply (nonzero_clause_exact _).mpr
    simpa only [ue,value_encode] using (hs.2.1 s).1
  · intro s
    apply (nonzero_clause_exact _).mpr
    simpa only [ve,value_encode] using (hs.2.1 s).2

theorem joint_model_extension (u v : Rows) (w : Outputs) (he : coefficientExact u v w) :
    ∃ (ue ve : InputBits) (we : OutputBits) (pairs : PairBits) (terms : TermBits)
      (states : SumStates) (ev : MiddleStates),
      Circuit ue ve we pairs terms states ∧ Packet ue ve we ev := by
  obtain ⟨un,vn,wn,hen,hs⟩ := shape_exists u v w he
  obtain ⟨pairs,terms,states,hc⟩ := field_formula_extension un vn wn hen
  obtain ⟨ev,hp⟩ := middle_packet_extension un vn wn hs
  exact ⟨_,_,_,pairs,terms,states,ev,hc,hp⟩

theorem joint_circuit_exists_iff :
    (∃ ue ve we pairs terms states ev, Circuit ue ve we pairs terms states ∧ Packet ue ve we ev) ↔
    (∃ ue ve we pairs terms states, Circuit ue ve we pairs terms states) := by
  constructor
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,hc,hp⟩
    exact ⟨ue,ve,we,pairs,terms,states,hc⟩
  · rintro ⟨ue,ve,we,pairs,terms,states,hc⟩
    exact joint_model_extension _ _ _ (circuit_sound _ _ _ _ _ _ hc)

#print axioms nonzero_clause_exact
#print axioms middle_chain_sum
#print axioms middle_packet_extension
#print axioms joint_model_extension
#print axioms joint_circuit_exists_iff
end
end TanukiP62.ThreeEvaluation
