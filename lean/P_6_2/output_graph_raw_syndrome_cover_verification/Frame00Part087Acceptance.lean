import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part087
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part086
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2784_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2784=true := by decide +kernel
theorem rawFrame00Block2784_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2784=true := adjacent_block_sound 0 (by decide) rawFrame00Block2784 rawFrame00Block2784_adjacent_checked
theorem rawFrame00Block2784_size_checked : (rawFrame00Block2784.size==256)=true := by decide +kernel
theorem rawFrame00Block2784_boundary_checked : decide (rawFrame00Block2783[rawFrame00Block2783.size-1]!.singletonWord < rawFrame00Block2784[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2784_checked

theorem rawFrame00Block2785_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2785=true := by decide +kernel
theorem rawFrame00Block2785_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2785=true := adjacent_block_sound 0 (by decide) rawFrame00Block2785 rawFrame00Block2785_adjacent_checked
theorem rawFrame00Block2785_size_checked : (rawFrame00Block2785.size==256)=true := by decide +kernel
theorem rawFrame00Block2785_boundary_checked : decide (rawFrame00Block2784[rawFrame00Block2784.size-1]!.singletonWord < rawFrame00Block2785[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2785_checked

theorem rawFrame00Block2786_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2786=true := by decide +kernel
theorem rawFrame00Block2786_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2786=true := adjacent_block_sound 0 (by decide) rawFrame00Block2786 rawFrame00Block2786_adjacent_checked
theorem rawFrame00Block2786_size_checked : (rawFrame00Block2786.size==256)=true := by decide +kernel
theorem rawFrame00Block2786_boundary_checked : decide (rawFrame00Block2785[rawFrame00Block2785.size-1]!.singletonWord < rawFrame00Block2786[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2786_checked

theorem rawFrame00Block2787_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2787=true := by decide +kernel
theorem rawFrame00Block2787_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2787=true := adjacent_block_sound 0 (by decide) rawFrame00Block2787 rawFrame00Block2787_adjacent_checked
theorem rawFrame00Block2787_size_checked : (rawFrame00Block2787.size==256)=true := by decide +kernel
theorem rawFrame00Block2787_boundary_checked : decide (rawFrame00Block2786[rawFrame00Block2786.size-1]!.singletonWord < rawFrame00Block2787[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2787_checked

theorem rawFrame00Block2788_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2788=true := by decide +kernel
theorem rawFrame00Block2788_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2788=true := adjacent_block_sound 0 (by decide) rawFrame00Block2788 rawFrame00Block2788_adjacent_checked
theorem rawFrame00Block2788_size_checked : (rawFrame00Block2788.size==256)=true := by decide +kernel
theorem rawFrame00Block2788_boundary_checked : decide (rawFrame00Block2787[rawFrame00Block2787.size-1]!.singletonWord < rawFrame00Block2788[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2788_checked

theorem rawFrame00Block2789_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2789=true := by decide +kernel
theorem rawFrame00Block2789_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2789=true := adjacent_block_sound 0 (by decide) rawFrame00Block2789 rawFrame00Block2789_adjacent_checked
theorem rawFrame00Block2789_size_checked : (rawFrame00Block2789.size==256)=true := by decide +kernel
theorem rawFrame00Block2789_boundary_checked : decide (rawFrame00Block2788[rawFrame00Block2788.size-1]!.singletonWord < rawFrame00Block2789[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2789_checked

theorem rawFrame00Block2790_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2790=true := by decide +kernel
theorem rawFrame00Block2790_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2790=true := adjacent_block_sound 0 (by decide) rawFrame00Block2790 rawFrame00Block2790_adjacent_checked
theorem rawFrame00Block2790_size_checked : (rawFrame00Block2790.size==256)=true := by decide +kernel
theorem rawFrame00Block2790_boundary_checked : decide (rawFrame00Block2789[rawFrame00Block2789.size-1]!.singletonWord < rawFrame00Block2790[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2790_checked

theorem rawFrame00Block2791_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2791=true := by decide +kernel
theorem rawFrame00Block2791_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2791=true := adjacent_block_sound 0 (by decide) rawFrame00Block2791 rawFrame00Block2791_adjacent_checked
theorem rawFrame00Block2791_size_checked : (rawFrame00Block2791.size==256)=true := by decide +kernel
theorem rawFrame00Block2791_boundary_checked : decide (rawFrame00Block2790[rawFrame00Block2790.size-1]!.singletonWord < rawFrame00Block2791[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2791_checked

theorem rawFrame00Block2792_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2792=true := by decide +kernel
theorem rawFrame00Block2792_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2792=true := adjacent_block_sound 0 (by decide) rawFrame00Block2792 rawFrame00Block2792_adjacent_checked
theorem rawFrame00Block2792_size_checked : (rawFrame00Block2792.size==256)=true := by decide +kernel
theorem rawFrame00Block2792_boundary_checked : decide (rawFrame00Block2791[rawFrame00Block2791.size-1]!.singletonWord < rawFrame00Block2792[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2792_checked

theorem rawFrame00Block2793_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2793=true := by decide +kernel
theorem rawFrame00Block2793_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2793=true := adjacent_block_sound 0 (by decide) rawFrame00Block2793 rawFrame00Block2793_adjacent_checked
theorem rawFrame00Block2793_size_checked : (rawFrame00Block2793.size==256)=true := by decide +kernel
theorem rawFrame00Block2793_boundary_checked : decide (rawFrame00Block2792[rawFrame00Block2792.size-1]!.singletonWord < rawFrame00Block2793[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2793_checked

theorem rawFrame00Block2794_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2794=true := by decide +kernel
theorem rawFrame00Block2794_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2794=true := adjacent_block_sound 0 (by decide) rawFrame00Block2794 rawFrame00Block2794_adjacent_checked
theorem rawFrame00Block2794_size_checked : (rawFrame00Block2794.size==256)=true := by decide +kernel
theorem rawFrame00Block2794_boundary_checked : decide (rawFrame00Block2793[rawFrame00Block2793.size-1]!.singletonWord < rawFrame00Block2794[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2794_checked

theorem rawFrame00Block2795_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2795=true := by decide +kernel
theorem rawFrame00Block2795_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2795=true := adjacent_block_sound 0 (by decide) rawFrame00Block2795 rawFrame00Block2795_adjacent_checked
theorem rawFrame00Block2795_size_checked : (rawFrame00Block2795.size==256)=true := by decide +kernel
theorem rawFrame00Block2795_boundary_checked : decide (rawFrame00Block2794[rawFrame00Block2794.size-1]!.singletonWord < rawFrame00Block2795[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2795_checked

theorem rawFrame00Block2796_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2796=true := by decide +kernel
theorem rawFrame00Block2796_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2796=true := adjacent_block_sound 0 (by decide) rawFrame00Block2796 rawFrame00Block2796_adjacent_checked
theorem rawFrame00Block2796_size_checked : (rawFrame00Block2796.size==256)=true := by decide +kernel
theorem rawFrame00Block2796_boundary_checked : decide (rawFrame00Block2795[rawFrame00Block2795.size-1]!.singletonWord < rawFrame00Block2796[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2796_checked

theorem rawFrame00Block2797_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2797=true := by decide +kernel
theorem rawFrame00Block2797_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2797=true := adjacent_block_sound 0 (by decide) rawFrame00Block2797 rawFrame00Block2797_adjacent_checked
theorem rawFrame00Block2797_size_checked : (rawFrame00Block2797.size==256)=true := by decide +kernel
theorem rawFrame00Block2797_boundary_checked : decide (rawFrame00Block2796[rawFrame00Block2796.size-1]!.singletonWord < rawFrame00Block2797[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2797_checked

theorem rawFrame00Block2798_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2798=true := by decide +kernel
theorem rawFrame00Block2798_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2798=true := adjacent_block_sound 0 (by decide) rawFrame00Block2798 rawFrame00Block2798_adjacent_checked
theorem rawFrame00Block2798_size_checked : (rawFrame00Block2798.size==256)=true := by decide +kernel
theorem rawFrame00Block2798_boundary_checked : decide (rawFrame00Block2797[rawFrame00Block2797.size-1]!.singletonWord < rawFrame00Block2798[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2798_checked

theorem rawFrame00Block2799_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2799=true := by decide +kernel
theorem rawFrame00Block2799_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2799=true := adjacent_block_sound 0 (by decide) rawFrame00Block2799 rawFrame00Block2799_adjacent_checked
theorem rawFrame00Block2799_size_checked : (rawFrame00Block2799.size==256)=true := by decide +kernel
theorem rawFrame00Block2799_boundary_checked : decide (rawFrame00Block2798[rawFrame00Block2798.size-1]!.singletonWord < rawFrame00Block2799[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2799_checked

theorem rawFrame00Block2800_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2800=true := by decide +kernel
theorem rawFrame00Block2800_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2800=true := adjacent_block_sound 0 (by decide) rawFrame00Block2800 rawFrame00Block2800_adjacent_checked
theorem rawFrame00Block2800_size_checked : (rawFrame00Block2800.size==256)=true := by decide +kernel
theorem rawFrame00Block2800_boundary_checked : decide (rawFrame00Block2799[rawFrame00Block2799.size-1]!.singletonWord < rawFrame00Block2800[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2800_checked

theorem rawFrame00Block2801_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2801=true := by decide +kernel
theorem rawFrame00Block2801_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2801=true := adjacent_block_sound 0 (by decide) rawFrame00Block2801 rawFrame00Block2801_adjacent_checked
theorem rawFrame00Block2801_size_checked : (rawFrame00Block2801.size==256)=true := by decide +kernel
theorem rawFrame00Block2801_boundary_checked : decide (rawFrame00Block2800[rawFrame00Block2800.size-1]!.singletonWord < rawFrame00Block2801[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2801_checked

theorem rawFrame00Block2802_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2802=true := by decide +kernel
theorem rawFrame00Block2802_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2802=true := adjacent_block_sound 0 (by decide) rawFrame00Block2802 rawFrame00Block2802_adjacent_checked
theorem rawFrame00Block2802_size_checked : (rawFrame00Block2802.size==256)=true := by decide +kernel
theorem rawFrame00Block2802_boundary_checked : decide (rawFrame00Block2801[rawFrame00Block2801.size-1]!.singletonWord < rawFrame00Block2802[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2802_checked

theorem rawFrame00Block2803_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2803=true := by decide +kernel
theorem rawFrame00Block2803_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2803=true := adjacent_block_sound 0 (by decide) rawFrame00Block2803 rawFrame00Block2803_adjacent_checked
theorem rawFrame00Block2803_size_checked : (rawFrame00Block2803.size==256)=true := by decide +kernel
theorem rawFrame00Block2803_boundary_checked : decide (rawFrame00Block2802[rawFrame00Block2802.size-1]!.singletonWord < rawFrame00Block2803[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2803_checked

theorem rawFrame00Block2804_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2804=true := by decide +kernel
theorem rawFrame00Block2804_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2804=true := adjacent_block_sound 0 (by decide) rawFrame00Block2804 rawFrame00Block2804_adjacent_checked
theorem rawFrame00Block2804_size_checked : (rawFrame00Block2804.size==256)=true := by decide +kernel
theorem rawFrame00Block2804_boundary_checked : decide (rawFrame00Block2803[rawFrame00Block2803.size-1]!.singletonWord < rawFrame00Block2804[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2804_checked

theorem rawFrame00Block2805_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2805=true := by decide +kernel
theorem rawFrame00Block2805_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2805=true := adjacent_block_sound 0 (by decide) rawFrame00Block2805 rawFrame00Block2805_adjacent_checked
theorem rawFrame00Block2805_size_checked : (rawFrame00Block2805.size==256)=true := by decide +kernel
theorem rawFrame00Block2805_boundary_checked : decide (rawFrame00Block2804[rawFrame00Block2804.size-1]!.singletonWord < rawFrame00Block2805[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2805_checked

theorem rawFrame00Block2806_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2806=true := by decide +kernel
theorem rawFrame00Block2806_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2806=true := adjacent_block_sound 0 (by decide) rawFrame00Block2806 rawFrame00Block2806_adjacent_checked
theorem rawFrame00Block2806_size_checked : (rawFrame00Block2806.size==256)=true := by decide +kernel
theorem rawFrame00Block2806_boundary_checked : decide (rawFrame00Block2805[rawFrame00Block2805.size-1]!.singletonWord < rawFrame00Block2806[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2806_checked

theorem rawFrame00Block2807_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2807=true := by decide +kernel
theorem rawFrame00Block2807_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2807=true := adjacent_block_sound 0 (by decide) rawFrame00Block2807 rawFrame00Block2807_adjacent_checked
theorem rawFrame00Block2807_size_checked : (rawFrame00Block2807.size==256)=true := by decide +kernel
theorem rawFrame00Block2807_boundary_checked : decide (rawFrame00Block2806[rawFrame00Block2806.size-1]!.singletonWord < rawFrame00Block2807[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2807_checked

theorem rawFrame00Block2808_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2808=true := by decide +kernel
theorem rawFrame00Block2808_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2808=true := adjacent_block_sound 0 (by decide) rawFrame00Block2808 rawFrame00Block2808_adjacent_checked
theorem rawFrame00Block2808_size_checked : (rawFrame00Block2808.size==256)=true := by decide +kernel
theorem rawFrame00Block2808_boundary_checked : decide (rawFrame00Block2807[rawFrame00Block2807.size-1]!.singletonWord < rawFrame00Block2808[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2808_checked

theorem rawFrame00Block2809_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2809=true := by decide +kernel
theorem rawFrame00Block2809_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2809=true := adjacent_block_sound 0 (by decide) rawFrame00Block2809 rawFrame00Block2809_adjacent_checked
theorem rawFrame00Block2809_size_checked : (rawFrame00Block2809.size==256)=true := by decide +kernel
theorem rawFrame00Block2809_boundary_checked : decide (rawFrame00Block2808[rawFrame00Block2808.size-1]!.singletonWord < rawFrame00Block2809[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2809_checked

theorem rawFrame00Block2810_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2810=true := by decide +kernel
theorem rawFrame00Block2810_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2810=true := adjacent_block_sound 0 (by decide) rawFrame00Block2810 rawFrame00Block2810_adjacent_checked
theorem rawFrame00Block2810_size_checked : (rawFrame00Block2810.size==256)=true := by decide +kernel
theorem rawFrame00Block2810_boundary_checked : decide (rawFrame00Block2809[rawFrame00Block2809.size-1]!.singletonWord < rawFrame00Block2810[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2810_checked

theorem rawFrame00Block2811_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2811=true := by decide +kernel
theorem rawFrame00Block2811_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2811=true := adjacent_block_sound 0 (by decide) rawFrame00Block2811 rawFrame00Block2811_adjacent_checked
theorem rawFrame00Block2811_size_checked : (rawFrame00Block2811.size==256)=true := by decide +kernel
theorem rawFrame00Block2811_boundary_checked : decide (rawFrame00Block2810[rawFrame00Block2810.size-1]!.singletonWord < rawFrame00Block2811[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2811_checked

theorem rawFrame00Block2812_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2812=true := by decide +kernel
theorem rawFrame00Block2812_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2812=true := adjacent_block_sound 0 (by decide) rawFrame00Block2812 rawFrame00Block2812_adjacent_checked
theorem rawFrame00Block2812_size_checked : (rawFrame00Block2812.size==256)=true := by decide +kernel
theorem rawFrame00Block2812_boundary_checked : decide (rawFrame00Block2811[rawFrame00Block2811.size-1]!.singletonWord < rawFrame00Block2812[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2812_checked

theorem rawFrame00Block2813_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2813=true := by decide +kernel
theorem rawFrame00Block2813_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2813=true := adjacent_block_sound 0 (by decide) rawFrame00Block2813 rawFrame00Block2813_adjacent_checked
theorem rawFrame00Block2813_size_checked : (rawFrame00Block2813.size==256)=true := by decide +kernel
theorem rawFrame00Block2813_boundary_checked : decide (rawFrame00Block2812[rawFrame00Block2812.size-1]!.singletonWord < rawFrame00Block2813[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2813_checked

theorem rawFrame00Block2814_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2814=true := by decide +kernel
theorem rawFrame00Block2814_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2814=true := adjacent_block_sound 0 (by decide) rawFrame00Block2814 rawFrame00Block2814_adjacent_checked
theorem rawFrame00Block2814_size_checked : (rawFrame00Block2814.size==256)=true := by decide +kernel
theorem rawFrame00Block2814_boundary_checked : decide (rawFrame00Block2813[rawFrame00Block2813.size-1]!.singletonWord < rawFrame00Block2814[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2814_checked

theorem rawFrame00Block2815_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2815=true := by decide +kernel
theorem rawFrame00Block2815_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2815=true := adjacent_block_sound 0 (by decide) rawFrame00Block2815 rawFrame00Block2815_adjacent_checked
theorem rawFrame00Block2815_size_checked : (rawFrame00Block2815.size==256)=true := by decide +kernel
theorem rawFrame00Block2815_boundary_checked : decide (rawFrame00Block2814[rawFrame00Block2814.size-1]!.singletonWord < rawFrame00Block2815[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2815_checked

end TanukiP62.RawSyndromeCover.CertificateData
