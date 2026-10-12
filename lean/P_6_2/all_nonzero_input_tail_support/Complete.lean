import P_6_2.all_nonzero_input_tail_support.Packet

namespace TanukiP62.AllInputTail
open Binary ThreeEvaluation
noncomputable section
set_option maxHeartbeats 0

theorem joint_exists_iff :
    (∃ ue ve we pairs terms states ev lex firstStates secondStates,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ Packet ue ve firstStates secondStates) ↔
    (∃ ue ve we pairs terms states ev lex,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve) := by
  constructor
  · rintro ⟨u,v,w,p,t,st,ev,lex,fs,ss,hc,hp,hl,hm,ha⟩
    exact ⟨u,v,w,p,t,st,ev,lex,hc,hp,hl,hm⟩
  · rintro ⟨u,v,w,p,t,st,ev,lex,hc,hp,hl,hm⟩
    exact ⟨u,v,w,p,t,st,ev,lex,actualStates u,actualStates v,hc,hp,hl,hm,
      same_assignment_extension u v w p t st ev hc hp⟩

theorem ordinary_polynomial_bound_iff_joint :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev lex firstStates secondStates,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ Packet ue ve firstStates secondStates) := by
  rw [joint_exists_iff]
  exact MonomialTail.ordinary_polynomial_bound_iff_joint

#print axioms joint_exists_iff
#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP62.AllInputTail
