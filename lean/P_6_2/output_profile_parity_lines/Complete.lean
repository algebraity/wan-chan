import P_6_2.output_profile_parity_lines.Lines
import P_6_2.hankel_column_basis_selection.Complete

namespace TanukiP62.OutputParityLines
open Binary ThreeEvaluation
noncomputable section
set_option maxHeartbeats 0

/-- No existing primary, factor, selector or gate value is reselected. -/
theorem full_joint_exists_iff :
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates selectors,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates ∧ HankelColumnBasis.SelectorPacket B hankelStates selectors ∧
      Packet we quotientStates) ↔
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates selectors,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates ∧ HankelColumnBasis.SelectorPacket B hankelStates selectors) := by
  constructor
  · rintro ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hs,sel,hc,hp,hl,hm,ha,ho,hq,hh,hsel,_⟩
    exact ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hs,sel,hc,hp,hl,hm,ha,ho,hq,hh,hsel⟩
  · rintro ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hs,sel,hc,hp,hl,hm,ha,ho,hq,hh,hsel⟩
    exact ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hs,sel,hc,hp,hl,hm,ha,ho,hq,hh,hsel,
      same_assignment_extension w qs hq.evaluation_gates⟩

theorem ordinary_polynomial_bound_iff_full_joint :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates selectors,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates ∧ HankelColumnBasis.SelectorPacket B hankelStates selectors ∧
      Packet we quotientStates) := by
  rw [full_joint_exists_iff]
  exact HankelColumnBasis.ordinary_polynomial_bound_iff_joint

#print axioms full_joint_exists_iff
#print axioms ordinary_polynomial_bound_iff_full_joint
end
end TanukiP62.OutputParityLines
