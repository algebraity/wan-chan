import P_6_2.output_graph_branch_cover_verification.RawDataTypes

namespace TanukiP62.OutputGraphBranchCover

structure RawCachedBranchRow where
  node : RawBranchNode
  spanIndex : Nat
  stabilizerMask : Nat
  transitionRefs : Array Nat
  descriptorRef : Nat
  deriving Inhabited, Repr

end TanukiP62.OutputGraphBranchCover
