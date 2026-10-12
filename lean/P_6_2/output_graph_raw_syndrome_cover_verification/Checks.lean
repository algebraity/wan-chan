import P_6_2.output_graph_raw_syndrome_cover_verification.DataTypes
import P_6_2.heavy_syndrome_shape_cover.Checks

namespace TanukiP62.RawSyndromeCover
open HeavyShapeCover
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def domainCheck (f : RawChoiceFrame) (w : Nat) : Bool :=
  decide (w<2^32) && ((w &&& f.requiredWord)==f.requiredWord) &&
    (((w &&& f.availableWord) ||| f.requiredWord)==w) &&
    ((pointList w).length==f.singletonCount)

def occupiedWord (f : RawChoiceFrame) (w : Nat) : Nat :=
  w ||| OutputGraphBranchCover.MaskSets.childMask
    ((List.range 32).filter (fun p => decide (0<f.heavyMass[p]!)))

def literalColumns (f : RawChoiceFrame) (w : Nat) : List Nat :=
  (List.range 32).flatMap fun p => List.replicate
    (f.heavyMass[p]!+(if Nat.testBit w p then 1 else 0)) p

def supportList (w : Nat) : List Nat := (List.range 13).filter (fun p => Nat.testBit w p)

def triangleCheck (cols : Array Nat) (w : Nat) : Bool :=
  decide (w<2^13) && ((supportList w).length==3) &&
    (((supportList w).map (fun i => cols[i]!)).foldl Nat.xor 0==0)

def trianglesCheck (f : RawChoiceFrame) (r : RawChoiceRecord) : Bool :=
  let cols := (literalColumns f r.singletonWord).toArray
  (cols.size==13) && (r.triangles.size==17) && decide r.triangles.toList.Nodup &&
    r.triangles.toList.all (triangleCheck cols)

def tripleCheck (f : RawChoiceFrame) (r : RawChoiceRecord) : Bool :=
  let occ := occupiedWord f r.singletonWord
  decide (0<f.tripleMask) && decide (f.tripleMask<32) &&
    decide (0<r.violationPoint) && decide (r.violationPoint<32) &&
    decide (r.violationPoint≠f.tripleMask) &&
    Nat.testBit occ r.violationPoint && Nat.testBit occ (r.violationPoint ^^^ f.tripleMask)

def transportCheck (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (r : RawChoiceRecord) : Bool :=
  decide (r.mapIndex<f.coordinateMaps.size) && decide (r.targetIndex<targetCount) &&
    (imageWord f.coordinateMaps[r.mapIndex]! r.singletonWord==target r.targetIndex)

def recordCheck (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (r : RawChoiceRecord) : Bool :=
  domainCheck f r.singletonWord &&
    (if r.kind==0 then transportCheck f targetCount target r
      else if r.kind==1 then tripleCheck f r
      else if r.kind==2 then trianglesCheck f r else false)

def strictBlockCheck (a : Array RawChoiceRecord) : Bool :=
  a.toList.zipIdx.all (fun t => if t.2+1<a.size
    then decide (t.1.singletonWord<a[t.2+1]!.singletonWord) else true)

def blockCheck (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (a : Array RawChoiceRecord) : Bool :=
  a.toList.all (recordCheck f targetCount target) && strictBlockCheck a

#print axioms recordCheck
end TanukiP62.RawSyndromeCover
