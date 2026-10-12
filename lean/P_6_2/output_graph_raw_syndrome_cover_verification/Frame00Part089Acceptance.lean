import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part089
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part088
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2848_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2848=true := by decide +kernel
theorem rawFrame00Block2848_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2848=true := adjacent_block_sound 0 (by decide) rawFrame00Block2848 rawFrame00Block2848_adjacent_checked
theorem rawFrame00Block2848_size_checked : (rawFrame00Block2848.size==256)=true := by decide +kernel
theorem rawFrame00Block2848_boundary_checked : decide (rawFrame00Block2847[rawFrame00Block2847.size-1]!.singletonWord < rawFrame00Block2848[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2848_checked

theorem rawFrame00Block2849_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2849=true := by decide +kernel
theorem rawFrame00Block2849_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2849=true := adjacent_block_sound 0 (by decide) rawFrame00Block2849 rawFrame00Block2849_adjacent_checked
theorem rawFrame00Block2849_size_checked : (rawFrame00Block2849.size==256)=true := by decide +kernel
theorem rawFrame00Block2849_boundary_checked : decide (rawFrame00Block2848[rawFrame00Block2848.size-1]!.singletonWord < rawFrame00Block2849[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2849_checked

theorem rawFrame00Block2850_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2850=true := by decide +kernel
theorem rawFrame00Block2850_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2850=true := adjacent_block_sound 0 (by decide) rawFrame00Block2850 rawFrame00Block2850_adjacent_checked
theorem rawFrame00Block2850_size_checked : (rawFrame00Block2850.size==256)=true := by decide +kernel
theorem rawFrame00Block2850_boundary_checked : decide (rawFrame00Block2849[rawFrame00Block2849.size-1]!.singletonWord < rawFrame00Block2850[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2850_checked

theorem rawFrame00Block2851_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2851=true := by decide +kernel
theorem rawFrame00Block2851_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2851=true := adjacent_block_sound 0 (by decide) rawFrame00Block2851 rawFrame00Block2851_adjacent_checked
theorem rawFrame00Block2851_size_checked : (rawFrame00Block2851.size==256)=true := by decide +kernel
theorem rawFrame00Block2851_boundary_checked : decide (rawFrame00Block2850[rawFrame00Block2850.size-1]!.singletonWord < rawFrame00Block2851[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2851_checked

theorem rawFrame00Block2852_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2852=true := by decide +kernel
theorem rawFrame00Block2852_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2852=true := adjacent_block_sound 0 (by decide) rawFrame00Block2852 rawFrame00Block2852_adjacent_checked
theorem rawFrame00Block2852_size_checked : (rawFrame00Block2852.size==256)=true := by decide +kernel
theorem rawFrame00Block2852_boundary_checked : decide (rawFrame00Block2851[rawFrame00Block2851.size-1]!.singletonWord < rawFrame00Block2852[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2852_checked

theorem rawFrame00Block2853_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2853=true := by decide +kernel
theorem rawFrame00Block2853_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2853=true := adjacent_block_sound 0 (by decide) rawFrame00Block2853 rawFrame00Block2853_adjacent_checked
theorem rawFrame00Block2853_size_checked : (rawFrame00Block2853.size==256)=true := by decide +kernel
theorem rawFrame00Block2853_boundary_checked : decide (rawFrame00Block2852[rawFrame00Block2852.size-1]!.singletonWord < rawFrame00Block2853[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2853_checked

theorem rawFrame00Block2854_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2854=true := by decide +kernel
theorem rawFrame00Block2854_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2854=true := adjacent_block_sound 0 (by decide) rawFrame00Block2854 rawFrame00Block2854_adjacent_checked
theorem rawFrame00Block2854_size_checked : (rawFrame00Block2854.size==256)=true := by decide +kernel
theorem rawFrame00Block2854_boundary_checked : decide (rawFrame00Block2853[rawFrame00Block2853.size-1]!.singletonWord < rawFrame00Block2854[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2854_checked

theorem rawFrame00Block2855_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2855=true := by decide +kernel
theorem rawFrame00Block2855_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2855=true := adjacent_block_sound 0 (by decide) rawFrame00Block2855 rawFrame00Block2855_adjacent_checked
theorem rawFrame00Block2855_size_checked : (rawFrame00Block2855.size==256)=true := by decide +kernel
theorem rawFrame00Block2855_boundary_checked : decide (rawFrame00Block2854[rawFrame00Block2854.size-1]!.singletonWord < rawFrame00Block2855[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2855_checked

theorem rawFrame00Block2856_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2856=true := by decide +kernel
theorem rawFrame00Block2856_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2856=true := adjacent_block_sound 0 (by decide) rawFrame00Block2856 rawFrame00Block2856_adjacent_checked
theorem rawFrame00Block2856_size_checked : (rawFrame00Block2856.size==256)=true := by decide +kernel
theorem rawFrame00Block2856_boundary_checked : decide (rawFrame00Block2855[rawFrame00Block2855.size-1]!.singletonWord < rawFrame00Block2856[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2856_checked

theorem rawFrame00Block2857_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2857=true := by decide +kernel
theorem rawFrame00Block2857_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2857=true := adjacent_block_sound 0 (by decide) rawFrame00Block2857 rawFrame00Block2857_adjacent_checked
theorem rawFrame00Block2857_size_checked : (rawFrame00Block2857.size==256)=true := by decide +kernel
theorem rawFrame00Block2857_boundary_checked : decide (rawFrame00Block2856[rawFrame00Block2856.size-1]!.singletonWord < rawFrame00Block2857[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2857_checked

theorem rawFrame00Block2858_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2858=true := by decide +kernel
theorem rawFrame00Block2858_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2858=true := adjacent_block_sound 0 (by decide) rawFrame00Block2858 rawFrame00Block2858_adjacent_checked
theorem rawFrame00Block2858_size_checked : (rawFrame00Block2858.size==256)=true := by decide +kernel
theorem rawFrame00Block2858_boundary_checked : decide (rawFrame00Block2857[rawFrame00Block2857.size-1]!.singletonWord < rawFrame00Block2858[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2858_checked

theorem rawFrame00Block2859_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2859=true := by decide +kernel
theorem rawFrame00Block2859_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2859=true := adjacent_block_sound 0 (by decide) rawFrame00Block2859 rawFrame00Block2859_adjacent_checked
theorem rawFrame00Block2859_size_checked : (rawFrame00Block2859.size==256)=true := by decide +kernel
theorem rawFrame00Block2859_boundary_checked : decide (rawFrame00Block2858[rawFrame00Block2858.size-1]!.singletonWord < rawFrame00Block2859[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2859_checked

theorem rawFrame00Block2860_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2860=true := by decide +kernel
theorem rawFrame00Block2860_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2860=true := adjacent_block_sound 0 (by decide) rawFrame00Block2860 rawFrame00Block2860_adjacent_checked
theorem rawFrame00Block2860_size_checked : (rawFrame00Block2860.size==256)=true := by decide +kernel
theorem rawFrame00Block2860_boundary_checked : decide (rawFrame00Block2859[rawFrame00Block2859.size-1]!.singletonWord < rawFrame00Block2860[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2860_checked

theorem rawFrame00Block2861_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2861=true := by decide +kernel
theorem rawFrame00Block2861_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2861=true := adjacent_block_sound 0 (by decide) rawFrame00Block2861 rawFrame00Block2861_adjacent_checked
theorem rawFrame00Block2861_size_checked : (rawFrame00Block2861.size==256)=true := by decide +kernel
theorem rawFrame00Block2861_boundary_checked : decide (rawFrame00Block2860[rawFrame00Block2860.size-1]!.singletonWord < rawFrame00Block2861[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2861_checked

theorem rawFrame00Block2862_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2862=true := by decide +kernel
theorem rawFrame00Block2862_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2862=true := adjacent_block_sound 0 (by decide) rawFrame00Block2862 rawFrame00Block2862_adjacent_checked
theorem rawFrame00Block2862_size_checked : (rawFrame00Block2862.size==256)=true := by decide +kernel
theorem rawFrame00Block2862_boundary_checked : decide (rawFrame00Block2861[rawFrame00Block2861.size-1]!.singletonWord < rawFrame00Block2862[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2862_checked

theorem rawFrame00Block2863_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2863=true := by decide +kernel
theorem rawFrame00Block2863_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2863=true := adjacent_block_sound 0 (by decide) rawFrame00Block2863 rawFrame00Block2863_adjacent_checked
theorem rawFrame00Block2863_size_checked : (rawFrame00Block2863.size==256)=true := by decide +kernel
theorem rawFrame00Block2863_boundary_checked : decide (rawFrame00Block2862[rawFrame00Block2862.size-1]!.singletonWord < rawFrame00Block2863[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2863_checked

theorem rawFrame00Block2864_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2864=true := by decide +kernel
theorem rawFrame00Block2864_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2864=true := adjacent_block_sound 0 (by decide) rawFrame00Block2864 rawFrame00Block2864_adjacent_checked
theorem rawFrame00Block2864_size_checked : (rawFrame00Block2864.size==256)=true := by decide +kernel
theorem rawFrame00Block2864_boundary_checked : decide (rawFrame00Block2863[rawFrame00Block2863.size-1]!.singletonWord < rawFrame00Block2864[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2864_checked

theorem rawFrame00Block2865_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2865=true := by decide +kernel
theorem rawFrame00Block2865_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2865=true := adjacent_block_sound 0 (by decide) rawFrame00Block2865 rawFrame00Block2865_adjacent_checked
theorem rawFrame00Block2865_size_checked : (rawFrame00Block2865.size==256)=true := by decide +kernel
theorem rawFrame00Block2865_boundary_checked : decide (rawFrame00Block2864[rawFrame00Block2864.size-1]!.singletonWord < rawFrame00Block2865[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2865_checked

theorem rawFrame00Block2866_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2866=true := by decide +kernel
theorem rawFrame00Block2866_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2866=true := adjacent_block_sound 0 (by decide) rawFrame00Block2866 rawFrame00Block2866_adjacent_checked
theorem rawFrame00Block2866_size_checked : (rawFrame00Block2866.size==256)=true := by decide +kernel
theorem rawFrame00Block2866_boundary_checked : decide (rawFrame00Block2865[rawFrame00Block2865.size-1]!.singletonWord < rawFrame00Block2866[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2866_checked

theorem rawFrame00Block2867_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2867=true := by decide +kernel
theorem rawFrame00Block2867_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2867=true := adjacent_block_sound 0 (by decide) rawFrame00Block2867 rawFrame00Block2867_adjacent_checked
theorem rawFrame00Block2867_size_checked : (rawFrame00Block2867.size==256)=true := by decide +kernel
theorem rawFrame00Block2867_boundary_checked : decide (rawFrame00Block2866[rawFrame00Block2866.size-1]!.singletonWord < rawFrame00Block2867[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2867_checked

theorem rawFrame00Block2868_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2868=true := by decide +kernel
theorem rawFrame00Block2868_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2868=true := adjacent_block_sound 0 (by decide) rawFrame00Block2868 rawFrame00Block2868_adjacent_checked
theorem rawFrame00Block2868_size_checked : (rawFrame00Block2868.size==256)=true := by decide +kernel
theorem rawFrame00Block2868_boundary_checked : decide (rawFrame00Block2867[rawFrame00Block2867.size-1]!.singletonWord < rawFrame00Block2868[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2868_checked

theorem rawFrame00Block2869_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2869=true := by decide +kernel
theorem rawFrame00Block2869_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2869=true := adjacent_block_sound 0 (by decide) rawFrame00Block2869 rawFrame00Block2869_adjacent_checked
theorem rawFrame00Block2869_size_checked : (rawFrame00Block2869.size==256)=true := by decide +kernel
theorem rawFrame00Block2869_boundary_checked : decide (rawFrame00Block2868[rawFrame00Block2868.size-1]!.singletonWord < rawFrame00Block2869[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2869_checked

theorem rawFrame00Block2870_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2870=true := by decide +kernel
theorem rawFrame00Block2870_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2870=true := adjacent_block_sound 0 (by decide) rawFrame00Block2870 rawFrame00Block2870_adjacent_checked
theorem rawFrame00Block2870_size_checked : (rawFrame00Block2870.size==256)=true := by decide +kernel
theorem rawFrame00Block2870_boundary_checked : decide (rawFrame00Block2869[rawFrame00Block2869.size-1]!.singletonWord < rawFrame00Block2870[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2870_checked

theorem rawFrame00Block2871_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2871=true := by decide +kernel
theorem rawFrame00Block2871_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2871=true := adjacent_block_sound 0 (by decide) rawFrame00Block2871 rawFrame00Block2871_adjacent_checked
theorem rawFrame00Block2871_size_checked : (rawFrame00Block2871.size==256)=true := by decide +kernel
theorem rawFrame00Block2871_boundary_checked : decide (rawFrame00Block2870[rawFrame00Block2870.size-1]!.singletonWord < rawFrame00Block2871[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2871_checked

theorem rawFrame00Block2872_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2872=true := by decide +kernel
theorem rawFrame00Block2872_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2872=true := adjacent_block_sound 0 (by decide) rawFrame00Block2872 rawFrame00Block2872_adjacent_checked
theorem rawFrame00Block2872_size_checked : (rawFrame00Block2872.size==256)=true := by decide +kernel
theorem rawFrame00Block2872_boundary_checked : decide (rawFrame00Block2871[rawFrame00Block2871.size-1]!.singletonWord < rawFrame00Block2872[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2872_checked

theorem rawFrame00Block2873_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2873=true := by decide +kernel
theorem rawFrame00Block2873_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2873=true := adjacent_block_sound 0 (by decide) rawFrame00Block2873 rawFrame00Block2873_adjacent_checked
theorem rawFrame00Block2873_size_checked : (rawFrame00Block2873.size==256)=true := by decide +kernel
theorem rawFrame00Block2873_boundary_checked : decide (rawFrame00Block2872[rawFrame00Block2872.size-1]!.singletonWord < rawFrame00Block2873[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2873_checked

theorem rawFrame00Block2874_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2874=true := by decide +kernel
theorem rawFrame00Block2874_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2874=true := adjacent_block_sound 0 (by decide) rawFrame00Block2874 rawFrame00Block2874_adjacent_checked
theorem rawFrame00Block2874_size_checked : (rawFrame00Block2874.size==256)=true := by decide +kernel
theorem rawFrame00Block2874_boundary_checked : decide (rawFrame00Block2873[rawFrame00Block2873.size-1]!.singletonWord < rawFrame00Block2874[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2874_checked

theorem rawFrame00Block2875_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2875=true := by decide +kernel
theorem rawFrame00Block2875_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2875=true := adjacent_block_sound 0 (by decide) rawFrame00Block2875 rawFrame00Block2875_adjacent_checked
theorem rawFrame00Block2875_size_checked : (rawFrame00Block2875.size==256)=true := by decide +kernel
theorem rawFrame00Block2875_boundary_checked : decide (rawFrame00Block2874[rawFrame00Block2874.size-1]!.singletonWord < rawFrame00Block2875[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2875_checked

theorem rawFrame00Block2876_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2876=true := by decide +kernel
theorem rawFrame00Block2876_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2876=true := adjacent_block_sound 0 (by decide) rawFrame00Block2876 rawFrame00Block2876_adjacent_checked
theorem rawFrame00Block2876_size_checked : (rawFrame00Block2876.size==256)=true := by decide +kernel
theorem rawFrame00Block2876_boundary_checked : decide (rawFrame00Block2875[rawFrame00Block2875.size-1]!.singletonWord < rawFrame00Block2876[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2876_checked

theorem rawFrame00Block2877_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2877=true := by decide +kernel
theorem rawFrame00Block2877_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2877=true := adjacent_block_sound 0 (by decide) rawFrame00Block2877 rawFrame00Block2877_adjacent_checked
theorem rawFrame00Block2877_size_checked : (rawFrame00Block2877.size==256)=true := by decide +kernel
theorem rawFrame00Block2877_boundary_checked : decide (rawFrame00Block2876[rawFrame00Block2876.size-1]!.singletonWord < rawFrame00Block2877[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2877_checked

theorem rawFrame00Block2878_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2878=true := by decide +kernel
theorem rawFrame00Block2878_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2878=true := adjacent_block_sound 0 (by decide) rawFrame00Block2878 rawFrame00Block2878_adjacent_checked
theorem rawFrame00Block2878_size_checked : (rawFrame00Block2878.size==256)=true := by decide +kernel
theorem rawFrame00Block2878_boundary_checked : decide (rawFrame00Block2877[rawFrame00Block2877.size-1]!.singletonWord < rawFrame00Block2878[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2878_checked

theorem rawFrame00Block2879_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2879=true := by decide +kernel
theorem rawFrame00Block2879_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2879=true := adjacent_block_sound 0 (by decide) rawFrame00Block2879 rawFrame00Block2879_adjacent_checked
theorem rawFrame00Block2879_size_checked : (rawFrame00Block2879.size==256)=true := by decide +kernel
theorem rawFrame00Block2879_boundary_checked : decide (rawFrame00Block2878[rawFrame00Block2878.size-1]!.singletonWord < rawFrame00Block2879[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2879_checked

end TanukiP62.RawSyndromeCover.CertificateData
