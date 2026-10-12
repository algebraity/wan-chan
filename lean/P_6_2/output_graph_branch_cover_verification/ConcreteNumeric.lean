import P_6_2.output_graph_branch_cover_verification.NatDescriptors
import P_6_2.output_graph_branch_cover_verification.NatRows
import P_6_2.output_graph_branch_cover_verification.CommonMaskData
import P_6_2.output_graph_branch_cover_verification.ColorTranslationChunks
import P_6_2.output_graph_branch_cover_verification.DescriptorChunks
import P_6_2.output_graph_branch_cover_verification.SpanPoolChunks
import P_6_2.output_graph_branch_cover_verification.SpanTransitionChunks
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open BitMasks MaskSets CommonMasks Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000

def colorsNat (b : Nat) : Nat := if b < 6 then colorMasks[b]! else fullMask
def translatesNat (b u : Nat) : Nat :=
  if b < 6 then translatedBlock b (u % 2048) else fullMask
def normalizationsNat (s : Nat) : Nat := normalizationMasks[s % 64]!

def descriptorInitialNat (d : RawBranchDescriptor) : Nat :=
  ((colorsNat d.basisBound &&& nonEvaluationMask) &&&
    (fullMask ^^^ getDependencyMask d.spanIndex)) &&& normalizationsNat d.stabilizerMask
def descriptorSurvivorsNat (d : RawBranchDescriptor) : Nat :=
  (d.queries.toList.map (fun q => translatesNat q.2 q.1)).foldl Nat.land (descriptorInitialNat d)
def descriptorCoverNat (d : RawBranchDescriptor) : Bool :=
  (descriptorSurvivorsNat d &&& childMask d.childCandidates.toList)==descriptorSurvivorsNat d
def descriptorBlockCheck (ds : Array RawBranchDescriptor) : Bool :=
  ds.toList.all descriptorCoverNat

theorem descriptor_block_checks (ds : Array RawBranchDescriptor) (h : descriptorBlockCheck ds=true) :
    ∀ d ∈ ds.toList,descriptorCoverNat d=true := by
  simpa only [descriptorBlockCheck,List.all_eq_true] using h
#print axioms descriptor_block_checks
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
