import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part119
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part118
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3808_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3808=true := by decide +kernel
theorem rawFrame00Block3808_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3808=true := adjacent_block_sound 0 (by decide) rawFrame00Block3808 rawFrame00Block3808_adjacent_checked
theorem rawFrame00Block3808_size_checked : (rawFrame00Block3808.size==256)=true := by decide +kernel
theorem rawFrame00Block3808_boundary_checked : decide (rawFrame00Block3807[rawFrame00Block3807.size-1]!.singletonWord < rawFrame00Block3808[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3808_checked

theorem rawFrame00Block3809_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3809=true := by decide +kernel
theorem rawFrame00Block3809_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3809=true := adjacent_block_sound 0 (by decide) rawFrame00Block3809 rawFrame00Block3809_adjacent_checked
theorem rawFrame00Block3809_size_checked : (rawFrame00Block3809.size==256)=true := by decide +kernel
theorem rawFrame00Block3809_boundary_checked : decide (rawFrame00Block3808[rawFrame00Block3808.size-1]!.singletonWord < rawFrame00Block3809[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3809_checked

theorem rawFrame00Block3810_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3810=true := by decide +kernel
theorem rawFrame00Block3810_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3810=true := adjacent_block_sound 0 (by decide) rawFrame00Block3810 rawFrame00Block3810_adjacent_checked
theorem rawFrame00Block3810_size_checked : (rawFrame00Block3810.size==256)=true := by decide +kernel
theorem rawFrame00Block3810_boundary_checked : decide (rawFrame00Block3809[rawFrame00Block3809.size-1]!.singletonWord < rawFrame00Block3810[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3810_checked

theorem rawFrame00Block3811_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3811=true := by decide +kernel
theorem rawFrame00Block3811_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3811=true := adjacent_block_sound 0 (by decide) rawFrame00Block3811 rawFrame00Block3811_adjacent_checked
theorem rawFrame00Block3811_size_checked : (rawFrame00Block3811.size==256)=true := by decide +kernel
theorem rawFrame00Block3811_boundary_checked : decide (rawFrame00Block3810[rawFrame00Block3810.size-1]!.singletonWord < rawFrame00Block3811[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3811_checked

theorem rawFrame00Block3812_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3812=true := by decide +kernel
theorem rawFrame00Block3812_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3812=true := adjacent_block_sound 0 (by decide) rawFrame00Block3812 rawFrame00Block3812_adjacent_checked
theorem rawFrame00Block3812_size_checked : (rawFrame00Block3812.size==256)=true := by decide +kernel
theorem rawFrame00Block3812_boundary_checked : decide (rawFrame00Block3811[rawFrame00Block3811.size-1]!.singletonWord < rawFrame00Block3812[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3812_checked

theorem rawFrame00Block3813_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3813=true := by decide +kernel
theorem rawFrame00Block3813_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3813=true := adjacent_block_sound 0 (by decide) rawFrame00Block3813 rawFrame00Block3813_adjacent_checked
theorem rawFrame00Block3813_size_checked : (rawFrame00Block3813.size==256)=true := by decide +kernel
theorem rawFrame00Block3813_boundary_checked : decide (rawFrame00Block3812[rawFrame00Block3812.size-1]!.singletonWord < rawFrame00Block3813[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3813_checked

theorem rawFrame00Block3814_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3814=true := by decide +kernel
theorem rawFrame00Block3814_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3814=true := adjacent_block_sound 0 (by decide) rawFrame00Block3814 rawFrame00Block3814_adjacent_checked
theorem rawFrame00Block3814_size_checked : (rawFrame00Block3814.size==256)=true := by decide +kernel
theorem rawFrame00Block3814_boundary_checked : decide (rawFrame00Block3813[rawFrame00Block3813.size-1]!.singletonWord < rawFrame00Block3814[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3814_checked

theorem rawFrame00Block3815_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3815=true := by decide +kernel
theorem rawFrame00Block3815_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3815=true := adjacent_block_sound 0 (by decide) rawFrame00Block3815 rawFrame00Block3815_adjacent_checked
theorem rawFrame00Block3815_size_checked : (rawFrame00Block3815.size==256)=true := by decide +kernel
theorem rawFrame00Block3815_boundary_checked : decide (rawFrame00Block3814[rawFrame00Block3814.size-1]!.singletonWord < rawFrame00Block3815[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3815_checked

theorem rawFrame00Block3816_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3816=true := by decide +kernel
theorem rawFrame00Block3816_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3816=true := adjacent_block_sound 0 (by decide) rawFrame00Block3816 rawFrame00Block3816_adjacent_checked
theorem rawFrame00Block3816_size_checked : (rawFrame00Block3816.size==256)=true := by decide +kernel
theorem rawFrame00Block3816_boundary_checked : decide (rawFrame00Block3815[rawFrame00Block3815.size-1]!.singletonWord < rawFrame00Block3816[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3816_checked

theorem rawFrame00Block3817_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3817=true := by decide +kernel
theorem rawFrame00Block3817_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3817=true := adjacent_block_sound 0 (by decide) rawFrame00Block3817 rawFrame00Block3817_adjacent_checked
theorem rawFrame00Block3817_size_checked : (rawFrame00Block3817.size==256)=true := by decide +kernel
theorem rawFrame00Block3817_boundary_checked : decide (rawFrame00Block3816[rawFrame00Block3816.size-1]!.singletonWord < rawFrame00Block3817[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3817_checked

theorem rawFrame00Block3818_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3818=true := by decide +kernel
theorem rawFrame00Block3818_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3818=true := adjacent_block_sound 0 (by decide) rawFrame00Block3818 rawFrame00Block3818_adjacent_checked
theorem rawFrame00Block3818_size_checked : (rawFrame00Block3818.size==256)=true := by decide +kernel
theorem rawFrame00Block3818_boundary_checked : decide (rawFrame00Block3817[rawFrame00Block3817.size-1]!.singletonWord < rawFrame00Block3818[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3818_checked

theorem rawFrame00Block3819_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3819=true := by decide +kernel
theorem rawFrame00Block3819_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3819=true := adjacent_block_sound 0 (by decide) rawFrame00Block3819 rawFrame00Block3819_adjacent_checked
theorem rawFrame00Block3819_size_checked : (rawFrame00Block3819.size==256)=true := by decide +kernel
theorem rawFrame00Block3819_boundary_checked : decide (rawFrame00Block3818[rawFrame00Block3818.size-1]!.singletonWord < rawFrame00Block3819[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3819_checked

theorem rawFrame00Block3820_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3820=true := by decide +kernel
theorem rawFrame00Block3820_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3820=true := adjacent_block_sound 0 (by decide) rawFrame00Block3820 rawFrame00Block3820_adjacent_checked
theorem rawFrame00Block3820_size_checked : (rawFrame00Block3820.size==256)=true := by decide +kernel
theorem rawFrame00Block3820_boundary_checked : decide (rawFrame00Block3819[rawFrame00Block3819.size-1]!.singletonWord < rawFrame00Block3820[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3820_checked

theorem rawFrame00Block3821_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3821=true := by decide +kernel
theorem rawFrame00Block3821_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3821=true := adjacent_block_sound 0 (by decide) rawFrame00Block3821 rawFrame00Block3821_adjacent_checked
theorem rawFrame00Block3821_size_checked : (rawFrame00Block3821.size==256)=true := by decide +kernel
theorem rawFrame00Block3821_boundary_checked : decide (rawFrame00Block3820[rawFrame00Block3820.size-1]!.singletonWord < rawFrame00Block3821[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3821_checked

theorem rawFrame00Block3822_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3822=true := by decide +kernel
theorem rawFrame00Block3822_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3822=true := adjacent_block_sound 0 (by decide) rawFrame00Block3822 rawFrame00Block3822_adjacent_checked
theorem rawFrame00Block3822_size_checked : (rawFrame00Block3822.size==256)=true := by decide +kernel
theorem rawFrame00Block3822_boundary_checked : decide (rawFrame00Block3821[rawFrame00Block3821.size-1]!.singletonWord < rawFrame00Block3822[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3822_checked

theorem rawFrame00Block3823_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3823=true := by decide +kernel
theorem rawFrame00Block3823_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3823=true := adjacent_block_sound 0 (by decide) rawFrame00Block3823 rawFrame00Block3823_adjacent_checked
theorem rawFrame00Block3823_size_checked : (rawFrame00Block3823.size==256)=true := by decide +kernel
theorem rawFrame00Block3823_boundary_checked : decide (rawFrame00Block3822[rawFrame00Block3822.size-1]!.singletonWord < rawFrame00Block3823[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3823_checked

theorem rawFrame00Block3824_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3824=true := by decide +kernel
theorem rawFrame00Block3824_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3824=true := adjacent_block_sound 0 (by decide) rawFrame00Block3824 rawFrame00Block3824_adjacent_checked
theorem rawFrame00Block3824_size_checked : (rawFrame00Block3824.size==256)=true := by decide +kernel
theorem rawFrame00Block3824_boundary_checked : decide (rawFrame00Block3823[rawFrame00Block3823.size-1]!.singletonWord < rawFrame00Block3824[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3824_checked

theorem rawFrame00Block3825_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3825=true := by decide +kernel
theorem rawFrame00Block3825_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3825=true := adjacent_block_sound 0 (by decide) rawFrame00Block3825 rawFrame00Block3825_adjacent_checked
theorem rawFrame00Block3825_size_checked : (rawFrame00Block3825.size==256)=true := by decide +kernel
theorem rawFrame00Block3825_boundary_checked : decide (rawFrame00Block3824[rawFrame00Block3824.size-1]!.singletonWord < rawFrame00Block3825[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3825_checked

theorem rawFrame00Block3826_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3826=true := by decide +kernel
theorem rawFrame00Block3826_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3826=true := adjacent_block_sound 0 (by decide) rawFrame00Block3826 rawFrame00Block3826_adjacent_checked
theorem rawFrame00Block3826_size_checked : (rawFrame00Block3826.size==256)=true := by decide +kernel
theorem rawFrame00Block3826_boundary_checked : decide (rawFrame00Block3825[rawFrame00Block3825.size-1]!.singletonWord < rawFrame00Block3826[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3826_checked

theorem rawFrame00Block3827_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3827=true := by decide +kernel
theorem rawFrame00Block3827_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3827=true := adjacent_block_sound 0 (by decide) rawFrame00Block3827 rawFrame00Block3827_adjacent_checked
theorem rawFrame00Block3827_size_checked : (rawFrame00Block3827.size==256)=true := by decide +kernel
theorem rawFrame00Block3827_boundary_checked : decide (rawFrame00Block3826[rawFrame00Block3826.size-1]!.singletonWord < rawFrame00Block3827[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3827_checked

theorem rawFrame00Block3828_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3828=true := by decide +kernel
theorem rawFrame00Block3828_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3828=true := adjacent_block_sound 0 (by decide) rawFrame00Block3828 rawFrame00Block3828_adjacent_checked
theorem rawFrame00Block3828_size_checked : (rawFrame00Block3828.size==256)=true := by decide +kernel
theorem rawFrame00Block3828_boundary_checked : decide (rawFrame00Block3827[rawFrame00Block3827.size-1]!.singletonWord < rawFrame00Block3828[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3828_checked

theorem rawFrame00Block3829_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3829=true := by decide +kernel
theorem rawFrame00Block3829_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3829=true := adjacent_block_sound 0 (by decide) rawFrame00Block3829 rawFrame00Block3829_adjacent_checked
theorem rawFrame00Block3829_size_checked : (rawFrame00Block3829.size==256)=true := by decide +kernel
theorem rawFrame00Block3829_boundary_checked : decide (rawFrame00Block3828[rawFrame00Block3828.size-1]!.singletonWord < rawFrame00Block3829[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3829_checked

theorem rawFrame00Block3830_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3830=true := by decide +kernel
theorem rawFrame00Block3830_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3830=true := adjacent_block_sound 0 (by decide) rawFrame00Block3830 rawFrame00Block3830_adjacent_checked
theorem rawFrame00Block3830_size_checked : (rawFrame00Block3830.size==256)=true := by decide +kernel
theorem rawFrame00Block3830_boundary_checked : decide (rawFrame00Block3829[rawFrame00Block3829.size-1]!.singletonWord < rawFrame00Block3830[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3830_checked

theorem rawFrame00Block3831_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3831=true := by decide +kernel
theorem rawFrame00Block3831_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3831=true := adjacent_block_sound 0 (by decide) rawFrame00Block3831 rawFrame00Block3831_adjacent_checked
theorem rawFrame00Block3831_size_checked : (rawFrame00Block3831.size==256)=true := by decide +kernel
theorem rawFrame00Block3831_boundary_checked : decide (rawFrame00Block3830[rawFrame00Block3830.size-1]!.singletonWord < rawFrame00Block3831[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3831_checked

theorem rawFrame00Block3832_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3832=true := by decide +kernel
theorem rawFrame00Block3832_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3832=true := adjacent_block_sound 0 (by decide) rawFrame00Block3832 rawFrame00Block3832_adjacent_checked
theorem rawFrame00Block3832_size_checked : (rawFrame00Block3832.size==256)=true := by decide +kernel
theorem rawFrame00Block3832_boundary_checked : decide (rawFrame00Block3831[rawFrame00Block3831.size-1]!.singletonWord < rawFrame00Block3832[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3832_checked

theorem rawFrame00Block3833_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3833=true := by decide +kernel
theorem rawFrame00Block3833_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3833=true := adjacent_block_sound 0 (by decide) rawFrame00Block3833 rawFrame00Block3833_adjacent_checked
theorem rawFrame00Block3833_size_checked : (rawFrame00Block3833.size==256)=true := by decide +kernel
theorem rawFrame00Block3833_boundary_checked : decide (rawFrame00Block3832[rawFrame00Block3832.size-1]!.singletonWord < rawFrame00Block3833[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3833_checked

theorem rawFrame00Block3834_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3834=true := by decide +kernel
theorem rawFrame00Block3834_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3834=true := adjacent_block_sound 0 (by decide) rawFrame00Block3834 rawFrame00Block3834_adjacent_checked
theorem rawFrame00Block3834_size_checked : (rawFrame00Block3834.size==256)=true := by decide +kernel
theorem rawFrame00Block3834_boundary_checked : decide (rawFrame00Block3833[rawFrame00Block3833.size-1]!.singletonWord < rawFrame00Block3834[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3834_checked

theorem rawFrame00Block3835_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3835=true := by decide +kernel
theorem rawFrame00Block3835_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3835=true := adjacent_block_sound 0 (by decide) rawFrame00Block3835 rawFrame00Block3835_adjacent_checked
theorem rawFrame00Block3835_size_checked : (rawFrame00Block3835.size==256)=true := by decide +kernel
theorem rawFrame00Block3835_boundary_checked : decide (rawFrame00Block3834[rawFrame00Block3834.size-1]!.singletonWord < rawFrame00Block3835[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3835_checked

theorem rawFrame00Block3836_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3836=true := by decide +kernel
theorem rawFrame00Block3836_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3836=true := adjacent_block_sound 0 (by decide) rawFrame00Block3836 rawFrame00Block3836_adjacent_checked
theorem rawFrame00Block3836_size_checked : (rawFrame00Block3836.size==256)=true := by decide +kernel
theorem rawFrame00Block3836_boundary_checked : decide (rawFrame00Block3835[rawFrame00Block3835.size-1]!.singletonWord < rawFrame00Block3836[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3836_checked

theorem rawFrame00Block3837_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3837=true := by decide +kernel
theorem rawFrame00Block3837_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3837=true := adjacent_block_sound 0 (by decide) rawFrame00Block3837 rawFrame00Block3837_adjacent_checked
theorem rawFrame00Block3837_size_checked : (rawFrame00Block3837.size==256)=true := by decide +kernel
theorem rawFrame00Block3837_boundary_checked : decide (rawFrame00Block3836[rawFrame00Block3836.size-1]!.singletonWord < rawFrame00Block3837[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3837_checked

theorem rawFrame00Block3838_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3838=true := by decide +kernel
theorem rawFrame00Block3838_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3838=true := adjacent_block_sound 0 (by decide) rawFrame00Block3838 rawFrame00Block3838_adjacent_checked
theorem rawFrame00Block3838_size_checked : (rawFrame00Block3838.size==256)=true := by decide +kernel
theorem rawFrame00Block3838_boundary_checked : decide (rawFrame00Block3837[rawFrame00Block3837.size-1]!.singletonWord < rawFrame00Block3838[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3838_checked

theorem rawFrame00Block3839_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3839=true := by decide +kernel
theorem rawFrame00Block3839_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3839=true := adjacent_block_sound 0 (by decide) rawFrame00Block3839 rawFrame00Block3839_adjacent_checked
theorem rawFrame00Block3839_size_checked : (rawFrame00Block3839.size==256)=true := by decide +kernel
theorem rawFrame00Block3839_boundary_checked : decide (rawFrame00Block3838[rawFrame00Block3838.size-1]!.singletonWord < rawFrame00Block3839[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3839_checked

end TanukiP62.RawSyndromeCover.CertificateData
