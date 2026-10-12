import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.heavy_syndrome_shape_cover.ActualShapes

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.RawSyndromeCover.FrameFacts
open HeavyShapeCover CertificateData

def boundedAll (n : Nat) (f : Nat → Bool) : Bool := (List.range n).all f
def boundedAny (n : Nat) (f : Nat → Bool) : Bool := (List.range n).any f
def countBits32 (w : Nat) : Nat :=
  ((List.range 32).filter (Nat.testBit w)).length

def frameCheck (family : Nat) : Bool :=
  let f := getRawFrame family
  let heavy := familyHeavy family
  let marked := familyMarked family
  let required (p : Nat) := boundedAny 5 (fun j =>
    decide (familyRank family ≤ j) && (p == 2^j))
  let excluded (p : Nat) := Nat.testBit heavy p || boundedAny 32 (fun a =>
    Nat.testBit heavy a && boundedAny 32 (fun b =>
      decide (a < b) && Nat.testBit heavy b && (p == a ^^^ b)))
  (f.heavyRank == familyRank family) &&
  (f.tripleMask == if marked then 1 else 0) &&
  (f.heavyMass.size == 32) &&
  boundedAll 32 (fun p =>
    (f.heavyMass[p]! == if Nat.testBit heavy p then
      (if marked && (p == 1) then 3 else 2) else 0) &&
    (Nat.testBit f.requiredWord p == required p) &&
    (Nat.testBit f.excludedWord p == excluded p) &&
    (Nat.testBit f.availableWord p ==
      ((p != 0) && !Nat.testBit f.requiredWord p && !Nat.testBit f.excludedWord p))) &&
  (f.singletonCount + ((List.range 32).map (fun p => f.heavyMass[p]!)).sum == 13) &&
  (f.singletonCount == countBits32 f.requiredWord + f.optionalCount) &&
  (f.expectedLength == (countBits32 f.availableWord).choose f.optionalCount) &&
  decide (f.requiredWord < 2^32) && decide (f.excludedWord < 2^32) &&
  decide (f.availableWord < 2^32)

theorem frame_00 : frameCheck 0=true := by decide +kernel
theorem frame_01 : frameCheck 1=true := by decide +kernel
theorem frame_02 : frameCheck 2=true := by decide +kernel
theorem frame_03 : frameCheck 3=true := by decide +kernel
theorem frame_04 : frameCheck 4=true := by decide +kernel
theorem frame_05 : frameCheck 5=true := by decide +kernel
theorem frame_06 : frameCheck 6=true := by decide +kernel
theorem frame_07 : frameCheck 7=true := by decide +kernel
theorem frame_08 : frameCheck 8=true := by decide +kernel
theorem frame_09 : frameCheck 9=true := by decide +kernel
theorem frame_10 : frameCheck 10=true := by decide +kernel
theorem frame_11 : frameCheck 11=true := by decide +kernel
theorem frame_12 : frameCheck 12=true := by decide +kernel
theorem frame_13 : frameCheck 13=true := by decide +kernel

#print axioms frame_00
#print axioms frame_01
#print axioms frame_02
#print axioms frame_03
#print axioms frame_04
#print axioms frame_05
#print axioms frame_06
#print axioms frame_07
#print axioms frame_08
#print axioms frame_09
#print axioms frame_10
#print axioms frame_11
#print axioms frame_12
#print axioms frame_13
theorem frame_checked (f : Fin 14) : frameCheck f.val=true := by
  fin_cases f
  · exact frame_00
  · exact frame_01
  · exact frame_02
  · exact frame_03
  · exact frame_04
  · exact frame_05
  · exact frame_06
  · exact frame_07
  · exact frame_08
  · exact frame_09
  · exact frame_10
  · exact frame_11
  · exact frame_12
  · exact frame_13

#print axioms frame_checked
end TanukiP62.RawSyndromeCover.FrameFacts
