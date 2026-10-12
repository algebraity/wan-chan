import Lean.Elab.Tactic.Decide

namespace TanukiP62.OutputGraphObstruction

structure RawRepresentativeCode where
  caseIndex : Nat
  familyIndex : Nat
  normalizedIndex : Nat
  singletonWord : Nat
  syndromeColumns : Array Nat
  syndromeMinorColumns : Array Nat
  parityCheckRows : Array Nat
  kernelGenerators : Array Nat
  kernelMinorRows : Array Nat
  profileRows : Array Nat
  domainBasis : Array Nat
  originalPoints : Array Nat
  orderedWeights : Array Nat
  deriving Inhabited, Repr

end TanukiP62.OutputGraphObstruction
