import P_6_3.four_evaluation_product_normalization.Middle

namespace TanukiP63.FourEvaluation
open Ternary
noncomputable section
set_option maxHeartbeats 0

abbrev MiddleStates := Fin 14 → List Trit

def evenInputs (w : OutputTrits) (s : Fin 14) : List Trit := [w s 4,w s 6,w s 8]
def oddInputs (w : OutputTrits) (s : Fin 14) : List Trit := [w s 3,w s 5,w s 7,w s 9]

/-- The exact new units,98one-hot ADDgates and28negative-zero input clauses.
No comparison, ordering or shared seed constant is included. -/
structure Packet (u v : InputTrits) (w : OutputTrits) (ev od : MiddleStates) : Prop where
  first_selected : ∀ a : Fin 4, ∀ i : Fin 6, u (slot a) i (LinearForms.scalarEquiv.symm (selected a i))=true
  second_selected : ∀ a : Fin 4, ∀ i : Fin 6, v (slot a) i (LinearForms.scalarEquiv.symm (selected a i))=true
  constant_units : ∀ s, w s 0 (constantTarget s)=true
  leading_units : ∀ s, w s 10 (leadingTarget s)=true
  even_lengths : ∀ s, (ev s).length=3
  odd_lengths : ∀ s, (od s).length=4
  even_chains : ∀ s, AddChain (w s 2) (evenInputs w s) (ev s)
  odd_chains : ∀ s, AddChain (w s 1) (oddInputs w s) (od s)
  even_units : ∀ s, lastState (w s 2) (ev s) (evenTarget s)=true
  odd_units : ∀ s, lastState (w s 1) (od s) (oddTarget s)=true
  first_nonzero : ∀ s, ∃ i, u s i 0=false
  second_nonzero : ∀ s, ∃ i, v s i 0=false

theorem nonzero_clause_exact (word : Fin 6 → Trit) (hd : ∀ i, Domain (word i)) :
    (∃ i, word i 0=false) ↔ (fun i => read (word i))≠0 := by
  constructor
  · rintro ⟨i,hi⟩ hz
    have hh := (ProjectiveNormalization.zero_literal_exact _ (hd i) 0).mp hi
    exact hh (congrFun hz i)
  · intro hz
    by_contra hn
    push Not at hn
    apply hz
    funext i
    change read (word i)=0
    by_contra hr
    exact hn i ((ProjectiveNormalization.zero_literal_exact _ (hd i) 0).mpr hr)

theorem encoded_scalar_unit (x : F3) : encode x (LinearForms.scalarEquiv.symm x)=true := by
  unfold encode oneHot
  simp

theorem short_inputs_domain (w : Outputs) (s : Fin 14) :
    (evenInputs (fun s k => encode (w s k)) s).Forall Domain ∧
    (oddInputs (fun s k => encode (w s k)) s).Forall Domain := by
  simp [evenInputs,oddInputs,List.forall_iff_forall_mem,encode_domain]

