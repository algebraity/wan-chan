import P_6_2.output_graph_branch_cover_verification.PayloadRows
import P_6_2.output_graph_branch_cover_verification.DescriptorChunks
import P_6_2.output_graph_branch_cover_verification.SpanTransitionChunks
import P_6_2.output_graph_branch_cover_verification.FixedMaskFastData
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked CommonMasks

def makeCaseLookup (count : Nat) (row : Nat → RawCachedBranchRow)
    (weight : Nat → Nat) : BranchLookup where
  nodeCount := count
  spanCount := 3406
  descriptorCount := 122816
  transitionCount := 19956
  node := fun i => (row i).node
  spanIndex := fun i => (row i).spanIndex
  stabilizerMask := fun i => (row i).stabilizerMask
  descriptorRef := fun i => (row i).descriptorRef
  transitionRefs := fun i => (row i).transitionRefs
  weight := weight
  descriptor := getDescriptor
  transition := getSpanTransition
  fixedMask := getFixedMaskFast

theorem make_case_parent_binding (count : Nat) (row : Nat → RawCachedBranchRow)
    (weight : Nat → Nat) (i : Nat) :
    PayloadRows.ParentBinding (makeCaseLookup count row weight) i (row i) :=
  ⟨rfl,rfl,rfl,rfl,rfl⟩

#print axioms make_case_parent_binding
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
