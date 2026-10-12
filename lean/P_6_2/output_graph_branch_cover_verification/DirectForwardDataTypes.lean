import Lean.Elab.Tactic.Decide

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphVerification

structure RawDirectTransport where
  representative : Nat
  columns : Array Nat
  deriving Inhabited, Repr

end TanukiP62.OutputGraphVerification
