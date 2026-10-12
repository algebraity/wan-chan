import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part021
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part020
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0672_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0672=true := by decide +kernel
theorem rawFrame01Block0672_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0672=true := adjacent_block_sound 1 (by decide) rawFrame01Block0672 rawFrame01Block0672_adjacent_checked
theorem rawFrame01Block0672_size_checked : (rawFrame01Block0672.size==256)=true := by decide +kernel
theorem rawFrame01Block0672_boundary_checked : decide (rawFrame01Block0671[rawFrame01Block0671.size-1]!.singletonWord < rawFrame01Block0672[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0672_checked

theorem rawFrame01Block0673_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0673=true := by decide +kernel
theorem rawFrame01Block0673_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0673=true := adjacent_block_sound 1 (by decide) rawFrame01Block0673 rawFrame01Block0673_adjacent_checked
theorem rawFrame01Block0673_size_checked : (rawFrame01Block0673.size==256)=true := by decide +kernel
theorem rawFrame01Block0673_boundary_checked : decide (rawFrame01Block0672[rawFrame01Block0672.size-1]!.singletonWord < rawFrame01Block0673[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0673_checked

theorem rawFrame01Block0674_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0674=true := by decide +kernel
theorem rawFrame01Block0674_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0674=true := adjacent_block_sound 1 (by decide) rawFrame01Block0674 rawFrame01Block0674_adjacent_checked
theorem rawFrame01Block0674_size_checked : (rawFrame01Block0674.size==256)=true := by decide +kernel
theorem rawFrame01Block0674_boundary_checked : decide (rawFrame01Block0673[rawFrame01Block0673.size-1]!.singletonWord < rawFrame01Block0674[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0674_checked

theorem rawFrame01Block0675_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0675=true := by decide +kernel
theorem rawFrame01Block0675_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0675=true := adjacent_block_sound 1 (by decide) rawFrame01Block0675 rawFrame01Block0675_adjacent_checked
theorem rawFrame01Block0675_size_checked : (rawFrame01Block0675.size==256)=true := by decide +kernel
theorem rawFrame01Block0675_boundary_checked : decide (rawFrame01Block0674[rawFrame01Block0674.size-1]!.singletonWord < rawFrame01Block0675[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0675_checked

theorem rawFrame01Block0676_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0676=true := by decide +kernel
theorem rawFrame01Block0676_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0676=true := adjacent_block_sound 1 (by decide) rawFrame01Block0676 rawFrame01Block0676_adjacent_checked
theorem rawFrame01Block0676_size_checked : (rawFrame01Block0676.size==256)=true := by decide +kernel
theorem rawFrame01Block0676_boundary_checked : decide (rawFrame01Block0675[rawFrame01Block0675.size-1]!.singletonWord < rawFrame01Block0676[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0676_checked

theorem rawFrame01Block0677_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0677=true := by decide +kernel
theorem rawFrame01Block0677_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0677=true := adjacent_block_sound 1 (by decide) rawFrame01Block0677 rawFrame01Block0677_adjacent_checked
theorem rawFrame01Block0677_size_checked : (rawFrame01Block0677.size==256)=true := by decide +kernel
theorem rawFrame01Block0677_boundary_checked : decide (rawFrame01Block0676[rawFrame01Block0676.size-1]!.singletonWord < rawFrame01Block0677[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0677_checked

theorem rawFrame01Block0678_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0678=true := by decide +kernel
theorem rawFrame01Block0678_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0678=true := adjacent_block_sound 1 (by decide) rawFrame01Block0678 rawFrame01Block0678_adjacent_checked
theorem rawFrame01Block0678_size_checked : (rawFrame01Block0678.size==256)=true := by decide +kernel
theorem rawFrame01Block0678_boundary_checked : decide (rawFrame01Block0677[rawFrame01Block0677.size-1]!.singletonWord < rawFrame01Block0678[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0678_checked

theorem rawFrame01Block0679_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0679=true := by decide +kernel
theorem rawFrame01Block0679_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0679=true := adjacent_block_sound 1 (by decide) rawFrame01Block0679 rawFrame01Block0679_adjacent_checked
theorem rawFrame01Block0679_size_checked : (rawFrame01Block0679.size==256)=true := by decide +kernel
theorem rawFrame01Block0679_boundary_checked : decide (rawFrame01Block0678[rawFrame01Block0678.size-1]!.singletonWord < rawFrame01Block0679[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0679_checked

theorem rawFrame01Block0680_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0680=true := by decide +kernel
theorem rawFrame01Block0680_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0680=true := adjacent_block_sound 1 (by decide) rawFrame01Block0680 rawFrame01Block0680_adjacent_checked
theorem rawFrame01Block0680_size_checked : (rawFrame01Block0680.size==256)=true := by decide +kernel
theorem rawFrame01Block0680_boundary_checked : decide (rawFrame01Block0679[rawFrame01Block0679.size-1]!.singletonWord < rawFrame01Block0680[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0680_checked

theorem rawFrame01Block0681_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0681=true := by decide +kernel
theorem rawFrame01Block0681_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0681=true := adjacent_block_sound 1 (by decide) rawFrame01Block0681 rawFrame01Block0681_adjacent_checked
theorem rawFrame01Block0681_size_checked : (rawFrame01Block0681.size==256)=true := by decide +kernel
theorem rawFrame01Block0681_boundary_checked : decide (rawFrame01Block0680[rawFrame01Block0680.size-1]!.singletonWord < rawFrame01Block0681[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0681_checked

theorem rawFrame01Block0682_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0682=true := by decide +kernel
theorem rawFrame01Block0682_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0682=true := adjacent_block_sound 1 (by decide) rawFrame01Block0682 rawFrame01Block0682_adjacent_checked
theorem rawFrame01Block0682_size_checked : (rawFrame01Block0682.size==256)=true := by decide +kernel
theorem rawFrame01Block0682_boundary_checked : decide (rawFrame01Block0681[rawFrame01Block0681.size-1]!.singletonWord < rawFrame01Block0682[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0682_checked

theorem rawFrame01Block0683_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0683=true := by decide +kernel
theorem rawFrame01Block0683_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0683=true := adjacent_block_sound 1 (by decide) rawFrame01Block0683 rawFrame01Block0683_adjacent_checked
theorem rawFrame01Block0683_size_checked : (rawFrame01Block0683.size==256)=true := by decide +kernel
theorem rawFrame01Block0683_boundary_checked : decide (rawFrame01Block0682[rawFrame01Block0682.size-1]!.singletonWord < rawFrame01Block0683[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0683_checked

theorem rawFrame01Block0684_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0684=true := by decide +kernel
theorem rawFrame01Block0684_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0684=true := adjacent_block_sound 1 (by decide) rawFrame01Block0684 rawFrame01Block0684_adjacent_checked
theorem rawFrame01Block0684_size_checked : (rawFrame01Block0684.size==256)=true := by decide +kernel
theorem rawFrame01Block0684_boundary_checked : decide (rawFrame01Block0683[rawFrame01Block0683.size-1]!.singletonWord < rawFrame01Block0684[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0684_checked

theorem rawFrame01Block0685_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0685=true := by decide +kernel
theorem rawFrame01Block0685_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0685=true := adjacent_block_sound 1 (by decide) rawFrame01Block0685 rawFrame01Block0685_adjacent_checked
theorem rawFrame01Block0685_size_checked : (rawFrame01Block0685.size==256)=true := by decide +kernel
theorem rawFrame01Block0685_boundary_checked : decide (rawFrame01Block0684[rawFrame01Block0684.size-1]!.singletonWord < rawFrame01Block0685[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0685_checked

theorem rawFrame01Block0686_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0686=true := by decide +kernel
theorem rawFrame01Block0686_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0686=true := adjacent_block_sound 1 (by decide) rawFrame01Block0686 rawFrame01Block0686_adjacent_checked
theorem rawFrame01Block0686_size_checked : (rawFrame01Block0686.size==256)=true := by decide +kernel
theorem rawFrame01Block0686_boundary_checked : decide (rawFrame01Block0685[rawFrame01Block0685.size-1]!.singletonWord < rawFrame01Block0686[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0686_checked

theorem rawFrame01Block0687_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0687=true := by decide +kernel
theorem rawFrame01Block0687_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0687=true := adjacent_block_sound 1 (by decide) rawFrame01Block0687 rawFrame01Block0687_adjacent_checked
theorem rawFrame01Block0687_size_checked : (rawFrame01Block0687.size==256)=true := by decide +kernel
theorem rawFrame01Block0687_boundary_checked : decide (rawFrame01Block0686[rawFrame01Block0686.size-1]!.singletonWord < rawFrame01Block0687[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0687_checked

theorem rawFrame01Block0688_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0688=true := by decide +kernel
theorem rawFrame01Block0688_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0688=true := adjacent_block_sound 1 (by decide) rawFrame01Block0688 rawFrame01Block0688_adjacent_checked
theorem rawFrame01Block0688_size_checked : (rawFrame01Block0688.size==256)=true := by decide +kernel
theorem rawFrame01Block0688_boundary_checked : decide (rawFrame01Block0687[rawFrame01Block0687.size-1]!.singletonWord < rawFrame01Block0688[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0688_checked

theorem rawFrame01Block0689_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0689=true := by decide +kernel
theorem rawFrame01Block0689_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0689=true := adjacent_block_sound 1 (by decide) rawFrame01Block0689 rawFrame01Block0689_adjacent_checked
theorem rawFrame01Block0689_size_checked : (rawFrame01Block0689.size==256)=true := by decide +kernel
theorem rawFrame01Block0689_boundary_checked : decide (rawFrame01Block0688[rawFrame01Block0688.size-1]!.singletonWord < rawFrame01Block0689[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0689_checked

theorem rawFrame01Block0690_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0690=true := by decide +kernel
theorem rawFrame01Block0690_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0690=true := adjacent_block_sound 1 (by decide) rawFrame01Block0690 rawFrame01Block0690_adjacent_checked
theorem rawFrame01Block0690_size_checked : (rawFrame01Block0690.size==256)=true := by decide +kernel
theorem rawFrame01Block0690_boundary_checked : decide (rawFrame01Block0689[rawFrame01Block0689.size-1]!.singletonWord < rawFrame01Block0690[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0690_checked

theorem rawFrame01Block0691_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0691=true := by decide +kernel
theorem rawFrame01Block0691_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0691=true := adjacent_block_sound 1 (by decide) rawFrame01Block0691 rawFrame01Block0691_adjacent_checked
theorem rawFrame01Block0691_size_checked : (rawFrame01Block0691.size==256)=true := by decide +kernel
theorem rawFrame01Block0691_boundary_checked : decide (rawFrame01Block0690[rawFrame01Block0690.size-1]!.singletonWord < rawFrame01Block0691[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0691_checked

theorem rawFrame01Block0692_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0692=true := by decide +kernel
theorem rawFrame01Block0692_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0692=true := adjacent_block_sound 1 (by decide) rawFrame01Block0692 rawFrame01Block0692_adjacent_checked
theorem rawFrame01Block0692_size_checked : (rawFrame01Block0692.size==256)=true := by decide +kernel
theorem rawFrame01Block0692_boundary_checked : decide (rawFrame01Block0691[rawFrame01Block0691.size-1]!.singletonWord < rawFrame01Block0692[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0692_checked

theorem rawFrame01Block0693_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0693=true := by decide +kernel
theorem rawFrame01Block0693_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0693=true := adjacent_block_sound 1 (by decide) rawFrame01Block0693 rawFrame01Block0693_adjacent_checked
theorem rawFrame01Block0693_size_checked : (rawFrame01Block0693.size==256)=true := by decide +kernel
theorem rawFrame01Block0693_boundary_checked : decide (rawFrame01Block0692[rawFrame01Block0692.size-1]!.singletonWord < rawFrame01Block0693[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0693_checked

theorem rawFrame01Block0694_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0694=true := by decide +kernel
theorem rawFrame01Block0694_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0694=true := adjacent_block_sound 1 (by decide) rawFrame01Block0694 rawFrame01Block0694_adjacent_checked
theorem rawFrame01Block0694_size_checked : (rawFrame01Block0694.size==256)=true := by decide +kernel
theorem rawFrame01Block0694_boundary_checked : decide (rawFrame01Block0693[rawFrame01Block0693.size-1]!.singletonWord < rawFrame01Block0694[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0694_checked

theorem rawFrame01Block0695_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0695=true := by decide +kernel
theorem rawFrame01Block0695_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0695=true := adjacent_block_sound 1 (by decide) rawFrame01Block0695 rawFrame01Block0695_adjacent_checked
theorem rawFrame01Block0695_size_checked : (rawFrame01Block0695.size==256)=true := by decide +kernel
theorem rawFrame01Block0695_boundary_checked : decide (rawFrame01Block0694[rawFrame01Block0694.size-1]!.singletonWord < rawFrame01Block0695[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0695_checked

theorem rawFrame01Block0696_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0696=true := by decide +kernel
theorem rawFrame01Block0696_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0696=true := adjacent_block_sound 1 (by decide) rawFrame01Block0696 rawFrame01Block0696_adjacent_checked
theorem rawFrame01Block0696_size_checked : (rawFrame01Block0696.size==256)=true := by decide +kernel
theorem rawFrame01Block0696_boundary_checked : decide (rawFrame01Block0695[rawFrame01Block0695.size-1]!.singletonWord < rawFrame01Block0696[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0696_checked

theorem rawFrame01Block0697_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0697=true := by decide +kernel
theorem rawFrame01Block0697_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0697=true := adjacent_block_sound 1 (by decide) rawFrame01Block0697 rawFrame01Block0697_adjacent_checked
theorem rawFrame01Block0697_size_checked : (rawFrame01Block0697.size==256)=true := by decide +kernel
theorem rawFrame01Block0697_boundary_checked : decide (rawFrame01Block0696[rawFrame01Block0696.size-1]!.singletonWord < rawFrame01Block0697[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0697_checked

theorem rawFrame01Block0698_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0698=true := by decide +kernel
theorem rawFrame01Block0698_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0698=true := adjacent_block_sound 1 (by decide) rawFrame01Block0698 rawFrame01Block0698_adjacent_checked
theorem rawFrame01Block0698_size_checked : (rawFrame01Block0698.size==256)=true := by decide +kernel
theorem rawFrame01Block0698_boundary_checked : decide (rawFrame01Block0697[rawFrame01Block0697.size-1]!.singletonWord < rawFrame01Block0698[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0698_checked

theorem rawFrame01Block0699_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0699=true := by decide +kernel
theorem rawFrame01Block0699_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0699=true := adjacent_block_sound 1 (by decide) rawFrame01Block0699 rawFrame01Block0699_adjacent_checked
theorem rawFrame01Block0699_size_checked : (rawFrame01Block0699.size==256)=true := by decide +kernel
theorem rawFrame01Block0699_boundary_checked : decide (rawFrame01Block0698[rawFrame01Block0698.size-1]!.singletonWord < rawFrame01Block0699[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0699_checked

theorem rawFrame01Block0700_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0700=true := by decide +kernel
theorem rawFrame01Block0700_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0700=true := adjacent_block_sound 1 (by decide) rawFrame01Block0700 rawFrame01Block0700_adjacent_checked
theorem rawFrame01Block0700_size_checked : (rawFrame01Block0700.size==256)=true := by decide +kernel
theorem rawFrame01Block0700_boundary_checked : decide (rawFrame01Block0699[rawFrame01Block0699.size-1]!.singletonWord < rawFrame01Block0700[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0700_checked

theorem rawFrame01Block0701_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0701=true := by decide +kernel
theorem rawFrame01Block0701_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0701=true := adjacent_block_sound 1 (by decide) rawFrame01Block0701 rawFrame01Block0701_adjacent_checked
theorem rawFrame01Block0701_size_checked : (rawFrame01Block0701.size==256)=true := by decide +kernel
theorem rawFrame01Block0701_boundary_checked : decide (rawFrame01Block0700[rawFrame01Block0700.size-1]!.singletonWord < rawFrame01Block0701[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0701_checked

theorem rawFrame01Block0702_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0702=true := by decide +kernel
theorem rawFrame01Block0702_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0702=true := adjacent_block_sound 1 (by decide) rawFrame01Block0702 rawFrame01Block0702_adjacent_checked
theorem rawFrame01Block0702_size_checked : (rawFrame01Block0702.size==256)=true := by decide +kernel
theorem rawFrame01Block0702_boundary_checked : decide (rawFrame01Block0701[rawFrame01Block0701.size-1]!.singletonWord < rawFrame01Block0702[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0702_checked

theorem rawFrame01Block0703_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0703=true := by decide +kernel
theorem rawFrame01Block0703_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0703=true := adjacent_block_sound 1 (by decide) rawFrame01Block0703 rawFrame01Block0703_adjacent_checked
theorem rawFrame01Block0703_size_checked : (rawFrame01Block0703.size==256)=true := by decide +kernel
theorem rawFrame01Block0703_boundary_checked : decide (rawFrame01Block0702[rawFrame01Block0702.size-1]!.singletonWord < rawFrame01Block0703[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0703_checked

end TanukiP62.RawSyndromeCover.CertificateData
