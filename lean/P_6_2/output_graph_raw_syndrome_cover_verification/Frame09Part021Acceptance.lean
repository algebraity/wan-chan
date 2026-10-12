import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part021
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part020
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame09Block0672_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0672=true := by decide +kernel
theorem rawFrame09Block0672_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0672=true := adjacent_block_sound 9 (by decide) rawFrame09Block0672 rawFrame09Block0672_adjacent_checked
theorem rawFrame09Block0672_size_checked : (rawFrame09Block0672.size==256)=true := by decide +kernel
theorem rawFrame09Block0672_boundary_checked : decide (rawFrame09Block0671[rawFrame09Block0671.size-1]!.singletonWord < rawFrame09Block0672[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0672_checked

theorem rawFrame09Block0673_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0673=true := by decide +kernel
theorem rawFrame09Block0673_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0673=true := adjacent_block_sound 9 (by decide) rawFrame09Block0673 rawFrame09Block0673_adjacent_checked
theorem rawFrame09Block0673_size_checked : (rawFrame09Block0673.size==256)=true := by decide +kernel
theorem rawFrame09Block0673_boundary_checked : decide (rawFrame09Block0672[rawFrame09Block0672.size-1]!.singletonWord < rawFrame09Block0673[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0673_checked

theorem rawFrame09Block0674_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0674=true := by decide +kernel
theorem rawFrame09Block0674_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0674=true := adjacent_block_sound 9 (by decide) rawFrame09Block0674 rawFrame09Block0674_adjacent_checked
theorem rawFrame09Block0674_size_checked : (rawFrame09Block0674.size==256)=true := by decide +kernel
theorem rawFrame09Block0674_boundary_checked : decide (rawFrame09Block0673[rawFrame09Block0673.size-1]!.singletonWord < rawFrame09Block0674[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0674_checked

theorem rawFrame09Block0675_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0675=true := by decide +kernel
theorem rawFrame09Block0675_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0675=true := adjacent_block_sound 9 (by decide) rawFrame09Block0675 rawFrame09Block0675_adjacent_checked
theorem rawFrame09Block0675_size_checked : (rawFrame09Block0675.size==256)=true := by decide +kernel
theorem rawFrame09Block0675_boundary_checked : decide (rawFrame09Block0674[rawFrame09Block0674.size-1]!.singletonWord < rawFrame09Block0675[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0675_checked

theorem rawFrame09Block0676_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0676=true := by decide +kernel
theorem rawFrame09Block0676_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0676=true := adjacent_block_sound 9 (by decide) rawFrame09Block0676 rawFrame09Block0676_adjacent_checked
theorem rawFrame09Block0676_size_checked : (rawFrame09Block0676.size==256)=true := by decide +kernel
theorem rawFrame09Block0676_boundary_checked : decide (rawFrame09Block0675[rawFrame09Block0675.size-1]!.singletonWord < rawFrame09Block0676[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0676_checked

theorem rawFrame09Block0677_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0677=true := by decide +kernel
theorem rawFrame09Block0677_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0677=true := adjacent_block_sound 9 (by decide) rawFrame09Block0677 rawFrame09Block0677_adjacent_checked
theorem rawFrame09Block0677_size_checked : (rawFrame09Block0677.size==256)=true := by decide +kernel
theorem rawFrame09Block0677_boundary_checked : decide (rawFrame09Block0676[rawFrame09Block0676.size-1]!.singletonWord < rawFrame09Block0677[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0677_checked

theorem rawFrame09Block0678_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0678=true := by decide +kernel
theorem rawFrame09Block0678_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0678=true := adjacent_block_sound 9 (by decide) rawFrame09Block0678 rawFrame09Block0678_adjacent_checked
theorem rawFrame09Block0678_size_checked : (rawFrame09Block0678.size==256)=true := by decide +kernel
theorem rawFrame09Block0678_boundary_checked : decide (rawFrame09Block0677[rawFrame09Block0677.size-1]!.singletonWord < rawFrame09Block0678[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0678_checked

theorem rawFrame09Block0679_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0679=true := by decide +kernel
theorem rawFrame09Block0679_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0679=true := adjacent_block_sound 9 (by decide) rawFrame09Block0679 rawFrame09Block0679_adjacent_checked
theorem rawFrame09Block0679_size_checked : (rawFrame09Block0679.size==256)=true := by decide +kernel
theorem rawFrame09Block0679_boundary_checked : decide (rawFrame09Block0678[rawFrame09Block0678.size-1]!.singletonWord < rawFrame09Block0679[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0679_checked

theorem rawFrame09Block0680_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0680=true := by decide +kernel
theorem rawFrame09Block0680_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0680=true := adjacent_block_sound 9 (by decide) rawFrame09Block0680 rawFrame09Block0680_adjacent_checked
theorem rawFrame09Block0680_size_checked : (rawFrame09Block0680.size==256)=true := by decide +kernel
theorem rawFrame09Block0680_boundary_checked : decide (rawFrame09Block0679[rawFrame09Block0679.size-1]!.singletonWord < rawFrame09Block0680[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0680_checked

theorem rawFrame09Block0681_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0681=true := by decide +kernel
theorem rawFrame09Block0681_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0681=true := adjacent_block_sound 9 (by decide) rawFrame09Block0681 rawFrame09Block0681_adjacent_checked
theorem rawFrame09Block0681_size_checked : (rawFrame09Block0681.size==256)=true := by decide +kernel
theorem rawFrame09Block0681_boundary_checked : decide (rawFrame09Block0680[rawFrame09Block0680.size-1]!.singletonWord < rawFrame09Block0681[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0681_checked

theorem rawFrame09Block0682_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0682=true := by decide +kernel
theorem rawFrame09Block0682_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0682=true := adjacent_block_sound 9 (by decide) rawFrame09Block0682 rawFrame09Block0682_adjacent_checked
theorem rawFrame09Block0682_size_checked : (rawFrame09Block0682.size==256)=true := by decide +kernel
theorem rawFrame09Block0682_boundary_checked : decide (rawFrame09Block0681[rawFrame09Block0681.size-1]!.singletonWord < rawFrame09Block0682[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0682_checked

theorem rawFrame09Block0683_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0683=true := by decide +kernel
theorem rawFrame09Block0683_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0683=true := adjacent_block_sound 9 (by decide) rawFrame09Block0683 rawFrame09Block0683_adjacent_checked
theorem rawFrame09Block0683_size_checked : (rawFrame09Block0683.size==256)=true := by decide +kernel
theorem rawFrame09Block0683_boundary_checked : decide (rawFrame09Block0682[rawFrame09Block0682.size-1]!.singletonWord < rawFrame09Block0683[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0683_checked

theorem rawFrame09Block0684_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0684=true := by decide +kernel
theorem rawFrame09Block0684_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0684=true := adjacent_block_sound 9 (by decide) rawFrame09Block0684 rawFrame09Block0684_adjacent_checked
theorem rawFrame09Block0684_size_checked : (rawFrame09Block0684.size==256)=true := by decide +kernel
theorem rawFrame09Block0684_boundary_checked : decide (rawFrame09Block0683[rawFrame09Block0683.size-1]!.singletonWord < rawFrame09Block0684[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0684_checked

theorem rawFrame09Block0685_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0685=true := by decide +kernel
theorem rawFrame09Block0685_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0685=true := adjacent_block_sound 9 (by decide) rawFrame09Block0685 rawFrame09Block0685_adjacent_checked
theorem rawFrame09Block0685_size_checked : (rawFrame09Block0685.size==256)=true := by decide +kernel
theorem rawFrame09Block0685_boundary_checked : decide (rawFrame09Block0684[rawFrame09Block0684.size-1]!.singletonWord < rawFrame09Block0685[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0685_checked

theorem rawFrame09Block0686_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0686=true := by decide +kernel
theorem rawFrame09Block0686_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0686=true := adjacent_block_sound 9 (by decide) rawFrame09Block0686 rawFrame09Block0686_adjacent_checked
theorem rawFrame09Block0686_size_checked : (rawFrame09Block0686.size==256)=true := by decide +kernel
theorem rawFrame09Block0686_boundary_checked : decide (rawFrame09Block0685[rawFrame09Block0685.size-1]!.singletonWord < rawFrame09Block0686[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0686_checked

theorem rawFrame09Block0687_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0687=true := by decide +kernel
theorem rawFrame09Block0687_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0687=true := adjacent_block_sound 9 (by decide) rawFrame09Block0687 rawFrame09Block0687_adjacent_checked
theorem rawFrame09Block0687_size_checked : (rawFrame09Block0687.size==256)=true := by decide +kernel
theorem rawFrame09Block0687_boundary_checked : decide (rawFrame09Block0686[rawFrame09Block0686.size-1]!.singletonWord < rawFrame09Block0687[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0687_checked

theorem rawFrame09Block0688_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0688=true := by decide +kernel
theorem rawFrame09Block0688_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0688=true := adjacent_block_sound 9 (by decide) rawFrame09Block0688 rawFrame09Block0688_adjacent_checked
theorem rawFrame09Block0688_size_checked : (rawFrame09Block0688.size==256)=true := by decide +kernel
theorem rawFrame09Block0688_boundary_checked : decide (rawFrame09Block0687[rawFrame09Block0687.size-1]!.singletonWord < rawFrame09Block0688[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0688_checked

theorem rawFrame09Block0689_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0689=true := by decide +kernel
theorem rawFrame09Block0689_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0689=true := adjacent_block_sound 9 (by decide) rawFrame09Block0689 rawFrame09Block0689_adjacent_checked
theorem rawFrame09Block0689_size_checked : (rawFrame09Block0689.size==256)=true := by decide +kernel
theorem rawFrame09Block0689_boundary_checked : decide (rawFrame09Block0688[rawFrame09Block0688.size-1]!.singletonWord < rawFrame09Block0689[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0689_checked

theorem rawFrame09Block0690_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0690=true := by decide +kernel
theorem rawFrame09Block0690_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0690=true := adjacent_block_sound 9 (by decide) rawFrame09Block0690 rawFrame09Block0690_adjacent_checked
theorem rawFrame09Block0690_size_checked : (rawFrame09Block0690.size==256)=true := by decide +kernel
theorem rawFrame09Block0690_boundary_checked : decide (rawFrame09Block0689[rawFrame09Block0689.size-1]!.singletonWord < rawFrame09Block0690[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0690_checked

theorem rawFrame09Block0691_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0691=true := by decide +kernel
theorem rawFrame09Block0691_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0691=true := adjacent_block_sound 9 (by decide) rawFrame09Block0691 rawFrame09Block0691_adjacent_checked
theorem rawFrame09Block0691_size_checked : (rawFrame09Block0691.size==256)=true := by decide +kernel
theorem rawFrame09Block0691_boundary_checked : decide (rawFrame09Block0690[rawFrame09Block0690.size-1]!.singletonWord < rawFrame09Block0691[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0691_checked

theorem rawFrame09Block0692_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0692=true := by decide +kernel
theorem rawFrame09Block0692_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0692=true := adjacent_block_sound 9 (by decide) rawFrame09Block0692 rawFrame09Block0692_adjacent_checked
theorem rawFrame09Block0692_size_checked : (rawFrame09Block0692.size==256)=true := by decide +kernel
theorem rawFrame09Block0692_boundary_checked : decide (rawFrame09Block0691[rawFrame09Block0691.size-1]!.singletonWord < rawFrame09Block0692[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0692_checked

theorem rawFrame09Block0693_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0693=true := by decide +kernel
theorem rawFrame09Block0693_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0693=true := adjacent_block_sound 9 (by decide) rawFrame09Block0693 rawFrame09Block0693_adjacent_checked
theorem rawFrame09Block0693_size_checked : (rawFrame09Block0693.size==256)=true := by decide +kernel
theorem rawFrame09Block0693_boundary_checked : decide (rawFrame09Block0692[rawFrame09Block0692.size-1]!.singletonWord < rawFrame09Block0693[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0693_checked

theorem rawFrame09Block0694_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0694=true := by decide +kernel
theorem rawFrame09Block0694_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0694=true := adjacent_block_sound 9 (by decide) rawFrame09Block0694 rawFrame09Block0694_adjacent_checked
theorem rawFrame09Block0694_size_checked : (rawFrame09Block0694.size==256)=true := by decide +kernel
theorem rawFrame09Block0694_boundary_checked : decide (rawFrame09Block0693[rawFrame09Block0693.size-1]!.singletonWord < rawFrame09Block0694[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0694_checked

theorem rawFrame09Block0695_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0695=true := by decide +kernel
theorem rawFrame09Block0695_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0695=true := adjacent_block_sound 9 (by decide) rawFrame09Block0695 rawFrame09Block0695_adjacent_checked
theorem rawFrame09Block0695_size_checked : (rawFrame09Block0695.size==256)=true := by decide +kernel
theorem rawFrame09Block0695_boundary_checked : decide (rawFrame09Block0694[rawFrame09Block0694.size-1]!.singletonWord < rawFrame09Block0695[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0695_checked

theorem rawFrame09Block0696_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0696=true := by decide +kernel
theorem rawFrame09Block0696_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0696=true := adjacent_block_sound 9 (by decide) rawFrame09Block0696 rawFrame09Block0696_adjacent_checked
theorem rawFrame09Block0696_size_checked : (rawFrame09Block0696.size==256)=true := by decide +kernel
theorem rawFrame09Block0696_boundary_checked : decide (rawFrame09Block0695[rawFrame09Block0695.size-1]!.singletonWord < rawFrame09Block0696[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0696_checked

theorem rawFrame09Block0697_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0697=true := by decide +kernel
theorem rawFrame09Block0697_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0697=true := adjacent_block_sound 9 (by decide) rawFrame09Block0697 rawFrame09Block0697_adjacent_checked
theorem rawFrame09Block0697_size_checked : (rawFrame09Block0697.size==256)=true := by decide +kernel
theorem rawFrame09Block0697_boundary_checked : decide (rawFrame09Block0696[rawFrame09Block0696.size-1]!.singletonWord < rawFrame09Block0697[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0697_checked

theorem rawFrame09Block0698_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0698=true := by decide +kernel
theorem rawFrame09Block0698_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0698=true := adjacent_block_sound 9 (by decide) rawFrame09Block0698 rawFrame09Block0698_adjacent_checked
theorem rawFrame09Block0698_size_checked : (rawFrame09Block0698.size==256)=true := by decide +kernel
theorem rawFrame09Block0698_boundary_checked : decide (rawFrame09Block0697[rawFrame09Block0697.size-1]!.singletonWord < rawFrame09Block0698[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0698_checked

theorem rawFrame09Block0699_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0699=true := by decide +kernel
theorem rawFrame09Block0699_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0699=true := adjacent_block_sound 9 (by decide) rawFrame09Block0699 rawFrame09Block0699_adjacent_checked
theorem rawFrame09Block0699_size_checked : (rawFrame09Block0699.size==256)=true := by decide +kernel
theorem rawFrame09Block0699_boundary_checked : decide (rawFrame09Block0698[rawFrame09Block0698.size-1]!.singletonWord < rawFrame09Block0699[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0699_checked

theorem rawFrame09Block0700_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0700=true := by decide +kernel
theorem rawFrame09Block0700_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0700=true := adjacent_block_sound 9 (by decide) rawFrame09Block0700 rawFrame09Block0700_adjacent_checked
theorem rawFrame09Block0700_size_checked : (rawFrame09Block0700.size==256)=true := by decide +kernel
theorem rawFrame09Block0700_boundary_checked : decide (rawFrame09Block0699[rawFrame09Block0699.size-1]!.singletonWord < rawFrame09Block0700[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0700_checked

theorem rawFrame09Block0701_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0701=true := by decide +kernel
theorem rawFrame09Block0701_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0701=true := adjacent_block_sound 9 (by decide) rawFrame09Block0701 rawFrame09Block0701_adjacent_checked
theorem rawFrame09Block0701_size_checked : (rawFrame09Block0701.size==256)=true := by decide +kernel
theorem rawFrame09Block0701_boundary_checked : decide (rawFrame09Block0700[rawFrame09Block0700.size-1]!.singletonWord < rawFrame09Block0701[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0701_checked

theorem rawFrame09Block0702_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0702=true := by decide +kernel
theorem rawFrame09Block0702_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0702=true := adjacent_block_sound 9 (by decide) rawFrame09Block0702 rawFrame09Block0702_adjacent_checked
theorem rawFrame09Block0702_size_checked : (rawFrame09Block0702.size==256)=true := by decide +kernel
theorem rawFrame09Block0702_boundary_checked : decide (rawFrame09Block0701[rawFrame09Block0701.size-1]!.singletonWord < rawFrame09Block0702[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0702_checked

theorem rawFrame09Block0703_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0703=true := by decide +kernel
theorem rawFrame09Block0703_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0703=true := adjacent_block_sound 9 (by decide) rawFrame09Block0703 rawFrame09Block0703_adjacent_checked
theorem rawFrame09Block0703_size_checked : (rawFrame09Block0703.size==256)=true := by decide +kernel
theorem rawFrame09Block0703_boundary_checked : decide (rawFrame09Block0702[rawFrame09Block0702.size-1]!.singletonWord < rawFrame09Block0703[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0703_checked

end TanukiP62.RawSyndromeCover.CertificateData
