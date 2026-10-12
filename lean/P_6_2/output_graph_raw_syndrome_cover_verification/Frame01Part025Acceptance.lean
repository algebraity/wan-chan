import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part025
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part024
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0800_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0800=true := by decide +kernel
theorem rawFrame01Block0800_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0800=true := adjacent_block_sound 1 (by decide) rawFrame01Block0800 rawFrame01Block0800_adjacent_checked
theorem rawFrame01Block0800_size_checked : (rawFrame01Block0800.size==256)=true := by decide +kernel
theorem rawFrame01Block0800_boundary_checked : decide (rawFrame01Block0799[rawFrame01Block0799.size-1]!.singletonWord < rawFrame01Block0800[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0800_checked

theorem rawFrame01Block0801_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0801=true := by decide +kernel
theorem rawFrame01Block0801_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0801=true := adjacent_block_sound 1 (by decide) rawFrame01Block0801 rawFrame01Block0801_adjacent_checked
theorem rawFrame01Block0801_size_checked : (rawFrame01Block0801.size==256)=true := by decide +kernel
theorem rawFrame01Block0801_boundary_checked : decide (rawFrame01Block0800[rawFrame01Block0800.size-1]!.singletonWord < rawFrame01Block0801[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0801_checked

theorem rawFrame01Block0802_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0802=true := by decide +kernel
theorem rawFrame01Block0802_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0802=true := adjacent_block_sound 1 (by decide) rawFrame01Block0802 rawFrame01Block0802_adjacent_checked
theorem rawFrame01Block0802_size_checked : (rawFrame01Block0802.size==256)=true := by decide +kernel
theorem rawFrame01Block0802_boundary_checked : decide (rawFrame01Block0801[rawFrame01Block0801.size-1]!.singletonWord < rawFrame01Block0802[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0802_checked

theorem rawFrame01Block0803_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0803=true := by decide +kernel
theorem rawFrame01Block0803_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0803=true := adjacent_block_sound 1 (by decide) rawFrame01Block0803 rawFrame01Block0803_adjacent_checked
theorem rawFrame01Block0803_size_checked : (rawFrame01Block0803.size==256)=true := by decide +kernel
theorem rawFrame01Block0803_boundary_checked : decide (rawFrame01Block0802[rawFrame01Block0802.size-1]!.singletonWord < rawFrame01Block0803[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0803_checked

theorem rawFrame01Block0804_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0804=true := by decide +kernel
theorem rawFrame01Block0804_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0804=true := adjacent_block_sound 1 (by decide) rawFrame01Block0804 rawFrame01Block0804_adjacent_checked
theorem rawFrame01Block0804_size_checked : (rawFrame01Block0804.size==256)=true := by decide +kernel
theorem rawFrame01Block0804_boundary_checked : decide (rawFrame01Block0803[rawFrame01Block0803.size-1]!.singletonWord < rawFrame01Block0804[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0804_checked

theorem rawFrame01Block0805_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0805=true := by decide +kernel
theorem rawFrame01Block0805_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0805=true := adjacent_block_sound 1 (by decide) rawFrame01Block0805 rawFrame01Block0805_adjacent_checked
theorem rawFrame01Block0805_size_checked : (rawFrame01Block0805.size==256)=true := by decide +kernel
theorem rawFrame01Block0805_boundary_checked : decide (rawFrame01Block0804[rawFrame01Block0804.size-1]!.singletonWord < rawFrame01Block0805[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0805_checked

theorem rawFrame01Block0806_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0806=true := by decide +kernel
theorem rawFrame01Block0806_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0806=true := adjacent_block_sound 1 (by decide) rawFrame01Block0806 rawFrame01Block0806_adjacent_checked
theorem rawFrame01Block0806_size_checked : (rawFrame01Block0806.size==256)=true := by decide +kernel
theorem rawFrame01Block0806_boundary_checked : decide (rawFrame01Block0805[rawFrame01Block0805.size-1]!.singletonWord < rawFrame01Block0806[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0806_checked

theorem rawFrame01Block0807_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0807=true := by decide +kernel
theorem rawFrame01Block0807_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0807=true := adjacent_block_sound 1 (by decide) rawFrame01Block0807 rawFrame01Block0807_adjacent_checked
theorem rawFrame01Block0807_size_checked : (rawFrame01Block0807.size==256)=true := by decide +kernel
theorem rawFrame01Block0807_boundary_checked : decide (rawFrame01Block0806[rawFrame01Block0806.size-1]!.singletonWord < rawFrame01Block0807[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0807_checked

theorem rawFrame01Block0808_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0808=true := by decide +kernel
theorem rawFrame01Block0808_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0808=true := adjacent_block_sound 1 (by decide) rawFrame01Block0808 rawFrame01Block0808_adjacent_checked
theorem rawFrame01Block0808_size_checked : (rawFrame01Block0808.size==256)=true := by decide +kernel
theorem rawFrame01Block0808_boundary_checked : decide (rawFrame01Block0807[rawFrame01Block0807.size-1]!.singletonWord < rawFrame01Block0808[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0808_checked

theorem rawFrame01Block0809_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0809=true := by decide +kernel
theorem rawFrame01Block0809_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0809=true := adjacent_block_sound 1 (by decide) rawFrame01Block0809 rawFrame01Block0809_adjacent_checked
theorem rawFrame01Block0809_size_checked : (rawFrame01Block0809.size==256)=true := by decide +kernel
theorem rawFrame01Block0809_boundary_checked : decide (rawFrame01Block0808[rawFrame01Block0808.size-1]!.singletonWord < rawFrame01Block0809[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0809_checked

theorem rawFrame01Block0810_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0810=true := by decide +kernel
theorem rawFrame01Block0810_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0810=true := adjacent_block_sound 1 (by decide) rawFrame01Block0810 rawFrame01Block0810_adjacent_checked
theorem rawFrame01Block0810_size_checked : (rawFrame01Block0810.size==256)=true := by decide +kernel
theorem rawFrame01Block0810_boundary_checked : decide (rawFrame01Block0809[rawFrame01Block0809.size-1]!.singletonWord < rawFrame01Block0810[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0810_checked

theorem rawFrame01Block0811_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0811=true := by decide +kernel
theorem rawFrame01Block0811_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0811=true := adjacent_block_sound 1 (by decide) rawFrame01Block0811 rawFrame01Block0811_adjacent_checked
theorem rawFrame01Block0811_size_checked : (rawFrame01Block0811.size==256)=true := by decide +kernel
theorem rawFrame01Block0811_boundary_checked : decide (rawFrame01Block0810[rawFrame01Block0810.size-1]!.singletonWord < rawFrame01Block0811[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0811_checked

theorem rawFrame01Block0812_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0812=true := by decide +kernel
theorem rawFrame01Block0812_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0812=true := adjacent_block_sound 1 (by decide) rawFrame01Block0812 rawFrame01Block0812_adjacent_checked
theorem rawFrame01Block0812_size_checked : (rawFrame01Block0812.size==256)=true := by decide +kernel
theorem rawFrame01Block0812_boundary_checked : decide (rawFrame01Block0811[rawFrame01Block0811.size-1]!.singletonWord < rawFrame01Block0812[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0812_checked

theorem rawFrame01Block0813_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0813=true := by decide +kernel
theorem rawFrame01Block0813_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0813=true := adjacent_block_sound 1 (by decide) rawFrame01Block0813 rawFrame01Block0813_adjacent_checked
theorem rawFrame01Block0813_size_checked : (rawFrame01Block0813.size==256)=true := by decide +kernel
theorem rawFrame01Block0813_boundary_checked : decide (rawFrame01Block0812[rawFrame01Block0812.size-1]!.singletonWord < rawFrame01Block0813[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0813_checked

theorem rawFrame01Block0814_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0814=true := by decide +kernel
theorem rawFrame01Block0814_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0814=true := adjacent_block_sound 1 (by decide) rawFrame01Block0814 rawFrame01Block0814_adjacent_checked
theorem rawFrame01Block0814_size_checked : (rawFrame01Block0814.size==256)=true := by decide +kernel
theorem rawFrame01Block0814_boundary_checked : decide (rawFrame01Block0813[rawFrame01Block0813.size-1]!.singletonWord < rawFrame01Block0814[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0814_checked

theorem rawFrame01Block0815_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0815=true := by decide +kernel
theorem rawFrame01Block0815_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0815=true := adjacent_block_sound 1 (by decide) rawFrame01Block0815 rawFrame01Block0815_adjacent_checked
theorem rawFrame01Block0815_size_checked : (rawFrame01Block0815.size==256)=true := by decide +kernel
theorem rawFrame01Block0815_boundary_checked : decide (rawFrame01Block0814[rawFrame01Block0814.size-1]!.singletonWord < rawFrame01Block0815[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0815_checked

theorem rawFrame01Block0816_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0816=true := by decide +kernel
theorem rawFrame01Block0816_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0816=true := adjacent_block_sound 1 (by decide) rawFrame01Block0816 rawFrame01Block0816_adjacent_checked
theorem rawFrame01Block0816_size_checked : (rawFrame01Block0816.size==256)=true := by decide +kernel
theorem rawFrame01Block0816_boundary_checked : decide (rawFrame01Block0815[rawFrame01Block0815.size-1]!.singletonWord < rawFrame01Block0816[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0816_checked

theorem rawFrame01Block0817_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0817=true := by decide +kernel
theorem rawFrame01Block0817_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0817=true := adjacent_block_sound 1 (by decide) rawFrame01Block0817 rawFrame01Block0817_adjacent_checked
theorem rawFrame01Block0817_size_checked : (rawFrame01Block0817.size==256)=true := by decide +kernel
theorem rawFrame01Block0817_boundary_checked : decide (rawFrame01Block0816[rawFrame01Block0816.size-1]!.singletonWord < rawFrame01Block0817[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0817_checked

theorem rawFrame01Block0818_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0818=true := by decide +kernel
theorem rawFrame01Block0818_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0818=true := adjacent_block_sound 1 (by decide) rawFrame01Block0818 rawFrame01Block0818_adjacent_checked
theorem rawFrame01Block0818_size_checked : (rawFrame01Block0818.size==256)=true := by decide +kernel
theorem rawFrame01Block0818_boundary_checked : decide (rawFrame01Block0817[rawFrame01Block0817.size-1]!.singletonWord < rawFrame01Block0818[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0818_checked

theorem rawFrame01Block0819_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0819=true := by decide +kernel
theorem rawFrame01Block0819_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0819=true := adjacent_block_sound 1 (by decide) rawFrame01Block0819 rawFrame01Block0819_adjacent_checked
theorem rawFrame01Block0819_size_checked : (rawFrame01Block0819.size==256)=true := by decide +kernel
theorem rawFrame01Block0819_boundary_checked : decide (rawFrame01Block0818[rawFrame01Block0818.size-1]!.singletonWord < rawFrame01Block0819[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0819_checked

theorem rawFrame01Block0820_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0820=true := by decide +kernel
theorem rawFrame01Block0820_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0820=true := adjacent_block_sound 1 (by decide) rawFrame01Block0820 rawFrame01Block0820_adjacent_checked
theorem rawFrame01Block0820_size_checked : (rawFrame01Block0820.size==256)=true := by decide +kernel
theorem rawFrame01Block0820_boundary_checked : decide (rawFrame01Block0819[rawFrame01Block0819.size-1]!.singletonWord < rawFrame01Block0820[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0820_checked

theorem rawFrame01Block0821_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0821=true := by decide +kernel
theorem rawFrame01Block0821_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0821=true := adjacent_block_sound 1 (by decide) rawFrame01Block0821 rawFrame01Block0821_adjacent_checked
theorem rawFrame01Block0821_size_checked : (rawFrame01Block0821.size==256)=true := by decide +kernel
theorem rawFrame01Block0821_boundary_checked : decide (rawFrame01Block0820[rawFrame01Block0820.size-1]!.singletonWord < rawFrame01Block0821[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0821_checked

theorem rawFrame01Block0822_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0822=true := by decide +kernel
theorem rawFrame01Block0822_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0822=true := adjacent_block_sound 1 (by decide) rawFrame01Block0822 rawFrame01Block0822_adjacent_checked
theorem rawFrame01Block0822_size_checked : (rawFrame01Block0822.size==256)=true := by decide +kernel
theorem rawFrame01Block0822_boundary_checked : decide (rawFrame01Block0821[rawFrame01Block0821.size-1]!.singletonWord < rawFrame01Block0822[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0822_checked

theorem rawFrame01Block0823_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0823=true := by decide +kernel
theorem rawFrame01Block0823_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0823=true := adjacent_block_sound 1 (by decide) rawFrame01Block0823 rawFrame01Block0823_adjacent_checked
theorem rawFrame01Block0823_size_checked : (rawFrame01Block0823.size==256)=true := by decide +kernel
theorem rawFrame01Block0823_boundary_checked : decide (rawFrame01Block0822[rawFrame01Block0822.size-1]!.singletonWord < rawFrame01Block0823[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0823_checked

theorem rawFrame01Block0824_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0824=true := by decide +kernel
theorem rawFrame01Block0824_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0824=true := adjacent_block_sound 1 (by decide) rawFrame01Block0824 rawFrame01Block0824_adjacent_checked
theorem rawFrame01Block0824_size_checked : (rawFrame01Block0824.size==256)=true := by decide +kernel
theorem rawFrame01Block0824_boundary_checked : decide (rawFrame01Block0823[rawFrame01Block0823.size-1]!.singletonWord < rawFrame01Block0824[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0824_checked

theorem rawFrame01Block0825_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0825=true := by decide +kernel
theorem rawFrame01Block0825_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0825=true := adjacent_block_sound 1 (by decide) rawFrame01Block0825 rawFrame01Block0825_adjacent_checked
theorem rawFrame01Block0825_size_checked : (rawFrame01Block0825.size==256)=true := by decide +kernel
theorem rawFrame01Block0825_boundary_checked : decide (rawFrame01Block0824[rawFrame01Block0824.size-1]!.singletonWord < rawFrame01Block0825[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0825_checked

theorem rawFrame01Block0826_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0826=true := by decide +kernel
theorem rawFrame01Block0826_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0826=true := adjacent_block_sound 1 (by decide) rawFrame01Block0826 rawFrame01Block0826_adjacent_checked
theorem rawFrame01Block0826_size_checked : (rawFrame01Block0826.size==256)=true := by decide +kernel
theorem rawFrame01Block0826_boundary_checked : decide (rawFrame01Block0825[rawFrame01Block0825.size-1]!.singletonWord < rawFrame01Block0826[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0826_checked

theorem rawFrame01Block0827_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0827=true := by decide +kernel
theorem rawFrame01Block0827_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0827=true := adjacent_block_sound 1 (by decide) rawFrame01Block0827 rawFrame01Block0827_adjacent_checked
theorem rawFrame01Block0827_size_checked : (rawFrame01Block0827.size==256)=true := by decide +kernel
theorem rawFrame01Block0827_boundary_checked : decide (rawFrame01Block0826[rawFrame01Block0826.size-1]!.singletonWord < rawFrame01Block0827[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0827_checked

theorem rawFrame01Block0828_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0828=true := by decide +kernel
theorem rawFrame01Block0828_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0828=true := adjacent_block_sound 1 (by decide) rawFrame01Block0828 rawFrame01Block0828_adjacent_checked
theorem rawFrame01Block0828_size_checked : (rawFrame01Block0828.size==256)=true := by decide +kernel
theorem rawFrame01Block0828_boundary_checked : decide (rawFrame01Block0827[rawFrame01Block0827.size-1]!.singletonWord < rawFrame01Block0828[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0828_checked

theorem rawFrame01Block0829_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0829=true := by decide +kernel
theorem rawFrame01Block0829_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0829=true := adjacent_block_sound 1 (by decide) rawFrame01Block0829 rawFrame01Block0829_adjacent_checked
theorem rawFrame01Block0829_size_checked : (rawFrame01Block0829.size==256)=true := by decide +kernel
theorem rawFrame01Block0829_boundary_checked : decide (rawFrame01Block0828[rawFrame01Block0828.size-1]!.singletonWord < rawFrame01Block0829[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0829_checked

theorem rawFrame01Block0830_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0830=true := by decide +kernel
theorem rawFrame01Block0830_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0830=true := adjacent_block_sound 1 (by decide) rawFrame01Block0830 rawFrame01Block0830_adjacent_checked
theorem rawFrame01Block0830_size_checked : (rawFrame01Block0830.size==256)=true := by decide +kernel
theorem rawFrame01Block0830_boundary_checked : decide (rawFrame01Block0829[rawFrame01Block0829.size-1]!.singletonWord < rawFrame01Block0830[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0830_checked

theorem rawFrame01Block0831_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0831=true := by decide +kernel
theorem rawFrame01Block0831_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0831=true := adjacent_block_sound 1 (by decide) rawFrame01Block0831 rawFrame01Block0831_adjacent_checked
theorem rawFrame01Block0831_size_checked : (rawFrame01Block0831.size==256)=true := by decide +kernel
theorem rawFrame01Block0831_boundary_checked : decide (rawFrame01Block0830[rawFrame01Block0830.size-1]!.singletonWord < rawFrame01Block0831[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0831_checked

end TanukiP62.RawSyndromeCover.CertificateData
