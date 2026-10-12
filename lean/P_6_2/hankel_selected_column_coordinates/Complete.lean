import P_6_2.hankel_selected_column_coordinates.Packet
import P_6_2.output_profile_parity_lines.Complete

namespace TanukiP62.SelectedColumnCoordinates
open Binary ThreeEvaluation
noncomputable section
set_option maxHeartbeats 400000

theorem joint_exists_iff :
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates selectors,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates ∧ HankelColumnBasis.SelectorPacket B hankelStates selectors ∧
      OutputParityLines.Packet we quotientStates ∧ Packet Z selectors) ↔
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates selectors,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates ∧ HankelColumnBasis.SelectorPacket B hankelStates selectors ∧
      OutputParityLines.Packet we quotientStates) := by
  constructor
  · rintro ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hs,sel,hc,hp,hl,hm,ha,ho,hq,hh,hsel,hpar,_⟩
    exact ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hs,sel,hc,hp,hl,hm,ha,ho,hq,hh,hsel,hpar⟩
  · rintro ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,oldZ,oldPr,oldHs,sel,hc,hp,hl,hm,ha,ho,hq,hh,hsel,hpar⟩
    obtain ⟨Z,pr,hs,hnew,hselnew,hcoord,_⟩ := coordinate_reselection u v w p t st hc B oldZ oldPr oldHs sel hh hsel
    exact ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hs,sel,hc,hp,hl,hm,ha,ho,hq,hnew,hselnew,hpar,hcoord⟩

theorem ordinary_polynomial_bound_iff_joint :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates selectors,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates ∧ HankelColumnBasis.SelectorPacket B hankelStates selectors ∧
      OutputParityLines.Packet we quotientStates ∧ Packet Z selectors) := by
  rw [joint_exists_iff]
  exact OutputParityLines.ordinary_polynomial_bound_iff_full_joint

theorem packet_counts : 13*5+4*13*5+4*13*13=1001 ∧
    (13*5)*2+(4*13*5+4*13*13)*3=2938 := by decide

#print axioms joint_exists_iff
#print axioms ordinary_polynomial_bound_iff_joint
#print axioms packet_counts
end
end TanukiP62.SelectedColumnCoordinates
