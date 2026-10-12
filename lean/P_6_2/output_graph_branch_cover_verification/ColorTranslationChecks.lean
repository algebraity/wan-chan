import P_6_2.output_graph_branch_cover_verification.CommonMaskData
import P_6_2.output_graph_branch_cover_verification.ColorTranslationChunks
import P_6_2.output_graph_branch_cover_verification.TranslationCache
namespace TanukiP62.OutputGraphBranchCover.CommonMasks
open BitMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def toggleNat (k m : Nat) : Nat :=
  ((m &&& lowMasks[k]!) <<< (2^k)) ||| ((m >>> (2^k)) &&& lowMasks[k]!)
def translationRowCheck (b a : Nat) : Bool :=
  if a==0 then translatedBlock b a==colorMasks[b]!
  else translatedBlock b a==toggleNat a.log2 (translatedBlock b (a ^^^ 2^a.log2))
def translationsCheck : Bool :=
  (List.range 6).all (fun b => (List.range 2048).all (translationRowCheck b))

theorem translations_check : translationsCheck=true := by decide +kernel
#print axioms translations_check
end TanukiP62.OutputGraphBranchCover.CommonMasks
