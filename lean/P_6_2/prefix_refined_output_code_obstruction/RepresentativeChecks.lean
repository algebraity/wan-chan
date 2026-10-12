import P_6_2.prefix_refined_output_code_obstruction.RepresentativeDataTypes
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseDataTypes
import P_6_2.prefix_refined_output_code_obstruction.BinaryMaps

namespace TanukiP62.OutputCodeObstruction
open OutputGraphObstruction BinaryMaps
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def arrayCheck (n bound : Nat) (a : Array Nat) : Bool :=
  (a.size==n) && a.toList.all (fun v => decide (v<bound))

def syndromeMinorCheck (r : RawRepresentativeCode) : Bool :=
  arrayCheck 5 13 r.syndromeMinorColumns &&
    (List.ofFn fun i : Fin 5 => r.syndromeColumns[r.syndromeMinorColumns[i.val]!]! == 2^i.val).all id

def generatorMinorCheck (r : RawRepresentativeCode) : Bool :=
  arrayCheck 8 13 r.kernelMinorRows &&
    (List.ofFn fun i : Fin 8 =>
      (List.ofFn fun j : Fin 8 =>
        Nat.testBit r.kernelGenerators[j.val]! r.kernelMinorRows[i.val]! == decide (j=i)).all id).all id

def zeroSyndromeCheck (r : RawRepresentativeCode) : Bool :=
  (List.ofFn fun i : Fin 8 => BinaryMaps.rawAction 13 r.syndromeColumns r.kernelGenerators[i.val]! == 0).all id

def profileTransposeCheck (r : RawRepresentativeCode) : Bool :=
  arrayCheck 13 256 r.profileRows &&
    (List.ofFn fun s : Fin 13 =>
      (List.ofFn fun i : Fin 8 =>
        Nat.testBit r.profileRows[s.val]! i.val == Nat.testBit r.kernelGenerators[i.val]! s.val).all id).all id

def parityTransposeCheck (r : RawRepresentativeCode) : Bool :=
  arrayCheck 5 8192 r.parityCheckRows &&
    (List.ofFn fun s : Fin 13 =>
      (List.ofFn fun i : Fin 5 =>
        Nat.testBit r.parityCheckRows[i.val]! s.val == Nat.testBit r.syndromeColumns[s.val]! i.val).all id).all id

def wordWeight (n w : Nat) : Nat := ((List.range n).filter (fun i => Nat.testBit w i)).length

def orderedWeightsCheck (r : RawRepresentativeCode) : Bool :=
  arrayCheck 256 256 r.originalPoints && arrayCheck 256 14 r.orderedWeights &&
    (List.ofFn fun q : Fin 256 =>
      (r.originalPoints[q.val]! == BinaryMaps.rawAction 8 r.domainBasis q.val) &&
      (r.orderedWeights[q.val]! == wordWeight 13
        (BinaryMaps.rawAction 8 r.kernelGenerators (BinaryMaps.rawAction 8 r.domainBasis q.val)))).all id

def domainInverseCheck (r : RawRepresentativeCode) (inverse : RawDomainInverse) : Bool :=
  (inverse.caseIndex==r.caseIndex) && arrayCheck 8 256 r.domainBasis && arrayCheck 8 256 inverse.columns &&
    BinaryMaps.inverseCheck 8 r.domainBasis inverse.columns &&
    BinaryMaps.inverseCheck 8 inverse.columns r.domainBasis

/-- Actual bounded matrices, an actual injected kernel generator, its
ordered domain equivalence, and every true thirteen-coordinate weight. -/
def representativeCheck (r : RawRepresentativeCode) (inverse : RawDomainInverse) : Bool :=
  decide (r.caseIndex<2431) && decide (r.familyIndex<14) && decide (r.singletonWord<2^32) &&
    arrayCheck 13 32 r.syndromeColumns && arrayCheck 8 8192 r.kernelGenerators &&
    syndromeMinorCheck r && generatorMinorCheck r && zeroSyndromeCheck r &&
    profileTransposeCheck r && parityTransposeCheck r && domainInverseCheck r inverse && orderedWeightsCheck r

#print axioms representativeCheck
end TanukiP62.OutputCodeObstruction
