import P_6_3.endpoint_plane_tail_support.Packet
import P_6_3.monomial_input_tail_support.Complete

namespace TanukiP63.EndpointTailSupport
open Ternary
noncomputable section

/-- Necessary endpoint clauses retain exactly the same primary and all old
auxiliary values in the complete four-packet model. -/
theorem joint_circuit_exists_iff
    (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (endpointSubsets : Finset (Finset (Fin 14)))
    (hendpoint : ∀ positions,positions∈endpointSubsets → positions.card=4) :
    (∃ ue ve we pairs terms states ev od lex,Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ FourEvaluation.Packet ue ve we ev od ∧
      Lex.Packet ue lex ∧ PointCardinality.Packet ue ve pointSubsets ∧
      Packet ue ve endpointSubsets) ↔
    (∃ ue ve we pairs terms states ev od lex,Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ FourEvaluation.Packet ue ve we ev od ∧
      Lex.Packet ue lex ∧ PointCardinality.Packet ue ve pointSubsets) := by
  constructor
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hn,hshape,hlex,hpoint,hendpoint⟩
    exact ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hn,hshape,hlex,hpoint⟩
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hn,hshape,hlex,hpoint⟩
    exact ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hn,hshape,hlex,hpoint,
      circuit_satisfies_packet ue ve we pairs terms states hc endpointSubsets hendpoint⟩

/-- Full ordinary polynomial multiplication of length at most fourteen is
equivalent to the exact ternary circuit with all five approved packet shapes.
The two subset-list cardinality premises are separate. -/
theorem ordinary_polynomial_bound_iff_joint
    (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (hpoint : ∀ i positions,positions∈pointSubsets i → positions.card=9)
    (endpointSubsets : Finset (Finset (Fin 14)))
    (hendpoint : ∀ positions,positions∈endpointSubsets → positions.card=4) :
    (∃ r : Nat,r≤14 ∧ ∃ u v : Fin r → VecIn,∃ w : Fin r → VecOut,
      ∀ a b,outputPolynomial (reconstructed u v w a b)=inputPolynomial a*inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev od lex,Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ FourEvaluation.Packet ue ve we ev od ∧
      Lex.Packet ue lex ∧ PointCardinality.Packet ue ve pointSubsets ∧
      Packet ue ve endpointSubsets) :=
  (PointCardinality.ordinary_polynomial_bound_iff_joint pointSubsets hpoint).trans
    (joint_circuit_exists_iff pointSubsets endpointSubsets hendpoint).symm

#print axioms joint_circuit_exists_iff
#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP63.EndpointTailSupport
