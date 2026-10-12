import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part146
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part145
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4672_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4672=true := by decide +kernel
theorem rawFrame00Block4672_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4672=true := adjacent_block_sound 0 (by decide) rawFrame00Block4672 rawFrame00Block4672_adjacent_checked
theorem rawFrame00Block4672_size_checked : (rawFrame00Block4672.size==256)=true := by decide +kernel
theorem rawFrame00Block4672_boundary_checked : decide (rawFrame00Block4671[rawFrame00Block4671.size-1]!.singletonWord < rawFrame00Block4672[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4672_checked

theorem rawFrame00Block4673_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4673=true := by decide +kernel
theorem rawFrame00Block4673_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4673=true := adjacent_block_sound 0 (by decide) rawFrame00Block4673 rawFrame00Block4673_adjacent_checked
theorem rawFrame00Block4673_size_checked : (rawFrame00Block4673.size==256)=true := by decide +kernel
theorem rawFrame00Block4673_boundary_checked : decide (rawFrame00Block4672[rawFrame00Block4672.size-1]!.singletonWord < rawFrame00Block4673[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4673_checked

theorem rawFrame00Block4674_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4674=true := by decide +kernel
theorem rawFrame00Block4674_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4674=true := adjacent_block_sound 0 (by decide) rawFrame00Block4674 rawFrame00Block4674_adjacent_checked
theorem rawFrame00Block4674_size_checked : (rawFrame00Block4674.size==256)=true := by decide +kernel
theorem rawFrame00Block4674_boundary_checked : decide (rawFrame00Block4673[rawFrame00Block4673.size-1]!.singletonWord < rawFrame00Block4674[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4674_checked

theorem rawFrame00Block4675_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4675=true := by decide +kernel
theorem rawFrame00Block4675_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4675=true := adjacent_block_sound 0 (by decide) rawFrame00Block4675 rawFrame00Block4675_adjacent_checked
theorem rawFrame00Block4675_size_checked : (rawFrame00Block4675.size==256)=true := by decide +kernel
theorem rawFrame00Block4675_boundary_checked : decide (rawFrame00Block4674[rawFrame00Block4674.size-1]!.singletonWord < rawFrame00Block4675[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4675_checked

theorem rawFrame00Block4676_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4676=true := by decide +kernel
theorem rawFrame00Block4676_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4676=true := adjacent_block_sound 0 (by decide) rawFrame00Block4676 rawFrame00Block4676_adjacent_checked
theorem rawFrame00Block4676_size_checked : (rawFrame00Block4676.size==256)=true := by decide +kernel
theorem rawFrame00Block4676_boundary_checked : decide (rawFrame00Block4675[rawFrame00Block4675.size-1]!.singletonWord < rawFrame00Block4676[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4676_checked

theorem rawFrame00Block4677_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4677=true := by decide +kernel
theorem rawFrame00Block4677_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4677=true := adjacent_block_sound 0 (by decide) rawFrame00Block4677 rawFrame00Block4677_adjacent_checked
theorem rawFrame00Block4677_size_checked : (rawFrame00Block4677.size==256)=true := by decide +kernel
theorem rawFrame00Block4677_boundary_checked : decide (rawFrame00Block4676[rawFrame00Block4676.size-1]!.singletonWord < rawFrame00Block4677[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4677_checked

theorem rawFrame00Block4678_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4678=true := by decide +kernel
theorem rawFrame00Block4678_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4678=true := adjacent_block_sound 0 (by decide) rawFrame00Block4678 rawFrame00Block4678_adjacent_checked
theorem rawFrame00Block4678_size_checked : (rawFrame00Block4678.size==256)=true := by decide +kernel
theorem rawFrame00Block4678_boundary_checked : decide (rawFrame00Block4677[rawFrame00Block4677.size-1]!.singletonWord < rawFrame00Block4678[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4678_checked

theorem rawFrame00Block4679_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4679=true := by decide +kernel
theorem rawFrame00Block4679_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4679=true := adjacent_block_sound 0 (by decide) rawFrame00Block4679 rawFrame00Block4679_adjacent_checked
theorem rawFrame00Block4679_size_checked : (rawFrame00Block4679.size==256)=true := by decide +kernel
theorem rawFrame00Block4679_boundary_checked : decide (rawFrame00Block4678[rawFrame00Block4678.size-1]!.singletonWord < rawFrame00Block4679[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4679_checked

theorem rawFrame00Block4680_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4680=true := by decide +kernel
theorem rawFrame00Block4680_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4680=true := adjacent_block_sound 0 (by decide) rawFrame00Block4680 rawFrame00Block4680_adjacent_checked
theorem rawFrame00Block4680_size_checked : (rawFrame00Block4680.size==256)=true := by decide +kernel
theorem rawFrame00Block4680_boundary_checked : decide (rawFrame00Block4679[rawFrame00Block4679.size-1]!.singletonWord < rawFrame00Block4680[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4680_checked

theorem rawFrame00Block4681_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4681=true := by decide +kernel
theorem rawFrame00Block4681_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4681=true := adjacent_block_sound 0 (by decide) rawFrame00Block4681 rawFrame00Block4681_adjacent_checked
theorem rawFrame00Block4681_size_checked : (rawFrame00Block4681.size==256)=true := by decide +kernel
theorem rawFrame00Block4681_boundary_checked : decide (rawFrame00Block4680[rawFrame00Block4680.size-1]!.singletonWord < rawFrame00Block4681[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4681_checked

theorem rawFrame00Block4682_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4682=true := by decide +kernel
theorem rawFrame00Block4682_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4682=true := adjacent_block_sound 0 (by decide) rawFrame00Block4682 rawFrame00Block4682_adjacent_checked
theorem rawFrame00Block4682_size_checked : (rawFrame00Block4682.size==256)=true := by decide +kernel
theorem rawFrame00Block4682_boundary_checked : decide (rawFrame00Block4681[rawFrame00Block4681.size-1]!.singletonWord < rawFrame00Block4682[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4682_checked

theorem rawFrame00Block4683_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4683=true := by decide +kernel
theorem rawFrame00Block4683_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4683=true := adjacent_block_sound 0 (by decide) rawFrame00Block4683 rawFrame00Block4683_adjacent_checked
theorem rawFrame00Block4683_size_checked : (rawFrame00Block4683.size==256)=true := by decide +kernel
theorem rawFrame00Block4683_boundary_checked : decide (rawFrame00Block4682[rawFrame00Block4682.size-1]!.singletonWord < rawFrame00Block4683[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4683_checked

theorem rawFrame00Block4684_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4684=true := by decide +kernel
theorem rawFrame00Block4684_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4684=true := adjacent_block_sound 0 (by decide) rawFrame00Block4684 rawFrame00Block4684_adjacent_checked
theorem rawFrame00Block4684_size_checked : (rawFrame00Block4684.size==256)=true := by decide +kernel
theorem rawFrame00Block4684_boundary_checked : decide (rawFrame00Block4683[rawFrame00Block4683.size-1]!.singletonWord < rawFrame00Block4684[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4684_checked

theorem rawFrame00Block4685_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4685=true := by decide +kernel
theorem rawFrame00Block4685_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4685=true := adjacent_block_sound 0 (by decide) rawFrame00Block4685 rawFrame00Block4685_adjacent_checked
theorem rawFrame00Block4685_size_checked : (rawFrame00Block4685.size==256)=true := by decide +kernel
theorem rawFrame00Block4685_boundary_checked : decide (rawFrame00Block4684[rawFrame00Block4684.size-1]!.singletonWord < rawFrame00Block4685[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4685_checked

theorem rawFrame00Block4686_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4686=true := by decide +kernel
theorem rawFrame00Block4686_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4686=true := adjacent_block_sound 0 (by decide) rawFrame00Block4686 rawFrame00Block4686_adjacent_checked
theorem rawFrame00Block4686_size_checked : (rawFrame00Block4686.size==256)=true := by decide +kernel
theorem rawFrame00Block4686_boundary_checked : decide (rawFrame00Block4685[rawFrame00Block4685.size-1]!.singletonWord < rawFrame00Block4686[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4686_checked

theorem rawFrame00Block4687_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4687=true := by decide +kernel
theorem rawFrame00Block4687_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4687=true := adjacent_block_sound 0 (by decide) rawFrame00Block4687 rawFrame00Block4687_adjacent_checked
theorem rawFrame00Block4687_size_checked : (rawFrame00Block4687.size==256)=true := by decide +kernel
theorem rawFrame00Block4687_boundary_checked : decide (rawFrame00Block4686[rawFrame00Block4686.size-1]!.singletonWord < rawFrame00Block4687[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4687_checked

theorem rawFrame00Block4688_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4688=true := by decide +kernel
theorem rawFrame00Block4688_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4688=true := adjacent_block_sound 0 (by decide) rawFrame00Block4688 rawFrame00Block4688_adjacent_checked
theorem rawFrame00Block4688_size_checked : (rawFrame00Block4688.size==256)=true := by decide +kernel
theorem rawFrame00Block4688_boundary_checked : decide (rawFrame00Block4687[rawFrame00Block4687.size-1]!.singletonWord < rawFrame00Block4688[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4688_checked

theorem rawFrame00Block4689_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4689=true := by decide +kernel
theorem rawFrame00Block4689_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4689=true := adjacent_block_sound 0 (by decide) rawFrame00Block4689 rawFrame00Block4689_adjacent_checked
theorem rawFrame00Block4689_size_checked : (rawFrame00Block4689.size==256)=true := by decide +kernel
theorem rawFrame00Block4689_boundary_checked : decide (rawFrame00Block4688[rawFrame00Block4688.size-1]!.singletonWord < rawFrame00Block4689[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4689_checked

theorem rawFrame00Block4690_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4690=true := by decide +kernel
theorem rawFrame00Block4690_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4690=true := adjacent_block_sound 0 (by decide) rawFrame00Block4690 rawFrame00Block4690_adjacent_checked
theorem rawFrame00Block4690_size_checked : (rawFrame00Block4690.size==256)=true := by decide +kernel
theorem rawFrame00Block4690_boundary_checked : decide (rawFrame00Block4689[rawFrame00Block4689.size-1]!.singletonWord < rawFrame00Block4690[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4690_checked

theorem rawFrame00Block4691_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4691=true := by decide +kernel
theorem rawFrame00Block4691_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4691=true := adjacent_block_sound 0 (by decide) rawFrame00Block4691 rawFrame00Block4691_adjacent_checked
theorem rawFrame00Block4691_size_checked : (rawFrame00Block4691.size==256)=true := by decide +kernel
theorem rawFrame00Block4691_boundary_checked : decide (rawFrame00Block4690[rawFrame00Block4690.size-1]!.singletonWord < rawFrame00Block4691[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4691_checked

theorem rawFrame00Block4692_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4692=true := by decide +kernel
theorem rawFrame00Block4692_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4692=true := adjacent_block_sound 0 (by decide) rawFrame00Block4692 rawFrame00Block4692_adjacent_checked
theorem rawFrame00Block4692_size_checked : (rawFrame00Block4692.size==256)=true := by decide +kernel
theorem rawFrame00Block4692_boundary_checked : decide (rawFrame00Block4691[rawFrame00Block4691.size-1]!.singletonWord < rawFrame00Block4692[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4692_checked

theorem rawFrame00Block4693_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4693=true := by decide +kernel
theorem rawFrame00Block4693_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4693=true := adjacent_block_sound 0 (by decide) rawFrame00Block4693 rawFrame00Block4693_adjacent_checked
theorem rawFrame00Block4693_size_checked : (rawFrame00Block4693.size==256)=true := by decide +kernel
theorem rawFrame00Block4693_boundary_checked : decide (rawFrame00Block4692[rawFrame00Block4692.size-1]!.singletonWord < rawFrame00Block4693[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4693_checked

theorem rawFrame00Block4694_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4694=true := by decide +kernel
theorem rawFrame00Block4694_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4694=true := adjacent_block_sound 0 (by decide) rawFrame00Block4694 rawFrame00Block4694_adjacent_checked
theorem rawFrame00Block4694_size_checked : (rawFrame00Block4694.size==256)=true := by decide +kernel
theorem rawFrame00Block4694_boundary_checked : decide (rawFrame00Block4693[rawFrame00Block4693.size-1]!.singletonWord < rawFrame00Block4694[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4694_checked

theorem rawFrame00Block4695_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4695=true := by decide +kernel
theorem rawFrame00Block4695_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4695=true := adjacent_block_sound 0 (by decide) rawFrame00Block4695 rawFrame00Block4695_adjacent_checked
theorem rawFrame00Block4695_size_checked : (rawFrame00Block4695.size==256)=true := by decide +kernel
theorem rawFrame00Block4695_boundary_checked : decide (rawFrame00Block4694[rawFrame00Block4694.size-1]!.singletonWord < rawFrame00Block4695[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4695_checked

theorem rawFrame00Block4696_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4696=true := by decide +kernel
theorem rawFrame00Block4696_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4696=true := adjacent_block_sound 0 (by decide) rawFrame00Block4696 rawFrame00Block4696_adjacent_checked
theorem rawFrame00Block4696_size_checked : (rawFrame00Block4696.size==256)=true := by decide +kernel
theorem rawFrame00Block4696_boundary_checked : decide (rawFrame00Block4695[rawFrame00Block4695.size-1]!.singletonWord < rawFrame00Block4696[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4696_checked

theorem rawFrame00Block4697_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4697=true := by decide +kernel
theorem rawFrame00Block4697_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4697=true := adjacent_block_sound 0 (by decide) rawFrame00Block4697 rawFrame00Block4697_adjacent_checked
theorem rawFrame00Block4697_size_checked : (rawFrame00Block4697.size==256)=true := by decide +kernel
theorem rawFrame00Block4697_boundary_checked : decide (rawFrame00Block4696[rawFrame00Block4696.size-1]!.singletonWord < rawFrame00Block4697[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4697_checked

theorem rawFrame00Block4698_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4698=true := by decide +kernel
theorem rawFrame00Block4698_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4698=true := adjacent_block_sound 0 (by decide) rawFrame00Block4698 rawFrame00Block4698_adjacent_checked
theorem rawFrame00Block4698_size_checked : (rawFrame00Block4698.size==256)=true := by decide +kernel
theorem rawFrame00Block4698_boundary_checked : decide (rawFrame00Block4697[rawFrame00Block4697.size-1]!.singletonWord < rawFrame00Block4698[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4698_checked

theorem rawFrame00Block4699_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4699=true := by decide +kernel
theorem rawFrame00Block4699_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4699=true := adjacent_block_sound 0 (by decide) rawFrame00Block4699 rawFrame00Block4699_adjacent_checked
theorem rawFrame00Block4699_size_checked : (rawFrame00Block4699.size==256)=true := by decide +kernel
theorem rawFrame00Block4699_boundary_checked : decide (rawFrame00Block4698[rawFrame00Block4698.size-1]!.singletonWord < rawFrame00Block4699[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4699_checked

theorem rawFrame00Block4700_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4700=true := by decide +kernel
theorem rawFrame00Block4700_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4700=true := adjacent_block_sound 0 (by decide) rawFrame00Block4700 rawFrame00Block4700_adjacent_checked
theorem rawFrame00Block4700_size_checked : (rawFrame00Block4700.size==256)=true := by decide +kernel
theorem rawFrame00Block4700_boundary_checked : decide (rawFrame00Block4699[rawFrame00Block4699.size-1]!.singletonWord < rawFrame00Block4700[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4700_checked

theorem rawFrame00Block4701_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4701=true := by decide +kernel
theorem rawFrame00Block4701_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4701=true := adjacent_block_sound 0 (by decide) rawFrame00Block4701 rawFrame00Block4701_adjacent_checked
theorem rawFrame00Block4701_size_checked : (rawFrame00Block4701.size==256)=true := by decide +kernel
theorem rawFrame00Block4701_boundary_checked : decide (rawFrame00Block4700[rawFrame00Block4700.size-1]!.singletonWord < rawFrame00Block4701[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4701_checked

theorem rawFrame00Block4702_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4702=true := by decide +kernel
theorem rawFrame00Block4702_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4702=true := adjacent_block_sound 0 (by decide) rawFrame00Block4702 rawFrame00Block4702_adjacent_checked
theorem rawFrame00Block4702_size_checked : (rawFrame00Block4702.size==256)=true := by decide +kernel
theorem rawFrame00Block4702_boundary_checked : decide (rawFrame00Block4701[rawFrame00Block4701.size-1]!.singletonWord < rawFrame00Block4702[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4702_checked

theorem rawFrame00Block4703_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4703=true := by decide +kernel
theorem rawFrame00Block4703_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4703=true := adjacent_block_sound 0 (by decide) rawFrame00Block4703 rawFrame00Block4703_adjacent_checked
theorem rawFrame00Block4703_size_checked : (rawFrame00Block4703.size==256)=true := by decide +kernel
theorem rawFrame00Block4703_boundary_checked : decide (rawFrame00Block4702[rawFrame00Block4702.size-1]!.singletonWord < rawFrame00Block4703[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4703_checked

end TanukiP62.RawSyndromeCover.CertificateData
