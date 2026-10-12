import Lean.Elab.Tactic.Decide

namespace TanukiP62.OutputGraphBranchCover

structure RawDirectTransportInverse where
  normalizedIndex : Nat
  columns : Array Nat
  deriving Inhabited, Repr

end TanukiP62.OutputGraphBranchCover
