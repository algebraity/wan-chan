import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part145
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part144
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4640_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4640=true := by decide +kernel
theorem rawFrame00Block4640_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4640=true := adjacent_block_sound 0 (by decide) rawFrame00Block4640 rawFrame00Block4640_adjacent_checked
theorem rawFrame00Block4640_size_checked : (rawFrame00Block4640.size==256)=true := by decide +kernel
theorem rawFrame00Block4640_boundary_checked : decide (rawFrame00Block4639[rawFrame00Block4639.size-1]!.singletonWord < rawFrame00Block4640[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4640_checked

theorem rawFrame00Block4641_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4641=true := by decide +kernel
theorem rawFrame00Block4641_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4641=true := adjacent_block_sound 0 (by decide) rawFrame00Block4641 rawFrame00Block4641_adjacent_checked
theorem rawFrame00Block4641_size_checked : (rawFrame00Block4641.size==256)=true := by decide +kernel
theorem rawFrame00Block4641_boundary_checked : decide (rawFrame00Block4640[rawFrame00Block4640.size-1]!.singletonWord < rawFrame00Block4641[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4641_checked

theorem rawFrame00Block4642_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4642=true := by decide +kernel
theorem rawFrame00Block4642_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4642=true := adjacent_block_sound 0 (by decide) rawFrame00Block4642 rawFrame00Block4642_adjacent_checked
theorem rawFrame00Block4642_size_checked : (rawFrame00Block4642.size==256)=true := by decide +kernel
theorem rawFrame00Block4642_boundary_checked : decide (rawFrame00Block4641[rawFrame00Block4641.size-1]!.singletonWord < rawFrame00Block4642[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4642_checked

theorem rawFrame00Block4643_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4643=true := by decide +kernel
theorem rawFrame00Block4643_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4643=true := adjacent_block_sound 0 (by decide) rawFrame00Block4643 rawFrame00Block4643_adjacent_checked
theorem rawFrame00Block4643_size_checked : (rawFrame00Block4643.size==256)=true := by decide +kernel
theorem rawFrame00Block4643_boundary_checked : decide (rawFrame00Block4642[rawFrame00Block4642.size-1]!.singletonWord < rawFrame00Block4643[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4643_checked

theorem rawFrame00Block4644_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4644=true := by decide +kernel
theorem rawFrame00Block4644_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4644=true := adjacent_block_sound 0 (by decide) rawFrame00Block4644 rawFrame00Block4644_adjacent_checked
theorem rawFrame00Block4644_size_checked : (rawFrame00Block4644.size==256)=true := by decide +kernel
theorem rawFrame00Block4644_boundary_checked : decide (rawFrame00Block4643[rawFrame00Block4643.size-1]!.singletonWord < rawFrame00Block4644[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4644_checked

theorem rawFrame00Block4645_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4645=true := by decide +kernel
theorem rawFrame00Block4645_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4645=true := adjacent_block_sound 0 (by decide) rawFrame00Block4645 rawFrame00Block4645_adjacent_checked
theorem rawFrame00Block4645_size_checked : (rawFrame00Block4645.size==256)=true := by decide +kernel
theorem rawFrame00Block4645_boundary_checked : decide (rawFrame00Block4644[rawFrame00Block4644.size-1]!.singletonWord < rawFrame00Block4645[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4645_checked

theorem rawFrame00Block4646_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4646=true := by decide +kernel
theorem rawFrame00Block4646_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4646=true := adjacent_block_sound 0 (by decide) rawFrame00Block4646 rawFrame00Block4646_adjacent_checked
theorem rawFrame00Block4646_size_checked : (rawFrame00Block4646.size==256)=true := by decide +kernel
theorem rawFrame00Block4646_boundary_checked : decide (rawFrame00Block4645[rawFrame00Block4645.size-1]!.singletonWord < rawFrame00Block4646[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4646_checked

theorem rawFrame00Block4647_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4647=true := by decide +kernel
theorem rawFrame00Block4647_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4647=true := adjacent_block_sound 0 (by decide) rawFrame00Block4647 rawFrame00Block4647_adjacent_checked
theorem rawFrame00Block4647_size_checked : (rawFrame00Block4647.size==256)=true := by decide +kernel
theorem rawFrame00Block4647_boundary_checked : decide (rawFrame00Block4646[rawFrame00Block4646.size-1]!.singletonWord < rawFrame00Block4647[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4647_checked

theorem rawFrame00Block4648_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4648=true := by decide +kernel
theorem rawFrame00Block4648_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4648=true := adjacent_block_sound 0 (by decide) rawFrame00Block4648 rawFrame00Block4648_adjacent_checked
theorem rawFrame00Block4648_size_checked : (rawFrame00Block4648.size==256)=true := by decide +kernel
theorem rawFrame00Block4648_boundary_checked : decide (rawFrame00Block4647[rawFrame00Block4647.size-1]!.singletonWord < rawFrame00Block4648[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4648_checked

theorem rawFrame00Block4649_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4649=true := by decide +kernel
theorem rawFrame00Block4649_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4649=true := adjacent_block_sound 0 (by decide) rawFrame00Block4649 rawFrame00Block4649_adjacent_checked
theorem rawFrame00Block4649_size_checked : (rawFrame00Block4649.size==256)=true := by decide +kernel
theorem rawFrame00Block4649_boundary_checked : decide (rawFrame00Block4648[rawFrame00Block4648.size-1]!.singletonWord < rawFrame00Block4649[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4649_checked

theorem rawFrame00Block4650_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4650=true := by decide +kernel
theorem rawFrame00Block4650_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4650=true := adjacent_block_sound 0 (by decide) rawFrame00Block4650 rawFrame00Block4650_adjacent_checked
theorem rawFrame00Block4650_size_checked : (rawFrame00Block4650.size==256)=true := by decide +kernel
theorem rawFrame00Block4650_boundary_checked : decide (rawFrame00Block4649[rawFrame00Block4649.size-1]!.singletonWord < rawFrame00Block4650[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4650_checked

theorem rawFrame00Block4651_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4651=true := by decide +kernel
theorem rawFrame00Block4651_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4651=true := adjacent_block_sound 0 (by decide) rawFrame00Block4651 rawFrame00Block4651_adjacent_checked
theorem rawFrame00Block4651_size_checked : (rawFrame00Block4651.size==256)=true := by decide +kernel
theorem rawFrame00Block4651_boundary_checked : decide (rawFrame00Block4650[rawFrame00Block4650.size-1]!.singletonWord < rawFrame00Block4651[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4651_checked

theorem rawFrame00Block4652_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4652=true := by decide +kernel
theorem rawFrame00Block4652_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4652=true := adjacent_block_sound 0 (by decide) rawFrame00Block4652 rawFrame00Block4652_adjacent_checked
theorem rawFrame00Block4652_size_checked : (rawFrame00Block4652.size==256)=true := by decide +kernel
theorem rawFrame00Block4652_boundary_checked : decide (rawFrame00Block4651[rawFrame00Block4651.size-1]!.singletonWord < rawFrame00Block4652[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4652_checked

theorem rawFrame00Block4653_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4653=true := by decide +kernel
theorem rawFrame00Block4653_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4653=true := adjacent_block_sound 0 (by decide) rawFrame00Block4653 rawFrame00Block4653_adjacent_checked
theorem rawFrame00Block4653_size_checked : (rawFrame00Block4653.size==256)=true := by decide +kernel
theorem rawFrame00Block4653_boundary_checked : decide (rawFrame00Block4652[rawFrame00Block4652.size-1]!.singletonWord < rawFrame00Block4653[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4653_checked

theorem rawFrame00Block4654_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4654=true := by decide +kernel
theorem rawFrame00Block4654_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4654=true := adjacent_block_sound 0 (by decide) rawFrame00Block4654 rawFrame00Block4654_adjacent_checked
theorem rawFrame00Block4654_size_checked : (rawFrame00Block4654.size==256)=true := by decide +kernel
theorem rawFrame00Block4654_boundary_checked : decide (rawFrame00Block4653[rawFrame00Block4653.size-1]!.singletonWord < rawFrame00Block4654[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4654_checked

theorem rawFrame00Block4655_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4655=true := by decide +kernel
theorem rawFrame00Block4655_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4655=true := adjacent_block_sound 0 (by decide) rawFrame00Block4655 rawFrame00Block4655_adjacent_checked
theorem rawFrame00Block4655_size_checked : (rawFrame00Block4655.size==256)=true := by decide +kernel
theorem rawFrame00Block4655_boundary_checked : decide (rawFrame00Block4654[rawFrame00Block4654.size-1]!.singletonWord < rawFrame00Block4655[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4655_checked

theorem rawFrame00Block4656_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4656=true := by decide +kernel
theorem rawFrame00Block4656_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4656=true := adjacent_block_sound 0 (by decide) rawFrame00Block4656 rawFrame00Block4656_adjacent_checked
theorem rawFrame00Block4656_size_checked : (rawFrame00Block4656.size==256)=true := by decide +kernel
theorem rawFrame00Block4656_boundary_checked : decide (rawFrame00Block4655[rawFrame00Block4655.size-1]!.singletonWord < rawFrame00Block4656[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4656_checked

theorem rawFrame00Block4657_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4657=true := by decide +kernel
theorem rawFrame00Block4657_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4657=true := adjacent_block_sound 0 (by decide) rawFrame00Block4657 rawFrame00Block4657_adjacent_checked
theorem rawFrame00Block4657_size_checked : (rawFrame00Block4657.size==256)=true := by decide +kernel
theorem rawFrame00Block4657_boundary_checked : decide (rawFrame00Block4656[rawFrame00Block4656.size-1]!.singletonWord < rawFrame00Block4657[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4657_checked

theorem rawFrame00Block4658_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4658=true := by decide +kernel
theorem rawFrame00Block4658_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4658=true := adjacent_block_sound 0 (by decide) rawFrame00Block4658 rawFrame00Block4658_adjacent_checked
theorem rawFrame00Block4658_size_checked : (rawFrame00Block4658.size==256)=true := by decide +kernel
theorem rawFrame00Block4658_boundary_checked : decide (rawFrame00Block4657[rawFrame00Block4657.size-1]!.singletonWord < rawFrame00Block4658[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4658_checked

theorem rawFrame00Block4659_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4659=true := by decide +kernel
theorem rawFrame00Block4659_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4659=true := adjacent_block_sound 0 (by decide) rawFrame00Block4659 rawFrame00Block4659_adjacent_checked
theorem rawFrame00Block4659_size_checked : (rawFrame00Block4659.size==256)=true := by decide +kernel
theorem rawFrame00Block4659_boundary_checked : decide (rawFrame00Block4658[rawFrame00Block4658.size-1]!.singletonWord < rawFrame00Block4659[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4659_checked

theorem rawFrame00Block4660_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4660=true := by decide +kernel
theorem rawFrame00Block4660_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4660=true := adjacent_block_sound 0 (by decide) rawFrame00Block4660 rawFrame00Block4660_adjacent_checked
theorem rawFrame00Block4660_size_checked : (rawFrame00Block4660.size==256)=true := by decide +kernel
theorem rawFrame00Block4660_boundary_checked : decide (rawFrame00Block4659[rawFrame00Block4659.size-1]!.singletonWord < rawFrame00Block4660[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4660_checked

theorem rawFrame00Block4661_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4661=true := by decide +kernel
theorem rawFrame00Block4661_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4661=true := adjacent_block_sound 0 (by decide) rawFrame00Block4661 rawFrame00Block4661_adjacent_checked
theorem rawFrame00Block4661_size_checked : (rawFrame00Block4661.size==256)=true := by decide +kernel
theorem rawFrame00Block4661_boundary_checked : decide (rawFrame00Block4660[rawFrame00Block4660.size-1]!.singletonWord < rawFrame00Block4661[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4661_checked

theorem rawFrame00Block4662_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4662=true := by decide +kernel
theorem rawFrame00Block4662_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4662=true := adjacent_block_sound 0 (by decide) rawFrame00Block4662 rawFrame00Block4662_adjacent_checked
theorem rawFrame00Block4662_size_checked : (rawFrame00Block4662.size==256)=true := by decide +kernel
theorem rawFrame00Block4662_boundary_checked : decide (rawFrame00Block4661[rawFrame00Block4661.size-1]!.singletonWord < rawFrame00Block4662[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4662_checked

theorem rawFrame00Block4663_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4663=true := by decide +kernel
theorem rawFrame00Block4663_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4663=true := adjacent_block_sound 0 (by decide) rawFrame00Block4663 rawFrame00Block4663_adjacent_checked
theorem rawFrame00Block4663_size_checked : (rawFrame00Block4663.size==256)=true := by decide +kernel
theorem rawFrame00Block4663_boundary_checked : decide (rawFrame00Block4662[rawFrame00Block4662.size-1]!.singletonWord < rawFrame00Block4663[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4663_checked

theorem rawFrame00Block4664_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4664=true := by decide +kernel
theorem rawFrame00Block4664_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4664=true := adjacent_block_sound 0 (by decide) rawFrame00Block4664 rawFrame00Block4664_adjacent_checked
theorem rawFrame00Block4664_size_checked : (rawFrame00Block4664.size==256)=true := by decide +kernel
theorem rawFrame00Block4664_boundary_checked : decide (rawFrame00Block4663[rawFrame00Block4663.size-1]!.singletonWord < rawFrame00Block4664[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4664_checked

theorem rawFrame00Block4665_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4665=true := by decide +kernel
theorem rawFrame00Block4665_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4665=true := adjacent_block_sound 0 (by decide) rawFrame00Block4665 rawFrame00Block4665_adjacent_checked
theorem rawFrame00Block4665_size_checked : (rawFrame00Block4665.size==256)=true := by decide +kernel
theorem rawFrame00Block4665_boundary_checked : decide (rawFrame00Block4664[rawFrame00Block4664.size-1]!.singletonWord < rawFrame00Block4665[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4665_checked

theorem rawFrame00Block4666_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4666=true := by decide +kernel
theorem rawFrame00Block4666_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4666=true := adjacent_block_sound 0 (by decide) rawFrame00Block4666 rawFrame00Block4666_adjacent_checked
theorem rawFrame00Block4666_size_checked : (rawFrame00Block4666.size==256)=true := by decide +kernel
theorem rawFrame00Block4666_boundary_checked : decide (rawFrame00Block4665[rawFrame00Block4665.size-1]!.singletonWord < rawFrame00Block4666[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4666_checked

theorem rawFrame00Block4667_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4667=true := by decide +kernel
theorem rawFrame00Block4667_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4667=true := adjacent_block_sound 0 (by decide) rawFrame00Block4667 rawFrame00Block4667_adjacent_checked
theorem rawFrame00Block4667_size_checked : (rawFrame00Block4667.size==256)=true := by decide +kernel
theorem rawFrame00Block4667_boundary_checked : decide (rawFrame00Block4666[rawFrame00Block4666.size-1]!.singletonWord < rawFrame00Block4667[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4667_checked

theorem rawFrame00Block4668_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4668=true := by decide +kernel
theorem rawFrame00Block4668_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4668=true := adjacent_block_sound 0 (by decide) rawFrame00Block4668 rawFrame00Block4668_adjacent_checked
theorem rawFrame00Block4668_size_checked : (rawFrame00Block4668.size==256)=true := by decide +kernel
theorem rawFrame00Block4668_boundary_checked : decide (rawFrame00Block4667[rawFrame00Block4667.size-1]!.singletonWord < rawFrame00Block4668[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4668_checked

theorem rawFrame00Block4669_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4669=true := by decide +kernel
theorem rawFrame00Block4669_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4669=true := adjacent_block_sound 0 (by decide) rawFrame00Block4669 rawFrame00Block4669_adjacent_checked
theorem rawFrame00Block4669_size_checked : (rawFrame00Block4669.size==256)=true := by decide +kernel
theorem rawFrame00Block4669_boundary_checked : decide (rawFrame00Block4668[rawFrame00Block4668.size-1]!.singletonWord < rawFrame00Block4669[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4669_checked

theorem rawFrame00Block4670_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4670=true := by decide +kernel
theorem rawFrame00Block4670_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4670=true := adjacent_block_sound 0 (by decide) rawFrame00Block4670 rawFrame00Block4670_adjacent_checked
theorem rawFrame00Block4670_size_checked : (rawFrame00Block4670.size==256)=true := by decide +kernel
theorem rawFrame00Block4670_boundary_checked : decide (rawFrame00Block4669[rawFrame00Block4669.size-1]!.singletonWord < rawFrame00Block4670[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4670_checked

theorem rawFrame00Block4671_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4671=true := by decide +kernel
theorem rawFrame00Block4671_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4671=true := adjacent_block_sound 0 (by decide) rawFrame00Block4671 rawFrame00Block4671_adjacent_checked
theorem rawFrame00Block4671_size_checked : (rawFrame00Block4671.size==256)=true := by decide +kernel
theorem rawFrame00Block4671_boundary_checked : decide (rawFrame00Block4670[rawFrame00Block4670.size-1]!.singletonWord < rawFrame00Block4671[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4671_checked

end TanukiP62.RawSyndromeCover.CertificateData
