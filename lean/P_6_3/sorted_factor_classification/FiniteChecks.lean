import P_6_3.sorted_factor_classification.Bridge

namespace TanukiP63.SortedFactorClassification
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Only finite coefficient/table interfaces are checked in this module.
No actual support lower bound or NoFourteen premise is checked here. -/
theorem exact_code_links : CodeLinks := by
  unfold CodeLinks
  decide +kernel

theorem exact_index_inverse : IndexInverse := by
  unfold IndexInverse
  decide +kernel

theorem exact_lookup_recovery : LookupRecovery := by
  unfold LookupRecovery
  decide +kernel

theorem exact_normalized_lookup : NormalizedLookup := by
  unfold NormalizedLookup NormalizedWord
  decide +kernel

theorem exact_class_links : ClassLinks := by
  unfold ClassLinks
  decide +kernel

theorem exact_evaluation_index_recovery : EvaluationIndexRecovery := by
  unfold EvaluationIndexRecovery
  decide +kernel

theorem exact_lower_links : LowerLinks := by
  unfold LowerLinks
  decide +kernel

#print axioms exact_code_links
#print axioms exact_index_inverse
#print axioms exact_lookup_recovery
#print axioms exact_normalized_lookup
#print axioms exact_class_links
#print axioms exact_evaluation_index_recovery
#print axioms exact_lower_links
end
end TanukiP63.SortedFactorClassification
