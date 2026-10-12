import P_6_2.output_graph_branch_cover_verification.CommonMaskData
import P_6_2.output_graph_branch_cover_verification.MaskSets
import P_6_2.output_graph_six_symmetry_normalization.Maps
namespace TanukiP62.OutputGraphBranchCover.CommonMasks
open OutputGraphSymmetry MaskSets
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def groupIndex (g : Nat) : Fin 6 := ⟨g%6,Nat.mod_lt _ (by decide)⟩
def baseRowCheck (v : Nat) : Bool :=
  decide (lowerArray[v]!≤6) &&
  (List.range 7).all (fun b => (colorMasks[b]!).testBit v==decide (lowerArray[v]!≤b)) &&
  (List.range 6).all (fun g =>
    ((singleNormalizationMasks[g]!).testBit v==decide (v≤rawAction (groupIndex g) v)) &&
    ((fixedMasks[v]!).testBit g==(rawAction (groupIndex g) v==v)))
def baseBlockCheck (n : Nat) : Bool :=
  (List.range 32).all (fun i => baseRowCheck (32*n+i))
def normalizationFromBase (s : Nat) : Nat :=
  ((List.finRange 6).filter (fun g => s.testBit g.val)).foldl
    (fun m g => m &&& singleNormalizationMasks[g.val]!) fullMask

def normalizationCheck : Bool :=
  (List.range 64).all (fun s => normalizationMasks[s]! ==normalizationFromBase s)
end
end TanukiP62.OutputGraphBranchCover.CommonMasks
