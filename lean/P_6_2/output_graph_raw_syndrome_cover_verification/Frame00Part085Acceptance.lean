import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part085
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part084
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2720_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2720=true := by decide +kernel
theorem rawFrame00Block2720_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2720=true := adjacent_block_sound 0 (by decide) rawFrame00Block2720 rawFrame00Block2720_adjacent_checked
theorem rawFrame00Block2720_size_checked : (rawFrame00Block2720.size==256)=true := by decide +kernel
theorem rawFrame00Block2720_boundary_checked : decide (rawFrame00Block2719[rawFrame00Block2719.size-1]!.singletonWord < rawFrame00Block2720[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2720_checked

theorem rawFrame00Block2721_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2721=true := by decide +kernel
theorem rawFrame00Block2721_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2721=true := adjacent_block_sound 0 (by decide) rawFrame00Block2721 rawFrame00Block2721_adjacent_checked
theorem rawFrame00Block2721_size_checked : (rawFrame00Block2721.size==256)=true := by decide +kernel
theorem rawFrame00Block2721_boundary_checked : decide (rawFrame00Block2720[rawFrame00Block2720.size-1]!.singletonWord < rawFrame00Block2721[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2721_checked

theorem rawFrame00Block2722_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2722=true := by decide +kernel
theorem rawFrame00Block2722_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2722=true := adjacent_block_sound 0 (by decide) rawFrame00Block2722 rawFrame00Block2722_adjacent_checked
theorem rawFrame00Block2722_size_checked : (rawFrame00Block2722.size==256)=true := by decide +kernel
theorem rawFrame00Block2722_boundary_checked : decide (rawFrame00Block2721[rawFrame00Block2721.size-1]!.singletonWord < rawFrame00Block2722[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2722_checked

theorem rawFrame00Block2723_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2723=true := by decide +kernel
theorem rawFrame00Block2723_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2723=true := adjacent_block_sound 0 (by decide) rawFrame00Block2723 rawFrame00Block2723_adjacent_checked
theorem rawFrame00Block2723_size_checked : (rawFrame00Block2723.size==256)=true := by decide +kernel
theorem rawFrame00Block2723_boundary_checked : decide (rawFrame00Block2722[rawFrame00Block2722.size-1]!.singletonWord < rawFrame00Block2723[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2723_checked

theorem rawFrame00Block2724_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2724=true := by decide +kernel
theorem rawFrame00Block2724_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2724=true := adjacent_block_sound 0 (by decide) rawFrame00Block2724 rawFrame00Block2724_adjacent_checked
theorem rawFrame00Block2724_size_checked : (rawFrame00Block2724.size==256)=true := by decide +kernel
theorem rawFrame00Block2724_boundary_checked : decide (rawFrame00Block2723[rawFrame00Block2723.size-1]!.singletonWord < rawFrame00Block2724[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2724_checked

theorem rawFrame00Block2725_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2725=true := by decide +kernel
theorem rawFrame00Block2725_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2725=true := adjacent_block_sound 0 (by decide) rawFrame00Block2725 rawFrame00Block2725_adjacent_checked
theorem rawFrame00Block2725_size_checked : (rawFrame00Block2725.size==256)=true := by decide +kernel
theorem rawFrame00Block2725_boundary_checked : decide (rawFrame00Block2724[rawFrame00Block2724.size-1]!.singletonWord < rawFrame00Block2725[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2725_checked

theorem rawFrame00Block2726_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2726=true := by decide +kernel
theorem rawFrame00Block2726_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2726=true := adjacent_block_sound 0 (by decide) rawFrame00Block2726 rawFrame00Block2726_adjacent_checked
theorem rawFrame00Block2726_size_checked : (rawFrame00Block2726.size==256)=true := by decide +kernel
theorem rawFrame00Block2726_boundary_checked : decide (rawFrame00Block2725[rawFrame00Block2725.size-1]!.singletonWord < rawFrame00Block2726[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2726_checked

theorem rawFrame00Block2727_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2727=true := by decide +kernel
theorem rawFrame00Block2727_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2727=true := adjacent_block_sound 0 (by decide) rawFrame00Block2727 rawFrame00Block2727_adjacent_checked
theorem rawFrame00Block2727_size_checked : (rawFrame00Block2727.size==256)=true := by decide +kernel
theorem rawFrame00Block2727_boundary_checked : decide (rawFrame00Block2726[rawFrame00Block2726.size-1]!.singletonWord < rawFrame00Block2727[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2727_checked

theorem rawFrame00Block2728_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2728=true := by decide +kernel
theorem rawFrame00Block2728_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2728=true := adjacent_block_sound 0 (by decide) rawFrame00Block2728 rawFrame00Block2728_adjacent_checked
theorem rawFrame00Block2728_size_checked : (rawFrame00Block2728.size==256)=true := by decide +kernel
theorem rawFrame00Block2728_boundary_checked : decide (rawFrame00Block2727[rawFrame00Block2727.size-1]!.singletonWord < rawFrame00Block2728[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2728_checked

theorem rawFrame00Block2729_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2729=true := by decide +kernel
theorem rawFrame00Block2729_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2729=true := adjacent_block_sound 0 (by decide) rawFrame00Block2729 rawFrame00Block2729_adjacent_checked
theorem rawFrame00Block2729_size_checked : (rawFrame00Block2729.size==256)=true := by decide +kernel
theorem rawFrame00Block2729_boundary_checked : decide (rawFrame00Block2728[rawFrame00Block2728.size-1]!.singletonWord < rawFrame00Block2729[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2729_checked

theorem rawFrame00Block2730_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2730=true := by decide +kernel
theorem rawFrame00Block2730_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2730=true := adjacent_block_sound 0 (by decide) rawFrame00Block2730 rawFrame00Block2730_adjacent_checked
theorem rawFrame00Block2730_size_checked : (rawFrame00Block2730.size==256)=true := by decide +kernel
theorem rawFrame00Block2730_boundary_checked : decide (rawFrame00Block2729[rawFrame00Block2729.size-1]!.singletonWord < rawFrame00Block2730[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2730_checked

theorem rawFrame00Block2731_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2731=true := by decide +kernel
theorem rawFrame00Block2731_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2731=true := adjacent_block_sound 0 (by decide) rawFrame00Block2731 rawFrame00Block2731_adjacent_checked
theorem rawFrame00Block2731_size_checked : (rawFrame00Block2731.size==256)=true := by decide +kernel
theorem rawFrame00Block2731_boundary_checked : decide (rawFrame00Block2730[rawFrame00Block2730.size-1]!.singletonWord < rawFrame00Block2731[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2731_checked

theorem rawFrame00Block2732_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2732=true := by decide +kernel
theorem rawFrame00Block2732_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2732=true := adjacent_block_sound 0 (by decide) rawFrame00Block2732 rawFrame00Block2732_adjacent_checked
theorem rawFrame00Block2732_size_checked : (rawFrame00Block2732.size==256)=true := by decide +kernel
theorem rawFrame00Block2732_boundary_checked : decide (rawFrame00Block2731[rawFrame00Block2731.size-1]!.singletonWord < rawFrame00Block2732[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2732_checked

theorem rawFrame00Block2733_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2733=true := by decide +kernel
theorem rawFrame00Block2733_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2733=true := adjacent_block_sound 0 (by decide) rawFrame00Block2733 rawFrame00Block2733_adjacent_checked
theorem rawFrame00Block2733_size_checked : (rawFrame00Block2733.size==256)=true := by decide +kernel
theorem rawFrame00Block2733_boundary_checked : decide (rawFrame00Block2732[rawFrame00Block2732.size-1]!.singletonWord < rawFrame00Block2733[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2733_checked

theorem rawFrame00Block2734_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2734=true := by decide +kernel
theorem rawFrame00Block2734_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2734=true := adjacent_block_sound 0 (by decide) rawFrame00Block2734 rawFrame00Block2734_adjacent_checked
theorem rawFrame00Block2734_size_checked : (rawFrame00Block2734.size==256)=true := by decide +kernel
theorem rawFrame00Block2734_boundary_checked : decide (rawFrame00Block2733[rawFrame00Block2733.size-1]!.singletonWord < rawFrame00Block2734[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2734_checked

theorem rawFrame00Block2735_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2735=true := by decide +kernel
theorem rawFrame00Block2735_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2735=true := adjacent_block_sound 0 (by decide) rawFrame00Block2735 rawFrame00Block2735_adjacent_checked
theorem rawFrame00Block2735_size_checked : (rawFrame00Block2735.size==256)=true := by decide +kernel
theorem rawFrame00Block2735_boundary_checked : decide (rawFrame00Block2734[rawFrame00Block2734.size-1]!.singletonWord < rawFrame00Block2735[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2735_checked

theorem rawFrame00Block2736_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2736=true := by decide +kernel
theorem rawFrame00Block2736_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2736=true := adjacent_block_sound 0 (by decide) rawFrame00Block2736 rawFrame00Block2736_adjacent_checked
theorem rawFrame00Block2736_size_checked : (rawFrame00Block2736.size==256)=true := by decide +kernel
theorem rawFrame00Block2736_boundary_checked : decide (rawFrame00Block2735[rawFrame00Block2735.size-1]!.singletonWord < rawFrame00Block2736[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2736_checked

theorem rawFrame00Block2737_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2737=true := by decide +kernel
theorem rawFrame00Block2737_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2737=true := adjacent_block_sound 0 (by decide) rawFrame00Block2737 rawFrame00Block2737_adjacent_checked
theorem rawFrame00Block2737_size_checked : (rawFrame00Block2737.size==256)=true := by decide +kernel
theorem rawFrame00Block2737_boundary_checked : decide (rawFrame00Block2736[rawFrame00Block2736.size-1]!.singletonWord < rawFrame00Block2737[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2737_checked

theorem rawFrame00Block2738_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2738=true := by decide +kernel
theorem rawFrame00Block2738_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2738=true := adjacent_block_sound 0 (by decide) rawFrame00Block2738 rawFrame00Block2738_adjacent_checked
theorem rawFrame00Block2738_size_checked : (rawFrame00Block2738.size==256)=true := by decide +kernel
theorem rawFrame00Block2738_boundary_checked : decide (rawFrame00Block2737[rawFrame00Block2737.size-1]!.singletonWord < rawFrame00Block2738[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2738_checked

theorem rawFrame00Block2739_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2739=true := by decide +kernel
theorem rawFrame00Block2739_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2739=true := adjacent_block_sound 0 (by decide) rawFrame00Block2739 rawFrame00Block2739_adjacent_checked
theorem rawFrame00Block2739_size_checked : (rawFrame00Block2739.size==256)=true := by decide +kernel
theorem rawFrame00Block2739_boundary_checked : decide (rawFrame00Block2738[rawFrame00Block2738.size-1]!.singletonWord < rawFrame00Block2739[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2739_checked

theorem rawFrame00Block2740_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2740=true := by decide +kernel
theorem rawFrame00Block2740_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2740=true := adjacent_block_sound 0 (by decide) rawFrame00Block2740 rawFrame00Block2740_adjacent_checked
theorem rawFrame00Block2740_size_checked : (rawFrame00Block2740.size==256)=true := by decide +kernel
theorem rawFrame00Block2740_boundary_checked : decide (rawFrame00Block2739[rawFrame00Block2739.size-1]!.singletonWord < rawFrame00Block2740[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2740_checked

theorem rawFrame00Block2741_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2741=true := by decide +kernel
theorem rawFrame00Block2741_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2741=true := adjacent_block_sound 0 (by decide) rawFrame00Block2741 rawFrame00Block2741_adjacent_checked
theorem rawFrame00Block2741_size_checked : (rawFrame00Block2741.size==256)=true := by decide +kernel
theorem rawFrame00Block2741_boundary_checked : decide (rawFrame00Block2740[rawFrame00Block2740.size-1]!.singletonWord < rawFrame00Block2741[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2741_checked

theorem rawFrame00Block2742_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2742=true := by decide +kernel
theorem rawFrame00Block2742_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2742=true := adjacent_block_sound 0 (by decide) rawFrame00Block2742 rawFrame00Block2742_adjacent_checked
theorem rawFrame00Block2742_size_checked : (rawFrame00Block2742.size==256)=true := by decide +kernel
theorem rawFrame00Block2742_boundary_checked : decide (rawFrame00Block2741[rawFrame00Block2741.size-1]!.singletonWord < rawFrame00Block2742[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2742_checked

theorem rawFrame00Block2743_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2743=true := by decide +kernel
theorem rawFrame00Block2743_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2743=true := adjacent_block_sound 0 (by decide) rawFrame00Block2743 rawFrame00Block2743_adjacent_checked
theorem rawFrame00Block2743_size_checked : (rawFrame00Block2743.size==256)=true := by decide +kernel
theorem rawFrame00Block2743_boundary_checked : decide (rawFrame00Block2742[rawFrame00Block2742.size-1]!.singletonWord < rawFrame00Block2743[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2743_checked

theorem rawFrame00Block2744_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2744=true := by decide +kernel
theorem rawFrame00Block2744_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2744=true := adjacent_block_sound 0 (by decide) rawFrame00Block2744 rawFrame00Block2744_adjacent_checked
theorem rawFrame00Block2744_size_checked : (rawFrame00Block2744.size==256)=true := by decide +kernel
theorem rawFrame00Block2744_boundary_checked : decide (rawFrame00Block2743[rawFrame00Block2743.size-1]!.singletonWord < rawFrame00Block2744[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2744_checked

theorem rawFrame00Block2745_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2745=true := by decide +kernel
theorem rawFrame00Block2745_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2745=true := adjacent_block_sound 0 (by decide) rawFrame00Block2745 rawFrame00Block2745_adjacent_checked
theorem rawFrame00Block2745_size_checked : (rawFrame00Block2745.size==256)=true := by decide +kernel
theorem rawFrame00Block2745_boundary_checked : decide (rawFrame00Block2744[rawFrame00Block2744.size-1]!.singletonWord < rawFrame00Block2745[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2745_checked

theorem rawFrame00Block2746_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2746=true := by decide +kernel
theorem rawFrame00Block2746_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2746=true := adjacent_block_sound 0 (by decide) rawFrame00Block2746 rawFrame00Block2746_adjacent_checked
theorem rawFrame00Block2746_size_checked : (rawFrame00Block2746.size==256)=true := by decide +kernel
theorem rawFrame00Block2746_boundary_checked : decide (rawFrame00Block2745[rawFrame00Block2745.size-1]!.singletonWord < rawFrame00Block2746[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2746_checked

theorem rawFrame00Block2747_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2747=true := by decide +kernel
theorem rawFrame00Block2747_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2747=true := adjacent_block_sound 0 (by decide) rawFrame00Block2747 rawFrame00Block2747_adjacent_checked
theorem rawFrame00Block2747_size_checked : (rawFrame00Block2747.size==256)=true := by decide +kernel
theorem rawFrame00Block2747_boundary_checked : decide (rawFrame00Block2746[rawFrame00Block2746.size-1]!.singletonWord < rawFrame00Block2747[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2747_checked

theorem rawFrame00Block2748_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2748=true := by decide +kernel
theorem rawFrame00Block2748_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2748=true := adjacent_block_sound 0 (by decide) rawFrame00Block2748 rawFrame00Block2748_adjacent_checked
theorem rawFrame00Block2748_size_checked : (rawFrame00Block2748.size==256)=true := by decide +kernel
theorem rawFrame00Block2748_boundary_checked : decide (rawFrame00Block2747[rawFrame00Block2747.size-1]!.singletonWord < rawFrame00Block2748[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2748_checked

theorem rawFrame00Block2749_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2749=true := by decide +kernel
theorem rawFrame00Block2749_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2749=true := adjacent_block_sound 0 (by decide) rawFrame00Block2749 rawFrame00Block2749_adjacent_checked
theorem rawFrame00Block2749_size_checked : (rawFrame00Block2749.size==256)=true := by decide +kernel
theorem rawFrame00Block2749_boundary_checked : decide (rawFrame00Block2748[rawFrame00Block2748.size-1]!.singletonWord < rawFrame00Block2749[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2749_checked

theorem rawFrame00Block2750_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2750=true := by decide +kernel
theorem rawFrame00Block2750_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2750=true := adjacent_block_sound 0 (by decide) rawFrame00Block2750 rawFrame00Block2750_adjacent_checked
theorem rawFrame00Block2750_size_checked : (rawFrame00Block2750.size==256)=true := by decide +kernel
theorem rawFrame00Block2750_boundary_checked : decide (rawFrame00Block2749[rawFrame00Block2749.size-1]!.singletonWord < rawFrame00Block2750[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2750_checked

theorem rawFrame00Block2751_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2751=true := by decide +kernel
theorem rawFrame00Block2751_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2751=true := adjacent_block_sound 0 (by decide) rawFrame00Block2751 rawFrame00Block2751_adjacent_checked
theorem rawFrame00Block2751_size_checked : (rawFrame00Block2751.size==256)=true := by decide +kernel
theorem rawFrame00Block2751_boundary_checked : decide (rawFrame00Block2750[rawFrame00Block2750.size-1]!.singletonWord < rawFrame00Block2751[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2751_checked

end TanukiP62.RawSyndromeCover.CertificateData
