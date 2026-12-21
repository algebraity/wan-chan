import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure RawIsotopy where
  firstColumns : Array Nat
  secondColumns : Array Nat
  outputColumns : Array Nat
  firstInverse : Array Nat
  secondInverse : Array Nat
  outputInverse : Array Nat
  deriving Inhabited, Repr

structure RawSupportEdge where
  covector : Nat
  child : Nat
  map : Nat
  deriving Inhabited, Repr

structure RawSupportNode where
  dimension : Nat
  basis : Array Nat
  bound : Nat
  kind : Nat
  planeD : Nat
  planeE : Nat
  unitMask : Nat
  unitInverse : Nat
  nilpotentMask : Nat
  minorInverseColumns : Array Nat
  coordinatePoint : Nat
  children : Array RawSupportEdge
  deriving Inhabited, Repr

end TanukiT72.InternalRank16Data
