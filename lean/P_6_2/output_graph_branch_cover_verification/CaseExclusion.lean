import P_6_2.output_graph_branch_cover_verification.AcceptedCaseSemantics
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open BooleanField DistinctOutputProfile OutputGraphSymmetry ConcreteMasks
noncomputable section

theorem accepted_case_no_embedding (count : Nat) (row : Nat → RawCachedBranchRow)
    (weight : Nat → Nat) (hc : CheckedRows (makeCaseLookup count row weight))
    (root : Fin count) (hr : (row root.val).node.depth=0)
    (hs : (row root.val).spanIndex=0) (hst : (row root.val).stabilizerMask=63) :
    ¬∃ F : Coeff →ₗ[F2] Packed,
      Necessary (caseWeights (makeCaseLookup count row weight)) F := by
  apply checked_case_no_embedding (makeCaseLookup count row weight) hc masks
    (accepted_case_branch_semantics count row weight) root hr
  · change masks.spans (row root.val).spanIndex=1
    rw [hs]
    exact projected_span_zero
  · exact hst

#print axioms accepted_case_no_embedding
end
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
