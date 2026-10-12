import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part088
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part087
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2816_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2816=true := by decide +kernel
theorem rawFrame00Block2816_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2816=true := adjacent_block_sound 0 (by decide) rawFrame00Block2816 rawFrame00Block2816_adjacent_checked
theorem rawFrame00Block2816_size_checked : (rawFrame00Block2816.size==256)=true := by decide +kernel
theorem rawFrame00Block2816_boundary_checked : decide (rawFrame00Block2815[rawFrame00Block2815.size-1]!.singletonWord < rawFrame00Block2816[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2816_checked

theorem rawFrame00Block2817_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2817=true := by decide +kernel
theorem rawFrame00Block2817_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2817=true := adjacent_block_sound 0 (by decide) rawFrame00Block2817 rawFrame00Block2817_adjacent_checked
theorem rawFrame00Block2817_size_checked : (rawFrame00Block2817.size==256)=true := by decide +kernel
theorem rawFrame00Block2817_boundary_checked : decide (rawFrame00Block2816[rawFrame00Block2816.size-1]!.singletonWord < rawFrame00Block2817[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2817_checked

theorem rawFrame00Block2818_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2818=true := by decide +kernel
theorem rawFrame00Block2818_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2818=true := adjacent_block_sound 0 (by decide) rawFrame00Block2818 rawFrame00Block2818_adjacent_checked
theorem rawFrame00Block2818_size_checked : (rawFrame00Block2818.size==256)=true := by decide +kernel
theorem rawFrame00Block2818_boundary_checked : decide (rawFrame00Block2817[rawFrame00Block2817.size-1]!.singletonWord < rawFrame00Block2818[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2818_checked

theorem rawFrame00Block2819_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2819=true := by decide +kernel
theorem rawFrame00Block2819_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2819=true := adjacent_block_sound 0 (by decide) rawFrame00Block2819 rawFrame00Block2819_adjacent_checked
theorem rawFrame00Block2819_size_checked : (rawFrame00Block2819.size==256)=true := by decide +kernel
theorem rawFrame00Block2819_boundary_checked : decide (rawFrame00Block2818[rawFrame00Block2818.size-1]!.singletonWord < rawFrame00Block2819[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2819_checked

theorem rawFrame00Block2820_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2820=true := by decide +kernel
theorem rawFrame00Block2820_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2820=true := adjacent_block_sound 0 (by decide) rawFrame00Block2820 rawFrame00Block2820_adjacent_checked
theorem rawFrame00Block2820_size_checked : (rawFrame00Block2820.size==256)=true := by decide +kernel
theorem rawFrame00Block2820_boundary_checked : decide (rawFrame00Block2819[rawFrame00Block2819.size-1]!.singletonWord < rawFrame00Block2820[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2820_checked

theorem rawFrame00Block2821_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2821=true := by decide +kernel
theorem rawFrame00Block2821_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2821=true := adjacent_block_sound 0 (by decide) rawFrame00Block2821 rawFrame00Block2821_adjacent_checked
theorem rawFrame00Block2821_size_checked : (rawFrame00Block2821.size==256)=true := by decide +kernel
theorem rawFrame00Block2821_boundary_checked : decide (rawFrame00Block2820[rawFrame00Block2820.size-1]!.singletonWord < rawFrame00Block2821[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2821_checked

theorem rawFrame00Block2822_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2822=true := by decide +kernel
theorem rawFrame00Block2822_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2822=true := adjacent_block_sound 0 (by decide) rawFrame00Block2822 rawFrame00Block2822_adjacent_checked
theorem rawFrame00Block2822_size_checked : (rawFrame00Block2822.size==256)=true := by decide +kernel
theorem rawFrame00Block2822_boundary_checked : decide (rawFrame00Block2821[rawFrame00Block2821.size-1]!.singletonWord < rawFrame00Block2822[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2822_checked

theorem rawFrame00Block2823_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2823=true := by decide +kernel
theorem rawFrame00Block2823_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2823=true := adjacent_block_sound 0 (by decide) rawFrame00Block2823 rawFrame00Block2823_adjacent_checked
theorem rawFrame00Block2823_size_checked : (rawFrame00Block2823.size==256)=true := by decide +kernel
theorem rawFrame00Block2823_boundary_checked : decide (rawFrame00Block2822[rawFrame00Block2822.size-1]!.singletonWord < rawFrame00Block2823[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2823_checked

theorem rawFrame00Block2824_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2824=true := by decide +kernel
theorem rawFrame00Block2824_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2824=true := adjacent_block_sound 0 (by decide) rawFrame00Block2824 rawFrame00Block2824_adjacent_checked
theorem rawFrame00Block2824_size_checked : (rawFrame00Block2824.size==256)=true := by decide +kernel
theorem rawFrame00Block2824_boundary_checked : decide (rawFrame00Block2823[rawFrame00Block2823.size-1]!.singletonWord < rawFrame00Block2824[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2824_checked

theorem rawFrame00Block2825_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2825=true := by decide +kernel
theorem rawFrame00Block2825_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2825=true := adjacent_block_sound 0 (by decide) rawFrame00Block2825 rawFrame00Block2825_adjacent_checked
theorem rawFrame00Block2825_size_checked : (rawFrame00Block2825.size==256)=true := by decide +kernel
theorem rawFrame00Block2825_boundary_checked : decide (rawFrame00Block2824[rawFrame00Block2824.size-1]!.singletonWord < rawFrame00Block2825[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2825_checked

theorem rawFrame00Block2826_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2826=true := by decide +kernel
theorem rawFrame00Block2826_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2826=true := adjacent_block_sound 0 (by decide) rawFrame00Block2826 rawFrame00Block2826_adjacent_checked
theorem rawFrame00Block2826_size_checked : (rawFrame00Block2826.size==256)=true := by decide +kernel
theorem rawFrame00Block2826_boundary_checked : decide (rawFrame00Block2825[rawFrame00Block2825.size-1]!.singletonWord < rawFrame00Block2826[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2826_checked

theorem rawFrame00Block2827_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2827=true := by decide +kernel
theorem rawFrame00Block2827_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2827=true := adjacent_block_sound 0 (by decide) rawFrame00Block2827 rawFrame00Block2827_adjacent_checked
theorem rawFrame00Block2827_size_checked : (rawFrame00Block2827.size==256)=true := by decide +kernel
theorem rawFrame00Block2827_boundary_checked : decide (rawFrame00Block2826[rawFrame00Block2826.size-1]!.singletonWord < rawFrame00Block2827[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2827_checked

theorem rawFrame00Block2828_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2828=true := by decide +kernel
theorem rawFrame00Block2828_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2828=true := adjacent_block_sound 0 (by decide) rawFrame00Block2828 rawFrame00Block2828_adjacent_checked
theorem rawFrame00Block2828_size_checked : (rawFrame00Block2828.size==256)=true := by decide +kernel
theorem rawFrame00Block2828_boundary_checked : decide (rawFrame00Block2827[rawFrame00Block2827.size-1]!.singletonWord < rawFrame00Block2828[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2828_checked

theorem rawFrame00Block2829_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2829=true := by decide +kernel
theorem rawFrame00Block2829_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2829=true := adjacent_block_sound 0 (by decide) rawFrame00Block2829 rawFrame00Block2829_adjacent_checked
theorem rawFrame00Block2829_size_checked : (rawFrame00Block2829.size==256)=true := by decide +kernel
theorem rawFrame00Block2829_boundary_checked : decide (rawFrame00Block2828[rawFrame00Block2828.size-1]!.singletonWord < rawFrame00Block2829[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2829_checked

theorem rawFrame00Block2830_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2830=true := by decide +kernel
theorem rawFrame00Block2830_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2830=true := adjacent_block_sound 0 (by decide) rawFrame00Block2830 rawFrame00Block2830_adjacent_checked
theorem rawFrame00Block2830_size_checked : (rawFrame00Block2830.size==256)=true := by decide +kernel
theorem rawFrame00Block2830_boundary_checked : decide (rawFrame00Block2829[rawFrame00Block2829.size-1]!.singletonWord < rawFrame00Block2830[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2830_checked

theorem rawFrame00Block2831_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2831=true := by decide +kernel
theorem rawFrame00Block2831_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2831=true := adjacent_block_sound 0 (by decide) rawFrame00Block2831 rawFrame00Block2831_adjacent_checked
theorem rawFrame00Block2831_size_checked : (rawFrame00Block2831.size==256)=true := by decide +kernel
theorem rawFrame00Block2831_boundary_checked : decide (rawFrame00Block2830[rawFrame00Block2830.size-1]!.singletonWord < rawFrame00Block2831[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2831_checked

theorem rawFrame00Block2832_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2832=true := by decide +kernel
theorem rawFrame00Block2832_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2832=true := adjacent_block_sound 0 (by decide) rawFrame00Block2832 rawFrame00Block2832_adjacent_checked
theorem rawFrame00Block2832_size_checked : (rawFrame00Block2832.size==256)=true := by decide +kernel
theorem rawFrame00Block2832_boundary_checked : decide (rawFrame00Block2831[rawFrame00Block2831.size-1]!.singletonWord < rawFrame00Block2832[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2832_checked

theorem rawFrame00Block2833_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2833=true := by decide +kernel
theorem rawFrame00Block2833_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2833=true := adjacent_block_sound 0 (by decide) rawFrame00Block2833 rawFrame00Block2833_adjacent_checked
theorem rawFrame00Block2833_size_checked : (rawFrame00Block2833.size==256)=true := by decide +kernel
theorem rawFrame00Block2833_boundary_checked : decide (rawFrame00Block2832[rawFrame00Block2832.size-1]!.singletonWord < rawFrame00Block2833[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2833_checked

theorem rawFrame00Block2834_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2834=true := by decide +kernel
theorem rawFrame00Block2834_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2834=true := adjacent_block_sound 0 (by decide) rawFrame00Block2834 rawFrame00Block2834_adjacent_checked
theorem rawFrame00Block2834_size_checked : (rawFrame00Block2834.size==256)=true := by decide +kernel
theorem rawFrame00Block2834_boundary_checked : decide (rawFrame00Block2833[rawFrame00Block2833.size-1]!.singletonWord < rawFrame00Block2834[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2834_checked

theorem rawFrame00Block2835_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2835=true := by decide +kernel
theorem rawFrame00Block2835_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2835=true := adjacent_block_sound 0 (by decide) rawFrame00Block2835 rawFrame00Block2835_adjacent_checked
theorem rawFrame00Block2835_size_checked : (rawFrame00Block2835.size==256)=true := by decide +kernel
theorem rawFrame00Block2835_boundary_checked : decide (rawFrame00Block2834[rawFrame00Block2834.size-1]!.singletonWord < rawFrame00Block2835[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2835_checked

theorem rawFrame00Block2836_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2836=true := by decide +kernel
theorem rawFrame00Block2836_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2836=true := adjacent_block_sound 0 (by decide) rawFrame00Block2836 rawFrame00Block2836_adjacent_checked
theorem rawFrame00Block2836_size_checked : (rawFrame00Block2836.size==256)=true := by decide +kernel
theorem rawFrame00Block2836_boundary_checked : decide (rawFrame00Block2835[rawFrame00Block2835.size-1]!.singletonWord < rawFrame00Block2836[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2836_checked

theorem rawFrame00Block2837_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2837=true := by decide +kernel
theorem rawFrame00Block2837_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2837=true := adjacent_block_sound 0 (by decide) rawFrame00Block2837 rawFrame00Block2837_adjacent_checked
theorem rawFrame00Block2837_size_checked : (rawFrame00Block2837.size==256)=true := by decide +kernel
theorem rawFrame00Block2837_boundary_checked : decide (rawFrame00Block2836[rawFrame00Block2836.size-1]!.singletonWord < rawFrame00Block2837[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2837_checked

theorem rawFrame00Block2838_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2838=true := by decide +kernel
theorem rawFrame00Block2838_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2838=true := adjacent_block_sound 0 (by decide) rawFrame00Block2838 rawFrame00Block2838_adjacent_checked
theorem rawFrame00Block2838_size_checked : (rawFrame00Block2838.size==256)=true := by decide +kernel
theorem rawFrame00Block2838_boundary_checked : decide (rawFrame00Block2837[rawFrame00Block2837.size-1]!.singletonWord < rawFrame00Block2838[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2838_checked

theorem rawFrame00Block2839_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2839=true := by decide +kernel
theorem rawFrame00Block2839_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2839=true := adjacent_block_sound 0 (by decide) rawFrame00Block2839 rawFrame00Block2839_adjacent_checked
theorem rawFrame00Block2839_size_checked : (rawFrame00Block2839.size==256)=true := by decide +kernel
theorem rawFrame00Block2839_boundary_checked : decide (rawFrame00Block2838[rawFrame00Block2838.size-1]!.singletonWord < rawFrame00Block2839[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2839_checked

theorem rawFrame00Block2840_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2840=true := by decide +kernel
theorem rawFrame00Block2840_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2840=true := adjacent_block_sound 0 (by decide) rawFrame00Block2840 rawFrame00Block2840_adjacent_checked
theorem rawFrame00Block2840_size_checked : (rawFrame00Block2840.size==256)=true := by decide +kernel
theorem rawFrame00Block2840_boundary_checked : decide (rawFrame00Block2839[rawFrame00Block2839.size-1]!.singletonWord < rawFrame00Block2840[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2840_checked

theorem rawFrame00Block2841_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2841=true := by decide +kernel
theorem rawFrame00Block2841_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2841=true := adjacent_block_sound 0 (by decide) rawFrame00Block2841 rawFrame00Block2841_adjacent_checked
theorem rawFrame00Block2841_size_checked : (rawFrame00Block2841.size==256)=true := by decide +kernel
theorem rawFrame00Block2841_boundary_checked : decide (rawFrame00Block2840[rawFrame00Block2840.size-1]!.singletonWord < rawFrame00Block2841[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2841_checked

theorem rawFrame00Block2842_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2842=true := by decide +kernel
theorem rawFrame00Block2842_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2842=true := adjacent_block_sound 0 (by decide) rawFrame00Block2842 rawFrame00Block2842_adjacent_checked
theorem rawFrame00Block2842_size_checked : (rawFrame00Block2842.size==256)=true := by decide +kernel
theorem rawFrame00Block2842_boundary_checked : decide (rawFrame00Block2841[rawFrame00Block2841.size-1]!.singletonWord < rawFrame00Block2842[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2842_checked

theorem rawFrame00Block2843_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2843=true := by decide +kernel
theorem rawFrame00Block2843_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2843=true := adjacent_block_sound 0 (by decide) rawFrame00Block2843 rawFrame00Block2843_adjacent_checked
theorem rawFrame00Block2843_size_checked : (rawFrame00Block2843.size==256)=true := by decide +kernel
theorem rawFrame00Block2843_boundary_checked : decide (rawFrame00Block2842[rawFrame00Block2842.size-1]!.singletonWord < rawFrame00Block2843[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2843_checked

theorem rawFrame00Block2844_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2844=true := by decide +kernel
theorem rawFrame00Block2844_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2844=true := adjacent_block_sound 0 (by decide) rawFrame00Block2844 rawFrame00Block2844_adjacent_checked
theorem rawFrame00Block2844_size_checked : (rawFrame00Block2844.size==256)=true := by decide +kernel
theorem rawFrame00Block2844_boundary_checked : decide (rawFrame00Block2843[rawFrame00Block2843.size-1]!.singletonWord < rawFrame00Block2844[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2844_checked

theorem rawFrame00Block2845_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2845=true := by decide +kernel
theorem rawFrame00Block2845_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2845=true := adjacent_block_sound 0 (by decide) rawFrame00Block2845 rawFrame00Block2845_adjacent_checked
theorem rawFrame00Block2845_size_checked : (rawFrame00Block2845.size==256)=true := by decide +kernel
theorem rawFrame00Block2845_boundary_checked : decide (rawFrame00Block2844[rawFrame00Block2844.size-1]!.singletonWord < rawFrame00Block2845[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2845_checked

theorem rawFrame00Block2846_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2846=true := by decide +kernel
theorem rawFrame00Block2846_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2846=true := adjacent_block_sound 0 (by decide) rawFrame00Block2846 rawFrame00Block2846_adjacent_checked
theorem rawFrame00Block2846_size_checked : (rawFrame00Block2846.size==256)=true := by decide +kernel
theorem rawFrame00Block2846_boundary_checked : decide (rawFrame00Block2845[rawFrame00Block2845.size-1]!.singletonWord < rawFrame00Block2846[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2846_checked

theorem rawFrame00Block2847_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2847=true := by decide +kernel
theorem rawFrame00Block2847_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2847=true := adjacent_block_sound 0 (by decide) rawFrame00Block2847 rawFrame00Block2847_adjacent_checked
theorem rawFrame00Block2847_size_checked : (rawFrame00Block2847.size==256)=true := by decide +kernel
theorem rawFrame00Block2847_boundary_checked : decide (rawFrame00Block2846[rawFrame00Block2846.size-1]!.singletonWord < rawFrame00Block2847[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2847_checked

end TanukiP62.RawSyndromeCover.CertificateData
