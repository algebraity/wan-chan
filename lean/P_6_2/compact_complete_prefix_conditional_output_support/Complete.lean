import P_6_2.compact_complete_prefix_conditional_output_support.Packet
import P_6_2.all_prefix_conditional_output_support.Complete

namespace TanukiP62.CompactPrefixConditional
open Binary ThreeEvaluation
noncomputable section
set_option maxHeartbeats 0

theorem joint_model_extension (u v : Rows) (w : Outputs) (he : coefficientExact u v w) :
    ∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates selectors kernelProducts kernelStates prefixStates allPrefixStates,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates ∧ HankelColumnBasis.SelectorPacket B hankelStates selectors ∧
      OutputParityLines.Packet we quotientStates ∧ SelectedColumnCoordinates.Packet Z selectors ∧
      TailPrefixAvoidance.Packet ue ve Z ∧ NonzeroHankelColumns.Packet B hankelStates ∧
      HankelOutputParity.Packet Z we kernelProducts kernelStates selectors ∧ PrefixConditionalOutput.Packet we quotientStates prefixStates ∧ AllPrefixConditionalOutput.Packet we quotientStates allPrefixStates ∧ Packet we quotientStates allPrefixStates := by
  obtain ⟨ue,ve,we,pairs,terms,states,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hst,sel,kpr,kst,pst,aps,
    hc,hp,hl,hm,ha,hout,hqs,hh,hsel,hpar,hcoord,havoid,hn,hkernel,hshort,hwide⟩ :=
    AllPrefixConditionalOutput.joint_model_extension u v w he
  have hprefix := same_assignment_necessity ue ve we pairs terms states ev hc hp qs hqs.evaluation_gates aps hwide.prefix_gates
  exact ⟨ue,ve,we,pairs,terms,states,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hst,sel,kpr,kst,pst,aps,
    hc,hp,hl,hm,ha,hout,hqs,hh,hsel,hpar,hcoord,havoid,hn,hkernel,hshort,hwide,hprefix⟩

theorem ordinary_polynomial_bound_iff_joint :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates selectors kernelProducts kernelStates prefixStates allPrefixStates,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates ∧ HankelColumnBasis.SelectorPacket B hankelStates selectors ∧
      OutputParityLines.Packet we quotientStates ∧ SelectedColumnCoordinates.Packet Z selectors ∧
      TailPrefixAvoidance.Packet ue ve Z ∧ NonzeroHankelColumns.Packet B hankelStates ∧
      HankelOutputParity.Packet Z we kernelProducts kernelStates selectors ∧ PrefixConditionalOutput.Packet we quotientStates prefixStates ∧ AllPrefixConditionalOutput.Packet we quotientStates allPrefixStates ∧ Packet we quotientStates allPrefixStates) := by
  constructor
  · intro h
    obtain ⟨u,v,w,p,t,st,hc⟩ := ordinary_polynomial_bound_iff_circuit.mp h
    exact joint_model_extension _ _ _ (circuit_sound u v w p t st hc)
  · rintro ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hst,sel,kpr,kst,pst,aps,hc,_⟩
    exact ordinary_polynomial_bound_iff_circuit.mpr ⟨u,v,w,p,t,st,hc⟩

#print axioms joint_model_extension
#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP62.CompactPrefixConditional
