import Lean.Elab.Tactic.Decide
namespace TanukiP62.OutputGraphObstruction
structure RawCodeAddress where
  familyIndex : Nat
  normalizedIndex : Nat
  singletonWord : Nat
  deriving Inhabited, Repr
end TanukiP62.OutputGraphObstruction
