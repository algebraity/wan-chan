import P_6_2.heavy_syndrome_shape_cover.Maps
import P_6_2.heavy_syndrome_shape_cover.DataTypes
import P_6_2.output_graph_branch_cover_verification.MaskSets

namespace TanukiP62.HeavyShapeCover
open OutputGraphBranchCover.MaskSets
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def familyHeavy (i : Nat) : Nat := (#[0,2,6,22,278,150,65814,33046,406,2,6,22,278,150] : Array Nat)[i]!
def familyMarked (i : Nat) : Bool := decide (9 ≤ i)
def familyCardinality (i : Nat) : Nat :=
  (#[0,1,2,3,4,4,5,5,5,1,2,3,4,4] : Array Nat)[i]!

def pointList (w : Nat) : List Nat := (List.range 32).filter (fun p => Nat.testBit w p)
def imageWord (columns : Array Nat) (w : Nat) : Nat := childMask ((pointList w).map (rawAction columns))

def domainCheck (marked : Bool) (k : Nat) (r : RawHeavyShapeRecord) : Bool :=
  decide (r.heavyWord<2^32) && !Nat.testBit r.heavyWord 0 &&
    ((pointList r.heavyWord).length==k) &&
    (if marked then decide (0<r.mark) && decide (r.mark<32) && Nat.testBit r.heavyWord r.mark
      else r.mark==0)

def violationCheck (r : RawHeavyShapeRecord) : Bool :=
  decide (r.violationX<32) && decide (r.violationY<32) && decide (r.violationX≠r.violationY) &&
    Nat.testBit r.heavyWord r.violationX && Nat.testBit r.heavyWord r.violationY &&
    Nat.testBit r.heavyWord (r.violationX ^^^ r.violationY)

def columnsCheck (c : Array Nat) : Bool :=
  (c.size==5) && c.toList.all (fun v => decide (v<32))

def transportCheck (marked : Bool) (k : Nat) (r : RawHeavyShapeRecord) : Bool :=
  decide (r.family<14) && (familyMarked r.family==marked) && (familyCardinality r.family==k) &&
    columnsCheck r.columns && columnsCheck r.inverse &&
    inverseCheck r.columns r.inverse && inverseCheck r.inverse r.columns &&
    (imageWord r.columns r.heavyWord==familyHeavy r.family) &&
    (if marked then rawAction r.columns r.mark==1 else true)

def recordCheck (marked : Bool) (k : Nat) (r : RawHeavyShapeRecord) : Bool :=
  domainCheck marked k r &&
    (if r.kind==0 then violationCheck r else if r.kind==1 then transportCheck marked k r else false)

def recordKey (marked : Bool) (r : RawHeavyShapeRecord) : Nat :=
  if marked then (r.heavyWord <<< 5) ||| r.mark else r.heavyWord

def strictBlockCheck (marked : Bool) (a : Array RawHeavyShapeRecord) : Bool :=
  a.toList.zipIdx.all (fun t =>
    if t.2+1<a.size then decide (recordKey marked t.1<recordKey marked a[t.2+1]!) else true)

/-- Boolean record checks are evaluated on small literal blocks; the checked
mathematical meaning and finite cardinality bridge are separate generic proofs. -/
def blockCheck (marked : Bool) (k : Nat) (a : Array RawHeavyShapeRecord) : Bool :=
  a.toList.all (recordCheck marked k) && strictBlockCheck marked a

#print axioms recordCheck
end TanukiP62.HeavyShapeCover
