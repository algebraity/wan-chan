import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part081
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part080
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2592_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2592=true := by decide +kernel
theorem rawFrame00Block2592_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2592=true := adjacent_block_sound 0 (by decide) rawFrame00Block2592 rawFrame00Block2592_adjacent_checked
theorem rawFrame00Block2592_size_checked : (rawFrame00Block2592.size==256)=true := by decide +kernel
theorem rawFrame00Block2592_boundary_checked : decide (rawFrame00Block2591[rawFrame00Block2591.size-1]!.singletonWord < rawFrame00Block2592[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2592_checked

theorem rawFrame00Block2593_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2593=true := by decide +kernel
theorem rawFrame00Block2593_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2593=true := adjacent_block_sound 0 (by decide) rawFrame00Block2593 rawFrame00Block2593_adjacent_checked
theorem rawFrame00Block2593_size_checked : (rawFrame00Block2593.size==256)=true := by decide +kernel
theorem rawFrame00Block2593_boundary_checked : decide (rawFrame00Block2592[rawFrame00Block2592.size-1]!.singletonWord < rawFrame00Block2593[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2593_checked

theorem rawFrame00Block2594_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2594=true := by decide +kernel
theorem rawFrame00Block2594_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2594=true := adjacent_block_sound 0 (by decide) rawFrame00Block2594 rawFrame00Block2594_adjacent_checked
theorem rawFrame00Block2594_size_checked : (rawFrame00Block2594.size==256)=true := by decide +kernel
theorem rawFrame00Block2594_boundary_checked : decide (rawFrame00Block2593[rawFrame00Block2593.size-1]!.singletonWord < rawFrame00Block2594[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2594_checked

theorem rawFrame00Block2595_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2595=true := by decide +kernel
theorem rawFrame00Block2595_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2595=true := adjacent_block_sound 0 (by decide) rawFrame00Block2595 rawFrame00Block2595_adjacent_checked
theorem rawFrame00Block2595_size_checked : (rawFrame00Block2595.size==256)=true := by decide +kernel
theorem rawFrame00Block2595_boundary_checked : decide (rawFrame00Block2594[rawFrame00Block2594.size-1]!.singletonWord < rawFrame00Block2595[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2595_checked

theorem rawFrame00Block2596_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2596=true := by decide +kernel
theorem rawFrame00Block2596_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2596=true := adjacent_block_sound 0 (by decide) rawFrame00Block2596 rawFrame00Block2596_adjacent_checked
theorem rawFrame00Block2596_size_checked : (rawFrame00Block2596.size==256)=true := by decide +kernel
theorem rawFrame00Block2596_boundary_checked : decide (rawFrame00Block2595[rawFrame00Block2595.size-1]!.singletonWord < rawFrame00Block2596[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2596_checked

theorem rawFrame00Block2597_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2597=true := by decide +kernel
theorem rawFrame00Block2597_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2597=true := adjacent_block_sound 0 (by decide) rawFrame00Block2597 rawFrame00Block2597_adjacent_checked
theorem rawFrame00Block2597_size_checked : (rawFrame00Block2597.size==256)=true := by decide +kernel
theorem rawFrame00Block2597_boundary_checked : decide (rawFrame00Block2596[rawFrame00Block2596.size-1]!.singletonWord < rawFrame00Block2597[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2597_checked

theorem rawFrame00Block2598_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2598=true := by decide +kernel
theorem rawFrame00Block2598_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2598=true := adjacent_block_sound 0 (by decide) rawFrame00Block2598 rawFrame00Block2598_adjacent_checked
theorem rawFrame00Block2598_size_checked : (rawFrame00Block2598.size==256)=true := by decide +kernel
theorem rawFrame00Block2598_boundary_checked : decide (rawFrame00Block2597[rawFrame00Block2597.size-1]!.singletonWord < rawFrame00Block2598[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2598_checked

theorem rawFrame00Block2599_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2599=true := by decide +kernel
theorem rawFrame00Block2599_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2599=true := adjacent_block_sound 0 (by decide) rawFrame00Block2599 rawFrame00Block2599_adjacent_checked
theorem rawFrame00Block2599_size_checked : (rawFrame00Block2599.size==256)=true := by decide +kernel
theorem rawFrame00Block2599_boundary_checked : decide (rawFrame00Block2598[rawFrame00Block2598.size-1]!.singletonWord < rawFrame00Block2599[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2599_checked

theorem rawFrame00Block2600_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2600=true := by decide +kernel
theorem rawFrame00Block2600_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2600=true := adjacent_block_sound 0 (by decide) rawFrame00Block2600 rawFrame00Block2600_adjacent_checked
theorem rawFrame00Block2600_size_checked : (rawFrame00Block2600.size==256)=true := by decide +kernel
theorem rawFrame00Block2600_boundary_checked : decide (rawFrame00Block2599[rawFrame00Block2599.size-1]!.singletonWord < rawFrame00Block2600[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2600_checked

theorem rawFrame00Block2601_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2601=true := by decide +kernel
theorem rawFrame00Block2601_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2601=true := adjacent_block_sound 0 (by decide) rawFrame00Block2601 rawFrame00Block2601_adjacent_checked
theorem rawFrame00Block2601_size_checked : (rawFrame00Block2601.size==256)=true := by decide +kernel
theorem rawFrame00Block2601_boundary_checked : decide (rawFrame00Block2600[rawFrame00Block2600.size-1]!.singletonWord < rawFrame00Block2601[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2601_checked

theorem rawFrame00Block2602_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2602=true := by decide +kernel
theorem rawFrame00Block2602_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2602=true := adjacent_block_sound 0 (by decide) rawFrame00Block2602 rawFrame00Block2602_adjacent_checked
theorem rawFrame00Block2602_size_checked : (rawFrame00Block2602.size==256)=true := by decide +kernel
theorem rawFrame00Block2602_boundary_checked : decide (rawFrame00Block2601[rawFrame00Block2601.size-1]!.singletonWord < rawFrame00Block2602[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2602_checked

theorem rawFrame00Block2603_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2603=true := by decide +kernel
theorem rawFrame00Block2603_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2603=true := adjacent_block_sound 0 (by decide) rawFrame00Block2603 rawFrame00Block2603_adjacent_checked
theorem rawFrame00Block2603_size_checked : (rawFrame00Block2603.size==256)=true := by decide +kernel
theorem rawFrame00Block2603_boundary_checked : decide (rawFrame00Block2602[rawFrame00Block2602.size-1]!.singletonWord < rawFrame00Block2603[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2603_checked

theorem rawFrame00Block2604_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2604=true := by decide +kernel
theorem rawFrame00Block2604_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2604=true := adjacent_block_sound 0 (by decide) rawFrame00Block2604 rawFrame00Block2604_adjacent_checked
theorem rawFrame00Block2604_size_checked : (rawFrame00Block2604.size==256)=true := by decide +kernel
theorem rawFrame00Block2604_boundary_checked : decide (rawFrame00Block2603[rawFrame00Block2603.size-1]!.singletonWord < rawFrame00Block2604[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2604_checked

theorem rawFrame00Block2605_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2605=true := by decide +kernel
theorem rawFrame00Block2605_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2605=true := adjacent_block_sound 0 (by decide) rawFrame00Block2605 rawFrame00Block2605_adjacent_checked
theorem rawFrame00Block2605_size_checked : (rawFrame00Block2605.size==256)=true := by decide +kernel
theorem rawFrame00Block2605_boundary_checked : decide (rawFrame00Block2604[rawFrame00Block2604.size-1]!.singletonWord < rawFrame00Block2605[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2605_checked

theorem rawFrame00Block2606_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2606=true := by decide +kernel
theorem rawFrame00Block2606_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2606=true := adjacent_block_sound 0 (by decide) rawFrame00Block2606 rawFrame00Block2606_adjacent_checked
theorem rawFrame00Block2606_size_checked : (rawFrame00Block2606.size==256)=true := by decide +kernel
theorem rawFrame00Block2606_boundary_checked : decide (rawFrame00Block2605[rawFrame00Block2605.size-1]!.singletonWord < rawFrame00Block2606[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2606_checked

theorem rawFrame00Block2607_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2607=true := by decide +kernel
theorem rawFrame00Block2607_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2607=true := adjacent_block_sound 0 (by decide) rawFrame00Block2607 rawFrame00Block2607_adjacent_checked
theorem rawFrame00Block2607_size_checked : (rawFrame00Block2607.size==256)=true := by decide +kernel
theorem rawFrame00Block2607_boundary_checked : decide (rawFrame00Block2606[rawFrame00Block2606.size-1]!.singletonWord < rawFrame00Block2607[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2607_checked

theorem rawFrame00Block2608_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2608=true := by decide +kernel
theorem rawFrame00Block2608_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2608=true := adjacent_block_sound 0 (by decide) rawFrame00Block2608 rawFrame00Block2608_adjacent_checked
theorem rawFrame00Block2608_size_checked : (rawFrame00Block2608.size==256)=true := by decide +kernel
theorem rawFrame00Block2608_boundary_checked : decide (rawFrame00Block2607[rawFrame00Block2607.size-1]!.singletonWord < rawFrame00Block2608[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2608_checked

theorem rawFrame00Block2609_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2609=true := by decide +kernel
theorem rawFrame00Block2609_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2609=true := adjacent_block_sound 0 (by decide) rawFrame00Block2609 rawFrame00Block2609_adjacent_checked
theorem rawFrame00Block2609_size_checked : (rawFrame00Block2609.size==256)=true := by decide +kernel
theorem rawFrame00Block2609_boundary_checked : decide (rawFrame00Block2608[rawFrame00Block2608.size-1]!.singletonWord < rawFrame00Block2609[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2609_checked

theorem rawFrame00Block2610_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2610=true := by decide +kernel
theorem rawFrame00Block2610_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2610=true := adjacent_block_sound 0 (by decide) rawFrame00Block2610 rawFrame00Block2610_adjacent_checked
theorem rawFrame00Block2610_size_checked : (rawFrame00Block2610.size==256)=true := by decide +kernel
theorem rawFrame00Block2610_boundary_checked : decide (rawFrame00Block2609[rawFrame00Block2609.size-1]!.singletonWord < rawFrame00Block2610[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2610_checked

theorem rawFrame00Block2611_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2611=true := by decide +kernel
theorem rawFrame00Block2611_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2611=true := adjacent_block_sound 0 (by decide) rawFrame00Block2611 rawFrame00Block2611_adjacent_checked
theorem rawFrame00Block2611_size_checked : (rawFrame00Block2611.size==256)=true := by decide +kernel
theorem rawFrame00Block2611_boundary_checked : decide (rawFrame00Block2610[rawFrame00Block2610.size-1]!.singletonWord < rawFrame00Block2611[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2611_checked

theorem rawFrame00Block2612_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2612=true := by decide +kernel
theorem rawFrame00Block2612_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2612=true := adjacent_block_sound 0 (by decide) rawFrame00Block2612 rawFrame00Block2612_adjacent_checked
theorem rawFrame00Block2612_size_checked : (rawFrame00Block2612.size==256)=true := by decide +kernel
theorem rawFrame00Block2612_boundary_checked : decide (rawFrame00Block2611[rawFrame00Block2611.size-1]!.singletonWord < rawFrame00Block2612[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2612_checked

theorem rawFrame00Block2613_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2613=true := by decide +kernel
theorem rawFrame00Block2613_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2613=true := adjacent_block_sound 0 (by decide) rawFrame00Block2613 rawFrame00Block2613_adjacent_checked
theorem rawFrame00Block2613_size_checked : (rawFrame00Block2613.size==256)=true := by decide +kernel
theorem rawFrame00Block2613_boundary_checked : decide (rawFrame00Block2612[rawFrame00Block2612.size-1]!.singletonWord < rawFrame00Block2613[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2613_checked

theorem rawFrame00Block2614_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2614=true := by decide +kernel
theorem rawFrame00Block2614_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2614=true := adjacent_block_sound 0 (by decide) rawFrame00Block2614 rawFrame00Block2614_adjacent_checked
theorem rawFrame00Block2614_size_checked : (rawFrame00Block2614.size==256)=true := by decide +kernel
theorem rawFrame00Block2614_boundary_checked : decide (rawFrame00Block2613[rawFrame00Block2613.size-1]!.singletonWord < rawFrame00Block2614[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2614_checked

theorem rawFrame00Block2615_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2615=true := by decide +kernel
theorem rawFrame00Block2615_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2615=true := adjacent_block_sound 0 (by decide) rawFrame00Block2615 rawFrame00Block2615_adjacent_checked
theorem rawFrame00Block2615_size_checked : (rawFrame00Block2615.size==256)=true := by decide +kernel
theorem rawFrame00Block2615_boundary_checked : decide (rawFrame00Block2614[rawFrame00Block2614.size-1]!.singletonWord < rawFrame00Block2615[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2615_checked

theorem rawFrame00Block2616_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2616=true := by decide +kernel
theorem rawFrame00Block2616_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2616=true := adjacent_block_sound 0 (by decide) rawFrame00Block2616 rawFrame00Block2616_adjacent_checked
theorem rawFrame00Block2616_size_checked : (rawFrame00Block2616.size==256)=true := by decide +kernel
theorem rawFrame00Block2616_boundary_checked : decide (rawFrame00Block2615[rawFrame00Block2615.size-1]!.singletonWord < rawFrame00Block2616[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2616_checked

theorem rawFrame00Block2617_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2617=true := by decide +kernel
theorem rawFrame00Block2617_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2617=true := adjacent_block_sound 0 (by decide) rawFrame00Block2617 rawFrame00Block2617_adjacent_checked
theorem rawFrame00Block2617_size_checked : (rawFrame00Block2617.size==256)=true := by decide +kernel
theorem rawFrame00Block2617_boundary_checked : decide (rawFrame00Block2616[rawFrame00Block2616.size-1]!.singletonWord < rawFrame00Block2617[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2617_checked

theorem rawFrame00Block2618_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2618=true := by decide +kernel
theorem rawFrame00Block2618_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2618=true := adjacent_block_sound 0 (by decide) rawFrame00Block2618 rawFrame00Block2618_adjacent_checked
theorem rawFrame00Block2618_size_checked : (rawFrame00Block2618.size==256)=true := by decide +kernel
theorem rawFrame00Block2618_boundary_checked : decide (rawFrame00Block2617[rawFrame00Block2617.size-1]!.singletonWord < rawFrame00Block2618[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2618_checked

theorem rawFrame00Block2619_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2619=true := by decide +kernel
theorem rawFrame00Block2619_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2619=true := adjacent_block_sound 0 (by decide) rawFrame00Block2619 rawFrame00Block2619_adjacent_checked
theorem rawFrame00Block2619_size_checked : (rawFrame00Block2619.size==256)=true := by decide +kernel
theorem rawFrame00Block2619_boundary_checked : decide (rawFrame00Block2618[rawFrame00Block2618.size-1]!.singletonWord < rawFrame00Block2619[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2619_checked

theorem rawFrame00Block2620_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2620=true := by decide +kernel
theorem rawFrame00Block2620_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2620=true := adjacent_block_sound 0 (by decide) rawFrame00Block2620 rawFrame00Block2620_adjacent_checked
theorem rawFrame00Block2620_size_checked : (rawFrame00Block2620.size==256)=true := by decide +kernel
theorem rawFrame00Block2620_boundary_checked : decide (rawFrame00Block2619[rawFrame00Block2619.size-1]!.singletonWord < rawFrame00Block2620[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2620_checked

theorem rawFrame00Block2621_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2621=true := by decide +kernel
theorem rawFrame00Block2621_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2621=true := adjacent_block_sound 0 (by decide) rawFrame00Block2621 rawFrame00Block2621_adjacent_checked
theorem rawFrame00Block2621_size_checked : (rawFrame00Block2621.size==256)=true := by decide +kernel
theorem rawFrame00Block2621_boundary_checked : decide (rawFrame00Block2620[rawFrame00Block2620.size-1]!.singletonWord < rawFrame00Block2621[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2621_checked

theorem rawFrame00Block2622_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2622=true := by decide +kernel
theorem rawFrame00Block2622_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2622=true := adjacent_block_sound 0 (by decide) rawFrame00Block2622 rawFrame00Block2622_adjacent_checked
theorem rawFrame00Block2622_size_checked : (rawFrame00Block2622.size==256)=true := by decide +kernel
theorem rawFrame00Block2622_boundary_checked : decide (rawFrame00Block2621[rawFrame00Block2621.size-1]!.singletonWord < rawFrame00Block2622[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2622_checked

theorem rawFrame00Block2623_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2623=true := by decide +kernel
theorem rawFrame00Block2623_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2623=true := adjacent_block_sound 0 (by decide) rawFrame00Block2623 rawFrame00Block2623_adjacent_checked
theorem rawFrame00Block2623_size_checked : (rawFrame00Block2623.size==256)=true := by decide +kernel
theorem rawFrame00Block2623_boundary_checked : decide (rawFrame00Block2622[rawFrame00Block2622.size-1]!.singletonWord < rawFrame00Block2623[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2623_checked

end TanukiP62.RawSyndromeCover.CertificateData