theorem middle_packet_extension (u v : Rows) (w : Outputs) (hs : Shape u v w) :
    ∃ ev od, Packet (fun s i => encode (u s i)) (fun s j => encode (v s j))
      (fun s k => encode (w s k)) ev od := by
  let ue : InputTrits := fun s i => encode (u s i)
  let ve : InputTrits := fun s i => encode (v s i)
  let we : OutputTrits := fun s k => encode (w s k)
  have hev : ∀ s : Fin 14, ∃ states, states.length=3 ∧ AddChain (we s 2) (evenInputs we s) states := by
    intro s
    have hh := chain_extension (evenInputs we s) (we s 2) (encode_domain _) (short_inputs_domain w s).1
    simpa only [evenInputs,List.length_cons,List.length_nil] using hh
  have hod : ∀ s : Fin 14, ∃ states, states.length=4 ∧ AddChain (we s 1) (oddInputs we s) states := by
    intro s
    have hh := chain_extension (oddInputs we s) (we s 1) (encode_domain _) (short_inputs_domain w s).2
    simpa only [oddInputs,List.length_cons,List.length_nil] using hh
  let ev : MiddleStates := fun s => Classical.choose (hev s)
  let od : MiddleStates := fun s => Classical.choose (hod s)
  have hev' := fun s => Classical.choose_spec (hev s)
  have hod' := fun s => Classical.choose_spec (hod s)
  have hw := shape_output_values u v w hs
  refine ⟨ev,od,⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩⟩
  · intro a i
    rw [(hs.1 a).1]
    exact encoded_scalar_unit _
  · intro a i
    rw [(hs.1 a).2]
    exact encoded_scalar_unit _
  · intro s
    apply (indicator_value_exact _ (encode_domain _) (constantTarget s)).mpr
    exact (read_encode _).trans (hw s).1
  · intro s
    apply (indicator_value_exact _ (encode_domain _) (leadingTarget s)).mpr
    exact (read_encode _).trans (hw s).2.1
  · exact fun s => (hev' s).1
  · exact fun s => (hod' s).1
  · exact fun s => (hev' s).2
  · exact fun s => (hod' s).2
  · intro s
    have hc := (hev' s).2
    have hd := last_domain _ _ _ (encode_domain _) hc
    apply (indicator_value_exact _ hd (evenTarget s)).mpr
    rw [chain_sound _ _ _ (encode_domain _) (short_inputs_domain w s).1 hc]
    simpa [we,evenInputs,read_encode,List.sum_cons,List.sum_nil,evenMiddle,add_assoc] using (hw s).2.2.1
  · intro s
    have hc := (hod' s).2
    have hd := last_domain _ _ _ (encode_domain _) hc
    apply (indicator_value_exact _ hd (oddTarget s)).mpr
    rw [chain_sound _ _ _ (encode_domain _) (short_inputs_domain w s).2 hc]
    simpa [we,oddInputs,read_encode,List.sum_cons,List.sum_nil,oddMiddle,add_assoc] using (hw s).2.2.2
  · intro s
    apply (nonzero_clause_exact _ (fun i => encode_domain _)).mpr
    simpa only [ue,read_encode] using (hs.2.1 s).2.2.1
  · intro s
    apply (nonzero_clause_exact _ (fun i => encode_domain _)).mpr
    simpa only [ve,read_encode] using (hs.2.1 s).2.2.2

/-- Every unrestricted exact field formula has a fresh joint model of baseline,
the168normalization clauses and the1406four-evaluation packet clauses. -/
theorem joint_model_extension (u v : Rows) (w : Outputs) (he : coefficientExact u v w) :
    ∃ (ue ve : InputTrits) (we : OutputTrits) (pairs : PairTrits) (terms : TermTrits)
      (states : SumStates) (ev od : MiddleStates),
      Circuit ue ve we pairs terms states ∧ ProjectiveNormalization.Packet ue ve ∧
        Packet ue ve we ev od := by
  obtain ⟨un,vn,wn,hen,hs⟩ := shape_exists u v w he
  let ue : InputTrits := fun s i => encode (un s i)
  let ve : InputTrits := fun s i => encode (vn s i)
  let we : OutputTrits := fun s k => encode (wn s k)
  obtain ⟨pairs,terms,states,hc⟩ := field_formula_extension un vn wn hen
  obtain ⟨ev,od,hp⟩ := middle_packet_extension un vn wn hs
  refine ⟨ue,ve,we,pairs,terms,states,ev,od,hc,?_,hp⟩
  apply (ProjectiveNormalization.packet_exact _ _
    (fun s i => encode_domain _) (fun s i => encode_domain _)).mpr
  simpa only [ue,ve,read_encode] using And.intro
    (fun s => (hs.2.1 s).1) (fun s => (hs.2.1 s).2.1)

theorem joint_circuit_exists_iff :
    (∃ ue ve we pairs terms states ev od, Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ Packet ue ve we ev od) ↔
    (∃ ue ve we pairs terms states, Circuit ue ve we pairs terms states) := by
  constructor
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,od,hc,hn,hp⟩
    exact ⟨ue,ve,we,pairs,terms,states,hc⟩
  · rintro ⟨ue,ve,we,pairs,terms,states,hc⟩
    exact joint_model_extension _ _ _ (circuit_sound _ _ _ _ _ _ hc)

#print axioms nonzero_clause_exact
#print axioms middle_packet_extension
#print axioms joint_model_extension
#print axioms joint_circuit_exists_iff
end
end TanukiP63.FourEvaluation
