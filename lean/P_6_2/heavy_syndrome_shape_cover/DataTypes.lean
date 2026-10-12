import Lean.Elab.Tactic.Decide

namespace TanukiP62.HeavyShapeCover

structure RawHeavyShapeRecord where
  heavyWord : Nat
  mark : Nat
  kind : Nat
  violationX : Nat
  violationY : Nat
  family : Nat
  columns : Array Nat
  inverse : Array Nat
  deriving Inhabited, Repr

end TanukiP62.HeavyShapeCover
