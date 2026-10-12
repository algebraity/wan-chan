import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part177
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part176
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5664_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5664=true := by decide +kernel
theorem rawFrame00Block5664_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5664=true := adjacent_block_sound 0 (by decide) rawFrame00Block5664 rawFrame00Block5664_adjacent_checked
theorem rawFrame00Block5664_size_checked : (rawFrame00Block5664.size==256)=true := by decide +kernel
theorem rawFrame00Block5664_boundary_checked : decide (rawFrame00Block5663[rawFrame00Block5663.size-1]!.singletonWord < rawFrame00Block5664[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5664_checked

theorem rawFrame00Block5665_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5665=true := by decide +kernel
theorem rawFrame00Block5665_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5665=true := adjacent_block_sound 0 (by decide) rawFrame00Block5665 rawFrame00Block5665_adjacent_checked
theorem rawFrame00Block5665_size_checked : (rawFrame00Block5665.size==256)=true := by decide +kernel
theorem rawFrame00Block5665_boundary_checked : decide (rawFrame00Block5664[rawFrame00Block5664.size-1]!.singletonWord < rawFrame00Block5665[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5665_checked

theorem rawFrame00Block5666_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5666=true := by decide +kernel
theorem rawFrame00Block5666_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5666=true := adjacent_block_sound 0 (by decide) rawFrame00Block5666 rawFrame00Block5666_adjacent_checked
theorem rawFrame00Block5666_size_checked : (rawFrame00Block5666.size==256)=true := by decide +kernel
theorem rawFrame00Block5666_boundary_checked : decide (rawFrame00Block5665[rawFrame00Block5665.size-1]!.singletonWord < rawFrame00Block5666[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5666_checked

theorem rawFrame00Block5667_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5667=true := by decide +kernel
theorem rawFrame00Block5667_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5667=true := adjacent_block_sound 0 (by decide) rawFrame00Block5667 rawFrame00Block5667_adjacent_checked
theorem rawFrame00Block5667_size_checked : (rawFrame00Block5667.size==256)=true := by decide +kernel
theorem rawFrame00Block5667_boundary_checked : decide (rawFrame00Block5666[rawFrame00Block5666.size-1]!.singletonWord < rawFrame00Block5667[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5667_checked

theorem rawFrame00Block5668_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5668=true := by decide +kernel
theorem rawFrame00Block5668_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5668=true := adjacent_block_sound 0 (by decide) rawFrame00Block5668 rawFrame00Block5668_adjacent_checked
theorem rawFrame00Block5668_size_checked : (rawFrame00Block5668.size==256)=true := by decide +kernel
theorem rawFrame00Block5668_boundary_checked : decide (rawFrame00Block5667[rawFrame00Block5667.size-1]!.singletonWord < rawFrame00Block5668[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5668_checked

theorem rawFrame00Block5669_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5669=true := by decide +kernel
theorem rawFrame00Block5669_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5669=true := adjacent_block_sound 0 (by decide) rawFrame00Block5669 rawFrame00Block5669_adjacent_checked
theorem rawFrame00Block5669_size_checked : (rawFrame00Block5669.size==256)=true := by decide +kernel
theorem rawFrame00Block5669_boundary_checked : decide (rawFrame00Block5668[rawFrame00Block5668.size-1]!.singletonWord < rawFrame00Block5669[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5669_checked

theorem rawFrame00Block5670_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5670=true := by decide +kernel
theorem rawFrame00Block5670_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5670=true := adjacent_block_sound 0 (by decide) rawFrame00Block5670 rawFrame00Block5670_adjacent_checked
theorem rawFrame00Block5670_size_checked : (rawFrame00Block5670.size==256)=true := by decide +kernel
theorem rawFrame00Block5670_boundary_checked : decide (rawFrame00Block5669[rawFrame00Block5669.size-1]!.singletonWord < rawFrame00Block5670[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5670_checked

theorem rawFrame00Block5671_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5671=true := by decide +kernel
theorem rawFrame00Block5671_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5671=true := adjacent_block_sound 0 (by decide) rawFrame00Block5671 rawFrame00Block5671_adjacent_checked
theorem rawFrame00Block5671_size_checked : (rawFrame00Block5671.size==256)=true := by decide +kernel
theorem rawFrame00Block5671_boundary_checked : decide (rawFrame00Block5670[rawFrame00Block5670.size-1]!.singletonWord < rawFrame00Block5671[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5671_checked

theorem rawFrame00Block5672_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5672=true := by decide +kernel
theorem rawFrame00Block5672_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5672=true := adjacent_block_sound 0 (by decide) rawFrame00Block5672 rawFrame00Block5672_adjacent_checked
theorem rawFrame00Block5672_size_checked : (rawFrame00Block5672.size==256)=true := by decide +kernel
theorem rawFrame00Block5672_boundary_checked : decide (rawFrame00Block5671[rawFrame00Block5671.size-1]!.singletonWord < rawFrame00Block5672[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5672_checked

theorem rawFrame00Block5673_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5673=true := by decide +kernel
theorem rawFrame00Block5673_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5673=true := adjacent_block_sound 0 (by decide) rawFrame00Block5673 rawFrame00Block5673_adjacent_checked
theorem rawFrame00Block5673_size_checked : (rawFrame00Block5673.size==256)=true := by decide +kernel
theorem rawFrame00Block5673_boundary_checked : decide (rawFrame00Block5672[rawFrame00Block5672.size-1]!.singletonWord < rawFrame00Block5673[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5673_checked

theorem rawFrame00Block5674_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5674=true := by decide +kernel
theorem rawFrame00Block5674_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5674=true := adjacent_block_sound 0 (by decide) rawFrame00Block5674 rawFrame00Block5674_adjacent_checked
theorem rawFrame00Block5674_size_checked : (rawFrame00Block5674.size==256)=true := by decide +kernel
theorem rawFrame00Block5674_boundary_checked : decide (rawFrame00Block5673[rawFrame00Block5673.size-1]!.singletonWord < rawFrame00Block5674[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5674_checked

theorem rawFrame00Block5675_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5675=true := by decide +kernel
theorem rawFrame00Block5675_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5675=true := adjacent_block_sound 0 (by decide) rawFrame00Block5675 rawFrame00Block5675_adjacent_checked
theorem rawFrame00Block5675_size_checked : (rawFrame00Block5675.size==256)=true := by decide +kernel
theorem rawFrame00Block5675_boundary_checked : decide (rawFrame00Block5674[rawFrame00Block5674.size-1]!.singletonWord < rawFrame00Block5675[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5675_checked

theorem rawFrame00Block5676_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5676=true := by decide +kernel
theorem rawFrame00Block5676_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5676=true := adjacent_block_sound 0 (by decide) rawFrame00Block5676 rawFrame00Block5676_adjacent_checked
theorem rawFrame00Block5676_size_checked : (rawFrame00Block5676.size==256)=true := by decide +kernel
theorem rawFrame00Block5676_boundary_checked : decide (rawFrame00Block5675[rawFrame00Block5675.size-1]!.singletonWord < rawFrame00Block5676[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5676_checked

theorem rawFrame00Block5677_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5677=true := by decide +kernel
theorem rawFrame00Block5677_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5677=true := adjacent_block_sound 0 (by decide) rawFrame00Block5677 rawFrame00Block5677_adjacent_checked
theorem rawFrame00Block5677_size_checked : (rawFrame00Block5677.size==256)=true := by decide +kernel
theorem rawFrame00Block5677_boundary_checked : decide (rawFrame00Block5676[rawFrame00Block5676.size-1]!.singletonWord < rawFrame00Block5677[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5677_checked

theorem rawFrame00Block5678_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5678=true := by decide +kernel
theorem rawFrame00Block5678_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5678=true := adjacent_block_sound 0 (by decide) rawFrame00Block5678 rawFrame00Block5678_adjacent_checked
theorem rawFrame00Block5678_size_checked : (rawFrame00Block5678.size==256)=true := by decide +kernel
theorem rawFrame00Block5678_boundary_checked : decide (rawFrame00Block5677[rawFrame00Block5677.size-1]!.singletonWord < rawFrame00Block5678[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5678_checked

theorem rawFrame00Block5679_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5679=true := by decide +kernel
theorem rawFrame00Block5679_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5679=true := adjacent_block_sound 0 (by decide) rawFrame00Block5679 rawFrame00Block5679_adjacent_checked
theorem rawFrame00Block5679_size_checked : (rawFrame00Block5679.size==256)=true := by decide +kernel
theorem rawFrame00Block5679_boundary_checked : decide (rawFrame00Block5678[rawFrame00Block5678.size-1]!.singletonWord < rawFrame00Block5679[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5679_checked

theorem rawFrame00Block5680_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5680=true := by decide +kernel
theorem rawFrame00Block5680_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5680=true := adjacent_block_sound 0 (by decide) rawFrame00Block5680 rawFrame00Block5680_adjacent_checked
theorem rawFrame00Block5680_size_checked : (rawFrame00Block5680.size==256)=true := by decide +kernel
theorem rawFrame00Block5680_boundary_checked : decide (rawFrame00Block5679[rawFrame00Block5679.size-1]!.singletonWord < rawFrame00Block5680[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5680_checked

theorem rawFrame00Block5681_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5681=true := by decide +kernel
theorem rawFrame00Block5681_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5681=true := adjacent_block_sound 0 (by decide) rawFrame00Block5681 rawFrame00Block5681_adjacent_checked
theorem rawFrame00Block5681_size_checked : (rawFrame00Block5681.size==256)=true := by decide +kernel
theorem rawFrame00Block5681_boundary_checked : decide (rawFrame00Block5680[rawFrame00Block5680.size-1]!.singletonWord < rawFrame00Block5681[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5681_checked

theorem rawFrame00Block5682_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5682=true := by decide +kernel
theorem rawFrame00Block5682_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5682=true := adjacent_block_sound 0 (by decide) rawFrame00Block5682 rawFrame00Block5682_adjacent_checked
theorem rawFrame00Block5682_size_checked : (rawFrame00Block5682.size==256)=true := by decide +kernel
theorem rawFrame00Block5682_boundary_checked : decide (rawFrame00Block5681[rawFrame00Block5681.size-1]!.singletonWord < rawFrame00Block5682[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5682_checked

theorem rawFrame00Block5683_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5683=true := by decide +kernel
theorem rawFrame00Block5683_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5683=true := adjacent_block_sound 0 (by decide) rawFrame00Block5683 rawFrame00Block5683_adjacent_checked
theorem rawFrame00Block5683_size_checked : (rawFrame00Block5683.size==256)=true := by decide +kernel
theorem rawFrame00Block5683_boundary_checked : decide (rawFrame00Block5682[rawFrame00Block5682.size-1]!.singletonWord < rawFrame00Block5683[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5683_checked

theorem rawFrame00Block5684_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5684=true := by decide +kernel
theorem rawFrame00Block5684_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5684=true := adjacent_block_sound 0 (by decide) rawFrame00Block5684 rawFrame00Block5684_adjacent_checked
theorem rawFrame00Block5684_size_checked : (rawFrame00Block5684.size==256)=true := by decide +kernel
theorem rawFrame00Block5684_boundary_checked : decide (rawFrame00Block5683[rawFrame00Block5683.size-1]!.singletonWord < rawFrame00Block5684[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5684_checked

theorem rawFrame00Block5685_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5685=true := by decide +kernel
theorem rawFrame00Block5685_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5685=true := adjacent_block_sound 0 (by decide) rawFrame00Block5685 rawFrame00Block5685_adjacent_checked
theorem rawFrame00Block5685_size_checked : (rawFrame00Block5685.size==256)=true := by decide +kernel
theorem rawFrame00Block5685_boundary_checked : decide (rawFrame00Block5684[rawFrame00Block5684.size-1]!.singletonWord < rawFrame00Block5685[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5685_checked

theorem rawFrame00Block5686_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5686=true := by decide +kernel
theorem rawFrame00Block5686_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5686=true := adjacent_block_sound 0 (by decide) rawFrame00Block5686 rawFrame00Block5686_adjacent_checked
theorem rawFrame00Block5686_size_checked : (rawFrame00Block5686.size==256)=true := by decide +kernel
theorem rawFrame00Block5686_boundary_checked : decide (rawFrame00Block5685[rawFrame00Block5685.size-1]!.singletonWord < rawFrame00Block5686[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5686_checked

theorem rawFrame00Block5687_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5687=true := by decide +kernel
theorem rawFrame00Block5687_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5687=true := adjacent_block_sound 0 (by decide) rawFrame00Block5687 rawFrame00Block5687_adjacent_checked
theorem rawFrame00Block5687_size_checked : (rawFrame00Block5687.size==256)=true := by decide +kernel
theorem rawFrame00Block5687_boundary_checked : decide (rawFrame00Block5686[rawFrame00Block5686.size-1]!.singletonWord < rawFrame00Block5687[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5687_checked

theorem rawFrame00Block5688_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5688=true := by decide +kernel
theorem rawFrame00Block5688_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5688=true := adjacent_block_sound 0 (by decide) rawFrame00Block5688 rawFrame00Block5688_adjacent_checked
theorem rawFrame00Block5688_size_checked : (rawFrame00Block5688.size==256)=true := by decide +kernel
theorem rawFrame00Block5688_boundary_checked : decide (rawFrame00Block5687[rawFrame00Block5687.size-1]!.singletonWord < rawFrame00Block5688[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5688_checked

theorem rawFrame00Block5689_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5689=true := by decide +kernel
theorem rawFrame00Block5689_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5689=true := adjacent_block_sound 0 (by decide) rawFrame00Block5689 rawFrame00Block5689_adjacent_checked
theorem rawFrame00Block5689_size_checked : (rawFrame00Block5689.size==256)=true := by decide +kernel
theorem rawFrame00Block5689_boundary_checked : decide (rawFrame00Block5688[rawFrame00Block5688.size-1]!.singletonWord < rawFrame00Block5689[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5689_checked

theorem rawFrame00Block5690_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5690=true := by decide +kernel
theorem rawFrame00Block5690_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5690=true := adjacent_block_sound 0 (by decide) rawFrame00Block5690 rawFrame00Block5690_adjacent_checked
theorem rawFrame00Block5690_size_checked : (rawFrame00Block5690.size==256)=true := by decide +kernel
theorem rawFrame00Block5690_boundary_checked : decide (rawFrame00Block5689[rawFrame00Block5689.size-1]!.singletonWord < rawFrame00Block5690[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5690_checked

theorem rawFrame00Block5691_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5691=true := by decide +kernel
theorem rawFrame00Block5691_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5691=true := adjacent_block_sound 0 (by decide) rawFrame00Block5691 rawFrame00Block5691_adjacent_checked
theorem rawFrame00Block5691_size_checked : (rawFrame00Block5691.size==256)=true := by decide +kernel
theorem rawFrame00Block5691_boundary_checked : decide (rawFrame00Block5690[rawFrame00Block5690.size-1]!.singletonWord < rawFrame00Block5691[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5691_checked

theorem rawFrame00Block5692_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5692=true := by decide +kernel
theorem rawFrame00Block5692_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5692=true := adjacent_block_sound 0 (by decide) rawFrame00Block5692 rawFrame00Block5692_adjacent_checked
theorem rawFrame00Block5692_size_checked : (rawFrame00Block5692.size==256)=true := by decide +kernel
theorem rawFrame00Block5692_boundary_checked : decide (rawFrame00Block5691[rawFrame00Block5691.size-1]!.singletonWord < rawFrame00Block5692[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5692_checked

theorem rawFrame00Block5693_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5693=true := by decide +kernel
theorem rawFrame00Block5693_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5693=true := adjacent_block_sound 0 (by decide) rawFrame00Block5693 rawFrame00Block5693_adjacent_checked
theorem rawFrame00Block5693_size_checked : (rawFrame00Block5693.size==256)=true := by decide +kernel
theorem rawFrame00Block5693_boundary_checked : decide (rawFrame00Block5692[rawFrame00Block5692.size-1]!.singletonWord < rawFrame00Block5693[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5693_checked

theorem rawFrame00Block5694_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5694=true := by decide +kernel
theorem rawFrame00Block5694_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5694=true := adjacent_block_sound 0 (by decide) rawFrame00Block5694 rawFrame00Block5694_adjacent_checked
theorem rawFrame00Block5694_size_checked : (rawFrame00Block5694.size==256)=true := by decide +kernel
theorem rawFrame00Block5694_boundary_checked : decide (rawFrame00Block5693[rawFrame00Block5693.size-1]!.singletonWord < rawFrame00Block5694[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5694_checked

theorem rawFrame00Block5695_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5695=true := by decide +kernel
theorem rawFrame00Block5695_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5695=true := adjacent_block_sound 0 (by decide) rawFrame00Block5695 rawFrame00Block5695_adjacent_checked
theorem rawFrame00Block5695_size_checked : (rawFrame00Block5695.size==256)=true := by decide +kernel
theorem rawFrame00Block5695_boundary_checked : decide (rawFrame00Block5694[rawFrame00Block5694.size-1]!.singletonWord < rawFrame00Block5695[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5695_checked

end TanukiP62.RawSyndromeCover.CertificateData
