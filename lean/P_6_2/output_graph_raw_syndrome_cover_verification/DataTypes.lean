import Lean.Elab.Tactic.Decide

namespace TanukiP62.RawSyndromeCover

structure RawChoiceRecord where
  singletonWord : Nat
  kind : Nat
  mapIndex : Nat
  targetIndex : Nat
  violationPoint : Nat
  triangles : Array Nat
  deriving Inhabited, Repr

structure RawChoiceFrame where
  heavyRank : Nat
  tripleMask : Nat
  doubleMasks : Array Nat
  heavyMass : Array Nat
  requiredWord : Nat
  excludedWord : Nat
  availableWord : Nat
  singletonCount : Nat
  optionalCount : Nat
  expectedLength : Nat
  coordinateMaps : Array (Array Nat)
  deriving Inhabited, Repr

end TanukiP62.RawSyndromeCover
