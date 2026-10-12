import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part020
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part019
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame09Block0640_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0640=true := by decide +kernel
theorem rawFrame09Block0640_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0640=true := adjacent_block_sound 9 (by decide) rawFrame09Block0640 rawFrame09Block0640_adjacent_checked
theorem rawFrame09Block0640_size_checked : (rawFrame09Block0640.size==256)=true := by decide +kernel
theorem rawFrame09Block0640_boundary_checked : decide (rawFrame09Block0639[rawFrame09Block0639.size-1]!.singletonWord < rawFrame09Block0640[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0640_checked

theorem rawFrame09Block0641_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0641=true := by decide +kernel
theorem rawFrame09Block0641_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0641=true := adjacent_block_sound 9 (by decide) rawFrame09Block0641 rawFrame09Block0641_adjacent_checked
theorem rawFrame09Block0641_size_checked : (rawFrame09Block0641.size==256)=true := by decide +kernel
theorem rawFrame09Block0641_boundary_checked : decide (rawFrame09Block0640[rawFrame09Block0640.size-1]!.singletonWord < rawFrame09Block0641[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0641_checked

theorem rawFrame09Block0642_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0642=true := by decide +kernel
theorem rawFrame09Block0642_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0642=true := adjacent_block_sound 9 (by decide) rawFrame09Block0642 rawFrame09Block0642_adjacent_checked
theorem rawFrame09Block0642_size_checked : (rawFrame09Block0642.size==256)=true := by decide +kernel
theorem rawFrame09Block0642_boundary_checked : decide (rawFrame09Block0641[rawFrame09Block0641.size-1]!.singletonWord < rawFrame09Block0642[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0642_checked

theorem rawFrame09Block0643_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0643=true := by decide +kernel
theorem rawFrame09Block0643_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0643=true := adjacent_block_sound 9 (by decide) rawFrame09Block0643 rawFrame09Block0643_adjacent_checked
theorem rawFrame09Block0643_size_checked : (rawFrame09Block0643.size==256)=true := by decide +kernel
theorem rawFrame09Block0643_boundary_checked : decide (rawFrame09Block0642[rawFrame09Block0642.size-1]!.singletonWord < rawFrame09Block0643[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0643_checked

theorem rawFrame09Block0644_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0644=true := by decide +kernel
theorem rawFrame09Block0644_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0644=true := adjacent_block_sound 9 (by decide) rawFrame09Block0644 rawFrame09Block0644_adjacent_checked
theorem rawFrame09Block0644_size_checked : (rawFrame09Block0644.size==256)=true := by decide +kernel
theorem rawFrame09Block0644_boundary_checked : decide (rawFrame09Block0643[rawFrame09Block0643.size-1]!.singletonWord < rawFrame09Block0644[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0644_checked

theorem rawFrame09Block0645_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0645=true := by decide +kernel
theorem rawFrame09Block0645_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0645=true := adjacent_block_sound 9 (by decide) rawFrame09Block0645 rawFrame09Block0645_adjacent_checked
theorem rawFrame09Block0645_size_checked : (rawFrame09Block0645.size==256)=true := by decide +kernel
theorem rawFrame09Block0645_boundary_checked : decide (rawFrame09Block0644[rawFrame09Block0644.size-1]!.singletonWord < rawFrame09Block0645[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0645_checked

theorem rawFrame09Block0646_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0646=true := by decide +kernel
theorem rawFrame09Block0646_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0646=true := adjacent_block_sound 9 (by decide) rawFrame09Block0646 rawFrame09Block0646_adjacent_checked
theorem rawFrame09Block0646_size_checked : (rawFrame09Block0646.size==256)=true := by decide +kernel
theorem rawFrame09Block0646_boundary_checked : decide (rawFrame09Block0645[rawFrame09Block0645.size-1]!.singletonWord < rawFrame09Block0646[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0646_checked

theorem rawFrame09Block0647_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0647=true := by decide +kernel
theorem rawFrame09Block0647_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0647=true := adjacent_block_sound 9 (by decide) rawFrame09Block0647 rawFrame09Block0647_adjacent_checked
theorem rawFrame09Block0647_size_checked : (rawFrame09Block0647.size==256)=true := by decide +kernel
theorem rawFrame09Block0647_boundary_checked : decide (rawFrame09Block0646[rawFrame09Block0646.size-1]!.singletonWord < rawFrame09Block0647[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0647_checked

theorem rawFrame09Block0648_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0648=true := by decide +kernel
theorem rawFrame09Block0648_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0648=true := adjacent_block_sound 9 (by decide) rawFrame09Block0648 rawFrame09Block0648_adjacent_checked
theorem rawFrame09Block0648_size_checked : (rawFrame09Block0648.size==256)=true := by decide +kernel
theorem rawFrame09Block0648_boundary_checked : decide (rawFrame09Block0647[rawFrame09Block0647.size-1]!.singletonWord < rawFrame09Block0648[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0648_checked

theorem rawFrame09Block0649_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0649=true := by decide +kernel
theorem rawFrame09Block0649_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0649=true := adjacent_block_sound 9 (by decide) rawFrame09Block0649 rawFrame09Block0649_adjacent_checked
theorem rawFrame09Block0649_size_checked : (rawFrame09Block0649.size==256)=true := by decide +kernel
theorem rawFrame09Block0649_boundary_checked : decide (rawFrame09Block0648[rawFrame09Block0648.size-1]!.singletonWord < rawFrame09Block0649[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0649_checked

theorem rawFrame09Block0650_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0650=true := by decide +kernel
theorem rawFrame09Block0650_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0650=true := adjacent_block_sound 9 (by decide) rawFrame09Block0650 rawFrame09Block0650_adjacent_checked
theorem rawFrame09Block0650_size_checked : (rawFrame09Block0650.size==256)=true := by decide +kernel
theorem rawFrame09Block0650_boundary_checked : decide (rawFrame09Block0649[rawFrame09Block0649.size-1]!.singletonWord < rawFrame09Block0650[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0650_checked

theorem rawFrame09Block0651_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0651=true := by decide +kernel
theorem rawFrame09Block0651_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0651=true := adjacent_block_sound 9 (by decide) rawFrame09Block0651 rawFrame09Block0651_adjacent_checked
theorem rawFrame09Block0651_size_checked : (rawFrame09Block0651.size==256)=true := by decide +kernel
theorem rawFrame09Block0651_boundary_checked : decide (rawFrame09Block0650[rawFrame09Block0650.size-1]!.singletonWord < rawFrame09Block0651[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0651_checked

theorem rawFrame09Block0652_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0652=true := by decide +kernel
theorem rawFrame09Block0652_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0652=true := adjacent_block_sound 9 (by decide) rawFrame09Block0652 rawFrame09Block0652_adjacent_checked
theorem rawFrame09Block0652_size_checked : (rawFrame09Block0652.size==256)=true := by decide +kernel
theorem rawFrame09Block0652_boundary_checked : decide (rawFrame09Block0651[rawFrame09Block0651.size-1]!.singletonWord < rawFrame09Block0652[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0652_checked

theorem rawFrame09Block0653_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0653=true := by decide +kernel
theorem rawFrame09Block0653_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0653=true := adjacent_block_sound 9 (by decide) rawFrame09Block0653 rawFrame09Block0653_adjacent_checked
theorem rawFrame09Block0653_size_checked : (rawFrame09Block0653.size==256)=true := by decide +kernel
theorem rawFrame09Block0653_boundary_checked : decide (rawFrame09Block0652[rawFrame09Block0652.size-1]!.singletonWord < rawFrame09Block0653[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0653_checked

theorem rawFrame09Block0654_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0654=true := by decide +kernel
theorem rawFrame09Block0654_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0654=true := adjacent_block_sound 9 (by decide) rawFrame09Block0654 rawFrame09Block0654_adjacent_checked
theorem rawFrame09Block0654_size_checked : (rawFrame09Block0654.size==256)=true := by decide +kernel
theorem rawFrame09Block0654_boundary_checked : decide (rawFrame09Block0653[rawFrame09Block0653.size-1]!.singletonWord < rawFrame09Block0654[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0654_checked

theorem rawFrame09Block0655_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0655=true := by decide +kernel
theorem rawFrame09Block0655_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0655=true := adjacent_block_sound 9 (by decide) rawFrame09Block0655 rawFrame09Block0655_adjacent_checked
theorem rawFrame09Block0655_size_checked : (rawFrame09Block0655.size==256)=true := by decide +kernel
theorem rawFrame09Block0655_boundary_checked : decide (rawFrame09Block0654[rawFrame09Block0654.size-1]!.singletonWord < rawFrame09Block0655[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0655_checked

theorem rawFrame09Block0656_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0656=true := by decide +kernel
theorem rawFrame09Block0656_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0656=true := adjacent_block_sound 9 (by decide) rawFrame09Block0656 rawFrame09Block0656_adjacent_checked
theorem rawFrame09Block0656_size_checked : (rawFrame09Block0656.size==256)=true := by decide +kernel
theorem rawFrame09Block0656_boundary_checked : decide (rawFrame09Block0655[rawFrame09Block0655.size-1]!.singletonWord < rawFrame09Block0656[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0656_checked

theorem rawFrame09Block0657_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0657=true := by decide +kernel
theorem rawFrame09Block0657_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0657=true := adjacent_block_sound 9 (by decide) rawFrame09Block0657 rawFrame09Block0657_adjacent_checked
theorem rawFrame09Block0657_size_checked : (rawFrame09Block0657.size==256)=true := by decide +kernel
theorem rawFrame09Block0657_boundary_checked : decide (rawFrame09Block0656[rawFrame09Block0656.size-1]!.singletonWord < rawFrame09Block0657[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0657_checked

theorem rawFrame09Block0658_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0658=true := by decide +kernel
theorem rawFrame09Block0658_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0658=true := adjacent_block_sound 9 (by decide) rawFrame09Block0658 rawFrame09Block0658_adjacent_checked
theorem rawFrame09Block0658_size_checked : (rawFrame09Block0658.size==256)=true := by decide +kernel
theorem rawFrame09Block0658_boundary_checked : decide (rawFrame09Block0657[rawFrame09Block0657.size-1]!.singletonWord < rawFrame09Block0658[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0658_checked

theorem rawFrame09Block0659_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0659=true := by decide +kernel
theorem rawFrame09Block0659_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0659=true := adjacent_block_sound 9 (by decide) rawFrame09Block0659 rawFrame09Block0659_adjacent_checked
theorem rawFrame09Block0659_size_checked : (rawFrame09Block0659.size==256)=true := by decide +kernel
theorem rawFrame09Block0659_boundary_checked : decide (rawFrame09Block0658[rawFrame09Block0658.size-1]!.singletonWord < rawFrame09Block0659[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0659_checked

theorem rawFrame09Block0660_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0660=true := by decide +kernel
theorem rawFrame09Block0660_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0660=true := adjacent_block_sound 9 (by decide) rawFrame09Block0660 rawFrame09Block0660_adjacent_checked
theorem rawFrame09Block0660_size_checked : (rawFrame09Block0660.size==256)=true := by decide +kernel
theorem rawFrame09Block0660_boundary_checked : decide (rawFrame09Block0659[rawFrame09Block0659.size-1]!.singletonWord < rawFrame09Block0660[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0660_checked

theorem rawFrame09Block0661_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0661=true := by decide +kernel
theorem rawFrame09Block0661_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0661=true := adjacent_block_sound 9 (by decide) rawFrame09Block0661 rawFrame09Block0661_adjacent_checked
theorem rawFrame09Block0661_size_checked : (rawFrame09Block0661.size==256)=true := by decide +kernel
theorem rawFrame09Block0661_boundary_checked : decide (rawFrame09Block0660[rawFrame09Block0660.size-1]!.singletonWord < rawFrame09Block0661[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0661_checked

theorem rawFrame09Block0662_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0662=true := by decide +kernel
theorem rawFrame09Block0662_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0662=true := adjacent_block_sound 9 (by decide) rawFrame09Block0662 rawFrame09Block0662_adjacent_checked
theorem rawFrame09Block0662_size_checked : (rawFrame09Block0662.size==256)=true := by decide +kernel
theorem rawFrame09Block0662_boundary_checked : decide (rawFrame09Block0661[rawFrame09Block0661.size-1]!.singletonWord < rawFrame09Block0662[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0662_checked

theorem rawFrame09Block0663_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0663=true := by decide +kernel
theorem rawFrame09Block0663_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0663=true := adjacent_block_sound 9 (by decide) rawFrame09Block0663 rawFrame09Block0663_adjacent_checked
theorem rawFrame09Block0663_size_checked : (rawFrame09Block0663.size==256)=true := by decide +kernel
theorem rawFrame09Block0663_boundary_checked : decide (rawFrame09Block0662[rawFrame09Block0662.size-1]!.singletonWord < rawFrame09Block0663[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0663_checked

theorem rawFrame09Block0664_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0664=true := by decide +kernel
theorem rawFrame09Block0664_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0664=true := adjacent_block_sound 9 (by decide) rawFrame09Block0664 rawFrame09Block0664_adjacent_checked
theorem rawFrame09Block0664_size_checked : (rawFrame09Block0664.size==256)=true := by decide +kernel
theorem rawFrame09Block0664_boundary_checked : decide (rawFrame09Block0663[rawFrame09Block0663.size-1]!.singletonWord < rawFrame09Block0664[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0664_checked

theorem rawFrame09Block0665_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0665=true := by decide +kernel
theorem rawFrame09Block0665_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0665=true := adjacent_block_sound 9 (by decide) rawFrame09Block0665 rawFrame09Block0665_adjacent_checked
theorem rawFrame09Block0665_size_checked : (rawFrame09Block0665.size==256)=true := by decide +kernel
theorem rawFrame09Block0665_boundary_checked : decide (rawFrame09Block0664[rawFrame09Block0664.size-1]!.singletonWord < rawFrame09Block0665[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0665_checked

theorem rawFrame09Block0666_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0666=true := by decide +kernel
theorem rawFrame09Block0666_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0666=true := adjacent_block_sound 9 (by decide) rawFrame09Block0666 rawFrame09Block0666_adjacent_checked
theorem rawFrame09Block0666_size_checked : (rawFrame09Block0666.size==256)=true := by decide +kernel
theorem rawFrame09Block0666_boundary_checked : decide (rawFrame09Block0665[rawFrame09Block0665.size-1]!.singletonWord < rawFrame09Block0666[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0666_checked

theorem rawFrame09Block0667_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0667=true := by decide +kernel
theorem rawFrame09Block0667_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0667=true := adjacent_block_sound 9 (by decide) rawFrame09Block0667 rawFrame09Block0667_adjacent_checked
theorem rawFrame09Block0667_size_checked : (rawFrame09Block0667.size==256)=true := by decide +kernel
theorem rawFrame09Block0667_boundary_checked : decide (rawFrame09Block0666[rawFrame09Block0666.size-1]!.singletonWord < rawFrame09Block0667[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0667_checked

theorem rawFrame09Block0668_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0668=true := by decide +kernel
theorem rawFrame09Block0668_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0668=true := adjacent_block_sound 9 (by decide) rawFrame09Block0668 rawFrame09Block0668_adjacent_checked
theorem rawFrame09Block0668_size_checked : (rawFrame09Block0668.size==256)=true := by decide +kernel
theorem rawFrame09Block0668_boundary_checked : decide (rawFrame09Block0667[rawFrame09Block0667.size-1]!.singletonWord < rawFrame09Block0668[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0668_checked

theorem rawFrame09Block0669_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0669=true := by decide +kernel
theorem rawFrame09Block0669_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0669=true := adjacent_block_sound 9 (by decide) rawFrame09Block0669 rawFrame09Block0669_adjacent_checked
theorem rawFrame09Block0669_size_checked : (rawFrame09Block0669.size==256)=true := by decide +kernel
theorem rawFrame09Block0669_boundary_checked : decide (rawFrame09Block0668[rawFrame09Block0668.size-1]!.singletonWord < rawFrame09Block0669[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0669_checked

theorem rawFrame09Block0670_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0670=true := by decide +kernel
theorem rawFrame09Block0670_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0670=true := adjacent_block_sound 9 (by decide) rawFrame09Block0670 rawFrame09Block0670_adjacent_checked
theorem rawFrame09Block0670_size_checked : (rawFrame09Block0670.size==256)=true := by decide +kernel
theorem rawFrame09Block0670_boundary_checked : decide (rawFrame09Block0669[rawFrame09Block0669.size-1]!.singletonWord < rawFrame09Block0670[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0670_checked

theorem rawFrame09Block0671_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0671=true := by decide +kernel
theorem rawFrame09Block0671_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0671=true := adjacent_block_sound 9 (by decide) rawFrame09Block0671 rawFrame09Block0671_adjacent_checked
theorem rawFrame09Block0671_size_checked : (rawFrame09Block0671.size==256)=true := by decide +kernel
theorem rawFrame09Block0671_boundary_checked : decide (rawFrame09Block0670[rawFrame09Block0670.size-1]!.singletonWord < rawFrame09Block0671[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0671_checked

end TanukiP62.RawSyndromeCover.CertificateData
