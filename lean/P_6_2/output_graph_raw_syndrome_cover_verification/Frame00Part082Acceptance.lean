import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part082
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part081
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2624_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2624=true := by decide +kernel
theorem rawFrame00Block2624_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2624=true := adjacent_block_sound 0 (by decide) rawFrame00Block2624 rawFrame00Block2624_adjacent_checked
theorem rawFrame00Block2624_size_checked : (rawFrame00Block2624.size==256)=true := by decide +kernel
theorem rawFrame00Block2624_boundary_checked : decide (rawFrame00Block2623[rawFrame00Block2623.size-1]!.singletonWord < rawFrame00Block2624[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2624_checked

theorem rawFrame00Block2625_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2625=true := by decide +kernel
theorem rawFrame00Block2625_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2625=true := adjacent_block_sound 0 (by decide) rawFrame00Block2625 rawFrame00Block2625_adjacent_checked
theorem rawFrame00Block2625_size_checked : (rawFrame00Block2625.size==256)=true := by decide +kernel
theorem rawFrame00Block2625_boundary_checked : decide (rawFrame00Block2624[rawFrame00Block2624.size-1]!.singletonWord < rawFrame00Block2625[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2625_checked

theorem rawFrame00Block2626_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2626=true := by decide +kernel
theorem rawFrame00Block2626_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2626=true := adjacent_block_sound 0 (by decide) rawFrame00Block2626 rawFrame00Block2626_adjacent_checked
theorem rawFrame00Block2626_size_checked : (rawFrame00Block2626.size==256)=true := by decide +kernel
theorem rawFrame00Block2626_boundary_checked : decide (rawFrame00Block2625[rawFrame00Block2625.size-1]!.singletonWord < rawFrame00Block2626[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2626_checked

theorem rawFrame00Block2627_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2627=true := by decide +kernel
theorem rawFrame00Block2627_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2627=true := adjacent_block_sound 0 (by decide) rawFrame00Block2627 rawFrame00Block2627_adjacent_checked
theorem rawFrame00Block2627_size_checked : (rawFrame00Block2627.size==256)=true := by decide +kernel
theorem rawFrame00Block2627_boundary_checked : decide (rawFrame00Block2626[rawFrame00Block2626.size-1]!.singletonWord < rawFrame00Block2627[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2627_checked

theorem rawFrame00Block2628_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2628=true := by decide +kernel
theorem rawFrame00Block2628_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2628=true := adjacent_block_sound 0 (by decide) rawFrame00Block2628 rawFrame00Block2628_adjacent_checked
theorem rawFrame00Block2628_size_checked : (rawFrame00Block2628.size==256)=true := by decide +kernel
theorem rawFrame00Block2628_boundary_checked : decide (rawFrame00Block2627[rawFrame00Block2627.size-1]!.singletonWord < rawFrame00Block2628[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2628_checked

theorem rawFrame00Block2629_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2629=true := by decide +kernel
theorem rawFrame00Block2629_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2629=true := adjacent_block_sound 0 (by decide) rawFrame00Block2629 rawFrame00Block2629_adjacent_checked
theorem rawFrame00Block2629_size_checked : (rawFrame00Block2629.size==256)=true := by decide +kernel
theorem rawFrame00Block2629_boundary_checked : decide (rawFrame00Block2628[rawFrame00Block2628.size-1]!.singletonWord < rawFrame00Block2629[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2629_checked

theorem rawFrame00Block2630_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2630=true := by decide +kernel
theorem rawFrame00Block2630_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2630=true := adjacent_block_sound 0 (by decide) rawFrame00Block2630 rawFrame00Block2630_adjacent_checked
theorem rawFrame00Block2630_size_checked : (rawFrame00Block2630.size==256)=true := by decide +kernel
theorem rawFrame00Block2630_boundary_checked : decide (rawFrame00Block2629[rawFrame00Block2629.size-1]!.singletonWord < rawFrame00Block2630[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2630_checked

theorem rawFrame00Block2631_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2631=true := by decide +kernel
theorem rawFrame00Block2631_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2631=true := adjacent_block_sound 0 (by decide) rawFrame00Block2631 rawFrame00Block2631_adjacent_checked
theorem rawFrame00Block2631_size_checked : (rawFrame00Block2631.size==256)=true := by decide +kernel
theorem rawFrame00Block2631_boundary_checked : decide (rawFrame00Block2630[rawFrame00Block2630.size-1]!.singletonWord < rawFrame00Block2631[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2631_checked

theorem rawFrame00Block2632_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2632=true := by decide +kernel
theorem rawFrame00Block2632_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2632=true := adjacent_block_sound 0 (by decide) rawFrame00Block2632 rawFrame00Block2632_adjacent_checked
theorem rawFrame00Block2632_size_checked : (rawFrame00Block2632.size==256)=true := by decide +kernel
theorem rawFrame00Block2632_boundary_checked : decide (rawFrame00Block2631[rawFrame00Block2631.size-1]!.singletonWord < rawFrame00Block2632[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2632_checked

theorem rawFrame00Block2633_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2633=true := by decide +kernel
theorem rawFrame00Block2633_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2633=true := adjacent_block_sound 0 (by decide) rawFrame00Block2633 rawFrame00Block2633_adjacent_checked
theorem rawFrame00Block2633_size_checked : (rawFrame00Block2633.size==256)=true := by decide +kernel
theorem rawFrame00Block2633_boundary_checked : decide (rawFrame00Block2632[rawFrame00Block2632.size-1]!.singletonWord < rawFrame00Block2633[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2633_checked

theorem rawFrame00Block2634_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2634=true := by decide +kernel
theorem rawFrame00Block2634_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2634=true := adjacent_block_sound 0 (by decide) rawFrame00Block2634 rawFrame00Block2634_adjacent_checked
theorem rawFrame00Block2634_size_checked : (rawFrame00Block2634.size==256)=true := by decide +kernel
theorem rawFrame00Block2634_boundary_checked : decide (rawFrame00Block2633[rawFrame00Block2633.size-1]!.singletonWord < rawFrame00Block2634[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2634_checked

theorem rawFrame00Block2635_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2635=true := by decide +kernel
theorem rawFrame00Block2635_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2635=true := adjacent_block_sound 0 (by decide) rawFrame00Block2635 rawFrame00Block2635_adjacent_checked
theorem rawFrame00Block2635_size_checked : (rawFrame00Block2635.size==256)=true := by decide +kernel
theorem rawFrame00Block2635_boundary_checked : decide (rawFrame00Block2634[rawFrame00Block2634.size-1]!.singletonWord < rawFrame00Block2635[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2635_checked

theorem rawFrame00Block2636_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2636=true := by decide +kernel
theorem rawFrame00Block2636_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2636=true := adjacent_block_sound 0 (by decide) rawFrame00Block2636 rawFrame00Block2636_adjacent_checked
theorem rawFrame00Block2636_size_checked : (rawFrame00Block2636.size==256)=true := by decide +kernel
theorem rawFrame00Block2636_boundary_checked : decide (rawFrame00Block2635[rawFrame00Block2635.size-1]!.singletonWord < rawFrame00Block2636[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2636_checked

theorem rawFrame00Block2637_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2637=true := by decide +kernel
theorem rawFrame00Block2637_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2637=true := adjacent_block_sound 0 (by decide) rawFrame00Block2637 rawFrame00Block2637_adjacent_checked
theorem rawFrame00Block2637_size_checked : (rawFrame00Block2637.size==256)=true := by decide +kernel
theorem rawFrame00Block2637_boundary_checked : decide (rawFrame00Block2636[rawFrame00Block2636.size-1]!.singletonWord < rawFrame00Block2637[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2637_checked

theorem rawFrame00Block2638_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2638=true := by decide +kernel
theorem rawFrame00Block2638_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2638=true := adjacent_block_sound 0 (by decide) rawFrame00Block2638 rawFrame00Block2638_adjacent_checked
theorem rawFrame00Block2638_size_checked : (rawFrame00Block2638.size==256)=true := by decide +kernel
theorem rawFrame00Block2638_boundary_checked : decide (rawFrame00Block2637[rawFrame00Block2637.size-1]!.singletonWord < rawFrame00Block2638[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2638_checked

theorem rawFrame00Block2639_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2639=true := by decide +kernel
theorem rawFrame00Block2639_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2639=true := adjacent_block_sound 0 (by decide) rawFrame00Block2639 rawFrame00Block2639_adjacent_checked
theorem rawFrame00Block2639_size_checked : (rawFrame00Block2639.size==256)=true := by decide +kernel
theorem rawFrame00Block2639_boundary_checked : decide (rawFrame00Block2638[rawFrame00Block2638.size-1]!.singletonWord < rawFrame00Block2639[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2639_checked

theorem rawFrame00Block2640_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2640=true := by decide +kernel
theorem rawFrame00Block2640_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2640=true := adjacent_block_sound 0 (by decide) rawFrame00Block2640 rawFrame00Block2640_adjacent_checked
theorem rawFrame00Block2640_size_checked : (rawFrame00Block2640.size==256)=true := by decide +kernel
theorem rawFrame00Block2640_boundary_checked : decide (rawFrame00Block2639[rawFrame00Block2639.size-1]!.singletonWord < rawFrame00Block2640[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2640_checked

theorem rawFrame00Block2641_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2641=true := by decide +kernel
theorem rawFrame00Block2641_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2641=true := adjacent_block_sound 0 (by decide) rawFrame00Block2641 rawFrame00Block2641_adjacent_checked
theorem rawFrame00Block2641_size_checked : (rawFrame00Block2641.size==256)=true := by decide +kernel
theorem rawFrame00Block2641_boundary_checked : decide (rawFrame00Block2640[rawFrame00Block2640.size-1]!.singletonWord < rawFrame00Block2641[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2641_checked

theorem rawFrame00Block2642_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2642=true := by decide +kernel
theorem rawFrame00Block2642_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2642=true := adjacent_block_sound 0 (by decide) rawFrame00Block2642 rawFrame00Block2642_adjacent_checked
theorem rawFrame00Block2642_size_checked : (rawFrame00Block2642.size==256)=true := by decide +kernel
theorem rawFrame00Block2642_boundary_checked : decide (rawFrame00Block2641[rawFrame00Block2641.size-1]!.singletonWord < rawFrame00Block2642[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2642_checked

theorem rawFrame00Block2643_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2643=true := by decide +kernel
theorem rawFrame00Block2643_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2643=true := adjacent_block_sound 0 (by decide) rawFrame00Block2643 rawFrame00Block2643_adjacent_checked
theorem rawFrame00Block2643_size_checked : (rawFrame00Block2643.size==256)=true := by decide +kernel
theorem rawFrame00Block2643_boundary_checked : decide (rawFrame00Block2642[rawFrame00Block2642.size-1]!.singletonWord < rawFrame00Block2643[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2643_checked

theorem rawFrame00Block2644_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2644=true := by decide +kernel
theorem rawFrame00Block2644_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2644=true := adjacent_block_sound 0 (by decide) rawFrame00Block2644 rawFrame00Block2644_adjacent_checked
theorem rawFrame00Block2644_size_checked : (rawFrame00Block2644.size==256)=true := by decide +kernel
theorem rawFrame00Block2644_boundary_checked : decide (rawFrame00Block2643[rawFrame00Block2643.size-1]!.singletonWord < rawFrame00Block2644[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2644_checked

theorem rawFrame00Block2645_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2645=true := by decide +kernel
theorem rawFrame00Block2645_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2645=true := adjacent_block_sound 0 (by decide) rawFrame00Block2645 rawFrame00Block2645_adjacent_checked
theorem rawFrame00Block2645_size_checked : (rawFrame00Block2645.size==256)=true := by decide +kernel
theorem rawFrame00Block2645_boundary_checked : decide (rawFrame00Block2644[rawFrame00Block2644.size-1]!.singletonWord < rawFrame00Block2645[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2645_checked

theorem rawFrame00Block2646_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2646=true := by decide +kernel
theorem rawFrame00Block2646_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2646=true := adjacent_block_sound 0 (by decide) rawFrame00Block2646 rawFrame00Block2646_adjacent_checked
theorem rawFrame00Block2646_size_checked : (rawFrame00Block2646.size==256)=true := by decide +kernel
theorem rawFrame00Block2646_boundary_checked : decide (rawFrame00Block2645[rawFrame00Block2645.size-1]!.singletonWord < rawFrame00Block2646[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2646_checked

theorem rawFrame00Block2647_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2647=true := by decide +kernel
theorem rawFrame00Block2647_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2647=true := adjacent_block_sound 0 (by decide) rawFrame00Block2647 rawFrame00Block2647_adjacent_checked
theorem rawFrame00Block2647_size_checked : (rawFrame00Block2647.size==256)=true := by decide +kernel
theorem rawFrame00Block2647_boundary_checked : decide (rawFrame00Block2646[rawFrame00Block2646.size-1]!.singletonWord < rawFrame00Block2647[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2647_checked

theorem rawFrame00Block2648_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2648=true := by decide +kernel
theorem rawFrame00Block2648_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2648=true := adjacent_block_sound 0 (by decide) rawFrame00Block2648 rawFrame00Block2648_adjacent_checked
theorem rawFrame00Block2648_size_checked : (rawFrame00Block2648.size==256)=true := by decide +kernel
theorem rawFrame00Block2648_boundary_checked : decide (rawFrame00Block2647[rawFrame00Block2647.size-1]!.singletonWord < rawFrame00Block2648[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2648_checked

theorem rawFrame00Block2649_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2649=true := by decide +kernel
theorem rawFrame00Block2649_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2649=true := adjacent_block_sound 0 (by decide) rawFrame00Block2649 rawFrame00Block2649_adjacent_checked
theorem rawFrame00Block2649_size_checked : (rawFrame00Block2649.size==256)=true := by decide +kernel
theorem rawFrame00Block2649_boundary_checked : decide (rawFrame00Block2648[rawFrame00Block2648.size-1]!.singletonWord < rawFrame00Block2649[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2649_checked

theorem rawFrame00Block2650_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2650=true := by decide +kernel
theorem rawFrame00Block2650_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2650=true := adjacent_block_sound 0 (by decide) rawFrame00Block2650 rawFrame00Block2650_adjacent_checked
theorem rawFrame00Block2650_size_checked : (rawFrame00Block2650.size==256)=true := by decide +kernel
theorem rawFrame00Block2650_boundary_checked : decide (rawFrame00Block2649[rawFrame00Block2649.size-1]!.singletonWord < rawFrame00Block2650[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2650_checked

theorem rawFrame00Block2651_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2651=true := by decide +kernel
theorem rawFrame00Block2651_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2651=true := adjacent_block_sound 0 (by decide) rawFrame00Block2651 rawFrame00Block2651_adjacent_checked
theorem rawFrame00Block2651_size_checked : (rawFrame00Block2651.size==256)=true := by decide +kernel
theorem rawFrame00Block2651_boundary_checked : decide (rawFrame00Block2650[rawFrame00Block2650.size-1]!.singletonWord < rawFrame00Block2651[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2651_checked

theorem rawFrame00Block2652_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2652=true := by decide +kernel
theorem rawFrame00Block2652_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2652=true := adjacent_block_sound 0 (by decide) rawFrame00Block2652 rawFrame00Block2652_adjacent_checked
theorem rawFrame00Block2652_size_checked : (rawFrame00Block2652.size==256)=true := by decide +kernel
theorem rawFrame00Block2652_boundary_checked : decide (rawFrame00Block2651[rawFrame00Block2651.size-1]!.singletonWord < rawFrame00Block2652[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2652_checked

theorem rawFrame00Block2653_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2653=true := by decide +kernel
theorem rawFrame00Block2653_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2653=true := adjacent_block_sound 0 (by decide) rawFrame00Block2653 rawFrame00Block2653_adjacent_checked
theorem rawFrame00Block2653_size_checked : (rawFrame00Block2653.size==256)=true := by decide +kernel
theorem rawFrame00Block2653_boundary_checked : decide (rawFrame00Block2652[rawFrame00Block2652.size-1]!.singletonWord < rawFrame00Block2653[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2653_checked

theorem rawFrame00Block2654_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2654=true := by decide +kernel
theorem rawFrame00Block2654_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2654=true := adjacent_block_sound 0 (by decide) rawFrame00Block2654 rawFrame00Block2654_adjacent_checked
theorem rawFrame00Block2654_size_checked : (rawFrame00Block2654.size==256)=true := by decide +kernel
theorem rawFrame00Block2654_boundary_checked : decide (rawFrame00Block2653[rawFrame00Block2653.size-1]!.singletonWord < rawFrame00Block2654[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2654_checked

theorem rawFrame00Block2655_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2655=true := by decide +kernel
theorem rawFrame00Block2655_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2655=true := adjacent_block_sound 0 (by decide) rawFrame00Block2655 rawFrame00Block2655_adjacent_checked
theorem rawFrame00Block2655_size_checked : (rawFrame00Block2655.size==256)=true := by decide +kernel
theorem rawFrame00Block2655_boundary_checked : decide (rawFrame00Block2654[rawFrame00Block2654.size-1]!.singletonWord < rawFrame00Block2655[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2655_checked

end TanukiP62.RawSyndromeCover.CertificateData
