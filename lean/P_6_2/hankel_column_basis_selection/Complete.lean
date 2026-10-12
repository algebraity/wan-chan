import P_6_2.hankel_column_basis_selection.Packet
import P_6_2.hankel_rank_five_tail_factorization.Complete

namespace TanukiP62.HankelColumnBasis
open Binary ThreeEvaluation
noncomputable section
set_option maxHeartbeats 400000

/-- Reselect only the Hankel factor auxiliaries, preserving the entire
preceding formula and every one of its six earlier constraint packets. -/
theorem joint_exists_iff :
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates selectors,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates ∧ SelectorPacket B hankelStates selectors) ↔
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates) := by
  constructor
  · rintro ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hs,sel,hc,hp,hl,hm,ha,ho,hq,hh,_⟩
    exact ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hs,hc,hp,hl,hm,ha,ho,hq,hh⟩
  · rintro ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,oldB,oldZ,oldPr,oldHs,hc,hp,hl,hm,ha,ho,hq,hh⟩
    obtain ⟨B,Z,pr,hs,sel,hnew,hsel,_⟩ := factor_reselection u v w p t st ev hc hp oldB oldZ oldPr oldHs hh
    exact ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hs,sel,hc,hp,hl,hm,ha,ho,hq,hnew,hsel⟩

theorem ordinary_polynomial_bound_iff_joint :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates selectors,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      HankelTail.Packet pairs B Z products hankelStates ∧ SelectorPacket B hankelStates selectors) := by
  rw [joint_exists_iff]
  exact HankelTail.ordinary_polynomial_bound_iff_joint

/-- Clause counts follow from the exact selector scopes and two guards. -/
theorem selector_counts :
    5*13 = 65 ∧ 2*25*5*13+5+5*78+4*78 = 3957 ∧
      (2*25*5*13)*3+5*13+(5*78+4*78)*2 = 11219 := by decide

#print axioms joint_exists_iff
#print axioms ordinary_polynomial_bound_iff_joint
#print axioms selector_counts
end
end TanukiP62.HankelColumnBasis
