import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part150
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part149
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4800_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4800=true := by decide +kernel
theorem rawFrame00Block4800_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4800=true := adjacent_block_sound 0 (by decide) rawFrame00Block4800 rawFrame00Block4800_adjacent_checked
theorem rawFrame00Block4800_size_checked : (rawFrame00Block4800.size==256)=true := by decide +kernel
theorem rawFrame00Block4800_boundary_checked : decide (rawFrame00Block4799[rawFrame00Block4799.size-1]!.singletonWord < rawFrame00Block4800[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4800_checked

theorem rawFrame00Block4801_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4801=true := by decide +kernel
theorem rawFrame00Block4801_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4801=true := adjacent_block_sound 0 (by decide) rawFrame00Block4801 rawFrame00Block4801_adjacent_checked
theorem rawFrame00Block4801_size_checked : (rawFrame00Block4801.size==256)=true := by decide +kernel
theorem rawFrame00Block4801_boundary_checked : decide (rawFrame00Block4800[rawFrame00Block4800.size-1]!.singletonWord < rawFrame00Block4801[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4801_checked

theorem rawFrame00Block4802_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4802=true := by decide +kernel
theorem rawFrame00Block4802_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4802=true := adjacent_block_sound 0 (by decide) rawFrame00Block4802 rawFrame00Block4802_adjacent_checked
theorem rawFrame00Block4802_size_checked : (rawFrame00Block4802.size==256)=true := by decide +kernel
theorem rawFrame00Block4802_boundary_checked : decide (rawFrame00Block4801[rawFrame00Block4801.size-1]!.singletonWord < rawFrame00Block4802[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4802_checked

theorem rawFrame00Block4803_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4803=true := by decide +kernel
theorem rawFrame00Block4803_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4803=true := adjacent_block_sound 0 (by decide) rawFrame00Block4803 rawFrame00Block4803_adjacent_checked
theorem rawFrame00Block4803_size_checked : (rawFrame00Block4803.size==256)=true := by decide +kernel
theorem rawFrame00Block4803_boundary_checked : decide (rawFrame00Block4802[rawFrame00Block4802.size-1]!.singletonWord < rawFrame00Block4803[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4803_checked

theorem rawFrame00Block4804_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4804=true := by decide +kernel
theorem rawFrame00Block4804_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4804=true := adjacent_block_sound 0 (by decide) rawFrame00Block4804 rawFrame00Block4804_adjacent_checked
theorem rawFrame00Block4804_size_checked : (rawFrame00Block4804.size==256)=true := by decide +kernel
theorem rawFrame00Block4804_boundary_checked : decide (rawFrame00Block4803[rawFrame00Block4803.size-1]!.singletonWord < rawFrame00Block4804[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4804_checked

theorem rawFrame00Block4805_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4805=true := by decide +kernel
theorem rawFrame00Block4805_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4805=true := adjacent_block_sound 0 (by decide) rawFrame00Block4805 rawFrame00Block4805_adjacent_checked
theorem rawFrame00Block4805_size_checked : (rawFrame00Block4805.size==256)=true := by decide +kernel
theorem rawFrame00Block4805_boundary_checked : decide (rawFrame00Block4804[rawFrame00Block4804.size-1]!.singletonWord < rawFrame00Block4805[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4805_checked

theorem rawFrame00Block4806_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4806=true := by decide +kernel
theorem rawFrame00Block4806_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4806=true := adjacent_block_sound 0 (by decide) rawFrame00Block4806 rawFrame00Block4806_adjacent_checked
theorem rawFrame00Block4806_size_checked : (rawFrame00Block4806.size==256)=true := by decide +kernel
theorem rawFrame00Block4806_boundary_checked : decide (rawFrame00Block4805[rawFrame00Block4805.size-1]!.singletonWord < rawFrame00Block4806[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4806_checked

theorem rawFrame00Block4807_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4807=true := by decide +kernel
theorem rawFrame00Block4807_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4807=true := adjacent_block_sound 0 (by decide) rawFrame00Block4807 rawFrame00Block4807_adjacent_checked
theorem rawFrame00Block4807_size_checked : (rawFrame00Block4807.size==256)=true := by decide +kernel
theorem rawFrame00Block4807_boundary_checked : decide (rawFrame00Block4806[rawFrame00Block4806.size-1]!.singletonWord < rawFrame00Block4807[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4807_checked

theorem rawFrame00Block4808_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4808=true := by decide +kernel
theorem rawFrame00Block4808_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4808=true := adjacent_block_sound 0 (by decide) rawFrame00Block4808 rawFrame00Block4808_adjacent_checked
theorem rawFrame00Block4808_size_checked : (rawFrame00Block4808.size==256)=true := by decide +kernel
theorem rawFrame00Block4808_boundary_checked : decide (rawFrame00Block4807[rawFrame00Block4807.size-1]!.singletonWord < rawFrame00Block4808[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4808_checked

theorem rawFrame00Block4809_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4809=true := by decide +kernel
theorem rawFrame00Block4809_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4809=true := adjacent_block_sound 0 (by decide) rawFrame00Block4809 rawFrame00Block4809_adjacent_checked
theorem rawFrame00Block4809_size_checked : (rawFrame00Block4809.size==256)=true := by decide +kernel
theorem rawFrame00Block4809_boundary_checked : decide (rawFrame00Block4808[rawFrame00Block4808.size-1]!.singletonWord < rawFrame00Block4809[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4809_checked

theorem rawFrame00Block4810_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4810=true := by decide +kernel
theorem rawFrame00Block4810_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4810=true := adjacent_block_sound 0 (by decide) rawFrame00Block4810 rawFrame00Block4810_adjacent_checked
theorem rawFrame00Block4810_size_checked : (rawFrame00Block4810.size==256)=true := by decide +kernel
theorem rawFrame00Block4810_boundary_checked : decide (rawFrame00Block4809[rawFrame00Block4809.size-1]!.singletonWord < rawFrame00Block4810[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4810_checked

theorem rawFrame00Block4811_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4811=true := by decide +kernel
theorem rawFrame00Block4811_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4811=true := adjacent_block_sound 0 (by decide) rawFrame00Block4811 rawFrame00Block4811_adjacent_checked
theorem rawFrame00Block4811_size_checked : (rawFrame00Block4811.size==256)=true := by decide +kernel
theorem rawFrame00Block4811_boundary_checked : decide (rawFrame00Block4810[rawFrame00Block4810.size-1]!.singletonWord < rawFrame00Block4811[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4811_checked

theorem rawFrame00Block4812_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4812=true := by decide +kernel
theorem rawFrame00Block4812_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4812=true := adjacent_block_sound 0 (by decide) rawFrame00Block4812 rawFrame00Block4812_adjacent_checked
theorem rawFrame00Block4812_size_checked : (rawFrame00Block4812.size==256)=true := by decide +kernel
theorem rawFrame00Block4812_boundary_checked : decide (rawFrame00Block4811[rawFrame00Block4811.size-1]!.singletonWord < rawFrame00Block4812[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4812_checked

theorem rawFrame00Block4813_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4813=true := by decide +kernel
theorem rawFrame00Block4813_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4813=true := adjacent_block_sound 0 (by decide) rawFrame00Block4813 rawFrame00Block4813_adjacent_checked
theorem rawFrame00Block4813_size_checked : (rawFrame00Block4813.size==256)=true := by decide +kernel
theorem rawFrame00Block4813_boundary_checked : decide (rawFrame00Block4812[rawFrame00Block4812.size-1]!.singletonWord < rawFrame00Block4813[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4813_checked

theorem rawFrame00Block4814_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4814=true := by decide +kernel
theorem rawFrame00Block4814_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4814=true := adjacent_block_sound 0 (by decide) rawFrame00Block4814 rawFrame00Block4814_adjacent_checked
theorem rawFrame00Block4814_size_checked : (rawFrame00Block4814.size==256)=true := by decide +kernel
theorem rawFrame00Block4814_boundary_checked : decide (rawFrame00Block4813[rawFrame00Block4813.size-1]!.singletonWord < rawFrame00Block4814[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4814_checked

theorem rawFrame00Block4815_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4815=true := by decide +kernel
theorem rawFrame00Block4815_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4815=true := adjacent_block_sound 0 (by decide) rawFrame00Block4815 rawFrame00Block4815_adjacent_checked
theorem rawFrame00Block4815_size_checked : (rawFrame00Block4815.size==256)=true := by decide +kernel
theorem rawFrame00Block4815_boundary_checked : decide (rawFrame00Block4814[rawFrame00Block4814.size-1]!.singletonWord < rawFrame00Block4815[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4815_checked

theorem rawFrame00Block4816_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4816=true := by decide +kernel
theorem rawFrame00Block4816_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4816=true := adjacent_block_sound 0 (by decide) rawFrame00Block4816 rawFrame00Block4816_adjacent_checked
theorem rawFrame00Block4816_size_checked : (rawFrame00Block4816.size==256)=true := by decide +kernel
theorem rawFrame00Block4816_boundary_checked : decide (rawFrame00Block4815[rawFrame00Block4815.size-1]!.singletonWord < rawFrame00Block4816[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4816_checked

theorem rawFrame00Block4817_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4817=true := by decide +kernel
theorem rawFrame00Block4817_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4817=true := adjacent_block_sound 0 (by decide) rawFrame00Block4817 rawFrame00Block4817_adjacent_checked
theorem rawFrame00Block4817_size_checked : (rawFrame00Block4817.size==256)=true := by decide +kernel
theorem rawFrame00Block4817_boundary_checked : decide (rawFrame00Block4816[rawFrame00Block4816.size-1]!.singletonWord < rawFrame00Block4817[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4817_checked

theorem rawFrame00Block4818_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4818=true := by decide +kernel
theorem rawFrame00Block4818_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4818=true := adjacent_block_sound 0 (by decide) rawFrame00Block4818 rawFrame00Block4818_adjacent_checked
theorem rawFrame00Block4818_size_checked : (rawFrame00Block4818.size==256)=true := by decide +kernel
theorem rawFrame00Block4818_boundary_checked : decide (rawFrame00Block4817[rawFrame00Block4817.size-1]!.singletonWord < rawFrame00Block4818[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4818_checked

theorem rawFrame00Block4819_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4819=true := by decide +kernel
theorem rawFrame00Block4819_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4819=true := adjacent_block_sound 0 (by decide) rawFrame00Block4819 rawFrame00Block4819_adjacent_checked
theorem rawFrame00Block4819_size_checked : (rawFrame00Block4819.size==256)=true := by decide +kernel
theorem rawFrame00Block4819_boundary_checked : decide (rawFrame00Block4818[rawFrame00Block4818.size-1]!.singletonWord < rawFrame00Block4819[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4819_checked

theorem rawFrame00Block4820_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4820=true := by decide +kernel
theorem rawFrame00Block4820_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4820=true := adjacent_block_sound 0 (by decide) rawFrame00Block4820 rawFrame00Block4820_adjacent_checked
theorem rawFrame00Block4820_size_checked : (rawFrame00Block4820.size==256)=true := by decide +kernel
theorem rawFrame00Block4820_boundary_checked : decide (rawFrame00Block4819[rawFrame00Block4819.size-1]!.singletonWord < rawFrame00Block4820[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4820_checked

theorem rawFrame00Block4821_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4821=true := by decide +kernel
theorem rawFrame00Block4821_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4821=true := adjacent_block_sound 0 (by decide) rawFrame00Block4821 rawFrame00Block4821_adjacent_checked
theorem rawFrame00Block4821_size_checked : (rawFrame00Block4821.size==256)=true := by decide +kernel
theorem rawFrame00Block4821_boundary_checked : decide (rawFrame00Block4820[rawFrame00Block4820.size-1]!.singletonWord < rawFrame00Block4821[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4821_checked

theorem rawFrame00Block4822_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4822=true := by decide +kernel
theorem rawFrame00Block4822_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4822=true := adjacent_block_sound 0 (by decide) rawFrame00Block4822 rawFrame00Block4822_adjacent_checked
theorem rawFrame00Block4822_size_checked : (rawFrame00Block4822.size==256)=true := by decide +kernel
theorem rawFrame00Block4822_boundary_checked : decide (rawFrame00Block4821[rawFrame00Block4821.size-1]!.singletonWord < rawFrame00Block4822[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4822_checked

theorem rawFrame00Block4823_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4823=true := by decide +kernel
theorem rawFrame00Block4823_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4823=true := adjacent_block_sound 0 (by decide) rawFrame00Block4823 rawFrame00Block4823_adjacent_checked
theorem rawFrame00Block4823_size_checked : (rawFrame00Block4823.size==256)=true := by decide +kernel
theorem rawFrame00Block4823_boundary_checked : decide (rawFrame00Block4822[rawFrame00Block4822.size-1]!.singletonWord < rawFrame00Block4823[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4823_checked

theorem rawFrame00Block4824_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4824=true := by decide +kernel
theorem rawFrame00Block4824_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4824=true := adjacent_block_sound 0 (by decide) rawFrame00Block4824 rawFrame00Block4824_adjacent_checked
theorem rawFrame00Block4824_size_checked : (rawFrame00Block4824.size==256)=true := by decide +kernel
theorem rawFrame00Block4824_boundary_checked : decide (rawFrame00Block4823[rawFrame00Block4823.size-1]!.singletonWord < rawFrame00Block4824[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4824_checked

theorem rawFrame00Block4825_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4825=true := by decide +kernel
theorem rawFrame00Block4825_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4825=true := adjacent_block_sound 0 (by decide) rawFrame00Block4825 rawFrame00Block4825_adjacent_checked
theorem rawFrame00Block4825_size_checked : (rawFrame00Block4825.size==256)=true := by decide +kernel
theorem rawFrame00Block4825_boundary_checked : decide (rawFrame00Block4824[rawFrame00Block4824.size-1]!.singletonWord < rawFrame00Block4825[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4825_checked

theorem rawFrame00Block4826_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4826=true := by decide +kernel
theorem rawFrame00Block4826_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4826=true := adjacent_block_sound 0 (by decide) rawFrame00Block4826 rawFrame00Block4826_adjacent_checked
theorem rawFrame00Block4826_size_checked : (rawFrame00Block4826.size==256)=true := by decide +kernel
theorem rawFrame00Block4826_boundary_checked : decide (rawFrame00Block4825[rawFrame00Block4825.size-1]!.singletonWord < rawFrame00Block4826[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4826_checked

theorem rawFrame00Block4827_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4827=true := by decide +kernel
theorem rawFrame00Block4827_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4827=true := adjacent_block_sound 0 (by decide) rawFrame00Block4827 rawFrame00Block4827_adjacent_checked
theorem rawFrame00Block4827_size_checked : (rawFrame00Block4827.size==256)=true := by decide +kernel
theorem rawFrame00Block4827_boundary_checked : decide (rawFrame00Block4826[rawFrame00Block4826.size-1]!.singletonWord < rawFrame00Block4827[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4827_checked

theorem rawFrame00Block4828_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4828=true := by decide +kernel
theorem rawFrame00Block4828_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4828=true := adjacent_block_sound 0 (by decide) rawFrame00Block4828 rawFrame00Block4828_adjacent_checked
theorem rawFrame00Block4828_size_checked : (rawFrame00Block4828.size==256)=true := by decide +kernel
theorem rawFrame00Block4828_boundary_checked : decide (rawFrame00Block4827[rawFrame00Block4827.size-1]!.singletonWord < rawFrame00Block4828[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4828_checked

theorem rawFrame00Block4829_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4829=true := by decide +kernel
theorem rawFrame00Block4829_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4829=true := adjacent_block_sound 0 (by decide) rawFrame00Block4829 rawFrame00Block4829_adjacent_checked
theorem rawFrame00Block4829_size_checked : (rawFrame00Block4829.size==256)=true := by decide +kernel
theorem rawFrame00Block4829_boundary_checked : decide (rawFrame00Block4828[rawFrame00Block4828.size-1]!.singletonWord < rawFrame00Block4829[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4829_checked

theorem rawFrame00Block4830_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4830=true := by decide +kernel
theorem rawFrame00Block4830_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4830=true := adjacent_block_sound 0 (by decide) rawFrame00Block4830 rawFrame00Block4830_adjacent_checked
theorem rawFrame00Block4830_size_checked : (rawFrame00Block4830.size==256)=true := by decide +kernel
theorem rawFrame00Block4830_boundary_checked : decide (rawFrame00Block4829[rawFrame00Block4829.size-1]!.singletonWord < rawFrame00Block4830[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4830_checked

theorem rawFrame00Block4831_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4831=true := by decide +kernel
theorem rawFrame00Block4831_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4831=true := adjacent_block_sound 0 (by decide) rawFrame00Block4831 rawFrame00Block4831_adjacent_checked
theorem rawFrame00Block4831_size_checked : (rawFrame00Block4831.size==256)=true := by decide +kernel
theorem rawFrame00Block4831_boundary_checked : decide (rawFrame00Block4830[rawFrame00Block4830.size-1]!.singletonWord < rawFrame00Block4831[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4831_checked

end TanukiP62.RawSyndromeCover.CertificateData
