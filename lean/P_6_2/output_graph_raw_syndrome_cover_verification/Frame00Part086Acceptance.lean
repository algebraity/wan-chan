import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part086
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part085
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2752_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2752=true := by decide +kernel
theorem rawFrame00Block2752_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2752=true := adjacent_block_sound 0 (by decide) rawFrame00Block2752 rawFrame00Block2752_adjacent_checked
theorem rawFrame00Block2752_size_checked : (rawFrame00Block2752.size==256)=true := by decide +kernel
theorem rawFrame00Block2752_boundary_checked : decide (rawFrame00Block2751[rawFrame00Block2751.size-1]!.singletonWord < rawFrame00Block2752[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2752_checked

theorem rawFrame00Block2753_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2753=true := by decide +kernel
theorem rawFrame00Block2753_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2753=true := adjacent_block_sound 0 (by decide) rawFrame00Block2753 rawFrame00Block2753_adjacent_checked
theorem rawFrame00Block2753_size_checked : (rawFrame00Block2753.size==256)=true := by decide +kernel
theorem rawFrame00Block2753_boundary_checked : decide (rawFrame00Block2752[rawFrame00Block2752.size-1]!.singletonWord < rawFrame00Block2753[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2753_checked

theorem rawFrame00Block2754_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2754=true := by decide +kernel
theorem rawFrame00Block2754_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2754=true := adjacent_block_sound 0 (by decide) rawFrame00Block2754 rawFrame00Block2754_adjacent_checked
theorem rawFrame00Block2754_size_checked : (rawFrame00Block2754.size==256)=true := by decide +kernel
theorem rawFrame00Block2754_boundary_checked : decide (rawFrame00Block2753[rawFrame00Block2753.size-1]!.singletonWord < rawFrame00Block2754[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2754_checked

theorem rawFrame00Block2755_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2755=true := by decide +kernel
theorem rawFrame00Block2755_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2755=true := adjacent_block_sound 0 (by decide) rawFrame00Block2755 rawFrame00Block2755_adjacent_checked
theorem rawFrame00Block2755_size_checked : (rawFrame00Block2755.size==256)=true := by decide +kernel
theorem rawFrame00Block2755_boundary_checked : decide (rawFrame00Block2754[rawFrame00Block2754.size-1]!.singletonWord < rawFrame00Block2755[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2755_checked

theorem rawFrame00Block2756_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2756=true := by decide +kernel
theorem rawFrame00Block2756_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2756=true := adjacent_block_sound 0 (by decide) rawFrame00Block2756 rawFrame00Block2756_adjacent_checked
theorem rawFrame00Block2756_size_checked : (rawFrame00Block2756.size==256)=true := by decide +kernel
theorem rawFrame00Block2756_boundary_checked : decide (rawFrame00Block2755[rawFrame00Block2755.size-1]!.singletonWord < rawFrame00Block2756[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2756_checked

theorem rawFrame00Block2757_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2757=true := by decide +kernel
theorem rawFrame00Block2757_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2757=true := adjacent_block_sound 0 (by decide) rawFrame00Block2757 rawFrame00Block2757_adjacent_checked
theorem rawFrame00Block2757_size_checked : (rawFrame00Block2757.size==256)=true := by decide +kernel
theorem rawFrame00Block2757_boundary_checked : decide (rawFrame00Block2756[rawFrame00Block2756.size-1]!.singletonWord < rawFrame00Block2757[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2757_checked

theorem rawFrame00Block2758_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2758=true := by decide +kernel
theorem rawFrame00Block2758_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2758=true := adjacent_block_sound 0 (by decide) rawFrame00Block2758 rawFrame00Block2758_adjacent_checked
theorem rawFrame00Block2758_size_checked : (rawFrame00Block2758.size==256)=true := by decide +kernel
theorem rawFrame00Block2758_boundary_checked : decide (rawFrame00Block2757[rawFrame00Block2757.size-1]!.singletonWord < rawFrame00Block2758[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2758_checked

theorem rawFrame00Block2759_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2759=true := by decide +kernel
theorem rawFrame00Block2759_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2759=true := adjacent_block_sound 0 (by decide) rawFrame00Block2759 rawFrame00Block2759_adjacent_checked
theorem rawFrame00Block2759_size_checked : (rawFrame00Block2759.size==256)=true := by decide +kernel
theorem rawFrame00Block2759_boundary_checked : decide (rawFrame00Block2758[rawFrame00Block2758.size-1]!.singletonWord < rawFrame00Block2759[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2759_checked

theorem rawFrame00Block2760_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2760=true := by decide +kernel
theorem rawFrame00Block2760_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2760=true := adjacent_block_sound 0 (by decide) rawFrame00Block2760 rawFrame00Block2760_adjacent_checked
theorem rawFrame00Block2760_size_checked : (rawFrame00Block2760.size==256)=true := by decide +kernel
theorem rawFrame00Block2760_boundary_checked : decide (rawFrame00Block2759[rawFrame00Block2759.size-1]!.singletonWord < rawFrame00Block2760[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2760_checked

theorem rawFrame00Block2761_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2761=true := by decide +kernel
theorem rawFrame00Block2761_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2761=true := adjacent_block_sound 0 (by decide) rawFrame00Block2761 rawFrame00Block2761_adjacent_checked
theorem rawFrame00Block2761_size_checked : (rawFrame00Block2761.size==256)=true := by decide +kernel
theorem rawFrame00Block2761_boundary_checked : decide (rawFrame00Block2760[rawFrame00Block2760.size-1]!.singletonWord < rawFrame00Block2761[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2761_checked

theorem rawFrame00Block2762_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2762=true := by decide +kernel
theorem rawFrame00Block2762_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2762=true := adjacent_block_sound 0 (by decide) rawFrame00Block2762 rawFrame00Block2762_adjacent_checked
theorem rawFrame00Block2762_size_checked : (rawFrame00Block2762.size==256)=true := by decide +kernel
theorem rawFrame00Block2762_boundary_checked : decide (rawFrame00Block2761[rawFrame00Block2761.size-1]!.singletonWord < rawFrame00Block2762[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2762_checked

theorem rawFrame00Block2763_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2763=true := by decide +kernel
theorem rawFrame00Block2763_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2763=true := adjacent_block_sound 0 (by decide) rawFrame00Block2763 rawFrame00Block2763_adjacent_checked
theorem rawFrame00Block2763_size_checked : (rawFrame00Block2763.size==256)=true := by decide +kernel
theorem rawFrame00Block2763_boundary_checked : decide (rawFrame00Block2762[rawFrame00Block2762.size-1]!.singletonWord < rawFrame00Block2763[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2763_checked

theorem rawFrame00Block2764_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2764=true := by decide +kernel
theorem rawFrame00Block2764_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2764=true := adjacent_block_sound 0 (by decide) rawFrame00Block2764 rawFrame00Block2764_adjacent_checked
theorem rawFrame00Block2764_size_checked : (rawFrame00Block2764.size==256)=true := by decide +kernel
theorem rawFrame00Block2764_boundary_checked : decide (rawFrame00Block2763[rawFrame00Block2763.size-1]!.singletonWord < rawFrame00Block2764[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2764_checked

theorem rawFrame00Block2765_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2765=true := by decide +kernel
theorem rawFrame00Block2765_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2765=true := adjacent_block_sound 0 (by decide) rawFrame00Block2765 rawFrame00Block2765_adjacent_checked
theorem rawFrame00Block2765_size_checked : (rawFrame00Block2765.size==256)=true := by decide +kernel
theorem rawFrame00Block2765_boundary_checked : decide (rawFrame00Block2764[rawFrame00Block2764.size-1]!.singletonWord < rawFrame00Block2765[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2765_checked

theorem rawFrame00Block2766_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2766=true := by decide +kernel
theorem rawFrame00Block2766_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2766=true := adjacent_block_sound 0 (by decide) rawFrame00Block2766 rawFrame00Block2766_adjacent_checked
theorem rawFrame00Block2766_size_checked : (rawFrame00Block2766.size==256)=true := by decide +kernel
theorem rawFrame00Block2766_boundary_checked : decide (rawFrame00Block2765[rawFrame00Block2765.size-1]!.singletonWord < rawFrame00Block2766[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2766_checked

theorem rawFrame00Block2767_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2767=true := by decide +kernel
theorem rawFrame00Block2767_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2767=true := adjacent_block_sound 0 (by decide) rawFrame00Block2767 rawFrame00Block2767_adjacent_checked
theorem rawFrame00Block2767_size_checked : (rawFrame00Block2767.size==256)=true := by decide +kernel
theorem rawFrame00Block2767_boundary_checked : decide (rawFrame00Block2766[rawFrame00Block2766.size-1]!.singletonWord < rawFrame00Block2767[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2767_checked

theorem rawFrame00Block2768_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2768=true := by decide +kernel
theorem rawFrame00Block2768_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2768=true := adjacent_block_sound 0 (by decide) rawFrame00Block2768 rawFrame00Block2768_adjacent_checked
theorem rawFrame00Block2768_size_checked : (rawFrame00Block2768.size==256)=true := by decide +kernel
theorem rawFrame00Block2768_boundary_checked : decide (rawFrame00Block2767[rawFrame00Block2767.size-1]!.singletonWord < rawFrame00Block2768[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2768_checked

theorem rawFrame00Block2769_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2769=true := by decide +kernel
theorem rawFrame00Block2769_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2769=true := adjacent_block_sound 0 (by decide) rawFrame00Block2769 rawFrame00Block2769_adjacent_checked
theorem rawFrame00Block2769_size_checked : (rawFrame00Block2769.size==256)=true := by decide +kernel
theorem rawFrame00Block2769_boundary_checked : decide (rawFrame00Block2768[rawFrame00Block2768.size-1]!.singletonWord < rawFrame00Block2769[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2769_checked

theorem rawFrame00Block2770_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2770=true := by decide +kernel
theorem rawFrame00Block2770_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2770=true := adjacent_block_sound 0 (by decide) rawFrame00Block2770 rawFrame00Block2770_adjacent_checked
theorem rawFrame00Block2770_size_checked : (rawFrame00Block2770.size==256)=true := by decide +kernel
theorem rawFrame00Block2770_boundary_checked : decide (rawFrame00Block2769[rawFrame00Block2769.size-1]!.singletonWord < rawFrame00Block2770[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2770_checked

theorem rawFrame00Block2771_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2771=true := by decide +kernel
theorem rawFrame00Block2771_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2771=true := adjacent_block_sound 0 (by decide) rawFrame00Block2771 rawFrame00Block2771_adjacent_checked
theorem rawFrame00Block2771_size_checked : (rawFrame00Block2771.size==256)=true := by decide +kernel
theorem rawFrame00Block2771_boundary_checked : decide (rawFrame00Block2770[rawFrame00Block2770.size-1]!.singletonWord < rawFrame00Block2771[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2771_checked

theorem rawFrame00Block2772_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2772=true := by decide +kernel
theorem rawFrame00Block2772_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2772=true := adjacent_block_sound 0 (by decide) rawFrame00Block2772 rawFrame00Block2772_adjacent_checked
theorem rawFrame00Block2772_size_checked : (rawFrame00Block2772.size==256)=true := by decide +kernel
theorem rawFrame00Block2772_boundary_checked : decide (rawFrame00Block2771[rawFrame00Block2771.size-1]!.singletonWord < rawFrame00Block2772[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2772_checked

theorem rawFrame00Block2773_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2773=true := by decide +kernel
theorem rawFrame00Block2773_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2773=true := adjacent_block_sound 0 (by decide) rawFrame00Block2773 rawFrame00Block2773_adjacent_checked
theorem rawFrame00Block2773_size_checked : (rawFrame00Block2773.size==256)=true := by decide +kernel
theorem rawFrame00Block2773_boundary_checked : decide (rawFrame00Block2772[rawFrame00Block2772.size-1]!.singletonWord < rawFrame00Block2773[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2773_checked

theorem rawFrame00Block2774_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2774=true := by decide +kernel
theorem rawFrame00Block2774_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2774=true := adjacent_block_sound 0 (by decide) rawFrame00Block2774 rawFrame00Block2774_adjacent_checked
theorem rawFrame00Block2774_size_checked : (rawFrame00Block2774.size==256)=true := by decide +kernel
theorem rawFrame00Block2774_boundary_checked : decide (rawFrame00Block2773[rawFrame00Block2773.size-1]!.singletonWord < rawFrame00Block2774[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2774_checked

theorem rawFrame00Block2775_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2775=true := by decide +kernel
theorem rawFrame00Block2775_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2775=true := adjacent_block_sound 0 (by decide) rawFrame00Block2775 rawFrame00Block2775_adjacent_checked
theorem rawFrame00Block2775_size_checked : (rawFrame00Block2775.size==256)=true := by decide +kernel
theorem rawFrame00Block2775_boundary_checked : decide (rawFrame00Block2774[rawFrame00Block2774.size-1]!.singletonWord < rawFrame00Block2775[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2775_checked

theorem rawFrame00Block2776_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2776=true := by decide +kernel
theorem rawFrame00Block2776_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2776=true := adjacent_block_sound 0 (by decide) rawFrame00Block2776 rawFrame00Block2776_adjacent_checked
theorem rawFrame00Block2776_size_checked : (rawFrame00Block2776.size==256)=true := by decide +kernel
theorem rawFrame00Block2776_boundary_checked : decide (rawFrame00Block2775[rawFrame00Block2775.size-1]!.singletonWord < rawFrame00Block2776[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2776_checked

theorem rawFrame00Block2777_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2777=true := by decide +kernel
theorem rawFrame00Block2777_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2777=true := adjacent_block_sound 0 (by decide) rawFrame00Block2777 rawFrame00Block2777_adjacent_checked
theorem rawFrame00Block2777_size_checked : (rawFrame00Block2777.size==256)=true := by decide +kernel
theorem rawFrame00Block2777_boundary_checked : decide (rawFrame00Block2776[rawFrame00Block2776.size-1]!.singletonWord < rawFrame00Block2777[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2777_checked

theorem rawFrame00Block2778_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2778=true := by decide +kernel
theorem rawFrame00Block2778_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2778=true := adjacent_block_sound 0 (by decide) rawFrame00Block2778 rawFrame00Block2778_adjacent_checked
theorem rawFrame00Block2778_size_checked : (rawFrame00Block2778.size==256)=true := by decide +kernel
theorem rawFrame00Block2778_boundary_checked : decide (rawFrame00Block2777[rawFrame00Block2777.size-1]!.singletonWord < rawFrame00Block2778[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2778_checked

theorem rawFrame00Block2779_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2779=true := by decide +kernel
theorem rawFrame00Block2779_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2779=true := adjacent_block_sound 0 (by decide) rawFrame00Block2779 rawFrame00Block2779_adjacent_checked
theorem rawFrame00Block2779_size_checked : (rawFrame00Block2779.size==256)=true := by decide +kernel
theorem rawFrame00Block2779_boundary_checked : decide (rawFrame00Block2778[rawFrame00Block2778.size-1]!.singletonWord < rawFrame00Block2779[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2779_checked

theorem rawFrame00Block2780_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2780=true := by decide +kernel
theorem rawFrame00Block2780_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2780=true := adjacent_block_sound 0 (by decide) rawFrame00Block2780 rawFrame00Block2780_adjacent_checked
theorem rawFrame00Block2780_size_checked : (rawFrame00Block2780.size==256)=true := by decide +kernel
theorem rawFrame00Block2780_boundary_checked : decide (rawFrame00Block2779[rawFrame00Block2779.size-1]!.singletonWord < rawFrame00Block2780[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2780_checked

theorem rawFrame00Block2781_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2781=true := by decide +kernel
theorem rawFrame00Block2781_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2781=true := adjacent_block_sound 0 (by decide) rawFrame00Block2781 rawFrame00Block2781_adjacent_checked
theorem rawFrame00Block2781_size_checked : (rawFrame00Block2781.size==256)=true := by decide +kernel
theorem rawFrame00Block2781_boundary_checked : decide (rawFrame00Block2780[rawFrame00Block2780.size-1]!.singletonWord < rawFrame00Block2781[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2781_checked

theorem rawFrame00Block2782_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2782=true := by decide +kernel
theorem rawFrame00Block2782_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2782=true := adjacent_block_sound 0 (by decide) rawFrame00Block2782 rawFrame00Block2782_adjacent_checked
theorem rawFrame00Block2782_size_checked : (rawFrame00Block2782.size==256)=true := by decide +kernel
theorem rawFrame00Block2782_boundary_checked : decide (rawFrame00Block2781[rawFrame00Block2781.size-1]!.singletonWord < rawFrame00Block2782[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2782_checked

theorem rawFrame00Block2783_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2783=true := by decide +kernel
theorem rawFrame00Block2783_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2783=true := adjacent_block_sound 0 (by decide) rawFrame00Block2783 rawFrame00Block2783_adjacent_checked
theorem rawFrame00Block2783_size_checked : (rawFrame00Block2783.size==256)=true := by decide +kernel
theorem rawFrame00Block2783_boundary_checked : decide (rawFrame00Block2782[rawFrame00Block2782.size-1]!.singletonWord < rawFrame00Block2783[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2783_checked

end TanukiP62.RawSyndromeCover.CertificateData
