import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part181
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part180
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5792_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5792=true := by decide +kernel
theorem rawFrame00Block5792_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5792=true := adjacent_block_sound 0 (by decide) rawFrame00Block5792 rawFrame00Block5792_adjacent_checked
theorem rawFrame00Block5792_size_checked : (rawFrame00Block5792.size==256)=true := by decide +kernel
theorem rawFrame00Block5792_boundary_checked : decide (rawFrame00Block5791[rawFrame00Block5791.size-1]!.singletonWord < rawFrame00Block5792[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5792_checked

theorem rawFrame00Block5793_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5793=true := by decide +kernel
theorem rawFrame00Block5793_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5793=true := adjacent_block_sound 0 (by decide) rawFrame00Block5793 rawFrame00Block5793_adjacent_checked
theorem rawFrame00Block5793_size_checked : (rawFrame00Block5793.size==256)=true := by decide +kernel
theorem rawFrame00Block5793_boundary_checked : decide (rawFrame00Block5792[rawFrame00Block5792.size-1]!.singletonWord < rawFrame00Block5793[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5793_checked

theorem rawFrame00Block5794_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5794=true := by decide +kernel
theorem rawFrame00Block5794_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5794=true := adjacent_block_sound 0 (by decide) rawFrame00Block5794 rawFrame00Block5794_adjacent_checked
theorem rawFrame00Block5794_size_checked : (rawFrame00Block5794.size==256)=true := by decide +kernel
theorem rawFrame00Block5794_boundary_checked : decide (rawFrame00Block5793[rawFrame00Block5793.size-1]!.singletonWord < rawFrame00Block5794[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5794_checked

theorem rawFrame00Block5795_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5795=true := by decide +kernel
theorem rawFrame00Block5795_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5795=true := adjacent_block_sound 0 (by decide) rawFrame00Block5795 rawFrame00Block5795_adjacent_checked
theorem rawFrame00Block5795_size_checked : (rawFrame00Block5795.size==256)=true := by decide +kernel
theorem rawFrame00Block5795_boundary_checked : decide (rawFrame00Block5794[rawFrame00Block5794.size-1]!.singletonWord < rawFrame00Block5795[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5795_checked

theorem rawFrame00Block5796_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5796=true := by decide +kernel
theorem rawFrame00Block5796_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5796=true := adjacent_block_sound 0 (by decide) rawFrame00Block5796 rawFrame00Block5796_adjacent_checked
theorem rawFrame00Block5796_size_checked : (rawFrame00Block5796.size==256)=true := by decide +kernel
theorem rawFrame00Block5796_boundary_checked : decide (rawFrame00Block5795[rawFrame00Block5795.size-1]!.singletonWord < rawFrame00Block5796[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5796_checked

theorem rawFrame00Block5797_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5797=true := by decide +kernel
theorem rawFrame00Block5797_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5797=true := adjacent_block_sound 0 (by decide) rawFrame00Block5797 rawFrame00Block5797_adjacent_checked
theorem rawFrame00Block5797_size_checked : (rawFrame00Block5797.size==256)=true := by decide +kernel
theorem rawFrame00Block5797_boundary_checked : decide (rawFrame00Block5796[rawFrame00Block5796.size-1]!.singletonWord < rawFrame00Block5797[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5797_checked

theorem rawFrame00Block5798_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5798=true := by decide +kernel
theorem rawFrame00Block5798_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5798=true := adjacent_block_sound 0 (by decide) rawFrame00Block5798 rawFrame00Block5798_adjacent_checked
theorem rawFrame00Block5798_size_checked : (rawFrame00Block5798.size==256)=true := by decide +kernel
theorem rawFrame00Block5798_boundary_checked : decide (rawFrame00Block5797[rawFrame00Block5797.size-1]!.singletonWord < rawFrame00Block5798[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5798_checked

theorem rawFrame00Block5799_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5799=true := by decide +kernel
theorem rawFrame00Block5799_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5799=true := adjacent_block_sound 0 (by decide) rawFrame00Block5799 rawFrame00Block5799_adjacent_checked
theorem rawFrame00Block5799_size_checked : (rawFrame00Block5799.size==256)=true := by decide +kernel
theorem rawFrame00Block5799_boundary_checked : decide (rawFrame00Block5798[rawFrame00Block5798.size-1]!.singletonWord < rawFrame00Block5799[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5799_checked

theorem rawFrame00Block5800_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5800=true := by decide +kernel
theorem rawFrame00Block5800_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5800=true := adjacent_block_sound 0 (by decide) rawFrame00Block5800 rawFrame00Block5800_adjacent_checked
theorem rawFrame00Block5800_size_checked : (rawFrame00Block5800.size==256)=true := by decide +kernel
theorem rawFrame00Block5800_boundary_checked : decide (rawFrame00Block5799[rawFrame00Block5799.size-1]!.singletonWord < rawFrame00Block5800[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5800_checked

theorem rawFrame00Block5801_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5801=true := by decide +kernel
theorem rawFrame00Block5801_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5801=true := adjacent_block_sound 0 (by decide) rawFrame00Block5801 rawFrame00Block5801_adjacent_checked
theorem rawFrame00Block5801_size_checked : (rawFrame00Block5801.size==256)=true := by decide +kernel
theorem rawFrame00Block5801_boundary_checked : decide (rawFrame00Block5800[rawFrame00Block5800.size-1]!.singletonWord < rawFrame00Block5801[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5801_checked

theorem rawFrame00Block5802_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5802=true := by decide +kernel
theorem rawFrame00Block5802_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5802=true := adjacent_block_sound 0 (by decide) rawFrame00Block5802 rawFrame00Block5802_adjacent_checked
theorem rawFrame00Block5802_size_checked : (rawFrame00Block5802.size==256)=true := by decide +kernel
theorem rawFrame00Block5802_boundary_checked : decide (rawFrame00Block5801[rawFrame00Block5801.size-1]!.singletonWord < rawFrame00Block5802[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5802_checked

theorem rawFrame00Block5803_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5803=true := by decide +kernel
theorem rawFrame00Block5803_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5803=true := adjacent_block_sound 0 (by decide) rawFrame00Block5803 rawFrame00Block5803_adjacent_checked
theorem rawFrame00Block5803_size_checked : (rawFrame00Block5803.size==256)=true := by decide +kernel
theorem rawFrame00Block5803_boundary_checked : decide (rawFrame00Block5802[rawFrame00Block5802.size-1]!.singletonWord < rawFrame00Block5803[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5803_checked

theorem rawFrame00Block5804_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5804=true := by decide +kernel
theorem rawFrame00Block5804_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5804=true := adjacent_block_sound 0 (by decide) rawFrame00Block5804 rawFrame00Block5804_adjacent_checked
theorem rawFrame00Block5804_size_checked : (rawFrame00Block5804.size==256)=true := by decide +kernel
theorem rawFrame00Block5804_boundary_checked : decide (rawFrame00Block5803[rawFrame00Block5803.size-1]!.singletonWord < rawFrame00Block5804[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5804_checked

theorem rawFrame00Block5805_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5805=true := by decide +kernel
theorem rawFrame00Block5805_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5805=true := adjacent_block_sound 0 (by decide) rawFrame00Block5805 rawFrame00Block5805_adjacent_checked
theorem rawFrame00Block5805_size_checked : (rawFrame00Block5805.size==256)=true := by decide +kernel
theorem rawFrame00Block5805_boundary_checked : decide (rawFrame00Block5804[rawFrame00Block5804.size-1]!.singletonWord < rawFrame00Block5805[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5805_checked

theorem rawFrame00Block5806_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5806=true := by decide +kernel
theorem rawFrame00Block5806_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5806=true := adjacent_block_sound 0 (by decide) rawFrame00Block5806 rawFrame00Block5806_adjacent_checked
theorem rawFrame00Block5806_size_checked : (rawFrame00Block5806.size==256)=true := by decide +kernel
theorem rawFrame00Block5806_boundary_checked : decide (rawFrame00Block5805[rawFrame00Block5805.size-1]!.singletonWord < rawFrame00Block5806[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5806_checked

theorem rawFrame00Block5807_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5807=true := by decide +kernel
theorem rawFrame00Block5807_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5807=true := adjacent_block_sound 0 (by decide) rawFrame00Block5807 rawFrame00Block5807_adjacent_checked
theorem rawFrame00Block5807_size_checked : (rawFrame00Block5807.size==256)=true := by decide +kernel
theorem rawFrame00Block5807_boundary_checked : decide (rawFrame00Block5806[rawFrame00Block5806.size-1]!.singletonWord < rawFrame00Block5807[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5807_checked

theorem rawFrame00Block5808_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5808=true := by decide +kernel
theorem rawFrame00Block5808_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5808=true := adjacent_block_sound 0 (by decide) rawFrame00Block5808 rawFrame00Block5808_adjacent_checked
theorem rawFrame00Block5808_size_checked : (rawFrame00Block5808.size==256)=true := by decide +kernel
theorem rawFrame00Block5808_boundary_checked : decide (rawFrame00Block5807[rawFrame00Block5807.size-1]!.singletonWord < rawFrame00Block5808[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5808_checked

theorem rawFrame00Block5809_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5809=true := by decide +kernel
theorem rawFrame00Block5809_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5809=true := adjacent_block_sound 0 (by decide) rawFrame00Block5809 rawFrame00Block5809_adjacent_checked
theorem rawFrame00Block5809_size_checked : (rawFrame00Block5809.size==256)=true := by decide +kernel
theorem rawFrame00Block5809_boundary_checked : decide (rawFrame00Block5808[rawFrame00Block5808.size-1]!.singletonWord < rawFrame00Block5809[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5809_checked

theorem rawFrame00Block5810_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5810=true := by decide +kernel
theorem rawFrame00Block5810_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5810=true := adjacent_block_sound 0 (by decide) rawFrame00Block5810 rawFrame00Block5810_adjacent_checked
theorem rawFrame00Block5810_size_checked : (rawFrame00Block5810.size==256)=true := by decide +kernel
theorem rawFrame00Block5810_boundary_checked : decide (rawFrame00Block5809[rawFrame00Block5809.size-1]!.singletonWord < rawFrame00Block5810[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5810_checked

theorem rawFrame00Block5811_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5811=true := by decide +kernel
theorem rawFrame00Block5811_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5811=true := adjacent_block_sound 0 (by decide) rawFrame00Block5811 rawFrame00Block5811_adjacent_checked
theorem rawFrame00Block5811_size_checked : (rawFrame00Block5811.size==256)=true := by decide +kernel
theorem rawFrame00Block5811_boundary_checked : decide (rawFrame00Block5810[rawFrame00Block5810.size-1]!.singletonWord < rawFrame00Block5811[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5811_checked

theorem rawFrame00Block5812_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5812=true := by decide +kernel
theorem rawFrame00Block5812_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5812=true := adjacent_block_sound 0 (by decide) rawFrame00Block5812 rawFrame00Block5812_adjacent_checked
theorem rawFrame00Block5812_size_checked : (rawFrame00Block5812.size==256)=true := by decide +kernel
theorem rawFrame00Block5812_boundary_checked : decide (rawFrame00Block5811[rawFrame00Block5811.size-1]!.singletonWord < rawFrame00Block5812[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5812_checked

theorem rawFrame00Block5813_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5813=true := by decide +kernel
theorem rawFrame00Block5813_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5813=true := adjacent_block_sound 0 (by decide) rawFrame00Block5813 rawFrame00Block5813_adjacent_checked
theorem rawFrame00Block5813_size_checked : (rawFrame00Block5813.size==256)=true := by decide +kernel
theorem rawFrame00Block5813_boundary_checked : decide (rawFrame00Block5812[rawFrame00Block5812.size-1]!.singletonWord < rawFrame00Block5813[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5813_checked

theorem rawFrame00Block5814_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5814=true := by decide +kernel
theorem rawFrame00Block5814_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5814=true := adjacent_block_sound 0 (by decide) rawFrame00Block5814 rawFrame00Block5814_adjacent_checked
theorem rawFrame00Block5814_size_checked : (rawFrame00Block5814.size==256)=true := by decide +kernel
theorem rawFrame00Block5814_boundary_checked : decide (rawFrame00Block5813[rawFrame00Block5813.size-1]!.singletonWord < rawFrame00Block5814[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5814_checked

theorem rawFrame00Block5815_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5815=true := by decide +kernel
theorem rawFrame00Block5815_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5815=true := adjacent_block_sound 0 (by decide) rawFrame00Block5815 rawFrame00Block5815_adjacent_checked
theorem rawFrame00Block5815_size_checked : (rawFrame00Block5815.size==256)=true := by decide +kernel
theorem rawFrame00Block5815_boundary_checked : decide (rawFrame00Block5814[rawFrame00Block5814.size-1]!.singletonWord < rawFrame00Block5815[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5815_checked

theorem rawFrame00Block5816_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5816=true := by decide +kernel
theorem rawFrame00Block5816_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5816=true := adjacent_block_sound 0 (by decide) rawFrame00Block5816 rawFrame00Block5816_adjacent_checked
theorem rawFrame00Block5816_size_checked : (rawFrame00Block5816.size==256)=true := by decide +kernel
theorem rawFrame00Block5816_boundary_checked : decide (rawFrame00Block5815[rawFrame00Block5815.size-1]!.singletonWord < rawFrame00Block5816[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5816_checked

theorem rawFrame00Block5817_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5817=true := by decide +kernel
theorem rawFrame00Block5817_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5817=true := adjacent_block_sound 0 (by decide) rawFrame00Block5817 rawFrame00Block5817_adjacent_checked
theorem rawFrame00Block5817_size_checked : (rawFrame00Block5817.size==256)=true := by decide +kernel
theorem rawFrame00Block5817_boundary_checked : decide (rawFrame00Block5816[rawFrame00Block5816.size-1]!.singletonWord < rawFrame00Block5817[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5817_checked

theorem rawFrame00Block5818_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5818=true := by decide +kernel
theorem rawFrame00Block5818_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5818=true := adjacent_block_sound 0 (by decide) rawFrame00Block5818 rawFrame00Block5818_adjacent_checked
theorem rawFrame00Block5818_size_checked : (rawFrame00Block5818.size==256)=true := by decide +kernel
theorem rawFrame00Block5818_boundary_checked : decide (rawFrame00Block5817[rawFrame00Block5817.size-1]!.singletonWord < rawFrame00Block5818[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5818_checked

theorem rawFrame00Block5819_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5819=true := by decide +kernel
theorem rawFrame00Block5819_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5819=true := adjacent_block_sound 0 (by decide) rawFrame00Block5819 rawFrame00Block5819_adjacent_checked
theorem rawFrame00Block5819_size_checked : (rawFrame00Block5819.size==256)=true := by decide +kernel
theorem rawFrame00Block5819_boundary_checked : decide (rawFrame00Block5818[rawFrame00Block5818.size-1]!.singletonWord < rawFrame00Block5819[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5819_checked

theorem rawFrame00Block5820_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5820=true := by decide +kernel
theorem rawFrame00Block5820_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5820=true := adjacent_block_sound 0 (by decide) rawFrame00Block5820 rawFrame00Block5820_adjacent_checked
theorem rawFrame00Block5820_size_checked : (rawFrame00Block5820.size==256)=true := by decide +kernel
theorem rawFrame00Block5820_boundary_checked : decide (rawFrame00Block5819[rawFrame00Block5819.size-1]!.singletonWord < rawFrame00Block5820[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5820_checked

theorem rawFrame00Block5821_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5821=true := by decide +kernel
theorem rawFrame00Block5821_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5821=true := adjacent_block_sound 0 (by decide) rawFrame00Block5821 rawFrame00Block5821_adjacent_checked
theorem rawFrame00Block5821_size_checked : (rawFrame00Block5821.size==256)=true := by decide +kernel
theorem rawFrame00Block5821_boundary_checked : decide (rawFrame00Block5820[rawFrame00Block5820.size-1]!.singletonWord < rawFrame00Block5821[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5821_checked

theorem rawFrame00Block5822_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5822=true := by decide +kernel
theorem rawFrame00Block5822_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5822=true := adjacent_block_sound 0 (by decide) rawFrame00Block5822 rawFrame00Block5822_adjacent_checked
theorem rawFrame00Block5822_size_checked : (rawFrame00Block5822.size==256)=true := by decide +kernel
theorem rawFrame00Block5822_boundary_checked : decide (rawFrame00Block5821[rawFrame00Block5821.size-1]!.singletonWord < rawFrame00Block5822[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5822_checked

theorem rawFrame00Block5823_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5823=true := by decide +kernel
theorem rawFrame00Block5823_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5823=true := adjacent_block_sound 0 (by decide) rawFrame00Block5823 rawFrame00Block5823_adjacent_checked
theorem rawFrame00Block5823_size_checked : (rawFrame00Block5823.size==256)=true := by decide +kernel
theorem rawFrame00Block5823_boundary_checked : decide (rawFrame00Block5822[rawFrame00Block5822.size-1]!.singletonWord < rawFrame00Block5823[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5823_checked

end TanukiP62.RawSyndromeCover.CertificateData
