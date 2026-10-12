import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part084
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part083
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2688_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2688=true := by decide +kernel
theorem rawFrame00Block2688_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2688=true := adjacent_block_sound 0 (by decide) rawFrame00Block2688 rawFrame00Block2688_adjacent_checked
theorem rawFrame00Block2688_size_checked : (rawFrame00Block2688.size==256)=true := by decide +kernel
theorem rawFrame00Block2688_boundary_checked : decide (rawFrame00Block2687[rawFrame00Block2687.size-1]!.singletonWord < rawFrame00Block2688[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2688_checked

theorem rawFrame00Block2689_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2689=true := by decide +kernel
theorem rawFrame00Block2689_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2689=true := adjacent_block_sound 0 (by decide) rawFrame00Block2689 rawFrame00Block2689_adjacent_checked
theorem rawFrame00Block2689_size_checked : (rawFrame00Block2689.size==256)=true := by decide +kernel
theorem rawFrame00Block2689_boundary_checked : decide (rawFrame00Block2688[rawFrame00Block2688.size-1]!.singletonWord < rawFrame00Block2689[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2689_checked

theorem rawFrame00Block2690_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2690=true := by decide +kernel
theorem rawFrame00Block2690_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2690=true := adjacent_block_sound 0 (by decide) rawFrame00Block2690 rawFrame00Block2690_adjacent_checked
theorem rawFrame00Block2690_size_checked : (rawFrame00Block2690.size==256)=true := by decide +kernel
theorem rawFrame00Block2690_boundary_checked : decide (rawFrame00Block2689[rawFrame00Block2689.size-1]!.singletonWord < rawFrame00Block2690[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2690_checked

theorem rawFrame00Block2691_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2691=true := by decide +kernel
theorem rawFrame00Block2691_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2691=true := adjacent_block_sound 0 (by decide) rawFrame00Block2691 rawFrame00Block2691_adjacent_checked
theorem rawFrame00Block2691_size_checked : (rawFrame00Block2691.size==256)=true := by decide +kernel
theorem rawFrame00Block2691_boundary_checked : decide (rawFrame00Block2690[rawFrame00Block2690.size-1]!.singletonWord < rawFrame00Block2691[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2691_checked

theorem rawFrame00Block2692_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2692=true := by decide +kernel
theorem rawFrame00Block2692_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2692=true := adjacent_block_sound 0 (by decide) rawFrame00Block2692 rawFrame00Block2692_adjacent_checked
theorem rawFrame00Block2692_size_checked : (rawFrame00Block2692.size==256)=true := by decide +kernel
theorem rawFrame00Block2692_boundary_checked : decide (rawFrame00Block2691[rawFrame00Block2691.size-1]!.singletonWord < rawFrame00Block2692[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2692_checked

theorem rawFrame00Block2693_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2693=true := by decide +kernel
theorem rawFrame00Block2693_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2693=true := adjacent_block_sound 0 (by decide) rawFrame00Block2693 rawFrame00Block2693_adjacent_checked
theorem rawFrame00Block2693_size_checked : (rawFrame00Block2693.size==256)=true := by decide +kernel
theorem rawFrame00Block2693_boundary_checked : decide (rawFrame00Block2692[rawFrame00Block2692.size-1]!.singletonWord < rawFrame00Block2693[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2693_checked

theorem rawFrame00Block2694_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2694=true := by decide +kernel
theorem rawFrame00Block2694_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2694=true := adjacent_block_sound 0 (by decide) rawFrame00Block2694 rawFrame00Block2694_adjacent_checked
theorem rawFrame00Block2694_size_checked : (rawFrame00Block2694.size==256)=true := by decide +kernel
theorem rawFrame00Block2694_boundary_checked : decide (rawFrame00Block2693[rawFrame00Block2693.size-1]!.singletonWord < rawFrame00Block2694[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2694_checked

theorem rawFrame00Block2695_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2695=true := by decide +kernel
theorem rawFrame00Block2695_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2695=true := adjacent_block_sound 0 (by decide) rawFrame00Block2695 rawFrame00Block2695_adjacent_checked
theorem rawFrame00Block2695_size_checked : (rawFrame00Block2695.size==256)=true := by decide +kernel
theorem rawFrame00Block2695_boundary_checked : decide (rawFrame00Block2694[rawFrame00Block2694.size-1]!.singletonWord < rawFrame00Block2695[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2695_checked

theorem rawFrame00Block2696_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2696=true := by decide +kernel
theorem rawFrame00Block2696_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2696=true := adjacent_block_sound 0 (by decide) rawFrame00Block2696 rawFrame00Block2696_adjacent_checked
theorem rawFrame00Block2696_size_checked : (rawFrame00Block2696.size==256)=true := by decide +kernel
theorem rawFrame00Block2696_boundary_checked : decide (rawFrame00Block2695[rawFrame00Block2695.size-1]!.singletonWord < rawFrame00Block2696[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2696_checked

theorem rawFrame00Block2697_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2697=true := by decide +kernel
theorem rawFrame00Block2697_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2697=true := adjacent_block_sound 0 (by decide) rawFrame00Block2697 rawFrame00Block2697_adjacent_checked
theorem rawFrame00Block2697_size_checked : (rawFrame00Block2697.size==256)=true := by decide +kernel
theorem rawFrame00Block2697_boundary_checked : decide (rawFrame00Block2696[rawFrame00Block2696.size-1]!.singletonWord < rawFrame00Block2697[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2697_checked

theorem rawFrame00Block2698_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2698=true := by decide +kernel
theorem rawFrame00Block2698_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2698=true := adjacent_block_sound 0 (by decide) rawFrame00Block2698 rawFrame00Block2698_adjacent_checked
theorem rawFrame00Block2698_size_checked : (rawFrame00Block2698.size==256)=true := by decide +kernel
theorem rawFrame00Block2698_boundary_checked : decide (rawFrame00Block2697[rawFrame00Block2697.size-1]!.singletonWord < rawFrame00Block2698[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2698_checked

theorem rawFrame00Block2699_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2699=true := by decide +kernel
theorem rawFrame00Block2699_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2699=true := adjacent_block_sound 0 (by decide) rawFrame00Block2699 rawFrame00Block2699_adjacent_checked
theorem rawFrame00Block2699_size_checked : (rawFrame00Block2699.size==256)=true := by decide +kernel
theorem rawFrame00Block2699_boundary_checked : decide (rawFrame00Block2698[rawFrame00Block2698.size-1]!.singletonWord < rawFrame00Block2699[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2699_checked

theorem rawFrame00Block2700_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2700=true := by decide +kernel
theorem rawFrame00Block2700_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2700=true := adjacent_block_sound 0 (by decide) rawFrame00Block2700 rawFrame00Block2700_adjacent_checked
theorem rawFrame00Block2700_size_checked : (rawFrame00Block2700.size==256)=true := by decide +kernel
theorem rawFrame00Block2700_boundary_checked : decide (rawFrame00Block2699[rawFrame00Block2699.size-1]!.singletonWord < rawFrame00Block2700[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2700_checked

theorem rawFrame00Block2701_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2701=true := by decide +kernel
theorem rawFrame00Block2701_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2701=true := adjacent_block_sound 0 (by decide) rawFrame00Block2701 rawFrame00Block2701_adjacent_checked
theorem rawFrame00Block2701_size_checked : (rawFrame00Block2701.size==256)=true := by decide +kernel
theorem rawFrame00Block2701_boundary_checked : decide (rawFrame00Block2700[rawFrame00Block2700.size-1]!.singletonWord < rawFrame00Block2701[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2701_checked

theorem rawFrame00Block2702_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2702=true := by decide +kernel
theorem rawFrame00Block2702_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2702=true := adjacent_block_sound 0 (by decide) rawFrame00Block2702 rawFrame00Block2702_adjacent_checked
theorem rawFrame00Block2702_size_checked : (rawFrame00Block2702.size==256)=true := by decide +kernel
theorem rawFrame00Block2702_boundary_checked : decide (rawFrame00Block2701[rawFrame00Block2701.size-1]!.singletonWord < rawFrame00Block2702[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2702_checked

theorem rawFrame00Block2703_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2703=true := by decide +kernel
theorem rawFrame00Block2703_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2703=true := adjacent_block_sound 0 (by decide) rawFrame00Block2703 rawFrame00Block2703_adjacent_checked
theorem rawFrame00Block2703_size_checked : (rawFrame00Block2703.size==256)=true := by decide +kernel
theorem rawFrame00Block2703_boundary_checked : decide (rawFrame00Block2702[rawFrame00Block2702.size-1]!.singletonWord < rawFrame00Block2703[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2703_checked

theorem rawFrame00Block2704_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2704=true := by decide +kernel
theorem rawFrame00Block2704_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2704=true := adjacent_block_sound 0 (by decide) rawFrame00Block2704 rawFrame00Block2704_adjacent_checked
theorem rawFrame00Block2704_size_checked : (rawFrame00Block2704.size==256)=true := by decide +kernel
theorem rawFrame00Block2704_boundary_checked : decide (rawFrame00Block2703[rawFrame00Block2703.size-1]!.singletonWord < rawFrame00Block2704[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2704_checked

theorem rawFrame00Block2705_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2705=true := by decide +kernel
theorem rawFrame00Block2705_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2705=true := adjacent_block_sound 0 (by decide) rawFrame00Block2705 rawFrame00Block2705_adjacent_checked
theorem rawFrame00Block2705_size_checked : (rawFrame00Block2705.size==256)=true := by decide +kernel
theorem rawFrame00Block2705_boundary_checked : decide (rawFrame00Block2704[rawFrame00Block2704.size-1]!.singletonWord < rawFrame00Block2705[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2705_checked

theorem rawFrame00Block2706_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2706=true := by decide +kernel
theorem rawFrame00Block2706_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2706=true := adjacent_block_sound 0 (by decide) rawFrame00Block2706 rawFrame00Block2706_adjacent_checked
theorem rawFrame00Block2706_size_checked : (rawFrame00Block2706.size==256)=true := by decide +kernel
theorem rawFrame00Block2706_boundary_checked : decide (rawFrame00Block2705[rawFrame00Block2705.size-1]!.singletonWord < rawFrame00Block2706[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2706_checked

theorem rawFrame00Block2707_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2707=true := by decide +kernel
theorem rawFrame00Block2707_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2707=true := adjacent_block_sound 0 (by decide) rawFrame00Block2707 rawFrame00Block2707_adjacent_checked
theorem rawFrame00Block2707_size_checked : (rawFrame00Block2707.size==256)=true := by decide +kernel
theorem rawFrame00Block2707_boundary_checked : decide (rawFrame00Block2706[rawFrame00Block2706.size-1]!.singletonWord < rawFrame00Block2707[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2707_checked

theorem rawFrame00Block2708_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2708=true := by decide +kernel
theorem rawFrame00Block2708_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2708=true := adjacent_block_sound 0 (by decide) rawFrame00Block2708 rawFrame00Block2708_adjacent_checked
theorem rawFrame00Block2708_size_checked : (rawFrame00Block2708.size==256)=true := by decide +kernel
theorem rawFrame00Block2708_boundary_checked : decide (rawFrame00Block2707[rawFrame00Block2707.size-1]!.singletonWord < rawFrame00Block2708[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2708_checked

theorem rawFrame00Block2709_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2709=true := by decide +kernel
theorem rawFrame00Block2709_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2709=true := adjacent_block_sound 0 (by decide) rawFrame00Block2709 rawFrame00Block2709_adjacent_checked
theorem rawFrame00Block2709_size_checked : (rawFrame00Block2709.size==256)=true := by decide +kernel
theorem rawFrame00Block2709_boundary_checked : decide (rawFrame00Block2708[rawFrame00Block2708.size-1]!.singletonWord < rawFrame00Block2709[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2709_checked

theorem rawFrame00Block2710_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2710=true := by decide +kernel
theorem rawFrame00Block2710_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2710=true := adjacent_block_sound 0 (by decide) rawFrame00Block2710 rawFrame00Block2710_adjacent_checked
theorem rawFrame00Block2710_size_checked : (rawFrame00Block2710.size==256)=true := by decide +kernel
theorem rawFrame00Block2710_boundary_checked : decide (rawFrame00Block2709[rawFrame00Block2709.size-1]!.singletonWord < rawFrame00Block2710[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2710_checked

theorem rawFrame00Block2711_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2711=true := by decide +kernel
theorem rawFrame00Block2711_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2711=true := adjacent_block_sound 0 (by decide) rawFrame00Block2711 rawFrame00Block2711_adjacent_checked
theorem rawFrame00Block2711_size_checked : (rawFrame00Block2711.size==256)=true := by decide +kernel
theorem rawFrame00Block2711_boundary_checked : decide (rawFrame00Block2710[rawFrame00Block2710.size-1]!.singletonWord < rawFrame00Block2711[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2711_checked

theorem rawFrame00Block2712_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2712=true := by decide +kernel
theorem rawFrame00Block2712_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2712=true := adjacent_block_sound 0 (by decide) rawFrame00Block2712 rawFrame00Block2712_adjacent_checked
theorem rawFrame00Block2712_size_checked : (rawFrame00Block2712.size==256)=true := by decide +kernel
theorem rawFrame00Block2712_boundary_checked : decide (rawFrame00Block2711[rawFrame00Block2711.size-1]!.singletonWord < rawFrame00Block2712[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2712_checked

theorem rawFrame00Block2713_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2713=true := by decide +kernel
theorem rawFrame00Block2713_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2713=true := adjacent_block_sound 0 (by decide) rawFrame00Block2713 rawFrame00Block2713_adjacent_checked
theorem rawFrame00Block2713_size_checked : (rawFrame00Block2713.size==256)=true := by decide +kernel
theorem rawFrame00Block2713_boundary_checked : decide (rawFrame00Block2712[rawFrame00Block2712.size-1]!.singletonWord < rawFrame00Block2713[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2713_checked

theorem rawFrame00Block2714_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2714=true := by decide +kernel
theorem rawFrame00Block2714_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2714=true := adjacent_block_sound 0 (by decide) rawFrame00Block2714 rawFrame00Block2714_adjacent_checked
theorem rawFrame00Block2714_size_checked : (rawFrame00Block2714.size==256)=true := by decide +kernel
theorem rawFrame00Block2714_boundary_checked : decide (rawFrame00Block2713[rawFrame00Block2713.size-1]!.singletonWord < rawFrame00Block2714[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2714_checked

theorem rawFrame00Block2715_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2715=true := by decide +kernel
theorem rawFrame00Block2715_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2715=true := adjacent_block_sound 0 (by decide) rawFrame00Block2715 rawFrame00Block2715_adjacent_checked
theorem rawFrame00Block2715_size_checked : (rawFrame00Block2715.size==256)=true := by decide +kernel
theorem rawFrame00Block2715_boundary_checked : decide (rawFrame00Block2714[rawFrame00Block2714.size-1]!.singletonWord < rawFrame00Block2715[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2715_checked

theorem rawFrame00Block2716_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2716=true := by decide +kernel
theorem rawFrame00Block2716_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2716=true := adjacent_block_sound 0 (by decide) rawFrame00Block2716 rawFrame00Block2716_adjacent_checked
theorem rawFrame00Block2716_size_checked : (rawFrame00Block2716.size==256)=true := by decide +kernel
theorem rawFrame00Block2716_boundary_checked : decide (rawFrame00Block2715[rawFrame00Block2715.size-1]!.singletonWord < rawFrame00Block2716[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2716_checked

theorem rawFrame00Block2717_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2717=true := by decide +kernel
theorem rawFrame00Block2717_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2717=true := adjacent_block_sound 0 (by decide) rawFrame00Block2717 rawFrame00Block2717_adjacent_checked
theorem rawFrame00Block2717_size_checked : (rawFrame00Block2717.size==256)=true := by decide +kernel
theorem rawFrame00Block2717_boundary_checked : decide (rawFrame00Block2716[rawFrame00Block2716.size-1]!.singletonWord < rawFrame00Block2717[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2717_checked

theorem rawFrame00Block2718_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2718=true := by decide +kernel
theorem rawFrame00Block2718_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2718=true := adjacent_block_sound 0 (by decide) rawFrame00Block2718 rawFrame00Block2718_adjacent_checked
theorem rawFrame00Block2718_size_checked : (rawFrame00Block2718.size==256)=true := by decide +kernel
theorem rawFrame00Block2718_boundary_checked : decide (rawFrame00Block2717[rawFrame00Block2717.size-1]!.singletonWord < rawFrame00Block2718[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2718_checked

theorem rawFrame00Block2719_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2719=true := by decide +kernel
theorem rawFrame00Block2719_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2719=true := adjacent_block_sound 0 (by decide) rawFrame00Block2719 rawFrame00Block2719_adjacent_checked
theorem rawFrame00Block2719_size_checked : (rawFrame00Block2719.size==256)=true := by decide +kernel
theorem rawFrame00Block2719_boundary_checked : decide (rawFrame00Block2718[rawFrame00Block2718.size-1]!.singletonWord < rawFrame00Block2719[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2719_checked

end TanukiP62.RawSyndromeCover.CertificateData
