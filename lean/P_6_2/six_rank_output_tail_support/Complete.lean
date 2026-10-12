import P_6_2.six_rank_output_tail_support.Packet

namespace TanukiP62.AlternatingMiddleOutput
open Binary ThreeEvaluation
noncomputable section
set_option maxHeartbeats 0

theorem joint_exists_iff :
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      Packet we outputFirst outputFinal) ↔
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond) := by
  constructor
  · rintro ⟨u,v,w,p,t,st,ev,lex,ifs,iss,ofs,oz,hc,hp,hl,hm,ha,ho⟩
    exact ⟨u,v,w,p,t,st,ev,lex,ifs,iss,hc,hp,hl,hm,ha⟩
  · rintro ⟨u,v,w,p,t,st,ev,lex,ifs,iss,hc,hp,hl,hm,ha⟩
    exact ⟨u,v,w,p,t,st,ev,lex,ifs,iss,firstFlags w,finalFlags w,hc,hp,hl,hm,ha,
      same_assignment_extension u v w p t st ev hc hp⟩

theorem ordinary_polynomial_bound_iff_joint :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev lex inputFirst inputSecond outputFirst outputFinal,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧
      TailSorting.Packet ue lex ∧ MonomialTail.Packet ue ve ∧ AllInputTail.Packet ue ve inputFirst inputSecond ∧
      Packet we outputFirst outputFinal) := by
  rw [joint_exists_iff]
  exact AllInputTail.ordinary_polynomial_bound_iff_joint

#print axioms joint_exists_iff
#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP62.AlternatingMiddleOutput
