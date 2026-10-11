import P_6_3.monomial_input_tail_support.Packet
import P_6_3.tail_sorting.Packet

namespace TanukiP63.PointCardinality
open Ternary
noncomputable section

/-- These necessary primary clauses retain the identical complete model of
all earlier packets; they allocate no auxiliaries. -/
theorem joint_circuit_exists_iff (subsets : Fin 6 → Finset (Finset (Fin 14)))
    (hsets : ∀ i positions,positions∈subsets i → positions.card=9) :
    (∃ ue ve we pairs terms states ev od lex,Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ FourEvaluation.Packet ue ve we ev od ∧
      Lex.Packet ue lex ∧ Packet ue ve subsets) ↔
    (∃ ue ve we pairs terms states ev od lex,Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ FourEvaluation.Packet ue ve we ev od ∧ Lex.Packet ue lex) := by
  constructor
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hn,hshape,hlex,hpoint⟩
    exact ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hn,hshape,hlex⟩
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hn,hshape,hlex⟩
    exact ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hn,hshape,hlex,
      circuit_satisfies_packet ue ve we pairs terms states hc subsets hsets⟩

theorem ordinary_polynomial_bound_iff_joint (subsets : Fin 6 → Finset (Finset (Fin 14)))
    (hsets : ∀ i positions,positions∈subsets i → positions.card=9) :
    (∃ r : Nat,r≤14 ∧ ∃ u v : Fin r → VecIn,∃ w : Fin r → VecOut,
      ∀ a b,outputPolynomial (reconstructed u v w a b)=inputPolynomial a*inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev od lex,Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ FourEvaluation.Packet ue ve we ev od ∧
      Lex.Packet ue lex ∧ Packet ue ve subsets) :=
  Lex.ordinary_polynomial_bound_iff_joint.trans (joint_circuit_exists_iff subsets hsets).symm

#print axioms joint_circuit_exists_iff
#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP63.PointCardinality
