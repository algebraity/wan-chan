import P_6_2.hankel_rank_five_tail_factorization.Packet
import P_6_2.output_quotient_tail_support.Complete

namespace TanukiP62.HankelTail
open Binary ThreeEvaluation
noncomputable section
set_option maxHeartbeats 0

/-- Every previously checked main packet is retained with the same variables
and assignments when the dependent Hankel factorization is added. -/
theorem joint_exists_iff :
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      Packet pairs B Z products hankelStates) ↔
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates) := by
  constructor
  · rintro ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hs,hc,hp,hl,hm,ha,ho,hq,hh⟩
    exact ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,hc,hp,hl,hm,ha,ho,hq⟩
  · rintro ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,hc,hp,hl,hm,ha,ho,hq⟩
    obtain ⟨B,Z,pr,hs,hh⟩ := same_assignment_extension u v w p t st ev hc hp
    exact ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,qs,B,Z,pr,hs,hc,hp,hl,hm,ha,ho,hq,hh⟩

theorem ordinary_polynomial_bound_iff_joint :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal quotientStates B Z products hankelStates,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      AlternatingMiddleOutput.Packet we outputFirst outputFinal ∧ OutputQuotientSupport.Packet we quotientStates ∧
      Packet pairs B Z products hankelStates) := by
  rw [joint_exists_iff]
  exact OutputQuotientSupport.ordinary_polynomial_bound_iff_joint

#print axioms joint_exists_iff
#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP62.HankelTail
