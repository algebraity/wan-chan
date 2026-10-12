import P_6_2.three_evaluation_product_normalization.Packet
import P_6_2.encoding_semantics.Complete

namespace TanukiP62.ThreeEvaluation
open Binary
noncomputable section
set_option maxHeartbeats 0

theorem ordinary_polynomial_bound_iff_joint :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev, Circuit ue ve we pairs terms states ∧ Packet ue ve we ev) := by
  rw [joint_circuit_exists_iff]
  exact ordinary_polynomial_bound_iff_circuit

#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP62.ThreeEvaluation
