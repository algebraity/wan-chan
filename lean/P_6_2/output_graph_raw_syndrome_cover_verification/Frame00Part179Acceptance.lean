import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part179
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part178
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5728_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5728=true := by decide +kernel
theorem rawFrame00Block5728_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5728=true := adjacent_block_sound 0 (by decide) rawFrame00Block5728 rawFrame00Block5728_adjacent_checked
theorem rawFrame00Block5728_size_checked : (rawFrame00Block5728.size==256)=true := by decide +kernel
theorem rawFrame00Block5728_boundary_checked : decide (rawFrame00Block5727[rawFrame00Block5727.size-1]!.singletonWord < rawFrame00Block5728[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5728_checked

theorem rawFrame00Block5729_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5729=true := by decide +kernel
theorem rawFrame00Block5729_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5729=true := adjacent_block_sound 0 (by decide) rawFrame00Block5729 rawFrame00Block5729_adjacent_checked
theorem rawFrame00Block5729_size_checked : (rawFrame00Block5729.size==256)=true := by decide +kernel
theorem rawFrame00Block5729_boundary_checked : decide (rawFrame00Block5728[rawFrame00Block5728.size-1]!.singletonWord < rawFrame00Block5729[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5729_checked

theorem rawFrame00Block5730_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5730=true := by decide +kernel
theorem rawFrame00Block5730_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5730=true := adjacent_block_sound 0 (by decide) rawFrame00Block5730 rawFrame00Block5730_adjacent_checked
theorem rawFrame00Block5730_size_checked : (rawFrame00Block5730.size==256)=true := by decide +kernel
theorem rawFrame00Block5730_boundary_checked : decide (rawFrame00Block5729[rawFrame00Block5729.size-1]!.singletonWord < rawFrame00Block5730[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5730_checked

theorem rawFrame00Block5731_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5731=true := by decide +kernel
theorem rawFrame00Block5731_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5731=true := adjacent_block_sound 0 (by decide) rawFrame00Block5731 rawFrame00Block5731_adjacent_checked
theorem rawFrame00Block5731_size_checked : (rawFrame00Block5731.size==256)=true := by decide +kernel
theorem rawFrame00Block5731_boundary_checked : decide (rawFrame00Block5730[rawFrame00Block5730.size-1]!.singletonWord < rawFrame00Block5731[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5731_checked

theorem rawFrame00Block5732_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5732=true := by decide +kernel
theorem rawFrame00Block5732_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5732=true := adjacent_block_sound 0 (by decide) rawFrame00Block5732 rawFrame00Block5732_adjacent_checked
theorem rawFrame00Block5732_size_checked : (rawFrame00Block5732.size==256)=true := by decide +kernel
theorem rawFrame00Block5732_boundary_checked : decide (rawFrame00Block5731[rawFrame00Block5731.size-1]!.singletonWord < rawFrame00Block5732[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5732_checked

theorem rawFrame00Block5733_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5733=true := by decide +kernel
theorem rawFrame00Block5733_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5733=true := adjacent_block_sound 0 (by decide) rawFrame00Block5733 rawFrame00Block5733_adjacent_checked
theorem rawFrame00Block5733_size_checked : (rawFrame00Block5733.size==256)=true := by decide +kernel
theorem rawFrame00Block5733_boundary_checked : decide (rawFrame00Block5732[rawFrame00Block5732.size-1]!.singletonWord < rawFrame00Block5733[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5733_checked

theorem rawFrame00Block5734_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5734=true := by decide +kernel
theorem rawFrame00Block5734_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5734=true := adjacent_block_sound 0 (by decide) rawFrame00Block5734 rawFrame00Block5734_adjacent_checked
theorem rawFrame00Block5734_size_checked : (rawFrame00Block5734.size==256)=true := by decide +kernel
theorem rawFrame00Block5734_boundary_checked : decide (rawFrame00Block5733[rawFrame00Block5733.size-1]!.singletonWord < rawFrame00Block5734[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5734_checked

theorem rawFrame00Block5735_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5735=true := by decide +kernel
theorem rawFrame00Block5735_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5735=true := adjacent_block_sound 0 (by decide) rawFrame00Block5735 rawFrame00Block5735_adjacent_checked
theorem rawFrame00Block5735_size_checked : (rawFrame00Block5735.size==256)=true := by decide +kernel
theorem rawFrame00Block5735_boundary_checked : decide (rawFrame00Block5734[rawFrame00Block5734.size-1]!.singletonWord < rawFrame00Block5735[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5735_checked

theorem rawFrame00Block5736_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5736=true := by decide +kernel
theorem rawFrame00Block5736_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5736=true := adjacent_block_sound 0 (by decide) rawFrame00Block5736 rawFrame00Block5736_adjacent_checked
theorem rawFrame00Block5736_size_checked : (rawFrame00Block5736.size==256)=true := by decide +kernel
theorem rawFrame00Block5736_boundary_checked : decide (rawFrame00Block5735[rawFrame00Block5735.size-1]!.singletonWord < rawFrame00Block5736[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5736_checked

theorem rawFrame00Block5737_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5737=true := by decide +kernel
theorem rawFrame00Block5737_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5737=true := adjacent_block_sound 0 (by decide) rawFrame00Block5737 rawFrame00Block5737_adjacent_checked
theorem rawFrame00Block5737_size_checked : (rawFrame00Block5737.size==256)=true := by decide +kernel
theorem rawFrame00Block5737_boundary_checked : decide (rawFrame00Block5736[rawFrame00Block5736.size-1]!.singletonWord < rawFrame00Block5737[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5737_checked

theorem rawFrame00Block5738_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5738=true := by decide +kernel
theorem rawFrame00Block5738_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5738=true := adjacent_block_sound 0 (by decide) rawFrame00Block5738 rawFrame00Block5738_adjacent_checked
theorem rawFrame00Block5738_size_checked : (rawFrame00Block5738.size==256)=true := by decide +kernel
theorem rawFrame00Block5738_boundary_checked : decide (rawFrame00Block5737[rawFrame00Block5737.size-1]!.singletonWord < rawFrame00Block5738[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5738_checked

theorem rawFrame00Block5739_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5739=true := by decide +kernel
theorem rawFrame00Block5739_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5739=true := adjacent_block_sound 0 (by decide) rawFrame00Block5739 rawFrame00Block5739_adjacent_checked
theorem rawFrame00Block5739_size_checked : (rawFrame00Block5739.size==256)=true := by decide +kernel
theorem rawFrame00Block5739_boundary_checked : decide (rawFrame00Block5738[rawFrame00Block5738.size-1]!.singletonWord < rawFrame00Block5739[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5739_checked

theorem rawFrame00Block5740_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5740=true := by decide +kernel
theorem rawFrame00Block5740_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5740=true := adjacent_block_sound 0 (by decide) rawFrame00Block5740 rawFrame00Block5740_adjacent_checked
theorem rawFrame00Block5740_size_checked : (rawFrame00Block5740.size==256)=true := by decide +kernel
theorem rawFrame00Block5740_boundary_checked : decide (rawFrame00Block5739[rawFrame00Block5739.size-1]!.singletonWord < rawFrame00Block5740[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5740_checked

theorem rawFrame00Block5741_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5741=true := by decide +kernel
theorem rawFrame00Block5741_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5741=true := adjacent_block_sound 0 (by decide) rawFrame00Block5741 rawFrame00Block5741_adjacent_checked
theorem rawFrame00Block5741_size_checked : (rawFrame00Block5741.size==256)=true := by decide +kernel
theorem rawFrame00Block5741_boundary_checked : decide (rawFrame00Block5740[rawFrame00Block5740.size-1]!.singletonWord < rawFrame00Block5741[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5741_checked

theorem rawFrame00Block5742_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5742=true := by decide +kernel
theorem rawFrame00Block5742_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5742=true := adjacent_block_sound 0 (by decide) rawFrame00Block5742 rawFrame00Block5742_adjacent_checked
theorem rawFrame00Block5742_size_checked : (rawFrame00Block5742.size==256)=true := by decide +kernel
theorem rawFrame00Block5742_boundary_checked : decide (rawFrame00Block5741[rawFrame00Block5741.size-1]!.singletonWord < rawFrame00Block5742[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5742_checked

theorem rawFrame00Block5743_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5743=true := by decide +kernel
theorem rawFrame00Block5743_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5743=true := adjacent_block_sound 0 (by decide) rawFrame00Block5743 rawFrame00Block5743_adjacent_checked
theorem rawFrame00Block5743_size_checked : (rawFrame00Block5743.size==256)=true := by decide +kernel
theorem rawFrame00Block5743_boundary_checked : decide (rawFrame00Block5742[rawFrame00Block5742.size-1]!.singletonWord < rawFrame00Block5743[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5743_checked

theorem rawFrame00Block5744_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5744=true := by decide +kernel
theorem rawFrame00Block5744_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5744=true := adjacent_block_sound 0 (by decide) rawFrame00Block5744 rawFrame00Block5744_adjacent_checked
theorem rawFrame00Block5744_size_checked : (rawFrame00Block5744.size==256)=true := by decide +kernel
theorem rawFrame00Block5744_boundary_checked : decide (rawFrame00Block5743[rawFrame00Block5743.size-1]!.singletonWord < rawFrame00Block5744[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5744_checked

theorem rawFrame00Block5745_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5745=true := by decide +kernel
theorem rawFrame00Block5745_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5745=true := adjacent_block_sound 0 (by decide) rawFrame00Block5745 rawFrame00Block5745_adjacent_checked
theorem rawFrame00Block5745_size_checked : (rawFrame00Block5745.size==256)=true := by decide +kernel
theorem rawFrame00Block5745_boundary_checked : decide (rawFrame00Block5744[rawFrame00Block5744.size-1]!.singletonWord < rawFrame00Block5745[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5745_checked

theorem rawFrame00Block5746_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5746=true := by decide +kernel
theorem rawFrame00Block5746_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5746=true := adjacent_block_sound 0 (by decide) rawFrame00Block5746 rawFrame00Block5746_adjacent_checked
theorem rawFrame00Block5746_size_checked : (rawFrame00Block5746.size==256)=true := by decide +kernel
theorem rawFrame00Block5746_boundary_checked : decide (rawFrame00Block5745[rawFrame00Block5745.size-1]!.singletonWord < rawFrame00Block5746[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5746_checked

theorem rawFrame00Block5747_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5747=true := by decide +kernel
theorem rawFrame00Block5747_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5747=true := adjacent_block_sound 0 (by decide) rawFrame00Block5747 rawFrame00Block5747_adjacent_checked
theorem rawFrame00Block5747_size_checked : (rawFrame00Block5747.size==256)=true := by decide +kernel
theorem rawFrame00Block5747_boundary_checked : decide (rawFrame00Block5746[rawFrame00Block5746.size-1]!.singletonWord < rawFrame00Block5747[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5747_checked

theorem rawFrame00Block5748_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5748=true := by decide +kernel
theorem rawFrame00Block5748_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5748=true := adjacent_block_sound 0 (by decide) rawFrame00Block5748 rawFrame00Block5748_adjacent_checked
theorem rawFrame00Block5748_size_checked : (rawFrame00Block5748.size==256)=true := by decide +kernel
theorem rawFrame00Block5748_boundary_checked : decide (rawFrame00Block5747[rawFrame00Block5747.size-1]!.singletonWord < rawFrame00Block5748[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5748_checked

theorem rawFrame00Block5749_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5749=true := by decide +kernel
theorem rawFrame00Block5749_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5749=true := adjacent_block_sound 0 (by decide) rawFrame00Block5749 rawFrame00Block5749_adjacent_checked
theorem rawFrame00Block5749_size_checked : (rawFrame00Block5749.size==256)=true := by decide +kernel
theorem rawFrame00Block5749_boundary_checked : decide (rawFrame00Block5748[rawFrame00Block5748.size-1]!.singletonWord < rawFrame00Block5749[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5749_checked

theorem rawFrame00Block5750_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5750=true := by decide +kernel
theorem rawFrame00Block5750_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5750=true := adjacent_block_sound 0 (by decide) rawFrame00Block5750 rawFrame00Block5750_adjacent_checked
theorem rawFrame00Block5750_size_checked : (rawFrame00Block5750.size==256)=true := by decide +kernel
theorem rawFrame00Block5750_boundary_checked : decide (rawFrame00Block5749[rawFrame00Block5749.size-1]!.singletonWord < rawFrame00Block5750[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5750_checked

theorem rawFrame00Block5751_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5751=true := by decide +kernel
theorem rawFrame00Block5751_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5751=true := adjacent_block_sound 0 (by decide) rawFrame00Block5751 rawFrame00Block5751_adjacent_checked
theorem rawFrame00Block5751_size_checked : (rawFrame00Block5751.size==256)=true := by decide +kernel
theorem rawFrame00Block5751_boundary_checked : decide (rawFrame00Block5750[rawFrame00Block5750.size-1]!.singletonWord < rawFrame00Block5751[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5751_checked

theorem rawFrame00Block5752_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5752=true := by decide +kernel
theorem rawFrame00Block5752_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5752=true := adjacent_block_sound 0 (by decide) rawFrame00Block5752 rawFrame00Block5752_adjacent_checked
theorem rawFrame00Block5752_size_checked : (rawFrame00Block5752.size==256)=true := by decide +kernel
theorem rawFrame00Block5752_boundary_checked : decide (rawFrame00Block5751[rawFrame00Block5751.size-1]!.singletonWord < rawFrame00Block5752[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5752_checked

theorem rawFrame00Block5753_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5753=true := by decide +kernel
theorem rawFrame00Block5753_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5753=true := adjacent_block_sound 0 (by decide) rawFrame00Block5753 rawFrame00Block5753_adjacent_checked
theorem rawFrame00Block5753_size_checked : (rawFrame00Block5753.size==256)=true := by decide +kernel
theorem rawFrame00Block5753_boundary_checked : decide (rawFrame00Block5752[rawFrame00Block5752.size-1]!.singletonWord < rawFrame00Block5753[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5753_checked

theorem rawFrame00Block5754_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5754=true := by decide +kernel
theorem rawFrame00Block5754_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5754=true := adjacent_block_sound 0 (by decide) rawFrame00Block5754 rawFrame00Block5754_adjacent_checked
theorem rawFrame00Block5754_size_checked : (rawFrame00Block5754.size==256)=true := by decide +kernel
theorem rawFrame00Block5754_boundary_checked : decide (rawFrame00Block5753[rawFrame00Block5753.size-1]!.singletonWord < rawFrame00Block5754[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5754_checked

theorem rawFrame00Block5755_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5755=true := by decide +kernel
theorem rawFrame00Block5755_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5755=true := adjacent_block_sound 0 (by decide) rawFrame00Block5755 rawFrame00Block5755_adjacent_checked
theorem rawFrame00Block5755_size_checked : (rawFrame00Block5755.size==256)=true := by decide +kernel
theorem rawFrame00Block5755_boundary_checked : decide (rawFrame00Block5754[rawFrame00Block5754.size-1]!.singletonWord < rawFrame00Block5755[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5755_checked

theorem rawFrame00Block5756_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5756=true := by decide +kernel
theorem rawFrame00Block5756_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5756=true := adjacent_block_sound 0 (by decide) rawFrame00Block5756 rawFrame00Block5756_adjacent_checked
theorem rawFrame00Block5756_size_checked : (rawFrame00Block5756.size==256)=true := by decide +kernel
theorem rawFrame00Block5756_boundary_checked : decide (rawFrame00Block5755[rawFrame00Block5755.size-1]!.singletonWord < rawFrame00Block5756[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5756_checked

theorem rawFrame00Block5757_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5757=true := by decide +kernel
theorem rawFrame00Block5757_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5757=true := adjacent_block_sound 0 (by decide) rawFrame00Block5757 rawFrame00Block5757_adjacent_checked
theorem rawFrame00Block5757_size_checked : (rawFrame00Block5757.size==256)=true := by decide +kernel
theorem rawFrame00Block5757_boundary_checked : decide (rawFrame00Block5756[rawFrame00Block5756.size-1]!.singletonWord < rawFrame00Block5757[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5757_checked

theorem rawFrame00Block5758_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5758=true := by decide +kernel
theorem rawFrame00Block5758_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5758=true := adjacent_block_sound 0 (by decide) rawFrame00Block5758 rawFrame00Block5758_adjacent_checked
theorem rawFrame00Block5758_size_checked : (rawFrame00Block5758.size==256)=true := by decide +kernel
theorem rawFrame00Block5758_boundary_checked : decide (rawFrame00Block5757[rawFrame00Block5757.size-1]!.singletonWord < rawFrame00Block5758[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5758_checked

theorem rawFrame00Block5759_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5759=true := by decide +kernel
theorem rawFrame00Block5759_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5759=true := adjacent_block_sound 0 (by decide) rawFrame00Block5759 rawFrame00Block5759_adjacent_checked
theorem rawFrame00Block5759_size_checked : (rawFrame00Block5759.size==256)=true := by decide +kernel
theorem rawFrame00Block5759_boundary_checked : decide (rawFrame00Block5758[rawFrame00Block5758.size-1]!.singletonWord < rawFrame00Block5759[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5759_checked

end TanukiP62.RawSyndromeCover.CertificateData
