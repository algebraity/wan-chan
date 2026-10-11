import P_6_3.factor_class_capacity.JointExtension
import P_6_3.same_color_support_rank_15.CompleteSupport
import P_6_3.compact_support_averaging_lower_bound.Hyperplanes
import P_6_3.sorted_factor_classification.FiniteChecks
import P_6_3.adjacent_tail_distinctness.Complete

namespace TanukiP63.FactorClassCapacity.Complete
open Ternary Joint Support.CompactAssembly Support.SameColorComplete SortedFactorClassification
noncomputable section
set_option maxHeartbeats 0

/-- All concrete original support and actual classification facts are
discharged here, before any Boolean label extension is used. -/
theorem actual_capacities : NecessaryCapacities classify :=
  capacities_from_original_support exact_code_links exact_index_inverse exact_lookup_recovery
    exact_normalized_lookup exact_class_links exact_evaluation_index_recovery exact_lower_links
    all_original_kernel_support all_original_kernel_annihilate all_original_same_color_pair_support

theorem actual_classifier_agreement :
    ∀ i : Fin 364, classify (digitsRow (digits i)) = classes i := by
  intro i
  rw [row_matches_digits]
  exact classifier_agrees exact_code_links exact_lookup_recovery i

/-- Preserve all old primary and auxiliary values, including the adjacent
packet; assign only the112 fresh labels by the actual first-input field rows. -/
theorem actual_same_assignment_label_extension
    (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (endpointSubsets : Finset (Finset (Fin 14)))
    (u v : InputTrits) (w : OutputTrits) (pairs : PairTrits)
    (terms : TermTrits) (states : SumStates)
    (ev od : FourEvaluation.MiddleStates) (lex : Lex.ComparisonStates)
    (hold : OldSix pointSubsets endpointSubsets digits u v w pairs terms states ev od lex) :
    LabelPacket u (extendLabels (fun s => classify (fun i => read (u s i)))) digits classes :=
  same_assignment_label_extension classify actual_capacities digits classes actual_classifier_agreement
    pointSubsets endpointSubsets u v w pairs terms states ev od lex hold

theorem actual_joint_six_exists_iff
    (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (endpointSubsets : Finset (Finset (Fin 14))) :
    (∃ ue ve we pairs terms states ev od lex labels,
      OldSix pointSubsets endpointSubsets digits ue ve we pairs terms states ev od lex ∧
        LabelPacket ue labels digits classes) ↔
    (∃ ue ve we pairs terms states ev od lex,
      OldSix pointSubsets endpointSubsets digits ue ve we pairs terms states ev od lex) :=
  joint_six_exists_iff classify actual_capacities digits classes actual_classifier_agreement
    pointSubsets endpointSubsets

/-- No finite support or class-capacity premise remains. The two existing
generator subset-cardinality scopes remain exactly their original interfaces. -/
theorem actual_ordinary_polynomial_bound_iff_joint
    (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (hpoint : ∀ i positions, positions ∈ pointSubsets i → positions.card = 9)
    (endpointSubsets : Finset (Finset (Fin 14)))
    (hendpoint : ∀ positions, positions ∈ endpointSubsets → positions.card = 4) :
    (∃ r : Nat, r ≤ 14 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev od lex labels,
      OldSix pointSubsets endpointSubsets digits ue ve we pairs terms states ev od lex ∧
        LabelPacket ue labels digits classes) :=
  ordinary_polynomial_bound_iff_joint AdjacentTailDistinctness.necessary classify
    actual_capacities digits classes actual_classifier_agreement pointSubsets hpoint
    endpointSubsets hendpoint

theorem no_actual_joint_label_model
    (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (endpointSubsets : Finset (Finset (Fin 14))) :
    ¬∃ ue ve we pairs terms states ev od lex labels,
      OldSix pointSubsets endpointSubsets digits ue ve we pairs terms states ev od lex ∧
        LabelPacket ue labels digits classes := by
  rintro ⟨ue,ve,we,pairs,terms,states,ev,od,lex,labels,hold,hlabels⟩
  exact no_label_packet labels hlabels.1 hlabels.2.2

#print axioms actual_capacities
#print axioms actual_classifier_agreement
#print axioms actual_same_assignment_label_extension
#print axioms actual_joint_six_exists_iff
#print axioms actual_ordinary_polynomial_bound_iff_joint
#print axioms no_actual_joint_label_model
end
end TanukiP63.FactorClassCapacity.Complete
