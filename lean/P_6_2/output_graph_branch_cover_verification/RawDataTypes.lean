import Lean.Elab.Tactic.Decide

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover

structure RawBranchNode where
  depth : Nat
  packedPrefix : Nat
  selectedTests : Array Nat
  children : Array (Nat × Nat)
  deriving Inhabited, Repr

end TanukiP62.OutputGraphBranchCover
