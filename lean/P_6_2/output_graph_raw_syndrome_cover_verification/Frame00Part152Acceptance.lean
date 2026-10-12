import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part152
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part151
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4864_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4864=true := by decide +kernel
theorem rawFrame00Block4864_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4864=true := adjacent_block_sound 0 (by decide) rawFrame00Block4864 rawFrame00Block4864_adjacent_checked
theorem rawFrame00Block4864_size_checked : (rawFrame00Block4864.size==256)=true := by decide +kernel
theorem rawFrame00Block4864_boundary_checked : decide (rawFrame00Block4863[rawFrame00Block4863.size-1]!.singletonWord < rawFrame00Block4864[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4864_checked

theorem rawFrame00Block4865_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4865=true := by decide +kernel
theorem rawFrame00Block4865_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4865=true := adjacent_block_sound 0 (by decide) rawFrame00Block4865 rawFrame00Block4865_adjacent_checked
theorem rawFrame00Block4865_size_checked : (rawFrame00Block4865.size==256)=true := by decide +kernel
theorem rawFrame00Block4865_boundary_checked : decide (rawFrame00Block4864[rawFrame00Block4864.size-1]!.singletonWord < rawFrame00Block4865[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4865_checked

theorem rawFrame00Block4866_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4866=true := by decide +kernel
theorem rawFrame00Block4866_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4866=true := adjacent_block_sound 0 (by decide) rawFrame00Block4866 rawFrame00Block4866_adjacent_checked
theorem rawFrame00Block4866_size_checked : (rawFrame00Block4866.size==256)=true := by decide +kernel
theorem rawFrame00Block4866_boundary_checked : decide (rawFrame00Block4865[rawFrame00Block4865.size-1]!.singletonWord < rawFrame00Block4866[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4866_checked

theorem rawFrame00Block4867_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4867=true := by decide +kernel
theorem rawFrame00Block4867_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4867=true := adjacent_block_sound 0 (by decide) rawFrame00Block4867 rawFrame00Block4867_adjacent_checked
theorem rawFrame00Block4867_size_checked : (rawFrame00Block4867.size==256)=true := by decide +kernel
theorem rawFrame00Block4867_boundary_checked : decide (rawFrame00Block4866[rawFrame00Block4866.size-1]!.singletonWord < rawFrame00Block4867[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4867_checked

theorem rawFrame00Block4868_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4868=true := by decide +kernel
theorem rawFrame00Block4868_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4868=true := adjacent_block_sound 0 (by decide) rawFrame00Block4868 rawFrame00Block4868_adjacent_checked
theorem rawFrame00Block4868_size_checked : (rawFrame00Block4868.size==256)=true := by decide +kernel
theorem rawFrame00Block4868_boundary_checked : decide (rawFrame00Block4867[rawFrame00Block4867.size-1]!.singletonWord < rawFrame00Block4868[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4868_checked

theorem rawFrame00Block4869_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4869=true := by decide +kernel
theorem rawFrame00Block4869_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4869=true := adjacent_block_sound 0 (by decide) rawFrame00Block4869 rawFrame00Block4869_adjacent_checked
theorem rawFrame00Block4869_size_checked : (rawFrame00Block4869.size==256)=true := by decide +kernel
theorem rawFrame00Block4869_boundary_checked : decide (rawFrame00Block4868[rawFrame00Block4868.size-1]!.singletonWord < rawFrame00Block4869[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4869_checked

theorem rawFrame00Block4870_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4870=true := by decide +kernel
theorem rawFrame00Block4870_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4870=true := adjacent_block_sound 0 (by decide) rawFrame00Block4870 rawFrame00Block4870_adjacent_checked
theorem rawFrame00Block4870_size_checked : (rawFrame00Block4870.size==256)=true := by decide +kernel
theorem rawFrame00Block4870_boundary_checked : decide (rawFrame00Block4869[rawFrame00Block4869.size-1]!.singletonWord < rawFrame00Block4870[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4870_checked

theorem rawFrame00Block4871_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4871=true := by decide +kernel
theorem rawFrame00Block4871_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4871=true := adjacent_block_sound 0 (by decide) rawFrame00Block4871 rawFrame00Block4871_adjacent_checked
theorem rawFrame00Block4871_size_checked : (rawFrame00Block4871.size==256)=true := by decide +kernel
theorem rawFrame00Block4871_boundary_checked : decide (rawFrame00Block4870[rawFrame00Block4870.size-1]!.singletonWord < rawFrame00Block4871[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4871_checked

theorem rawFrame00Block4872_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4872=true := by decide +kernel
theorem rawFrame00Block4872_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4872=true := adjacent_block_sound 0 (by decide) rawFrame00Block4872 rawFrame00Block4872_adjacent_checked
theorem rawFrame00Block4872_size_checked : (rawFrame00Block4872.size==256)=true := by decide +kernel
theorem rawFrame00Block4872_boundary_checked : decide (rawFrame00Block4871[rawFrame00Block4871.size-1]!.singletonWord < rawFrame00Block4872[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4872_checked

theorem rawFrame00Block4873_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4873=true := by decide +kernel
theorem rawFrame00Block4873_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4873=true := adjacent_block_sound 0 (by decide) rawFrame00Block4873 rawFrame00Block4873_adjacent_checked
theorem rawFrame00Block4873_size_checked : (rawFrame00Block4873.size==256)=true := by decide +kernel
theorem rawFrame00Block4873_boundary_checked : decide (rawFrame00Block4872[rawFrame00Block4872.size-1]!.singletonWord < rawFrame00Block4873[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4873_checked

theorem rawFrame00Block4874_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4874=true := by decide +kernel
theorem rawFrame00Block4874_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4874=true := adjacent_block_sound 0 (by decide) rawFrame00Block4874 rawFrame00Block4874_adjacent_checked
theorem rawFrame00Block4874_size_checked : (rawFrame00Block4874.size==256)=true := by decide +kernel
theorem rawFrame00Block4874_boundary_checked : decide (rawFrame00Block4873[rawFrame00Block4873.size-1]!.singletonWord < rawFrame00Block4874[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4874_checked

theorem rawFrame00Block4875_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4875=true := by decide +kernel
theorem rawFrame00Block4875_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4875=true := adjacent_block_sound 0 (by decide) rawFrame00Block4875 rawFrame00Block4875_adjacent_checked
theorem rawFrame00Block4875_size_checked : (rawFrame00Block4875.size==256)=true := by decide +kernel
theorem rawFrame00Block4875_boundary_checked : decide (rawFrame00Block4874[rawFrame00Block4874.size-1]!.singletonWord < rawFrame00Block4875[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4875_checked

theorem rawFrame00Block4876_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4876=true := by decide +kernel
theorem rawFrame00Block4876_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4876=true := adjacent_block_sound 0 (by decide) rawFrame00Block4876 rawFrame00Block4876_adjacent_checked
theorem rawFrame00Block4876_size_checked : (rawFrame00Block4876.size==256)=true := by decide +kernel
theorem rawFrame00Block4876_boundary_checked : decide (rawFrame00Block4875[rawFrame00Block4875.size-1]!.singletonWord < rawFrame00Block4876[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4876_checked

theorem rawFrame00Block4877_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4877=true := by decide +kernel
theorem rawFrame00Block4877_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4877=true := adjacent_block_sound 0 (by decide) rawFrame00Block4877 rawFrame00Block4877_adjacent_checked
theorem rawFrame00Block4877_size_checked : (rawFrame00Block4877.size==256)=true := by decide +kernel
theorem rawFrame00Block4877_boundary_checked : decide (rawFrame00Block4876[rawFrame00Block4876.size-1]!.singletonWord < rawFrame00Block4877[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4877_checked

theorem rawFrame00Block4878_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4878=true := by decide +kernel
theorem rawFrame00Block4878_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4878=true := adjacent_block_sound 0 (by decide) rawFrame00Block4878 rawFrame00Block4878_adjacent_checked
theorem rawFrame00Block4878_size_checked : (rawFrame00Block4878.size==256)=true := by decide +kernel
theorem rawFrame00Block4878_boundary_checked : decide (rawFrame00Block4877[rawFrame00Block4877.size-1]!.singletonWord < rawFrame00Block4878[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4878_checked

theorem rawFrame00Block4879_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4879=true := by decide +kernel
theorem rawFrame00Block4879_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4879=true := adjacent_block_sound 0 (by decide) rawFrame00Block4879 rawFrame00Block4879_adjacent_checked
theorem rawFrame00Block4879_size_checked : (rawFrame00Block4879.size==256)=true := by decide +kernel
theorem rawFrame00Block4879_boundary_checked : decide (rawFrame00Block4878[rawFrame00Block4878.size-1]!.singletonWord < rawFrame00Block4879[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4879_checked

theorem rawFrame00Block4880_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4880=true := by decide +kernel
theorem rawFrame00Block4880_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4880=true := adjacent_block_sound 0 (by decide) rawFrame00Block4880 rawFrame00Block4880_adjacent_checked
theorem rawFrame00Block4880_size_checked : (rawFrame00Block4880.size==256)=true := by decide +kernel
theorem rawFrame00Block4880_boundary_checked : decide (rawFrame00Block4879[rawFrame00Block4879.size-1]!.singletonWord < rawFrame00Block4880[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4880_checked

theorem rawFrame00Block4881_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4881=true := by decide +kernel
theorem rawFrame00Block4881_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4881=true := adjacent_block_sound 0 (by decide) rawFrame00Block4881 rawFrame00Block4881_adjacent_checked
theorem rawFrame00Block4881_size_checked : (rawFrame00Block4881.size==256)=true := by decide +kernel
theorem rawFrame00Block4881_boundary_checked : decide (rawFrame00Block4880[rawFrame00Block4880.size-1]!.singletonWord < rawFrame00Block4881[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4881_checked

theorem rawFrame00Block4882_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4882=true := by decide +kernel
theorem rawFrame00Block4882_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4882=true := adjacent_block_sound 0 (by decide) rawFrame00Block4882 rawFrame00Block4882_adjacent_checked
theorem rawFrame00Block4882_size_checked : (rawFrame00Block4882.size==256)=true := by decide +kernel
theorem rawFrame00Block4882_boundary_checked : decide (rawFrame00Block4881[rawFrame00Block4881.size-1]!.singletonWord < rawFrame00Block4882[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4882_checked

theorem rawFrame00Block4883_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4883=true := by decide +kernel
theorem rawFrame00Block4883_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4883=true := adjacent_block_sound 0 (by decide) rawFrame00Block4883 rawFrame00Block4883_adjacent_checked
theorem rawFrame00Block4883_size_checked : (rawFrame00Block4883.size==256)=true := by decide +kernel
theorem rawFrame00Block4883_boundary_checked : decide (rawFrame00Block4882[rawFrame00Block4882.size-1]!.singletonWord < rawFrame00Block4883[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4883_checked

theorem rawFrame00Block4884_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4884=true := by decide +kernel
theorem rawFrame00Block4884_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4884=true := adjacent_block_sound 0 (by decide) rawFrame00Block4884 rawFrame00Block4884_adjacent_checked
theorem rawFrame00Block4884_size_checked : (rawFrame00Block4884.size==256)=true := by decide +kernel
theorem rawFrame00Block4884_boundary_checked : decide (rawFrame00Block4883[rawFrame00Block4883.size-1]!.singletonWord < rawFrame00Block4884[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4884_checked

theorem rawFrame00Block4885_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4885=true := by decide +kernel
theorem rawFrame00Block4885_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4885=true := adjacent_block_sound 0 (by decide) rawFrame00Block4885 rawFrame00Block4885_adjacent_checked
theorem rawFrame00Block4885_size_checked : (rawFrame00Block4885.size==256)=true := by decide +kernel
theorem rawFrame00Block4885_boundary_checked : decide (rawFrame00Block4884[rawFrame00Block4884.size-1]!.singletonWord < rawFrame00Block4885[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4885_checked

theorem rawFrame00Block4886_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4886=true := by decide +kernel
theorem rawFrame00Block4886_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4886=true := adjacent_block_sound 0 (by decide) rawFrame00Block4886 rawFrame00Block4886_adjacent_checked
theorem rawFrame00Block4886_size_checked : (rawFrame00Block4886.size==256)=true := by decide +kernel
theorem rawFrame00Block4886_boundary_checked : decide (rawFrame00Block4885[rawFrame00Block4885.size-1]!.singletonWord < rawFrame00Block4886[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4886_checked

theorem rawFrame00Block4887_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4887=true := by decide +kernel
theorem rawFrame00Block4887_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4887=true := adjacent_block_sound 0 (by decide) rawFrame00Block4887 rawFrame00Block4887_adjacent_checked
theorem rawFrame00Block4887_size_checked : (rawFrame00Block4887.size==256)=true := by decide +kernel
theorem rawFrame00Block4887_boundary_checked : decide (rawFrame00Block4886[rawFrame00Block4886.size-1]!.singletonWord < rawFrame00Block4887[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4887_checked

theorem rawFrame00Block4888_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4888=true := by decide +kernel
theorem rawFrame00Block4888_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4888=true := adjacent_block_sound 0 (by decide) rawFrame00Block4888 rawFrame00Block4888_adjacent_checked
theorem rawFrame00Block4888_size_checked : (rawFrame00Block4888.size==256)=true := by decide +kernel
theorem rawFrame00Block4888_boundary_checked : decide (rawFrame00Block4887[rawFrame00Block4887.size-1]!.singletonWord < rawFrame00Block4888[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4888_checked

theorem rawFrame00Block4889_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4889=true := by decide +kernel
theorem rawFrame00Block4889_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4889=true := adjacent_block_sound 0 (by decide) rawFrame00Block4889 rawFrame00Block4889_adjacent_checked
theorem rawFrame00Block4889_size_checked : (rawFrame00Block4889.size==256)=true := by decide +kernel
theorem rawFrame00Block4889_boundary_checked : decide (rawFrame00Block4888[rawFrame00Block4888.size-1]!.singletonWord < rawFrame00Block4889[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4889_checked

theorem rawFrame00Block4890_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4890=true := by decide +kernel
theorem rawFrame00Block4890_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4890=true := adjacent_block_sound 0 (by decide) rawFrame00Block4890 rawFrame00Block4890_adjacent_checked
theorem rawFrame00Block4890_size_checked : (rawFrame00Block4890.size==256)=true := by decide +kernel
theorem rawFrame00Block4890_boundary_checked : decide (rawFrame00Block4889[rawFrame00Block4889.size-1]!.singletonWord < rawFrame00Block4890[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4890_checked

theorem rawFrame00Block4891_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4891=true := by decide +kernel
theorem rawFrame00Block4891_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4891=true := adjacent_block_sound 0 (by decide) rawFrame00Block4891 rawFrame00Block4891_adjacent_checked
theorem rawFrame00Block4891_size_checked : (rawFrame00Block4891.size==256)=true := by decide +kernel
theorem rawFrame00Block4891_boundary_checked : decide (rawFrame00Block4890[rawFrame00Block4890.size-1]!.singletonWord < rawFrame00Block4891[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4891_checked

theorem rawFrame00Block4892_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4892=true := by decide +kernel
theorem rawFrame00Block4892_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4892=true := adjacent_block_sound 0 (by decide) rawFrame00Block4892 rawFrame00Block4892_adjacent_checked
theorem rawFrame00Block4892_size_checked : (rawFrame00Block4892.size==256)=true := by decide +kernel
theorem rawFrame00Block4892_boundary_checked : decide (rawFrame00Block4891[rawFrame00Block4891.size-1]!.singletonWord < rawFrame00Block4892[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4892_checked

theorem rawFrame00Block4893_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4893=true := by decide +kernel
theorem rawFrame00Block4893_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4893=true := adjacent_block_sound 0 (by decide) rawFrame00Block4893 rawFrame00Block4893_adjacent_checked
theorem rawFrame00Block4893_size_checked : (rawFrame00Block4893.size==256)=true := by decide +kernel
theorem rawFrame00Block4893_boundary_checked : decide (rawFrame00Block4892[rawFrame00Block4892.size-1]!.singletonWord < rawFrame00Block4893[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4893_checked

theorem rawFrame00Block4894_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4894=true := by decide +kernel
theorem rawFrame00Block4894_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4894=true := adjacent_block_sound 0 (by decide) rawFrame00Block4894 rawFrame00Block4894_adjacent_checked
theorem rawFrame00Block4894_size_checked : (rawFrame00Block4894.size==256)=true := by decide +kernel
theorem rawFrame00Block4894_boundary_checked : decide (rawFrame00Block4893[rawFrame00Block4893.size-1]!.singletonWord < rawFrame00Block4894[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4894_checked

theorem rawFrame00Block4895_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4895=true := by decide +kernel
theorem rawFrame00Block4895_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4895=true := adjacent_block_sound 0 (by decide) rawFrame00Block4895 rawFrame00Block4895_adjacent_checked
theorem rawFrame00Block4895_size_checked : (rawFrame00Block4895.size==256)=true := by decide +kernel
theorem rawFrame00Block4895_boundary_checked : decide (rawFrame00Block4894[rawFrame00Block4894.size-1]!.singletonWord < rawFrame00Block4895[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4895_checked

end TanukiP62.RawSyndromeCover.CertificateData
