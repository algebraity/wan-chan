import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part021
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part020
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame02Block0672_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0672=true := by decide +kernel
theorem rawFrame02Block0672_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0672=true := adjacent_block_sound 2 (by decide) rawFrame02Block0672 rawFrame02Block0672_adjacent_checked
theorem rawFrame02Block0672_size_checked : (rawFrame02Block0672.size==256)=true := by decide +kernel
theorem rawFrame02Block0672_boundary_checked : decide (rawFrame02Block0671[rawFrame02Block0671.size-1]!.singletonWord < rawFrame02Block0672[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0672_checked

theorem rawFrame02Block0673_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0673=true := by decide +kernel
theorem rawFrame02Block0673_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0673=true := adjacent_block_sound 2 (by decide) rawFrame02Block0673 rawFrame02Block0673_adjacent_checked
theorem rawFrame02Block0673_size_checked : (rawFrame02Block0673.size==256)=true := by decide +kernel
theorem rawFrame02Block0673_boundary_checked : decide (rawFrame02Block0672[rawFrame02Block0672.size-1]!.singletonWord < rawFrame02Block0673[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0673_checked

theorem rawFrame02Block0674_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0674=true := by decide +kernel
theorem rawFrame02Block0674_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0674=true := adjacent_block_sound 2 (by decide) rawFrame02Block0674 rawFrame02Block0674_adjacent_checked
theorem rawFrame02Block0674_size_checked : (rawFrame02Block0674.size==256)=true := by decide +kernel
theorem rawFrame02Block0674_boundary_checked : decide (rawFrame02Block0673[rawFrame02Block0673.size-1]!.singletonWord < rawFrame02Block0674[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0674_checked

theorem rawFrame02Block0675_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0675=true := by decide +kernel
theorem rawFrame02Block0675_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0675=true := adjacent_block_sound 2 (by decide) rawFrame02Block0675 rawFrame02Block0675_adjacent_checked
theorem rawFrame02Block0675_size_checked : (rawFrame02Block0675.size==256)=true := by decide +kernel
theorem rawFrame02Block0675_boundary_checked : decide (rawFrame02Block0674[rawFrame02Block0674.size-1]!.singletonWord < rawFrame02Block0675[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0675_checked

theorem rawFrame02Block0676_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0676=true := by decide +kernel
theorem rawFrame02Block0676_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0676=true := adjacent_block_sound 2 (by decide) rawFrame02Block0676 rawFrame02Block0676_adjacent_checked
theorem rawFrame02Block0676_size_checked : (rawFrame02Block0676.size==256)=true := by decide +kernel
theorem rawFrame02Block0676_boundary_checked : decide (rawFrame02Block0675[rawFrame02Block0675.size-1]!.singletonWord < rawFrame02Block0676[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0676_checked

theorem rawFrame02Block0677_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0677=true := by decide +kernel
theorem rawFrame02Block0677_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0677=true := adjacent_block_sound 2 (by decide) rawFrame02Block0677 rawFrame02Block0677_adjacent_checked
theorem rawFrame02Block0677_size_checked : (rawFrame02Block0677.size==256)=true := by decide +kernel
theorem rawFrame02Block0677_boundary_checked : decide (rawFrame02Block0676[rawFrame02Block0676.size-1]!.singletonWord < rawFrame02Block0677[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0677_checked

theorem rawFrame02Block0678_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0678=true := by decide +kernel
theorem rawFrame02Block0678_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0678=true := adjacent_block_sound 2 (by decide) rawFrame02Block0678 rawFrame02Block0678_adjacent_checked
theorem rawFrame02Block0678_size_checked : (rawFrame02Block0678.size==256)=true := by decide +kernel
theorem rawFrame02Block0678_boundary_checked : decide (rawFrame02Block0677[rawFrame02Block0677.size-1]!.singletonWord < rawFrame02Block0678[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0678_checked

theorem rawFrame02Block0679_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0679=true := by decide +kernel
theorem rawFrame02Block0679_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0679=true := adjacent_block_sound 2 (by decide) rawFrame02Block0679 rawFrame02Block0679_adjacent_checked
theorem rawFrame02Block0679_size_checked : (rawFrame02Block0679.size==256)=true := by decide +kernel
theorem rawFrame02Block0679_boundary_checked : decide (rawFrame02Block0678[rawFrame02Block0678.size-1]!.singletonWord < rawFrame02Block0679[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0679_checked

theorem rawFrame02Block0680_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0680=true := by decide +kernel
theorem rawFrame02Block0680_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0680=true := adjacent_block_sound 2 (by decide) rawFrame02Block0680 rawFrame02Block0680_adjacent_checked
theorem rawFrame02Block0680_size_checked : (rawFrame02Block0680.size==256)=true := by decide +kernel
theorem rawFrame02Block0680_boundary_checked : decide (rawFrame02Block0679[rawFrame02Block0679.size-1]!.singletonWord < rawFrame02Block0680[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0680_checked

theorem rawFrame02Block0681_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0681=true := by decide +kernel
theorem rawFrame02Block0681_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0681=true := adjacent_block_sound 2 (by decide) rawFrame02Block0681 rawFrame02Block0681_adjacent_checked
theorem rawFrame02Block0681_size_checked : (rawFrame02Block0681.size==256)=true := by decide +kernel
theorem rawFrame02Block0681_boundary_checked : decide (rawFrame02Block0680[rawFrame02Block0680.size-1]!.singletonWord < rawFrame02Block0681[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0681_checked

theorem rawFrame02Block0682_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0682=true := by decide +kernel
theorem rawFrame02Block0682_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0682=true := adjacent_block_sound 2 (by decide) rawFrame02Block0682 rawFrame02Block0682_adjacent_checked
theorem rawFrame02Block0682_size_checked : (rawFrame02Block0682.size==256)=true := by decide +kernel
theorem rawFrame02Block0682_boundary_checked : decide (rawFrame02Block0681[rawFrame02Block0681.size-1]!.singletonWord < rawFrame02Block0682[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0682_checked

theorem rawFrame02Block0683_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0683=true := by decide +kernel
theorem rawFrame02Block0683_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0683=true := adjacent_block_sound 2 (by decide) rawFrame02Block0683 rawFrame02Block0683_adjacent_checked
theorem rawFrame02Block0683_size_checked : (rawFrame02Block0683.size==256)=true := by decide +kernel
theorem rawFrame02Block0683_boundary_checked : decide (rawFrame02Block0682[rawFrame02Block0682.size-1]!.singletonWord < rawFrame02Block0683[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0683_checked

theorem rawFrame02Block0684_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0684=true := by decide +kernel
theorem rawFrame02Block0684_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0684=true := adjacent_block_sound 2 (by decide) rawFrame02Block0684 rawFrame02Block0684_adjacent_checked
theorem rawFrame02Block0684_size_checked : (rawFrame02Block0684.size==256)=true := by decide +kernel
theorem rawFrame02Block0684_boundary_checked : decide (rawFrame02Block0683[rawFrame02Block0683.size-1]!.singletonWord < rawFrame02Block0684[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0684_checked

theorem rawFrame02Block0685_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0685=true := by decide +kernel
theorem rawFrame02Block0685_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0685=true := adjacent_block_sound 2 (by decide) rawFrame02Block0685 rawFrame02Block0685_adjacent_checked
theorem rawFrame02Block0685_size_checked : (rawFrame02Block0685.size==256)=true := by decide +kernel
theorem rawFrame02Block0685_boundary_checked : decide (rawFrame02Block0684[rawFrame02Block0684.size-1]!.singletonWord < rawFrame02Block0685[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0685_checked

theorem rawFrame02Block0686_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0686=true := by decide +kernel
theorem rawFrame02Block0686_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0686=true := adjacent_block_sound 2 (by decide) rawFrame02Block0686 rawFrame02Block0686_adjacent_checked
theorem rawFrame02Block0686_size_checked : (rawFrame02Block0686.size==256)=true := by decide +kernel
theorem rawFrame02Block0686_boundary_checked : decide (rawFrame02Block0685[rawFrame02Block0685.size-1]!.singletonWord < rawFrame02Block0686[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0686_checked

theorem rawFrame02Block0687_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0687=true := by decide +kernel
theorem rawFrame02Block0687_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0687=true := adjacent_block_sound 2 (by decide) rawFrame02Block0687 rawFrame02Block0687_adjacent_checked
theorem rawFrame02Block0687_size_checked : (rawFrame02Block0687.size==256)=true := by decide +kernel
theorem rawFrame02Block0687_boundary_checked : decide (rawFrame02Block0686[rawFrame02Block0686.size-1]!.singletonWord < rawFrame02Block0687[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0687_checked

theorem rawFrame02Block0688_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0688=true := by decide +kernel
theorem rawFrame02Block0688_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0688=true := adjacent_block_sound 2 (by decide) rawFrame02Block0688 rawFrame02Block0688_adjacent_checked
theorem rawFrame02Block0688_size_checked : (rawFrame02Block0688.size==256)=true := by decide +kernel
theorem rawFrame02Block0688_boundary_checked : decide (rawFrame02Block0687[rawFrame02Block0687.size-1]!.singletonWord < rawFrame02Block0688[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0688_checked

theorem rawFrame02Block0689_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0689=true := by decide +kernel
theorem rawFrame02Block0689_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0689=true := adjacent_block_sound 2 (by decide) rawFrame02Block0689 rawFrame02Block0689_adjacent_checked
theorem rawFrame02Block0689_size_checked : (rawFrame02Block0689.size==256)=true := by decide +kernel
theorem rawFrame02Block0689_boundary_checked : decide (rawFrame02Block0688[rawFrame02Block0688.size-1]!.singletonWord < rawFrame02Block0689[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0689_checked

theorem rawFrame02Block0690_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0690=true := by decide +kernel
theorem rawFrame02Block0690_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0690=true := adjacent_block_sound 2 (by decide) rawFrame02Block0690 rawFrame02Block0690_adjacent_checked
theorem rawFrame02Block0690_size_checked : (rawFrame02Block0690.size==256)=true := by decide +kernel
theorem rawFrame02Block0690_boundary_checked : decide (rawFrame02Block0689[rawFrame02Block0689.size-1]!.singletonWord < rawFrame02Block0690[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0690_checked

theorem rawFrame02Block0691_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0691=true := by decide +kernel
theorem rawFrame02Block0691_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0691=true := adjacent_block_sound 2 (by decide) rawFrame02Block0691 rawFrame02Block0691_adjacent_checked
theorem rawFrame02Block0691_size_checked : (rawFrame02Block0691.size==204)=true := by decide +kernel
theorem rawFrame02Block0691_boundary_checked : decide (rawFrame02Block0690[rawFrame02Block0690.size-1]!.singletonWord < rawFrame02Block0691[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0691_checked

end TanukiP62.RawSyndromeCover.CertificateData
