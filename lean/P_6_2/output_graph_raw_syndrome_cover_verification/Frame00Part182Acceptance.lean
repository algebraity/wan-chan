import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part182
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part181
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5824_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5824=true := by decide +kernel
theorem rawFrame00Block5824_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5824=true := adjacent_block_sound 0 (by decide) rawFrame00Block5824 rawFrame00Block5824_adjacent_checked
theorem rawFrame00Block5824_size_checked : (rawFrame00Block5824.size==256)=true := by decide +kernel
theorem rawFrame00Block5824_boundary_checked : decide (rawFrame00Block5823[rawFrame00Block5823.size-1]!.singletonWord < rawFrame00Block5824[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5824_checked

theorem rawFrame00Block5825_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5825=true := by decide +kernel
theorem rawFrame00Block5825_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5825=true := adjacent_block_sound 0 (by decide) rawFrame00Block5825 rawFrame00Block5825_adjacent_checked
theorem rawFrame00Block5825_size_checked : (rawFrame00Block5825.size==256)=true := by decide +kernel
theorem rawFrame00Block5825_boundary_checked : decide (rawFrame00Block5824[rawFrame00Block5824.size-1]!.singletonWord < rawFrame00Block5825[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5825_checked

theorem rawFrame00Block5826_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5826=true := by decide +kernel
theorem rawFrame00Block5826_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5826=true := adjacent_block_sound 0 (by decide) rawFrame00Block5826 rawFrame00Block5826_adjacent_checked
theorem rawFrame00Block5826_size_checked : (rawFrame00Block5826.size==256)=true := by decide +kernel
theorem rawFrame00Block5826_boundary_checked : decide (rawFrame00Block5825[rawFrame00Block5825.size-1]!.singletonWord < rawFrame00Block5826[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5826_checked

theorem rawFrame00Block5827_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5827=true := by decide +kernel
theorem rawFrame00Block5827_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5827=true := adjacent_block_sound 0 (by decide) rawFrame00Block5827 rawFrame00Block5827_adjacent_checked
theorem rawFrame00Block5827_size_checked : (rawFrame00Block5827.size==256)=true := by decide +kernel
theorem rawFrame00Block5827_boundary_checked : decide (rawFrame00Block5826[rawFrame00Block5826.size-1]!.singletonWord < rawFrame00Block5827[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5827_checked

theorem rawFrame00Block5828_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5828=true := by decide +kernel
theorem rawFrame00Block5828_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5828=true := adjacent_block_sound 0 (by decide) rawFrame00Block5828 rawFrame00Block5828_adjacent_checked
theorem rawFrame00Block5828_size_checked : (rawFrame00Block5828.size==256)=true := by decide +kernel
theorem rawFrame00Block5828_boundary_checked : decide (rawFrame00Block5827[rawFrame00Block5827.size-1]!.singletonWord < rawFrame00Block5828[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5828_checked

theorem rawFrame00Block5829_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5829=true := by decide +kernel
theorem rawFrame00Block5829_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5829=true := adjacent_block_sound 0 (by decide) rawFrame00Block5829 rawFrame00Block5829_adjacent_checked
theorem rawFrame00Block5829_size_checked : (rawFrame00Block5829.size==256)=true := by decide +kernel
theorem rawFrame00Block5829_boundary_checked : decide (rawFrame00Block5828[rawFrame00Block5828.size-1]!.singletonWord < rawFrame00Block5829[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5829_checked

theorem rawFrame00Block5830_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5830=true := by decide +kernel
theorem rawFrame00Block5830_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5830=true := adjacent_block_sound 0 (by decide) rawFrame00Block5830 rawFrame00Block5830_adjacent_checked
theorem rawFrame00Block5830_size_checked : (rawFrame00Block5830.size==256)=true := by decide +kernel
theorem rawFrame00Block5830_boundary_checked : decide (rawFrame00Block5829[rawFrame00Block5829.size-1]!.singletonWord < rawFrame00Block5830[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5830_checked

theorem rawFrame00Block5831_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5831=true := by decide +kernel
theorem rawFrame00Block5831_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5831=true := adjacent_block_sound 0 (by decide) rawFrame00Block5831 rawFrame00Block5831_adjacent_checked
theorem rawFrame00Block5831_size_checked : (rawFrame00Block5831.size==256)=true := by decide +kernel
theorem rawFrame00Block5831_boundary_checked : decide (rawFrame00Block5830[rawFrame00Block5830.size-1]!.singletonWord < rawFrame00Block5831[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5831_checked

theorem rawFrame00Block5832_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5832=true := by decide +kernel
theorem rawFrame00Block5832_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5832=true := adjacent_block_sound 0 (by decide) rawFrame00Block5832 rawFrame00Block5832_adjacent_checked
theorem rawFrame00Block5832_size_checked : (rawFrame00Block5832.size==256)=true := by decide +kernel
theorem rawFrame00Block5832_boundary_checked : decide (rawFrame00Block5831[rawFrame00Block5831.size-1]!.singletonWord < rawFrame00Block5832[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5832_checked

theorem rawFrame00Block5833_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5833=true := by decide +kernel
theorem rawFrame00Block5833_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5833=true := adjacent_block_sound 0 (by decide) rawFrame00Block5833 rawFrame00Block5833_adjacent_checked
theorem rawFrame00Block5833_size_checked : (rawFrame00Block5833.size==256)=true := by decide +kernel
theorem rawFrame00Block5833_boundary_checked : decide (rawFrame00Block5832[rawFrame00Block5832.size-1]!.singletonWord < rawFrame00Block5833[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5833_checked

theorem rawFrame00Block5834_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5834=true := by decide +kernel
theorem rawFrame00Block5834_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5834=true := adjacent_block_sound 0 (by decide) rawFrame00Block5834 rawFrame00Block5834_adjacent_checked
theorem rawFrame00Block5834_size_checked : (rawFrame00Block5834.size==256)=true := by decide +kernel
theorem rawFrame00Block5834_boundary_checked : decide (rawFrame00Block5833[rawFrame00Block5833.size-1]!.singletonWord < rawFrame00Block5834[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5834_checked

theorem rawFrame00Block5835_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5835=true := by decide +kernel
theorem rawFrame00Block5835_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5835=true := adjacent_block_sound 0 (by decide) rawFrame00Block5835 rawFrame00Block5835_adjacent_checked
theorem rawFrame00Block5835_size_checked : (rawFrame00Block5835.size==256)=true := by decide +kernel
theorem rawFrame00Block5835_boundary_checked : decide (rawFrame00Block5834[rawFrame00Block5834.size-1]!.singletonWord < rawFrame00Block5835[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5835_checked

theorem rawFrame00Block5836_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5836=true := by decide +kernel
theorem rawFrame00Block5836_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5836=true := adjacent_block_sound 0 (by decide) rawFrame00Block5836 rawFrame00Block5836_adjacent_checked
theorem rawFrame00Block5836_size_checked : (rawFrame00Block5836.size==256)=true := by decide +kernel
theorem rawFrame00Block5836_boundary_checked : decide (rawFrame00Block5835[rawFrame00Block5835.size-1]!.singletonWord < rawFrame00Block5836[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5836_checked

theorem rawFrame00Block5837_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5837=true := by decide +kernel
theorem rawFrame00Block5837_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5837=true := adjacent_block_sound 0 (by decide) rawFrame00Block5837 rawFrame00Block5837_adjacent_checked
theorem rawFrame00Block5837_size_checked : (rawFrame00Block5837.size==256)=true := by decide +kernel
theorem rawFrame00Block5837_boundary_checked : decide (rawFrame00Block5836[rawFrame00Block5836.size-1]!.singletonWord < rawFrame00Block5837[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5837_checked

theorem rawFrame00Block5838_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5838=true := by decide +kernel
theorem rawFrame00Block5838_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5838=true := adjacent_block_sound 0 (by decide) rawFrame00Block5838 rawFrame00Block5838_adjacent_checked
theorem rawFrame00Block5838_size_checked : (rawFrame00Block5838.size==256)=true := by decide +kernel
theorem rawFrame00Block5838_boundary_checked : decide (rawFrame00Block5837[rawFrame00Block5837.size-1]!.singletonWord < rawFrame00Block5838[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5838_checked

theorem rawFrame00Block5839_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5839=true := by decide +kernel
theorem rawFrame00Block5839_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5839=true := adjacent_block_sound 0 (by decide) rawFrame00Block5839 rawFrame00Block5839_adjacent_checked
theorem rawFrame00Block5839_size_checked : (rawFrame00Block5839.size==256)=true := by decide +kernel
theorem rawFrame00Block5839_boundary_checked : decide (rawFrame00Block5838[rawFrame00Block5838.size-1]!.singletonWord < rawFrame00Block5839[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5839_checked

theorem rawFrame00Block5840_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5840=true := by decide +kernel
theorem rawFrame00Block5840_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5840=true := adjacent_block_sound 0 (by decide) rawFrame00Block5840 rawFrame00Block5840_adjacent_checked
theorem rawFrame00Block5840_size_checked : (rawFrame00Block5840.size==256)=true := by decide +kernel
theorem rawFrame00Block5840_boundary_checked : decide (rawFrame00Block5839[rawFrame00Block5839.size-1]!.singletonWord < rawFrame00Block5840[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5840_checked

theorem rawFrame00Block5841_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5841=true := by decide +kernel
theorem rawFrame00Block5841_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5841=true := adjacent_block_sound 0 (by decide) rawFrame00Block5841 rawFrame00Block5841_adjacent_checked
theorem rawFrame00Block5841_size_checked : (rawFrame00Block5841.size==256)=true := by decide +kernel
theorem rawFrame00Block5841_boundary_checked : decide (rawFrame00Block5840[rawFrame00Block5840.size-1]!.singletonWord < rawFrame00Block5841[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5841_checked

theorem rawFrame00Block5842_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5842=true := by decide +kernel
theorem rawFrame00Block5842_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5842=true := adjacent_block_sound 0 (by decide) rawFrame00Block5842 rawFrame00Block5842_adjacent_checked
theorem rawFrame00Block5842_size_checked : (rawFrame00Block5842.size==256)=true := by decide +kernel
theorem rawFrame00Block5842_boundary_checked : decide (rawFrame00Block5841[rawFrame00Block5841.size-1]!.singletonWord < rawFrame00Block5842[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5842_checked

theorem rawFrame00Block5843_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5843=true := by decide +kernel
theorem rawFrame00Block5843_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5843=true := adjacent_block_sound 0 (by decide) rawFrame00Block5843 rawFrame00Block5843_adjacent_checked
theorem rawFrame00Block5843_size_checked : (rawFrame00Block5843.size==256)=true := by decide +kernel
theorem rawFrame00Block5843_boundary_checked : decide (rawFrame00Block5842[rawFrame00Block5842.size-1]!.singletonWord < rawFrame00Block5843[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5843_checked

theorem rawFrame00Block5844_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5844=true := by decide +kernel
theorem rawFrame00Block5844_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5844=true := adjacent_block_sound 0 (by decide) rawFrame00Block5844 rawFrame00Block5844_adjacent_checked
theorem rawFrame00Block5844_size_checked : (rawFrame00Block5844.size==256)=true := by decide +kernel
theorem rawFrame00Block5844_boundary_checked : decide (rawFrame00Block5843[rawFrame00Block5843.size-1]!.singletonWord < rawFrame00Block5844[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5844_checked

theorem rawFrame00Block5845_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5845=true := by decide +kernel
theorem rawFrame00Block5845_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5845=true := adjacent_block_sound 0 (by decide) rawFrame00Block5845 rawFrame00Block5845_adjacent_checked
theorem rawFrame00Block5845_size_checked : (rawFrame00Block5845.size==256)=true := by decide +kernel
theorem rawFrame00Block5845_boundary_checked : decide (rawFrame00Block5844[rawFrame00Block5844.size-1]!.singletonWord < rawFrame00Block5845[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5845_checked

theorem rawFrame00Block5846_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5846=true := by decide +kernel
theorem rawFrame00Block5846_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5846=true := adjacent_block_sound 0 (by decide) rawFrame00Block5846 rawFrame00Block5846_adjacent_checked
theorem rawFrame00Block5846_size_checked : (rawFrame00Block5846.size==256)=true := by decide +kernel
theorem rawFrame00Block5846_boundary_checked : decide (rawFrame00Block5845[rawFrame00Block5845.size-1]!.singletonWord < rawFrame00Block5846[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5846_checked

theorem rawFrame00Block5847_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5847=true := by decide +kernel
theorem rawFrame00Block5847_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5847=true := adjacent_block_sound 0 (by decide) rawFrame00Block5847 rawFrame00Block5847_adjacent_checked
theorem rawFrame00Block5847_size_checked : (rawFrame00Block5847.size==256)=true := by decide +kernel
theorem rawFrame00Block5847_boundary_checked : decide (rawFrame00Block5846[rawFrame00Block5846.size-1]!.singletonWord < rawFrame00Block5847[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5847_checked

theorem rawFrame00Block5848_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5848=true := by decide +kernel
theorem rawFrame00Block5848_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5848=true := adjacent_block_sound 0 (by decide) rawFrame00Block5848 rawFrame00Block5848_adjacent_checked
theorem rawFrame00Block5848_size_checked : (rawFrame00Block5848.size==256)=true := by decide +kernel
theorem rawFrame00Block5848_boundary_checked : decide (rawFrame00Block5847[rawFrame00Block5847.size-1]!.singletonWord < rawFrame00Block5848[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5848_checked

theorem rawFrame00Block5849_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5849=true := by decide +kernel
theorem rawFrame00Block5849_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5849=true := adjacent_block_sound 0 (by decide) rawFrame00Block5849 rawFrame00Block5849_adjacent_checked
theorem rawFrame00Block5849_size_checked : (rawFrame00Block5849.size==256)=true := by decide +kernel
theorem rawFrame00Block5849_boundary_checked : decide (rawFrame00Block5848[rawFrame00Block5848.size-1]!.singletonWord < rawFrame00Block5849[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5849_checked

theorem rawFrame00Block5850_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5850=true := by decide +kernel
theorem rawFrame00Block5850_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5850=true := adjacent_block_sound 0 (by decide) rawFrame00Block5850 rawFrame00Block5850_adjacent_checked
theorem rawFrame00Block5850_size_checked : (rawFrame00Block5850.size==256)=true := by decide +kernel
theorem rawFrame00Block5850_boundary_checked : decide (rawFrame00Block5849[rawFrame00Block5849.size-1]!.singletonWord < rawFrame00Block5850[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5850_checked

theorem rawFrame00Block5851_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5851=true := by decide +kernel
theorem rawFrame00Block5851_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5851=true := adjacent_block_sound 0 (by decide) rawFrame00Block5851 rawFrame00Block5851_adjacent_checked
theorem rawFrame00Block5851_size_checked : (rawFrame00Block5851.size==256)=true := by decide +kernel
theorem rawFrame00Block5851_boundary_checked : decide (rawFrame00Block5850[rawFrame00Block5850.size-1]!.singletonWord < rawFrame00Block5851[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5851_checked

theorem rawFrame00Block5852_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5852=true := by decide +kernel
theorem rawFrame00Block5852_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5852=true := adjacent_block_sound 0 (by decide) rawFrame00Block5852 rawFrame00Block5852_adjacent_checked
theorem rawFrame00Block5852_size_checked : (rawFrame00Block5852.size==256)=true := by decide +kernel
theorem rawFrame00Block5852_boundary_checked : decide (rawFrame00Block5851[rawFrame00Block5851.size-1]!.singletonWord < rawFrame00Block5852[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5852_checked

theorem rawFrame00Block5853_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5853=true := by decide +kernel
theorem rawFrame00Block5853_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5853=true := adjacent_block_sound 0 (by decide) rawFrame00Block5853 rawFrame00Block5853_adjacent_checked
theorem rawFrame00Block5853_size_checked : (rawFrame00Block5853.size==256)=true := by decide +kernel
theorem rawFrame00Block5853_boundary_checked : decide (rawFrame00Block5852[rawFrame00Block5852.size-1]!.singletonWord < rawFrame00Block5853[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5853_checked

theorem rawFrame00Block5854_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5854=true := by decide +kernel
theorem rawFrame00Block5854_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5854=true := adjacent_block_sound 0 (by decide) rawFrame00Block5854 rawFrame00Block5854_adjacent_checked
theorem rawFrame00Block5854_size_checked : (rawFrame00Block5854.size==256)=true := by decide +kernel
theorem rawFrame00Block5854_boundary_checked : decide (rawFrame00Block5853[rawFrame00Block5853.size-1]!.singletonWord < rawFrame00Block5854[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5854_checked

theorem rawFrame00Block5855_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5855=true := by decide +kernel
theorem rawFrame00Block5855_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5855=true := adjacent_block_sound 0 (by decide) rawFrame00Block5855 rawFrame00Block5855_adjacent_checked
theorem rawFrame00Block5855_size_checked : (rawFrame00Block5855.size==256)=true := by decide +kernel
theorem rawFrame00Block5855_boundary_checked : decide (rawFrame00Block5854[rawFrame00Block5854.size-1]!.singletonWord < rawFrame00Block5855[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5855_checked

end TanukiP62.RawSyndromeCover.CertificateData
