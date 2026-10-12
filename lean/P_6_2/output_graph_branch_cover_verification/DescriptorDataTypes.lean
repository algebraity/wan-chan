import Lean.Elab.Tactic.Decide

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover

structure RawBranchDescriptor where
  spanIndex : Nat
  stabilizerMask : Nat
  basisBound : Nat
  queries : Array (Nat × Nat)
  childCandidates : Array Nat
  deriving Inhabited, Repr

end TanukiP62.OutputGraphBranchCover
