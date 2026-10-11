import P_6_3.four_evaluation_product_normalization.Packet
import P_6_3.encoding_semantics.Complete

namespace TanukiP63.FourEvaluation
noncomputable section

/-- The exact ordinary full-polynomial rank bound14 is unchanged by the joint
baseline,168input-normalization and1406four-evaluation shape constraints. -/
theorem ordinary_polynomial_bound_iff_joint :
    (∃ r : Nat, r≤14 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b)=inputPolynomial a*inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev od, Ternary.Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ Packet ue ve we ev od) :=
  Ternary.ordinary_polynomial_bound_iff_circuit.trans joint_circuit_exists_iff.symm

#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP63.FourEvaluation
