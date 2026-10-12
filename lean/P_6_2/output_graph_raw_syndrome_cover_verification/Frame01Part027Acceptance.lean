import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part027
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part026
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0864_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0864=true := by decide +kernel
theorem rawFrame01Block0864_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0864=true := adjacent_block_sound 1 (by decide) rawFrame01Block0864 rawFrame01Block0864_adjacent_checked
theorem rawFrame01Block0864_size_checked : (rawFrame01Block0864.size==256)=true := by decide +kernel
theorem rawFrame01Block0864_boundary_checked : decide (rawFrame01Block0863[rawFrame01Block0863.size-1]!.singletonWord < rawFrame01Block0864[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0864_checked

theorem rawFrame01Block0865_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0865=true := by decide +kernel
theorem rawFrame01Block0865_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0865=true := adjacent_block_sound 1 (by decide) rawFrame01Block0865 rawFrame01Block0865_adjacent_checked
theorem rawFrame01Block0865_size_checked : (rawFrame01Block0865.size==256)=true := by decide +kernel
theorem rawFrame01Block0865_boundary_checked : decide (rawFrame01Block0864[rawFrame01Block0864.size-1]!.singletonWord < rawFrame01Block0865[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0865_checked

theorem rawFrame01Block0866_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0866=true := by decide +kernel
theorem rawFrame01Block0866_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0866=true := adjacent_block_sound 1 (by decide) rawFrame01Block0866 rawFrame01Block0866_adjacent_checked
theorem rawFrame01Block0866_size_checked : (rawFrame01Block0866.size==256)=true := by decide +kernel
theorem rawFrame01Block0866_boundary_checked : decide (rawFrame01Block0865[rawFrame01Block0865.size-1]!.singletonWord < rawFrame01Block0866[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0866_checked

theorem rawFrame01Block0867_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0867=true := by decide +kernel
theorem rawFrame01Block0867_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0867=true := adjacent_block_sound 1 (by decide) rawFrame01Block0867 rawFrame01Block0867_adjacent_checked
theorem rawFrame01Block0867_size_checked : (rawFrame01Block0867.size==256)=true := by decide +kernel
theorem rawFrame01Block0867_boundary_checked : decide (rawFrame01Block0866[rawFrame01Block0866.size-1]!.singletonWord < rawFrame01Block0867[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0867_checked

theorem rawFrame01Block0868_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0868=true := by decide +kernel
theorem rawFrame01Block0868_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0868=true := adjacent_block_sound 1 (by decide) rawFrame01Block0868 rawFrame01Block0868_adjacent_checked
theorem rawFrame01Block0868_size_checked : (rawFrame01Block0868.size==256)=true := by decide +kernel
theorem rawFrame01Block0868_boundary_checked : decide (rawFrame01Block0867[rawFrame01Block0867.size-1]!.singletonWord < rawFrame01Block0868[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0868_checked

theorem rawFrame01Block0869_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0869=true := by decide +kernel
theorem rawFrame01Block0869_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0869=true := adjacent_block_sound 1 (by decide) rawFrame01Block0869 rawFrame01Block0869_adjacent_checked
theorem rawFrame01Block0869_size_checked : (rawFrame01Block0869.size==256)=true := by decide +kernel
theorem rawFrame01Block0869_boundary_checked : decide (rawFrame01Block0868[rawFrame01Block0868.size-1]!.singletonWord < rawFrame01Block0869[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0869_checked

theorem rawFrame01Block0870_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0870=true := by decide +kernel
theorem rawFrame01Block0870_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0870=true := adjacent_block_sound 1 (by decide) rawFrame01Block0870 rawFrame01Block0870_adjacent_checked
theorem rawFrame01Block0870_size_checked : (rawFrame01Block0870.size==256)=true := by decide +kernel
theorem rawFrame01Block0870_boundary_checked : decide (rawFrame01Block0869[rawFrame01Block0869.size-1]!.singletonWord < rawFrame01Block0870[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0870_checked

theorem rawFrame01Block0871_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0871=true := by decide +kernel
theorem rawFrame01Block0871_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0871=true := adjacent_block_sound 1 (by decide) rawFrame01Block0871 rawFrame01Block0871_adjacent_checked
theorem rawFrame01Block0871_size_checked : (rawFrame01Block0871.size==256)=true := by decide +kernel
theorem rawFrame01Block0871_boundary_checked : decide (rawFrame01Block0870[rawFrame01Block0870.size-1]!.singletonWord < rawFrame01Block0871[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0871_checked

theorem rawFrame01Block0872_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0872=true := by decide +kernel
theorem rawFrame01Block0872_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0872=true := adjacent_block_sound 1 (by decide) rawFrame01Block0872 rawFrame01Block0872_adjacent_checked
theorem rawFrame01Block0872_size_checked : (rawFrame01Block0872.size==256)=true := by decide +kernel
theorem rawFrame01Block0872_boundary_checked : decide (rawFrame01Block0871[rawFrame01Block0871.size-1]!.singletonWord < rawFrame01Block0872[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0872_checked

theorem rawFrame01Block0873_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0873=true := by decide +kernel
theorem rawFrame01Block0873_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0873=true := adjacent_block_sound 1 (by decide) rawFrame01Block0873 rawFrame01Block0873_adjacent_checked
theorem rawFrame01Block0873_size_checked : (rawFrame01Block0873.size==256)=true := by decide +kernel
theorem rawFrame01Block0873_boundary_checked : decide (rawFrame01Block0872[rawFrame01Block0872.size-1]!.singletonWord < rawFrame01Block0873[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0873_checked

theorem rawFrame01Block0874_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0874=true := by decide +kernel
theorem rawFrame01Block0874_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0874=true := adjacent_block_sound 1 (by decide) rawFrame01Block0874 rawFrame01Block0874_adjacent_checked
theorem rawFrame01Block0874_size_checked : (rawFrame01Block0874.size==256)=true := by decide +kernel
theorem rawFrame01Block0874_boundary_checked : decide (rawFrame01Block0873[rawFrame01Block0873.size-1]!.singletonWord < rawFrame01Block0874[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0874_checked

theorem rawFrame01Block0875_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0875=true := by decide +kernel
theorem rawFrame01Block0875_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0875=true := adjacent_block_sound 1 (by decide) rawFrame01Block0875 rawFrame01Block0875_adjacent_checked
theorem rawFrame01Block0875_size_checked : (rawFrame01Block0875.size==256)=true := by decide +kernel
theorem rawFrame01Block0875_boundary_checked : decide (rawFrame01Block0874[rawFrame01Block0874.size-1]!.singletonWord < rawFrame01Block0875[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0875_checked

theorem rawFrame01Block0876_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0876=true := by decide +kernel
theorem rawFrame01Block0876_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0876=true := adjacent_block_sound 1 (by decide) rawFrame01Block0876 rawFrame01Block0876_adjacent_checked
theorem rawFrame01Block0876_size_checked : (rawFrame01Block0876.size==256)=true := by decide +kernel
theorem rawFrame01Block0876_boundary_checked : decide (rawFrame01Block0875[rawFrame01Block0875.size-1]!.singletonWord < rawFrame01Block0876[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0876_checked

theorem rawFrame01Block0877_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0877=true := by decide +kernel
theorem rawFrame01Block0877_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0877=true := adjacent_block_sound 1 (by decide) rawFrame01Block0877 rawFrame01Block0877_adjacent_checked
theorem rawFrame01Block0877_size_checked : (rawFrame01Block0877.size==256)=true := by decide +kernel
theorem rawFrame01Block0877_boundary_checked : decide (rawFrame01Block0876[rawFrame01Block0876.size-1]!.singletonWord < rawFrame01Block0877[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0877_checked

theorem rawFrame01Block0878_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0878=true := by decide +kernel
theorem rawFrame01Block0878_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0878=true := adjacent_block_sound 1 (by decide) rawFrame01Block0878 rawFrame01Block0878_adjacent_checked
theorem rawFrame01Block0878_size_checked : (rawFrame01Block0878.size==256)=true := by decide +kernel
theorem rawFrame01Block0878_boundary_checked : decide (rawFrame01Block0877[rawFrame01Block0877.size-1]!.singletonWord < rawFrame01Block0878[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0878_checked

theorem rawFrame01Block0879_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0879=true := by decide +kernel
theorem rawFrame01Block0879_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0879=true := adjacent_block_sound 1 (by decide) rawFrame01Block0879 rawFrame01Block0879_adjacent_checked
theorem rawFrame01Block0879_size_checked : (rawFrame01Block0879.size==256)=true := by decide +kernel
theorem rawFrame01Block0879_boundary_checked : decide (rawFrame01Block0878[rawFrame01Block0878.size-1]!.singletonWord < rawFrame01Block0879[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0879_checked

theorem rawFrame01Block0880_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0880=true := by decide +kernel
theorem rawFrame01Block0880_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0880=true := adjacent_block_sound 1 (by decide) rawFrame01Block0880 rawFrame01Block0880_adjacent_checked
theorem rawFrame01Block0880_size_checked : (rawFrame01Block0880.size==256)=true := by decide +kernel
theorem rawFrame01Block0880_boundary_checked : decide (rawFrame01Block0879[rawFrame01Block0879.size-1]!.singletonWord < rawFrame01Block0880[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0880_checked

theorem rawFrame01Block0881_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0881=true := by decide +kernel
theorem rawFrame01Block0881_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0881=true := adjacent_block_sound 1 (by decide) rawFrame01Block0881 rawFrame01Block0881_adjacent_checked
theorem rawFrame01Block0881_size_checked : (rawFrame01Block0881.size==256)=true := by decide +kernel
theorem rawFrame01Block0881_boundary_checked : decide (rawFrame01Block0880[rawFrame01Block0880.size-1]!.singletonWord < rawFrame01Block0881[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0881_checked

theorem rawFrame01Block0882_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0882=true := by decide +kernel
theorem rawFrame01Block0882_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0882=true := adjacent_block_sound 1 (by decide) rawFrame01Block0882 rawFrame01Block0882_adjacent_checked
theorem rawFrame01Block0882_size_checked : (rawFrame01Block0882.size==256)=true := by decide +kernel
theorem rawFrame01Block0882_boundary_checked : decide (rawFrame01Block0881[rawFrame01Block0881.size-1]!.singletonWord < rawFrame01Block0882[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0882_checked

theorem rawFrame01Block0883_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0883=true := by decide +kernel
theorem rawFrame01Block0883_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0883=true := adjacent_block_sound 1 (by decide) rawFrame01Block0883 rawFrame01Block0883_adjacent_checked
theorem rawFrame01Block0883_size_checked : (rawFrame01Block0883.size==256)=true := by decide +kernel
theorem rawFrame01Block0883_boundary_checked : decide (rawFrame01Block0882[rawFrame01Block0882.size-1]!.singletonWord < rawFrame01Block0883[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0883_checked

theorem rawFrame01Block0884_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0884=true := by decide +kernel
theorem rawFrame01Block0884_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0884=true := adjacent_block_sound 1 (by decide) rawFrame01Block0884 rawFrame01Block0884_adjacent_checked
theorem rawFrame01Block0884_size_checked : (rawFrame01Block0884.size==256)=true := by decide +kernel
theorem rawFrame01Block0884_boundary_checked : decide (rawFrame01Block0883[rawFrame01Block0883.size-1]!.singletonWord < rawFrame01Block0884[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0884_checked

theorem rawFrame01Block0885_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0885=true := by decide +kernel
theorem rawFrame01Block0885_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0885=true := adjacent_block_sound 1 (by decide) rawFrame01Block0885 rawFrame01Block0885_adjacent_checked
theorem rawFrame01Block0885_size_checked : (rawFrame01Block0885.size==256)=true := by decide +kernel
theorem rawFrame01Block0885_boundary_checked : decide (rawFrame01Block0884[rawFrame01Block0884.size-1]!.singletonWord < rawFrame01Block0885[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0885_checked

theorem rawFrame01Block0886_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0886=true := by decide +kernel
theorem rawFrame01Block0886_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0886=true := adjacent_block_sound 1 (by decide) rawFrame01Block0886 rawFrame01Block0886_adjacent_checked
theorem rawFrame01Block0886_size_checked : (rawFrame01Block0886.size==256)=true := by decide +kernel
theorem rawFrame01Block0886_boundary_checked : decide (rawFrame01Block0885[rawFrame01Block0885.size-1]!.singletonWord < rawFrame01Block0886[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0886_checked

theorem rawFrame01Block0887_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0887=true := by decide +kernel
theorem rawFrame01Block0887_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0887=true := adjacent_block_sound 1 (by decide) rawFrame01Block0887 rawFrame01Block0887_adjacent_checked
theorem rawFrame01Block0887_size_checked : (rawFrame01Block0887.size==256)=true := by decide +kernel
theorem rawFrame01Block0887_boundary_checked : decide (rawFrame01Block0886[rawFrame01Block0886.size-1]!.singletonWord < rawFrame01Block0887[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0887_checked

theorem rawFrame01Block0888_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0888=true := by decide +kernel
theorem rawFrame01Block0888_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0888=true := adjacent_block_sound 1 (by decide) rawFrame01Block0888 rawFrame01Block0888_adjacent_checked
theorem rawFrame01Block0888_size_checked : (rawFrame01Block0888.size==256)=true := by decide +kernel
theorem rawFrame01Block0888_boundary_checked : decide (rawFrame01Block0887[rawFrame01Block0887.size-1]!.singletonWord < rawFrame01Block0888[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0888_checked

theorem rawFrame01Block0889_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0889=true := by decide +kernel
theorem rawFrame01Block0889_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0889=true := adjacent_block_sound 1 (by decide) rawFrame01Block0889 rawFrame01Block0889_adjacent_checked
theorem rawFrame01Block0889_size_checked : (rawFrame01Block0889.size==256)=true := by decide +kernel
theorem rawFrame01Block0889_boundary_checked : decide (rawFrame01Block0888[rawFrame01Block0888.size-1]!.singletonWord < rawFrame01Block0889[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0889_checked

theorem rawFrame01Block0890_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0890=true := by decide +kernel
theorem rawFrame01Block0890_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0890=true := adjacent_block_sound 1 (by decide) rawFrame01Block0890 rawFrame01Block0890_adjacent_checked
theorem rawFrame01Block0890_size_checked : (rawFrame01Block0890.size==256)=true := by decide +kernel
theorem rawFrame01Block0890_boundary_checked : decide (rawFrame01Block0889[rawFrame01Block0889.size-1]!.singletonWord < rawFrame01Block0890[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0890_checked

theorem rawFrame01Block0891_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0891=true := by decide +kernel
theorem rawFrame01Block0891_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0891=true := adjacent_block_sound 1 (by decide) rawFrame01Block0891 rawFrame01Block0891_adjacent_checked
theorem rawFrame01Block0891_size_checked : (rawFrame01Block0891.size==256)=true := by decide +kernel
theorem rawFrame01Block0891_boundary_checked : decide (rawFrame01Block0890[rawFrame01Block0890.size-1]!.singletonWord < rawFrame01Block0891[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0891_checked

theorem rawFrame01Block0892_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0892=true := by decide +kernel
theorem rawFrame01Block0892_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0892=true := adjacent_block_sound 1 (by decide) rawFrame01Block0892 rawFrame01Block0892_adjacent_checked
theorem rawFrame01Block0892_size_checked : (rawFrame01Block0892.size==256)=true := by decide +kernel
theorem rawFrame01Block0892_boundary_checked : decide (rawFrame01Block0891[rawFrame01Block0891.size-1]!.singletonWord < rawFrame01Block0892[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0892_checked

theorem rawFrame01Block0893_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0893=true := by decide +kernel
theorem rawFrame01Block0893_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0893=true := adjacent_block_sound 1 (by decide) rawFrame01Block0893 rawFrame01Block0893_adjacent_checked
theorem rawFrame01Block0893_size_checked : (rawFrame01Block0893.size==256)=true := by decide +kernel
theorem rawFrame01Block0893_boundary_checked : decide (rawFrame01Block0892[rawFrame01Block0892.size-1]!.singletonWord < rawFrame01Block0893[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0893_checked

theorem rawFrame01Block0894_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0894=true := by decide +kernel
theorem rawFrame01Block0894_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0894=true := adjacent_block_sound 1 (by decide) rawFrame01Block0894 rawFrame01Block0894_adjacent_checked
theorem rawFrame01Block0894_size_checked : (rawFrame01Block0894.size==256)=true := by decide +kernel
theorem rawFrame01Block0894_boundary_checked : decide (rawFrame01Block0893[rawFrame01Block0893.size-1]!.singletonWord < rawFrame01Block0894[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0894_checked

theorem rawFrame01Block0895_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0895=true := by decide +kernel
theorem rawFrame01Block0895_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0895=true := adjacent_block_sound 1 (by decide) rawFrame01Block0895 rawFrame01Block0895_adjacent_checked
theorem rawFrame01Block0895_size_checked : (rawFrame01Block0895.size==256)=true := by decide +kernel
theorem rawFrame01Block0895_boundary_checked : decide (rawFrame01Block0894[rawFrame01Block0894.size-1]!.singletonWord < rawFrame01Block0895[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0895_checked

end TanukiP62.RawSyndromeCover.CertificateData
