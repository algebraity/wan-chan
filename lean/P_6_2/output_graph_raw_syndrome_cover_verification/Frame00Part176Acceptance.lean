import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part176
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part175
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5632_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5632=true := by decide +kernel
theorem rawFrame00Block5632_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5632=true := adjacent_block_sound 0 (by decide) rawFrame00Block5632 rawFrame00Block5632_adjacent_checked
theorem rawFrame00Block5632_size_checked : (rawFrame00Block5632.size==256)=true := by decide +kernel
theorem rawFrame00Block5632_boundary_checked : decide (rawFrame00Block5631[rawFrame00Block5631.size-1]!.singletonWord < rawFrame00Block5632[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5632_checked

theorem rawFrame00Block5633_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5633=true := by decide +kernel
theorem rawFrame00Block5633_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5633=true := adjacent_block_sound 0 (by decide) rawFrame00Block5633 rawFrame00Block5633_adjacent_checked
theorem rawFrame00Block5633_size_checked : (rawFrame00Block5633.size==256)=true := by decide +kernel
theorem rawFrame00Block5633_boundary_checked : decide (rawFrame00Block5632[rawFrame00Block5632.size-1]!.singletonWord < rawFrame00Block5633[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5633_checked

theorem rawFrame00Block5634_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5634=true := by decide +kernel
theorem rawFrame00Block5634_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5634=true := adjacent_block_sound 0 (by decide) rawFrame00Block5634 rawFrame00Block5634_adjacent_checked
theorem rawFrame00Block5634_size_checked : (rawFrame00Block5634.size==256)=true := by decide +kernel
theorem rawFrame00Block5634_boundary_checked : decide (rawFrame00Block5633[rawFrame00Block5633.size-1]!.singletonWord < rawFrame00Block5634[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5634_checked

theorem rawFrame00Block5635_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5635=true := by decide +kernel
theorem rawFrame00Block5635_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5635=true := adjacent_block_sound 0 (by decide) rawFrame00Block5635 rawFrame00Block5635_adjacent_checked
theorem rawFrame00Block5635_size_checked : (rawFrame00Block5635.size==256)=true := by decide +kernel
theorem rawFrame00Block5635_boundary_checked : decide (rawFrame00Block5634[rawFrame00Block5634.size-1]!.singletonWord < rawFrame00Block5635[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5635_checked

theorem rawFrame00Block5636_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5636=true := by decide +kernel
theorem rawFrame00Block5636_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5636=true := adjacent_block_sound 0 (by decide) rawFrame00Block5636 rawFrame00Block5636_adjacent_checked
theorem rawFrame00Block5636_size_checked : (rawFrame00Block5636.size==256)=true := by decide +kernel
theorem rawFrame00Block5636_boundary_checked : decide (rawFrame00Block5635[rawFrame00Block5635.size-1]!.singletonWord < rawFrame00Block5636[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5636_checked

theorem rawFrame00Block5637_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5637=true := by decide +kernel
theorem rawFrame00Block5637_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5637=true := adjacent_block_sound 0 (by decide) rawFrame00Block5637 rawFrame00Block5637_adjacent_checked
theorem rawFrame00Block5637_size_checked : (rawFrame00Block5637.size==256)=true := by decide +kernel
theorem rawFrame00Block5637_boundary_checked : decide (rawFrame00Block5636[rawFrame00Block5636.size-1]!.singletonWord < rawFrame00Block5637[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5637_checked

theorem rawFrame00Block5638_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5638=true := by decide +kernel
theorem rawFrame00Block5638_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5638=true := adjacent_block_sound 0 (by decide) rawFrame00Block5638 rawFrame00Block5638_adjacent_checked
theorem rawFrame00Block5638_size_checked : (rawFrame00Block5638.size==256)=true := by decide +kernel
theorem rawFrame00Block5638_boundary_checked : decide (rawFrame00Block5637[rawFrame00Block5637.size-1]!.singletonWord < rawFrame00Block5638[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5638_checked

theorem rawFrame00Block5639_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5639=true := by decide +kernel
theorem rawFrame00Block5639_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5639=true := adjacent_block_sound 0 (by decide) rawFrame00Block5639 rawFrame00Block5639_adjacent_checked
theorem rawFrame00Block5639_size_checked : (rawFrame00Block5639.size==256)=true := by decide +kernel
theorem rawFrame00Block5639_boundary_checked : decide (rawFrame00Block5638[rawFrame00Block5638.size-1]!.singletonWord < rawFrame00Block5639[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5639_checked

theorem rawFrame00Block5640_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5640=true := by decide +kernel
theorem rawFrame00Block5640_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5640=true := adjacent_block_sound 0 (by decide) rawFrame00Block5640 rawFrame00Block5640_adjacent_checked
theorem rawFrame00Block5640_size_checked : (rawFrame00Block5640.size==256)=true := by decide +kernel
theorem rawFrame00Block5640_boundary_checked : decide (rawFrame00Block5639[rawFrame00Block5639.size-1]!.singletonWord < rawFrame00Block5640[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5640_checked

theorem rawFrame00Block5641_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5641=true := by decide +kernel
theorem rawFrame00Block5641_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5641=true := adjacent_block_sound 0 (by decide) rawFrame00Block5641 rawFrame00Block5641_adjacent_checked
theorem rawFrame00Block5641_size_checked : (rawFrame00Block5641.size==256)=true := by decide +kernel
theorem rawFrame00Block5641_boundary_checked : decide (rawFrame00Block5640[rawFrame00Block5640.size-1]!.singletonWord < rawFrame00Block5641[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5641_checked

theorem rawFrame00Block5642_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5642=true := by decide +kernel
theorem rawFrame00Block5642_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5642=true := adjacent_block_sound 0 (by decide) rawFrame00Block5642 rawFrame00Block5642_adjacent_checked
theorem rawFrame00Block5642_size_checked : (rawFrame00Block5642.size==256)=true := by decide +kernel
theorem rawFrame00Block5642_boundary_checked : decide (rawFrame00Block5641[rawFrame00Block5641.size-1]!.singletonWord < rawFrame00Block5642[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5642_checked

theorem rawFrame00Block5643_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5643=true := by decide +kernel
theorem rawFrame00Block5643_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5643=true := adjacent_block_sound 0 (by decide) rawFrame00Block5643 rawFrame00Block5643_adjacent_checked
theorem rawFrame00Block5643_size_checked : (rawFrame00Block5643.size==256)=true := by decide +kernel
theorem rawFrame00Block5643_boundary_checked : decide (rawFrame00Block5642[rawFrame00Block5642.size-1]!.singletonWord < rawFrame00Block5643[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5643_checked

theorem rawFrame00Block5644_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5644=true := by decide +kernel
theorem rawFrame00Block5644_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5644=true := adjacent_block_sound 0 (by decide) rawFrame00Block5644 rawFrame00Block5644_adjacent_checked
theorem rawFrame00Block5644_size_checked : (rawFrame00Block5644.size==256)=true := by decide +kernel
theorem rawFrame00Block5644_boundary_checked : decide (rawFrame00Block5643[rawFrame00Block5643.size-1]!.singletonWord < rawFrame00Block5644[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5644_checked

theorem rawFrame00Block5645_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5645=true := by decide +kernel
theorem rawFrame00Block5645_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5645=true := adjacent_block_sound 0 (by decide) rawFrame00Block5645 rawFrame00Block5645_adjacent_checked
theorem rawFrame00Block5645_size_checked : (rawFrame00Block5645.size==256)=true := by decide +kernel
theorem rawFrame00Block5645_boundary_checked : decide (rawFrame00Block5644[rawFrame00Block5644.size-1]!.singletonWord < rawFrame00Block5645[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5645_checked

theorem rawFrame00Block5646_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5646=true := by decide +kernel
theorem rawFrame00Block5646_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5646=true := adjacent_block_sound 0 (by decide) rawFrame00Block5646 rawFrame00Block5646_adjacent_checked
theorem rawFrame00Block5646_size_checked : (rawFrame00Block5646.size==256)=true := by decide +kernel
theorem rawFrame00Block5646_boundary_checked : decide (rawFrame00Block5645[rawFrame00Block5645.size-1]!.singletonWord < rawFrame00Block5646[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5646_checked

theorem rawFrame00Block5647_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5647=true := by decide +kernel
theorem rawFrame00Block5647_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5647=true := adjacent_block_sound 0 (by decide) rawFrame00Block5647 rawFrame00Block5647_adjacent_checked
theorem rawFrame00Block5647_size_checked : (rawFrame00Block5647.size==256)=true := by decide +kernel
theorem rawFrame00Block5647_boundary_checked : decide (rawFrame00Block5646[rawFrame00Block5646.size-1]!.singletonWord < rawFrame00Block5647[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5647_checked

theorem rawFrame00Block5648_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5648=true := by decide +kernel
theorem rawFrame00Block5648_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5648=true := adjacent_block_sound 0 (by decide) rawFrame00Block5648 rawFrame00Block5648_adjacent_checked
theorem rawFrame00Block5648_size_checked : (rawFrame00Block5648.size==256)=true := by decide +kernel
theorem rawFrame00Block5648_boundary_checked : decide (rawFrame00Block5647[rawFrame00Block5647.size-1]!.singletonWord < rawFrame00Block5648[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5648_checked

theorem rawFrame00Block5649_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5649=true := by decide +kernel
theorem rawFrame00Block5649_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5649=true := adjacent_block_sound 0 (by decide) rawFrame00Block5649 rawFrame00Block5649_adjacent_checked
theorem rawFrame00Block5649_size_checked : (rawFrame00Block5649.size==256)=true := by decide +kernel
theorem rawFrame00Block5649_boundary_checked : decide (rawFrame00Block5648[rawFrame00Block5648.size-1]!.singletonWord < rawFrame00Block5649[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5649_checked

theorem rawFrame00Block5650_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5650=true := by decide +kernel
theorem rawFrame00Block5650_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5650=true := adjacent_block_sound 0 (by decide) rawFrame00Block5650 rawFrame00Block5650_adjacent_checked
theorem rawFrame00Block5650_size_checked : (rawFrame00Block5650.size==256)=true := by decide +kernel
theorem rawFrame00Block5650_boundary_checked : decide (rawFrame00Block5649[rawFrame00Block5649.size-1]!.singletonWord < rawFrame00Block5650[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5650_checked

theorem rawFrame00Block5651_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5651=true := by decide +kernel
theorem rawFrame00Block5651_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5651=true := adjacent_block_sound 0 (by decide) rawFrame00Block5651 rawFrame00Block5651_adjacent_checked
theorem rawFrame00Block5651_size_checked : (rawFrame00Block5651.size==256)=true := by decide +kernel
theorem rawFrame00Block5651_boundary_checked : decide (rawFrame00Block5650[rawFrame00Block5650.size-1]!.singletonWord < rawFrame00Block5651[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5651_checked

theorem rawFrame00Block5652_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5652=true := by decide +kernel
theorem rawFrame00Block5652_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5652=true := adjacent_block_sound 0 (by decide) rawFrame00Block5652 rawFrame00Block5652_adjacent_checked
theorem rawFrame00Block5652_size_checked : (rawFrame00Block5652.size==256)=true := by decide +kernel
theorem rawFrame00Block5652_boundary_checked : decide (rawFrame00Block5651[rawFrame00Block5651.size-1]!.singletonWord < rawFrame00Block5652[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5652_checked

theorem rawFrame00Block5653_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5653=true := by decide +kernel
theorem rawFrame00Block5653_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5653=true := adjacent_block_sound 0 (by decide) rawFrame00Block5653 rawFrame00Block5653_adjacent_checked
theorem rawFrame00Block5653_size_checked : (rawFrame00Block5653.size==256)=true := by decide +kernel
theorem rawFrame00Block5653_boundary_checked : decide (rawFrame00Block5652[rawFrame00Block5652.size-1]!.singletonWord < rawFrame00Block5653[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5653_checked

theorem rawFrame00Block5654_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5654=true := by decide +kernel
theorem rawFrame00Block5654_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5654=true := adjacent_block_sound 0 (by decide) rawFrame00Block5654 rawFrame00Block5654_adjacent_checked
theorem rawFrame00Block5654_size_checked : (rawFrame00Block5654.size==256)=true := by decide +kernel
theorem rawFrame00Block5654_boundary_checked : decide (rawFrame00Block5653[rawFrame00Block5653.size-1]!.singletonWord < rawFrame00Block5654[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5654_checked

theorem rawFrame00Block5655_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5655=true := by decide +kernel
theorem rawFrame00Block5655_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5655=true := adjacent_block_sound 0 (by decide) rawFrame00Block5655 rawFrame00Block5655_adjacent_checked
theorem rawFrame00Block5655_size_checked : (rawFrame00Block5655.size==256)=true := by decide +kernel
theorem rawFrame00Block5655_boundary_checked : decide (rawFrame00Block5654[rawFrame00Block5654.size-1]!.singletonWord < rawFrame00Block5655[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5655_checked

theorem rawFrame00Block5656_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5656=true := by decide +kernel
theorem rawFrame00Block5656_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5656=true := adjacent_block_sound 0 (by decide) rawFrame00Block5656 rawFrame00Block5656_adjacent_checked
theorem rawFrame00Block5656_size_checked : (rawFrame00Block5656.size==256)=true := by decide +kernel
theorem rawFrame00Block5656_boundary_checked : decide (rawFrame00Block5655[rawFrame00Block5655.size-1]!.singletonWord < rawFrame00Block5656[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5656_checked

theorem rawFrame00Block5657_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5657=true := by decide +kernel
theorem rawFrame00Block5657_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5657=true := adjacent_block_sound 0 (by decide) rawFrame00Block5657 rawFrame00Block5657_adjacent_checked
theorem rawFrame00Block5657_size_checked : (rawFrame00Block5657.size==256)=true := by decide +kernel
theorem rawFrame00Block5657_boundary_checked : decide (rawFrame00Block5656[rawFrame00Block5656.size-1]!.singletonWord < rawFrame00Block5657[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5657_checked

theorem rawFrame00Block5658_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5658=true := by decide +kernel
theorem rawFrame00Block5658_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5658=true := adjacent_block_sound 0 (by decide) rawFrame00Block5658 rawFrame00Block5658_adjacent_checked
theorem rawFrame00Block5658_size_checked : (rawFrame00Block5658.size==256)=true := by decide +kernel
theorem rawFrame00Block5658_boundary_checked : decide (rawFrame00Block5657[rawFrame00Block5657.size-1]!.singletonWord < rawFrame00Block5658[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5658_checked

theorem rawFrame00Block5659_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5659=true := by decide +kernel
theorem rawFrame00Block5659_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5659=true := adjacent_block_sound 0 (by decide) rawFrame00Block5659 rawFrame00Block5659_adjacent_checked
theorem rawFrame00Block5659_size_checked : (rawFrame00Block5659.size==256)=true := by decide +kernel
theorem rawFrame00Block5659_boundary_checked : decide (rawFrame00Block5658[rawFrame00Block5658.size-1]!.singletonWord < rawFrame00Block5659[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5659_checked

theorem rawFrame00Block5660_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5660=true := by decide +kernel
theorem rawFrame00Block5660_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5660=true := adjacent_block_sound 0 (by decide) rawFrame00Block5660 rawFrame00Block5660_adjacent_checked
theorem rawFrame00Block5660_size_checked : (rawFrame00Block5660.size==256)=true := by decide +kernel
theorem rawFrame00Block5660_boundary_checked : decide (rawFrame00Block5659[rawFrame00Block5659.size-1]!.singletonWord < rawFrame00Block5660[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5660_checked

theorem rawFrame00Block5661_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5661=true := by decide +kernel
theorem rawFrame00Block5661_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5661=true := adjacent_block_sound 0 (by decide) rawFrame00Block5661 rawFrame00Block5661_adjacent_checked
theorem rawFrame00Block5661_size_checked : (rawFrame00Block5661.size==256)=true := by decide +kernel
theorem rawFrame00Block5661_boundary_checked : decide (rawFrame00Block5660[rawFrame00Block5660.size-1]!.singletonWord < rawFrame00Block5661[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5661_checked

theorem rawFrame00Block5662_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5662=true := by decide +kernel
theorem rawFrame00Block5662_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5662=true := adjacent_block_sound 0 (by decide) rawFrame00Block5662 rawFrame00Block5662_adjacent_checked
theorem rawFrame00Block5662_size_checked : (rawFrame00Block5662.size==256)=true := by decide +kernel
theorem rawFrame00Block5662_boundary_checked : decide (rawFrame00Block5661[rawFrame00Block5661.size-1]!.singletonWord < rawFrame00Block5662[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5662_checked

theorem rawFrame00Block5663_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5663=true := by decide +kernel
theorem rawFrame00Block5663_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5663=true := adjacent_block_sound 0 (by decide) rawFrame00Block5663 rawFrame00Block5663_adjacent_checked
theorem rawFrame00Block5663_size_checked : (rawFrame00Block5663.size==256)=true := by decide +kernel
theorem rawFrame00Block5663_boundary_checked : decide (rawFrame00Block5662[rawFrame00Block5662.size-1]!.singletonWord < rawFrame00Block5663[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5663_checked

end TanukiP62.RawSyndromeCover.CertificateData
