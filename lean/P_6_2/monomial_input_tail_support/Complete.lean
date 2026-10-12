import P_6_2.monomial_input_tail_support.Packet

namespace TanukiP62.MonomialTail
open Binary ThreeEvaluation
noncomputable section
set_option maxHeartbeats 0

theorem joint_exists_iff :
    (∃ ue ve we pairs terms states ev lex,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ Packet ue ve) ↔
    (∃ ue ve we pairs terms states ev lex,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex) := by
  constructor
  · rintro ⟨u,v,w,p,t,st,ev,lex,hc,hp,hl,hm⟩
    exact ⟨u,v,w,p,t,st,ev,lex,hc,hp,hl⟩
  · rintro ⟨u,v,w,p,t,st,ev,lex,hc,hp,hl⟩
    exact ⟨u,v,w,p,t,st,ev,lex,hc,hp,hl,same_assignment_necessity u v w p t st ev hc hp⟩

theorem ordinary_polynomial_bound_iff_joint :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev lex,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ Packet ue ve) := by
  rw [joint_exists_iff]
  exact TailSorting.ordinary_polynomial_bound_iff_joint

#print axioms joint_exists_iff
#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP62.MonomialTail
