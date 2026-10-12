import P_6_2.tail_sorting.Packet

namespace TanukiP62.TailSorting
open Binary ThreeEvaluation
noncomputable section
set_option maxHeartbeats 0

theorem ordinary_polynomial_bound_iff_joint :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev lex,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧ Packet ue lex) := by
  rw [joint_exists_iff]
  exact ThreeEvaluation.ordinary_polynomial_bound_iff_joint

#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP62.TailSorting
