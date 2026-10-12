import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part083
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part082
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2656_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2656=true := by decide +kernel
theorem rawFrame00Block2656_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2656=true := adjacent_block_sound 0 (by decide) rawFrame00Block2656 rawFrame00Block2656_adjacent_checked
theorem rawFrame00Block2656_size_checked : (rawFrame00Block2656.size==256)=true := by decide +kernel
theorem rawFrame00Block2656_boundary_checked : decide (rawFrame00Block2655[rawFrame00Block2655.size-1]!.singletonWord < rawFrame00Block2656[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2656_checked

theorem rawFrame00Block2657_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2657=true := by decide +kernel
theorem rawFrame00Block2657_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2657=true := adjacent_block_sound 0 (by decide) rawFrame00Block2657 rawFrame00Block2657_adjacent_checked
theorem rawFrame00Block2657_size_checked : (rawFrame00Block2657.size==256)=true := by decide +kernel
theorem rawFrame00Block2657_boundary_checked : decide (rawFrame00Block2656[rawFrame00Block2656.size-1]!.singletonWord < rawFrame00Block2657[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2657_checked

theorem rawFrame00Block2658_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2658=true := by decide +kernel
theorem rawFrame00Block2658_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2658=true := adjacent_block_sound 0 (by decide) rawFrame00Block2658 rawFrame00Block2658_adjacent_checked
theorem rawFrame00Block2658_size_checked : (rawFrame00Block2658.size==256)=true := by decide +kernel
theorem rawFrame00Block2658_boundary_checked : decide (rawFrame00Block2657[rawFrame00Block2657.size-1]!.singletonWord < rawFrame00Block2658[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2658_checked

theorem rawFrame00Block2659_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2659=true := by decide +kernel
theorem rawFrame00Block2659_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2659=true := adjacent_block_sound 0 (by decide) rawFrame00Block2659 rawFrame00Block2659_adjacent_checked
theorem rawFrame00Block2659_size_checked : (rawFrame00Block2659.size==256)=true := by decide +kernel
theorem rawFrame00Block2659_boundary_checked : decide (rawFrame00Block2658[rawFrame00Block2658.size-1]!.singletonWord < rawFrame00Block2659[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2659_checked

theorem rawFrame00Block2660_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2660=true := by decide +kernel
theorem rawFrame00Block2660_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2660=true := adjacent_block_sound 0 (by decide) rawFrame00Block2660 rawFrame00Block2660_adjacent_checked
theorem rawFrame00Block2660_size_checked : (rawFrame00Block2660.size==256)=true := by decide +kernel
theorem rawFrame00Block2660_boundary_checked : decide (rawFrame00Block2659[rawFrame00Block2659.size-1]!.singletonWord < rawFrame00Block2660[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2660_checked

theorem rawFrame00Block2661_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2661=true := by decide +kernel
theorem rawFrame00Block2661_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2661=true := adjacent_block_sound 0 (by decide) rawFrame00Block2661 rawFrame00Block2661_adjacent_checked
theorem rawFrame00Block2661_size_checked : (rawFrame00Block2661.size==256)=true := by decide +kernel
theorem rawFrame00Block2661_boundary_checked : decide (rawFrame00Block2660[rawFrame00Block2660.size-1]!.singletonWord < rawFrame00Block2661[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2661_checked

theorem rawFrame00Block2662_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2662=true := by decide +kernel
theorem rawFrame00Block2662_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2662=true := adjacent_block_sound 0 (by decide) rawFrame00Block2662 rawFrame00Block2662_adjacent_checked
theorem rawFrame00Block2662_size_checked : (rawFrame00Block2662.size==256)=true := by decide +kernel
theorem rawFrame00Block2662_boundary_checked : decide (rawFrame00Block2661[rawFrame00Block2661.size-1]!.singletonWord < rawFrame00Block2662[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2662_checked

theorem rawFrame00Block2663_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2663=true := by decide +kernel
theorem rawFrame00Block2663_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2663=true := adjacent_block_sound 0 (by decide) rawFrame00Block2663 rawFrame00Block2663_adjacent_checked
theorem rawFrame00Block2663_size_checked : (rawFrame00Block2663.size==256)=true := by decide +kernel
theorem rawFrame00Block2663_boundary_checked : decide (rawFrame00Block2662[rawFrame00Block2662.size-1]!.singletonWord < rawFrame00Block2663[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2663_checked

theorem rawFrame00Block2664_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2664=true := by decide +kernel
theorem rawFrame00Block2664_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2664=true := adjacent_block_sound 0 (by decide) rawFrame00Block2664 rawFrame00Block2664_adjacent_checked
theorem rawFrame00Block2664_size_checked : (rawFrame00Block2664.size==256)=true := by decide +kernel
theorem rawFrame00Block2664_boundary_checked : decide (rawFrame00Block2663[rawFrame00Block2663.size-1]!.singletonWord < rawFrame00Block2664[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2664_checked

theorem rawFrame00Block2665_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2665=true := by decide +kernel
theorem rawFrame00Block2665_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2665=true := adjacent_block_sound 0 (by decide) rawFrame00Block2665 rawFrame00Block2665_adjacent_checked
theorem rawFrame00Block2665_size_checked : (rawFrame00Block2665.size==256)=true := by decide +kernel
theorem rawFrame00Block2665_boundary_checked : decide (rawFrame00Block2664[rawFrame00Block2664.size-1]!.singletonWord < rawFrame00Block2665[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2665_checked

theorem rawFrame00Block2666_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2666=true := by decide +kernel
theorem rawFrame00Block2666_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2666=true := adjacent_block_sound 0 (by decide) rawFrame00Block2666 rawFrame00Block2666_adjacent_checked
theorem rawFrame00Block2666_size_checked : (rawFrame00Block2666.size==256)=true := by decide +kernel
theorem rawFrame00Block2666_boundary_checked : decide (rawFrame00Block2665[rawFrame00Block2665.size-1]!.singletonWord < rawFrame00Block2666[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2666_checked

theorem rawFrame00Block2667_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2667=true := by decide +kernel
theorem rawFrame00Block2667_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2667=true := adjacent_block_sound 0 (by decide) rawFrame00Block2667 rawFrame00Block2667_adjacent_checked
theorem rawFrame00Block2667_size_checked : (rawFrame00Block2667.size==256)=true := by decide +kernel
theorem rawFrame00Block2667_boundary_checked : decide (rawFrame00Block2666[rawFrame00Block2666.size-1]!.singletonWord < rawFrame00Block2667[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2667_checked

theorem rawFrame00Block2668_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2668=true := by decide +kernel
theorem rawFrame00Block2668_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2668=true := adjacent_block_sound 0 (by decide) rawFrame00Block2668 rawFrame00Block2668_adjacent_checked
theorem rawFrame00Block2668_size_checked : (rawFrame00Block2668.size==256)=true := by decide +kernel
theorem rawFrame00Block2668_boundary_checked : decide (rawFrame00Block2667[rawFrame00Block2667.size-1]!.singletonWord < rawFrame00Block2668[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2668_checked

theorem rawFrame00Block2669_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2669=true := by decide +kernel
theorem rawFrame00Block2669_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2669=true := adjacent_block_sound 0 (by decide) rawFrame00Block2669 rawFrame00Block2669_adjacent_checked
theorem rawFrame00Block2669_size_checked : (rawFrame00Block2669.size==256)=true := by decide +kernel
theorem rawFrame00Block2669_boundary_checked : decide (rawFrame00Block2668[rawFrame00Block2668.size-1]!.singletonWord < rawFrame00Block2669[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2669_checked

theorem rawFrame00Block2670_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2670=true := by decide +kernel
theorem rawFrame00Block2670_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2670=true := adjacent_block_sound 0 (by decide) rawFrame00Block2670 rawFrame00Block2670_adjacent_checked
theorem rawFrame00Block2670_size_checked : (rawFrame00Block2670.size==256)=true := by decide +kernel
theorem rawFrame00Block2670_boundary_checked : decide (rawFrame00Block2669[rawFrame00Block2669.size-1]!.singletonWord < rawFrame00Block2670[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2670_checked

theorem rawFrame00Block2671_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2671=true := by decide +kernel
theorem rawFrame00Block2671_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2671=true := adjacent_block_sound 0 (by decide) rawFrame00Block2671 rawFrame00Block2671_adjacent_checked
theorem rawFrame00Block2671_size_checked : (rawFrame00Block2671.size==256)=true := by decide +kernel
theorem rawFrame00Block2671_boundary_checked : decide (rawFrame00Block2670[rawFrame00Block2670.size-1]!.singletonWord < rawFrame00Block2671[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2671_checked

theorem rawFrame00Block2672_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2672=true := by decide +kernel
theorem rawFrame00Block2672_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2672=true := adjacent_block_sound 0 (by decide) rawFrame00Block2672 rawFrame00Block2672_adjacent_checked
theorem rawFrame00Block2672_size_checked : (rawFrame00Block2672.size==256)=true := by decide +kernel
theorem rawFrame00Block2672_boundary_checked : decide (rawFrame00Block2671[rawFrame00Block2671.size-1]!.singletonWord < rawFrame00Block2672[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2672_checked

theorem rawFrame00Block2673_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2673=true := by decide +kernel
theorem rawFrame00Block2673_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2673=true := adjacent_block_sound 0 (by decide) rawFrame00Block2673 rawFrame00Block2673_adjacent_checked
theorem rawFrame00Block2673_size_checked : (rawFrame00Block2673.size==256)=true := by decide +kernel
theorem rawFrame00Block2673_boundary_checked : decide (rawFrame00Block2672[rawFrame00Block2672.size-1]!.singletonWord < rawFrame00Block2673[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2673_checked

theorem rawFrame00Block2674_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2674=true := by decide +kernel
theorem rawFrame00Block2674_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2674=true := adjacent_block_sound 0 (by decide) rawFrame00Block2674 rawFrame00Block2674_adjacent_checked
theorem rawFrame00Block2674_size_checked : (rawFrame00Block2674.size==256)=true := by decide +kernel
theorem rawFrame00Block2674_boundary_checked : decide (rawFrame00Block2673[rawFrame00Block2673.size-1]!.singletonWord < rawFrame00Block2674[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2674_checked

theorem rawFrame00Block2675_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2675=true := by decide +kernel
theorem rawFrame00Block2675_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2675=true := adjacent_block_sound 0 (by decide) rawFrame00Block2675 rawFrame00Block2675_adjacent_checked
theorem rawFrame00Block2675_size_checked : (rawFrame00Block2675.size==256)=true := by decide +kernel
theorem rawFrame00Block2675_boundary_checked : decide (rawFrame00Block2674[rawFrame00Block2674.size-1]!.singletonWord < rawFrame00Block2675[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2675_checked

theorem rawFrame00Block2676_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2676=true := by decide +kernel
theorem rawFrame00Block2676_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2676=true := adjacent_block_sound 0 (by decide) rawFrame00Block2676 rawFrame00Block2676_adjacent_checked
theorem rawFrame00Block2676_size_checked : (rawFrame00Block2676.size==256)=true := by decide +kernel
theorem rawFrame00Block2676_boundary_checked : decide (rawFrame00Block2675[rawFrame00Block2675.size-1]!.singletonWord < rawFrame00Block2676[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2676_checked

theorem rawFrame00Block2677_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2677=true := by decide +kernel
theorem rawFrame00Block2677_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2677=true := adjacent_block_sound 0 (by decide) rawFrame00Block2677 rawFrame00Block2677_adjacent_checked
theorem rawFrame00Block2677_size_checked : (rawFrame00Block2677.size==256)=true := by decide +kernel
theorem rawFrame00Block2677_boundary_checked : decide (rawFrame00Block2676[rawFrame00Block2676.size-1]!.singletonWord < rawFrame00Block2677[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2677_checked

theorem rawFrame00Block2678_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2678=true := by decide +kernel
theorem rawFrame00Block2678_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2678=true := adjacent_block_sound 0 (by decide) rawFrame00Block2678 rawFrame00Block2678_adjacent_checked
theorem rawFrame00Block2678_size_checked : (rawFrame00Block2678.size==256)=true := by decide +kernel
theorem rawFrame00Block2678_boundary_checked : decide (rawFrame00Block2677[rawFrame00Block2677.size-1]!.singletonWord < rawFrame00Block2678[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2678_checked

theorem rawFrame00Block2679_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2679=true := by decide +kernel
theorem rawFrame00Block2679_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2679=true := adjacent_block_sound 0 (by decide) rawFrame00Block2679 rawFrame00Block2679_adjacent_checked
theorem rawFrame00Block2679_size_checked : (rawFrame00Block2679.size==256)=true := by decide +kernel
theorem rawFrame00Block2679_boundary_checked : decide (rawFrame00Block2678[rawFrame00Block2678.size-1]!.singletonWord < rawFrame00Block2679[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2679_checked

theorem rawFrame00Block2680_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2680=true := by decide +kernel
theorem rawFrame00Block2680_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2680=true := adjacent_block_sound 0 (by decide) rawFrame00Block2680 rawFrame00Block2680_adjacent_checked
theorem rawFrame00Block2680_size_checked : (rawFrame00Block2680.size==256)=true := by decide +kernel
theorem rawFrame00Block2680_boundary_checked : decide (rawFrame00Block2679[rawFrame00Block2679.size-1]!.singletonWord < rawFrame00Block2680[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2680_checked

theorem rawFrame00Block2681_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2681=true := by decide +kernel
theorem rawFrame00Block2681_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2681=true := adjacent_block_sound 0 (by decide) rawFrame00Block2681 rawFrame00Block2681_adjacent_checked
theorem rawFrame00Block2681_size_checked : (rawFrame00Block2681.size==256)=true := by decide +kernel
theorem rawFrame00Block2681_boundary_checked : decide (rawFrame00Block2680[rawFrame00Block2680.size-1]!.singletonWord < rawFrame00Block2681[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2681_checked

theorem rawFrame00Block2682_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2682=true := by decide +kernel
theorem rawFrame00Block2682_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2682=true := adjacent_block_sound 0 (by decide) rawFrame00Block2682 rawFrame00Block2682_adjacent_checked
theorem rawFrame00Block2682_size_checked : (rawFrame00Block2682.size==256)=true := by decide +kernel
theorem rawFrame00Block2682_boundary_checked : decide (rawFrame00Block2681[rawFrame00Block2681.size-1]!.singletonWord < rawFrame00Block2682[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2682_checked

theorem rawFrame00Block2683_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2683=true := by decide +kernel
theorem rawFrame00Block2683_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2683=true := adjacent_block_sound 0 (by decide) rawFrame00Block2683 rawFrame00Block2683_adjacent_checked
theorem rawFrame00Block2683_size_checked : (rawFrame00Block2683.size==256)=true := by decide +kernel
theorem rawFrame00Block2683_boundary_checked : decide (rawFrame00Block2682[rawFrame00Block2682.size-1]!.singletonWord < rawFrame00Block2683[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2683_checked

theorem rawFrame00Block2684_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2684=true := by decide +kernel
theorem rawFrame00Block2684_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2684=true := adjacent_block_sound 0 (by decide) rawFrame00Block2684 rawFrame00Block2684_adjacent_checked
theorem rawFrame00Block2684_size_checked : (rawFrame00Block2684.size==256)=true := by decide +kernel
theorem rawFrame00Block2684_boundary_checked : decide (rawFrame00Block2683[rawFrame00Block2683.size-1]!.singletonWord < rawFrame00Block2684[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2684_checked

theorem rawFrame00Block2685_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2685=true := by decide +kernel
theorem rawFrame00Block2685_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2685=true := adjacent_block_sound 0 (by decide) rawFrame00Block2685 rawFrame00Block2685_adjacent_checked
theorem rawFrame00Block2685_size_checked : (rawFrame00Block2685.size==256)=true := by decide +kernel
theorem rawFrame00Block2685_boundary_checked : decide (rawFrame00Block2684[rawFrame00Block2684.size-1]!.singletonWord < rawFrame00Block2685[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2685_checked

theorem rawFrame00Block2686_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2686=true := by decide +kernel
theorem rawFrame00Block2686_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2686=true := adjacent_block_sound 0 (by decide) rawFrame00Block2686 rawFrame00Block2686_adjacent_checked
theorem rawFrame00Block2686_size_checked : (rawFrame00Block2686.size==256)=true := by decide +kernel
theorem rawFrame00Block2686_boundary_checked : decide (rawFrame00Block2685[rawFrame00Block2685.size-1]!.singletonWord < rawFrame00Block2686[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2686_checked

theorem rawFrame00Block2687_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2687=true := by decide +kernel
theorem rawFrame00Block2687_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2687=true := adjacent_block_sound 0 (by decide) rawFrame00Block2687 rawFrame00Block2687_adjacent_checked
theorem rawFrame00Block2687_size_checked : (rawFrame00Block2687.size==256)=true := by decide +kernel
theorem rawFrame00Block2687_boundary_checked : decide (rawFrame00Block2686[rawFrame00Block2686.size-1]!.singletonWord < rawFrame00Block2687[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2687_checked

end TanukiP62.RawSyndromeCover.CertificateData
