import Lean.Elab.Tactic.Decide

namespace TanukiP62.OutputGraphObstruction

structure RawDomainInverse where
  caseIndex : Nat
  columns : Array Nat
  deriving Inhabited, Repr

end TanukiP62.OutputGraphObstruction
