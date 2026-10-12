import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part090
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part089
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2880_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2880=true := by decide +kernel
theorem rawFrame00Block2880_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2880=true := adjacent_block_sound 0 (by decide) rawFrame00Block2880 rawFrame00Block2880_adjacent_checked
theorem rawFrame00Block2880_size_checked : (rawFrame00Block2880.size==256)=true := by decide +kernel
theorem rawFrame00Block2880_boundary_checked : decide (rawFrame00Block2879[rawFrame00Block2879.size-1]!.singletonWord < rawFrame00Block2880[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2880_checked

theorem rawFrame00Block2881_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2881=true := by decide +kernel
theorem rawFrame00Block2881_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2881=true := adjacent_block_sound 0 (by decide) rawFrame00Block2881 rawFrame00Block2881_adjacent_checked
theorem rawFrame00Block2881_size_checked : (rawFrame00Block2881.size==256)=true := by decide +kernel
theorem rawFrame00Block2881_boundary_checked : decide (rawFrame00Block2880[rawFrame00Block2880.size-1]!.singletonWord < rawFrame00Block2881[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2881_checked

theorem rawFrame00Block2882_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2882=true := by decide +kernel
theorem rawFrame00Block2882_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2882=true := adjacent_block_sound 0 (by decide) rawFrame00Block2882 rawFrame00Block2882_adjacent_checked
theorem rawFrame00Block2882_size_checked : (rawFrame00Block2882.size==256)=true := by decide +kernel
theorem rawFrame00Block2882_boundary_checked : decide (rawFrame00Block2881[rawFrame00Block2881.size-1]!.singletonWord < rawFrame00Block2882[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2882_checked

theorem rawFrame00Block2883_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2883=true := by decide +kernel
theorem rawFrame00Block2883_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2883=true := adjacent_block_sound 0 (by decide) rawFrame00Block2883 rawFrame00Block2883_adjacent_checked
theorem rawFrame00Block2883_size_checked : (rawFrame00Block2883.size==256)=true := by decide +kernel
theorem rawFrame00Block2883_boundary_checked : decide (rawFrame00Block2882[rawFrame00Block2882.size-1]!.singletonWord < rawFrame00Block2883[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2883_checked

theorem rawFrame00Block2884_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2884=true := by decide +kernel
theorem rawFrame00Block2884_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2884=true := adjacent_block_sound 0 (by decide) rawFrame00Block2884 rawFrame00Block2884_adjacent_checked
theorem rawFrame00Block2884_size_checked : (rawFrame00Block2884.size==256)=true := by decide +kernel
theorem rawFrame00Block2884_boundary_checked : decide (rawFrame00Block2883[rawFrame00Block2883.size-1]!.singletonWord < rawFrame00Block2884[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2884_checked

theorem rawFrame00Block2885_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2885=true := by decide +kernel
theorem rawFrame00Block2885_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2885=true := adjacent_block_sound 0 (by decide) rawFrame00Block2885 rawFrame00Block2885_adjacent_checked
theorem rawFrame00Block2885_size_checked : (rawFrame00Block2885.size==256)=true := by decide +kernel
theorem rawFrame00Block2885_boundary_checked : decide (rawFrame00Block2884[rawFrame00Block2884.size-1]!.singletonWord < rawFrame00Block2885[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2885_checked

theorem rawFrame00Block2886_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2886=true := by decide +kernel
theorem rawFrame00Block2886_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2886=true := adjacent_block_sound 0 (by decide) rawFrame00Block2886 rawFrame00Block2886_adjacent_checked
theorem rawFrame00Block2886_size_checked : (rawFrame00Block2886.size==256)=true := by decide +kernel
theorem rawFrame00Block2886_boundary_checked : decide (rawFrame00Block2885[rawFrame00Block2885.size-1]!.singletonWord < rawFrame00Block2886[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2886_checked

theorem rawFrame00Block2887_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2887=true := by decide +kernel
theorem rawFrame00Block2887_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2887=true := adjacent_block_sound 0 (by decide) rawFrame00Block2887 rawFrame00Block2887_adjacent_checked
theorem rawFrame00Block2887_size_checked : (rawFrame00Block2887.size==256)=true := by decide +kernel
theorem rawFrame00Block2887_boundary_checked : decide (rawFrame00Block2886[rawFrame00Block2886.size-1]!.singletonWord < rawFrame00Block2887[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2887_checked

theorem rawFrame00Block2888_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2888=true := by decide +kernel
theorem rawFrame00Block2888_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2888=true := adjacent_block_sound 0 (by decide) rawFrame00Block2888 rawFrame00Block2888_adjacent_checked
theorem rawFrame00Block2888_size_checked : (rawFrame00Block2888.size==256)=true := by decide +kernel
theorem rawFrame00Block2888_boundary_checked : decide (rawFrame00Block2887[rawFrame00Block2887.size-1]!.singletonWord < rawFrame00Block2888[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2888_checked

theorem rawFrame00Block2889_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2889=true := by decide +kernel
theorem rawFrame00Block2889_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2889=true := adjacent_block_sound 0 (by decide) rawFrame00Block2889 rawFrame00Block2889_adjacent_checked
theorem rawFrame00Block2889_size_checked : (rawFrame00Block2889.size==256)=true := by decide +kernel
theorem rawFrame00Block2889_boundary_checked : decide (rawFrame00Block2888[rawFrame00Block2888.size-1]!.singletonWord < rawFrame00Block2889[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2889_checked

theorem rawFrame00Block2890_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2890=true := by decide +kernel
theorem rawFrame00Block2890_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2890=true := adjacent_block_sound 0 (by decide) rawFrame00Block2890 rawFrame00Block2890_adjacent_checked
theorem rawFrame00Block2890_size_checked : (rawFrame00Block2890.size==256)=true := by decide +kernel
theorem rawFrame00Block2890_boundary_checked : decide (rawFrame00Block2889[rawFrame00Block2889.size-1]!.singletonWord < rawFrame00Block2890[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2890_checked

theorem rawFrame00Block2891_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2891=true := by decide +kernel
theorem rawFrame00Block2891_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2891=true := adjacent_block_sound 0 (by decide) rawFrame00Block2891 rawFrame00Block2891_adjacent_checked
theorem rawFrame00Block2891_size_checked : (rawFrame00Block2891.size==256)=true := by decide +kernel
theorem rawFrame00Block2891_boundary_checked : decide (rawFrame00Block2890[rawFrame00Block2890.size-1]!.singletonWord < rawFrame00Block2891[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2891_checked

theorem rawFrame00Block2892_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2892=true := by decide +kernel
theorem rawFrame00Block2892_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2892=true := adjacent_block_sound 0 (by decide) rawFrame00Block2892 rawFrame00Block2892_adjacent_checked
theorem rawFrame00Block2892_size_checked : (rawFrame00Block2892.size==256)=true := by decide +kernel
theorem rawFrame00Block2892_boundary_checked : decide (rawFrame00Block2891[rawFrame00Block2891.size-1]!.singletonWord < rawFrame00Block2892[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2892_checked

theorem rawFrame00Block2893_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2893=true := by decide +kernel
theorem rawFrame00Block2893_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2893=true := adjacent_block_sound 0 (by decide) rawFrame00Block2893 rawFrame00Block2893_adjacent_checked
theorem rawFrame00Block2893_size_checked : (rawFrame00Block2893.size==256)=true := by decide +kernel
theorem rawFrame00Block2893_boundary_checked : decide (rawFrame00Block2892[rawFrame00Block2892.size-1]!.singletonWord < rawFrame00Block2893[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2893_checked

theorem rawFrame00Block2894_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2894=true := by decide +kernel
theorem rawFrame00Block2894_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2894=true := adjacent_block_sound 0 (by decide) rawFrame00Block2894 rawFrame00Block2894_adjacent_checked
theorem rawFrame00Block2894_size_checked : (rawFrame00Block2894.size==256)=true := by decide +kernel
theorem rawFrame00Block2894_boundary_checked : decide (rawFrame00Block2893[rawFrame00Block2893.size-1]!.singletonWord < rawFrame00Block2894[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2894_checked

theorem rawFrame00Block2895_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2895=true := by decide +kernel
theorem rawFrame00Block2895_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2895=true := adjacent_block_sound 0 (by decide) rawFrame00Block2895 rawFrame00Block2895_adjacent_checked
theorem rawFrame00Block2895_size_checked : (rawFrame00Block2895.size==256)=true := by decide +kernel
theorem rawFrame00Block2895_boundary_checked : decide (rawFrame00Block2894[rawFrame00Block2894.size-1]!.singletonWord < rawFrame00Block2895[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2895_checked

theorem rawFrame00Block2896_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2896=true := by decide +kernel
theorem rawFrame00Block2896_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2896=true := adjacent_block_sound 0 (by decide) rawFrame00Block2896 rawFrame00Block2896_adjacent_checked
theorem rawFrame00Block2896_size_checked : (rawFrame00Block2896.size==256)=true := by decide +kernel
theorem rawFrame00Block2896_boundary_checked : decide (rawFrame00Block2895[rawFrame00Block2895.size-1]!.singletonWord < rawFrame00Block2896[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2896_checked

theorem rawFrame00Block2897_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2897=true := by decide +kernel
theorem rawFrame00Block2897_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2897=true := adjacent_block_sound 0 (by decide) rawFrame00Block2897 rawFrame00Block2897_adjacent_checked
theorem rawFrame00Block2897_size_checked : (rawFrame00Block2897.size==256)=true := by decide +kernel
theorem rawFrame00Block2897_boundary_checked : decide (rawFrame00Block2896[rawFrame00Block2896.size-1]!.singletonWord < rawFrame00Block2897[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2897_checked

theorem rawFrame00Block2898_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2898=true := by decide +kernel
theorem rawFrame00Block2898_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2898=true := adjacent_block_sound 0 (by decide) rawFrame00Block2898 rawFrame00Block2898_adjacent_checked
theorem rawFrame00Block2898_size_checked : (rawFrame00Block2898.size==256)=true := by decide +kernel
theorem rawFrame00Block2898_boundary_checked : decide (rawFrame00Block2897[rawFrame00Block2897.size-1]!.singletonWord < rawFrame00Block2898[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2898_checked

theorem rawFrame00Block2899_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2899=true := by decide +kernel
theorem rawFrame00Block2899_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2899=true := adjacent_block_sound 0 (by decide) rawFrame00Block2899 rawFrame00Block2899_adjacent_checked
theorem rawFrame00Block2899_size_checked : (rawFrame00Block2899.size==256)=true := by decide +kernel
theorem rawFrame00Block2899_boundary_checked : decide (rawFrame00Block2898[rawFrame00Block2898.size-1]!.singletonWord < rawFrame00Block2899[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2899_checked

theorem rawFrame00Block2900_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2900=true := by decide +kernel
theorem rawFrame00Block2900_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2900=true := adjacent_block_sound 0 (by decide) rawFrame00Block2900 rawFrame00Block2900_adjacent_checked
theorem rawFrame00Block2900_size_checked : (rawFrame00Block2900.size==256)=true := by decide +kernel
theorem rawFrame00Block2900_boundary_checked : decide (rawFrame00Block2899[rawFrame00Block2899.size-1]!.singletonWord < rawFrame00Block2900[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2900_checked

theorem rawFrame00Block2901_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2901=true := by decide +kernel
theorem rawFrame00Block2901_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2901=true := adjacent_block_sound 0 (by decide) rawFrame00Block2901 rawFrame00Block2901_adjacent_checked
theorem rawFrame00Block2901_size_checked : (rawFrame00Block2901.size==256)=true := by decide +kernel
theorem rawFrame00Block2901_boundary_checked : decide (rawFrame00Block2900[rawFrame00Block2900.size-1]!.singletonWord < rawFrame00Block2901[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2901_checked

theorem rawFrame00Block2902_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2902=true := by decide +kernel
theorem rawFrame00Block2902_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2902=true := adjacent_block_sound 0 (by decide) rawFrame00Block2902 rawFrame00Block2902_adjacent_checked
theorem rawFrame00Block2902_size_checked : (rawFrame00Block2902.size==256)=true := by decide +kernel
theorem rawFrame00Block2902_boundary_checked : decide (rawFrame00Block2901[rawFrame00Block2901.size-1]!.singletonWord < rawFrame00Block2902[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2902_checked

theorem rawFrame00Block2903_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2903=true := by decide +kernel
theorem rawFrame00Block2903_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2903=true := adjacent_block_sound 0 (by decide) rawFrame00Block2903 rawFrame00Block2903_adjacent_checked
theorem rawFrame00Block2903_size_checked : (rawFrame00Block2903.size==256)=true := by decide +kernel
theorem rawFrame00Block2903_boundary_checked : decide (rawFrame00Block2902[rawFrame00Block2902.size-1]!.singletonWord < rawFrame00Block2903[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2903_checked

theorem rawFrame00Block2904_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2904=true := by decide +kernel
theorem rawFrame00Block2904_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2904=true := adjacent_block_sound 0 (by decide) rawFrame00Block2904 rawFrame00Block2904_adjacent_checked
theorem rawFrame00Block2904_size_checked : (rawFrame00Block2904.size==256)=true := by decide +kernel
theorem rawFrame00Block2904_boundary_checked : decide (rawFrame00Block2903[rawFrame00Block2903.size-1]!.singletonWord < rawFrame00Block2904[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2904_checked

theorem rawFrame00Block2905_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2905=true := by decide +kernel
theorem rawFrame00Block2905_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2905=true := adjacent_block_sound 0 (by decide) rawFrame00Block2905 rawFrame00Block2905_adjacent_checked
theorem rawFrame00Block2905_size_checked : (rawFrame00Block2905.size==256)=true := by decide +kernel
theorem rawFrame00Block2905_boundary_checked : decide (rawFrame00Block2904[rawFrame00Block2904.size-1]!.singletonWord < rawFrame00Block2905[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2905_checked

theorem rawFrame00Block2906_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2906=true := by decide +kernel
theorem rawFrame00Block2906_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2906=true := adjacent_block_sound 0 (by decide) rawFrame00Block2906 rawFrame00Block2906_adjacent_checked
theorem rawFrame00Block2906_size_checked : (rawFrame00Block2906.size==256)=true := by decide +kernel
theorem rawFrame00Block2906_boundary_checked : decide (rawFrame00Block2905[rawFrame00Block2905.size-1]!.singletonWord < rawFrame00Block2906[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2906_checked

theorem rawFrame00Block2907_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2907=true := by decide +kernel
theorem rawFrame00Block2907_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2907=true := adjacent_block_sound 0 (by decide) rawFrame00Block2907 rawFrame00Block2907_adjacent_checked
theorem rawFrame00Block2907_size_checked : (rawFrame00Block2907.size==256)=true := by decide +kernel
theorem rawFrame00Block2907_boundary_checked : decide (rawFrame00Block2906[rawFrame00Block2906.size-1]!.singletonWord < rawFrame00Block2907[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2907_checked

theorem rawFrame00Block2908_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2908=true := by decide +kernel
theorem rawFrame00Block2908_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2908=true := adjacent_block_sound 0 (by decide) rawFrame00Block2908 rawFrame00Block2908_adjacent_checked
theorem rawFrame00Block2908_size_checked : (rawFrame00Block2908.size==256)=true := by decide +kernel
theorem rawFrame00Block2908_boundary_checked : decide (rawFrame00Block2907[rawFrame00Block2907.size-1]!.singletonWord < rawFrame00Block2908[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2908_checked

theorem rawFrame00Block2909_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2909=true := by decide +kernel
theorem rawFrame00Block2909_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2909=true := adjacent_block_sound 0 (by decide) rawFrame00Block2909 rawFrame00Block2909_adjacent_checked
theorem rawFrame00Block2909_size_checked : (rawFrame00Block2909.size==256)=true := by decide +kernel
theorem rawFrame00Block2909_boundary_checked : decide (rawFrame00Block2908[rawFrame00Block2908.size-1]!.singletonWord < rawFrame00Block2909[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2909_checked

theorem rawFrame00Block2910_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2910=true := by decide +kernel
theorem rawFrame00Block2910_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2910=true := adjacent_block_sound 0 (by decide) rawFrame00Block2910 rawFrame00Block2910_adjacent_checked
theorem rawFrame00Block2910_size_checked : (rawFrame00Block2910.size==256)=true := by decide +kernel
theorem rawFrame00Block2910_boundary_checked : decide (rawFrame00Block2909[rawFrame00Block2909.size-1]!.singletonWord < rawFrame00Block2910[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2910_checked

theorem rawFrame00Block2911_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2911=true := by decide +kernel
theorem rawFrame00Block2911_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2911=true := adjacent_block_sound 0 (by decide) rawFrame00Block2911 rawFrame00Block2911_adjacent_checked
theorem rawFrame00Block2911_size_checked : (rawFrame00Block2911.size==256)=true := by decide +kernel
theorem rawFrame00Block2911_boundary_checked : decide (rawFrame00Block2910[rawFrame00Block2910.size-1]!.singletonWord < rawFrame00Block2911[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2911_checked

end TanukiP62.RawSyndromeCover.CertificateData
