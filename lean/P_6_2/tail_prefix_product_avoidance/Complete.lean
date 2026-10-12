import P_6_2.tail_prefix_product_avoidance.Packet

namespace TanukiP62.TailPrefixAvoidance
open Binary ThreeEvaluation BooleanField
noncomputable section
set_option maxHeartbeats 0

/-- Normalize the primary formula first; then jointly rebuild every earlier
packet, the selected factor basis, its refined coordinates, and parity. -/
theorem joint_model_extension (u v : Rows) (w : Outputs) (he : coefficientExact u v w) :
    ∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates selectors,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates ∧ HankelColumnBasis.SelectorPacket B hankelStates selectors ∧
      OutputParityLines.Packet we quotientStates ∧ SelectedColumnCoordinates.Packet Z selectors ∧ Packet ue ve Z := by
  obtain ⟨un,vn,wn,hen,hs,ho,hg⟩ := avoidance_sorted_exists u v w he
  let ue : InputBits := fun s i => encode (un s i)
  let ve : InputBits := fun s j => encode (vn s j)
  let we : OutputBits := fun s k => encode (wn s k)
  obtain ⟨pairs,terms,states,hc⟩ := field_formula_extension un vn wn hen
  obtain ⟨ev,hp⟩ := middle_packet_extension un vn wn hs
  obtain ⟨lex,hl⟩ := TailSorting.sorting_packet_extension un ho
  have hm := MonomialTail.same_assignment_necessity ue ve we pairs terms states ev hc hp
  have ha := AllInputTail.same_assignment_extension ue ve we pairs terms states ev hc hp
  have hout := AlternatingMiddleOutput.same_assignment_extension ue ve we pairs terms states ev hc hp
  have hqs := OutputQuotientSupport.same_assignment_extension ue ve we pairs terms states ev hc hp
  obtain ⟨oldB,oldZ,oldPr,oldHs,hh⟩ := HankelTail.same_assignment_extension ue ve we pairs terms states ev hc hp
  obtain ⟨B,Z0,pr0,hs0,sel,hh0,hsel0,_⟩ :=
    HankelColumnBasis.factor_reselection ue ve we pairs terms states ev hc hp oldB oldZ oldPr oldHs hh
  obtain ⟨Z,pr,hst,hnew,hsel,hcoord,_⟩ :=
    SelectedColumnCoordinates.coordinate_reselection ue ve we pairs terms states hc B Z0 pr0 hs0 sel hh0 hsel0
  have hpar := OutputParityLines.same_assignment_extension we _ hqs.evaluation_gates
  have hdirect := direct_encoded_extension un vn hg
  have hgactual : ∀ s : Fin 13, Good (un (InputContraction.tail s)) (vn (InputContraction.tail s)) := by
    intro s
    rw [actual_tail_eq]
    exact hg s
  have hn := quotient_column_nonzero un vn wn hs hgactual
  have hNZ : CoordinatePacket Z := by
    apply coordinate_packet_of_factorization _ B Z
      (HankelTail.packet_sound ue ve we pairs terms states hc B Z pr hst hnew)
    simpa only [ue,ve,value_encode] using hn
  exact ⟨ue,ve,we,pairs,terms,states,ev,lex,AllInputTail.actualStates ue,AllInputTail.actualStates ve,
    AlternatingMiddleOutput.firstFlags we,AlternatingMiddleOutput.finalFlags we,OutputQuotientSupport.actualStates we,
    B,Z,pr,hst,sel,hc,hp,hl,hm,ha,hout,hqs,hnew,hsel,hpar,hcoord,hdirect,hNZ⟩

/-- The focused primary normalization is existential over the entire formula;
it is composed with all earlier necessary constraints, rather than asserted
as an extension preserving the old primary assignment. -/
theorem ordinary_polynomial_bound_iff_joint :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates selectors,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates ∧ HankelColumnBasis.SelectorPacket B hankelStates selectors ∧
      OutputParityLines.Packet we quotientStates ∧ SelectedColumnCoordinates.Packet Z selectors ∧ Packet ue ve Z) := by
  constructor
  · intro h
    obtain ⟨u,v,w,p,t,st,hc⟩ := ordinary_polynomial_bound_iff_circuit.mp h
    exact joint_model_extension _ _ _ (circuit_sound u v w p t st hc)
  · rintro ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hst,sel,hc,_⟩
    exact ordinary_polynomial_bound_iff_circuit.mpr ⟨u,v,w,p,t,st,hc⟩

#print axioms joint_model_extension
#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP62.TailPrefixAvoidance
