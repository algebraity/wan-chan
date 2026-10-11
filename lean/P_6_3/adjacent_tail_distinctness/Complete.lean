import P_6_3.adjacent_tail_distinctness.Packet
import P_6_3.compact_support_averaging_lower_bound.Hyperplanes
import P_6_3.sorted_factor_classification.FiniteChecks
namespace TanukiP63.AdjacentTailDistinctness
open Support Support.CompactAssembly SortedFactorClassification Ternary
noncomputable section
set_option maxHeartbeats 0

theorem necessary : Necessary :=
  necessary_from_compact exact_code_links exact_normalized_lookup exact_lower_links
    exact_evaluation_index_recovery all_original_kernel_support all_original_kernel_annihilate

theorem actual_circuit_satisfies_packet
    (u v : InputTrits) (w : OutputTrits) (pairs : PairTrits)
    (terms : TermTrits) (states : SumStates) (ev od : FourEvaluation.MiddleStates)
    (hc : Circuit u v w pairs terms states)
    (hp : ProjectiveNormalization.Packet u v) (hf : FourEvaluation.Packet u v w ev od) :
    Packet u SortedFactorClassification.digits :=
  circuit_satisfies_packet necessary u v w pairs terms states ev od hc hp hf
    SortedFactorClassification.digits

theorem actual_ordinary_polynomial_bound_iff_joint
    (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (hpoint : ∀ i positions, positions ∈ pointSubsets i → positions.card = 9)
    (endpointSubsets : Finset (Finset (Fin 14)))
    (hendpoint : ∀ positions, positions ∈ endpointSubsets → positions.card = 4) :
    (∃ r : Nat, r ≤ 14 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev od lex, Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ FourEvaluation.Packet ue ve we ev od ∧
      Lex.Packet ue lex ∧ PointCardinality.Packet ue ve pointSubsets ∧
      EndpointTailSupport.Packet ue ve endpointSubsets ∧ Packet ue SortedFactorClassification.digits) :=
  ordinary_polynomial_bound_iff_joint necessary SortedFactorClassification.digits
    pointSubsets hpoint endpointSubsets hendpoint

#print axioms necessary
#print axioms actual_circuit_satisfies_packet
#print axioms actual_ordinary_polynomial_bound_iff_joint
end
end TanukiP63.AdjacentTailDistinctness
