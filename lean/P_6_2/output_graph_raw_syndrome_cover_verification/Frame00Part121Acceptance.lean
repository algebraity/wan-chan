import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part121
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part120
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3872_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3872=true := by decide +kernel
theorem rawFrame00Block3872_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3872=true := adjacent_block_sound 0 (by decide) rawFrame00Block3872 rawFrame00Block3872_adjacent_checked
theorem rawFrame00Block3872_size_checked : (rawFrame00Block3872.size==256)=true := by decide +kernel
theorem rawFrame00Block3872_boundary_checked : decide (rawFrame00Block3871[rawFrame00Block3871.size-1]!.singletonWord < rawFrame00Block3872[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3872_checked

theorem rawFrame00Block3873_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3873=true := by decide +kernel
theorem rawFrame00Block3873_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3873=true := adjacent_block_sound 0 (by decide) rawFrame00Block3873 rawFrame00Block3873_adjacent_checked
theorem rawFrame00Block3873_size_checked : (rawFrame00Block3873.size==256)=true := by decide +kernel
theorem rawFrame00Block3873_boundary_checked : decide (rawFrame00Block3872[rawFrame00Block3872.size-1]!.singletonWord < rawFrame00Block3873[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3873_checked

theorem rawFrame00Block3874_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3874=true := by decide +kernel
theorem rawFrame00Block3874_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3874=true := adjacent_block_sound 0 (by decide) rawFrame00Block3874 rawFrame00Block3874_adjacent_checked
theorem rawFrame00Block3874_size_checked : (rawFrame00Block3874.size==256)=true := by decide +kernel
theorem rawFrame00Block3874_boundary_checked : decide (rawFrame00Block3873[rawFrame00Block3873.size-1]!.singletonWord < rawFrame00Block3874[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3874_checked

theorem rawFrame00Block3875_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3875=true := by decide +kernel
theorem rawFrame00Block3875_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3875=true := adjacent_block_sound 0 (by decide) rawFrame00Block3875 rawFrame00Block3875_adjacent_checked
theorem rawFrame00Block3875_size_checked : (rawFrame00Block3875.size==256)=true := by decide +kernel
theorem rawFrame00Block3875_boundary_checked : decide (rawFrame00Block3874[rawFrame00Block3874.size-1]!.singletonWord < rawFrame00Block3875[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3875_checked

theorem rawFrame00Block3876_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3876=true := by decide +kernel
theorem rawFrame00Block3876_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3876=true := adjacent_block_sound 0 (by decide) rawFrame00Block3876 rawFrame00Block3876_adjacent_checked
theorem rawFrame00Block3876_size_checked : (rawFrame00Block3876.size==256)=true := by decide +kernel
theorem rawFrame00Block3876_boundary_checked : decide (rawFrame00Block3875[rawFrame00Block3875.size-1]!.singletonWord < rawFrame00Block3876[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3876_checked

theorem rawFrame00Block3877_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3877=true := by decide +kernel
theorem rawFrame00Block3877_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3877=true := adjacent_block_sound 0 (by decide) rawFrame00Block3877 rawFrame00Block3877_adjacent_checked
theorem rawFrame00Block3877_size_checked : (rawFrame00Block3877.size==256)=true := by decide +kernel
theorem rawFrame00Block3877_boundary_checked : decide (rawFrame00Block3876[rawFrame00Block3876.size-1]!.singletonWord < rawFrame00Block3877[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3877_checked

theorem rawFrame00Block3878_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3878=true := by decide +kernel
theorem rawFrame00Block3878_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3878=true := adjacent_block_sound 0 (by decide) rawFrame00Block3878 rawFrame00Block3878_adjacent_checked
theorem rawFrame00Block3878_size_checked : (rawFrame00Block3878.size==256)=true := by decide +kernel
theorem rawFrame00Block3878_boundary_checked : decide (rawFrame00Block3877[rawFrame00Block3877.size-1]!.singletonWord < rawFrame00Block3878[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3878_checked

theorem rawFrame00Block3879_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3879=true := by decide +kernel
theorem rawFrame00Block3879_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3879=true := adjacent_block_sound 0 (by decide) rawFrame00Block3879 rawFrame00Block3879_adjacent_checked
theorem rawFrame00Block3879_size_checked : (rawFrame00Block3879.size==256)=true := by decide +kernel
theorem rawFrame00Block3879_boundary_checked : decide (rawFrame00Block3878[rawFrame00Block3878.size-1]!.singletonWord < rawFrame00Block3879[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3879_checked

theorem rawFrame00Block3880_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3880=true := by decide +kernel
theorem rawFrame00Block3880_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3880=true := adjacent_block_sound 0 (by decide) rawFrame00Block3880 rawFrame00Block3880_adjacent_checked
theorem rawFrame00Block3880_size_checked : (rawFrame00Block3880.size==256)=true := by decide +kernel
theorem rawFrame00Block3880_boundary_checked : decide (rawFrame00Block3879[rawFrame00Block3879.size-1]!.singletonWord < rawFrame00Block3880[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3880_checked

theorem rawFrame00Block3881_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3881=true := by decide +kernel
theorem rawFrame00Block3881_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3881=true := adjacent_block_sound 0 (by decide) rawFrame00Block3881 rawFrame00Block3881_adjacent_checked
theorem rawFrame00Block3881_size_checked : (rawFrame00Block3881.size==256)=true := by decide +kernel
theorem rawFrame00Block3881_boundary_checked : decide (rawFrame00Block3880[rawFrame00Block3880.size-1]!.singletonWord < rawFrame00Block3881[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3881_checked

theorem rawFrame00Block3882_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3882=true := by decide +kernel
theorem rawFrame00Block3882_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3882=true := adjacent_block_sound 0 (by decide) rawFrame00Block3882 rawFrame00Block3882_adjacent_checked
theorem rawFrame00Block3882_size_checked : (rawFrame00Block3882.size==256)=true := by decide +kernel
theorem rawFrame00Block3882_boundary_checked : decide (rawFrame00Block3881[rawFrame00Block3881.size-1]!.singletonWord < rawFrame00Block3882[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3882_checked

theorem rawFrame00Block3883_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3883=true := by decide +kernel
theorem rawFrame00Block3883_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3883=true := adjacent_block_sound 0 (by decide) rawFrame00Block3883 rawFrame00Block3883_adjacent_checked
theorem rawFrame00Block3883_size_checked : (rawFrame00Block3883.size==256)=true := by decide +kernel
theorem rawFrame00Block3883_boundary_checked : decide (rawFrame00Block3882[rawFrame00Block3882.size-1]!.singletonWord < rawFrame00Block3883[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3883_checked

theorem rawFrame00Block3884_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3884=true := by decide +kernel
theorem rawFrame00Block3884_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3884=true := adjacent_block_sound 0 (by decide) rawFrame00Block3884 rawFrame00Block3884_adjacent_checked
theorem rawFrame00Block3884_size_checked : (rawFrame00Block3884.size==256)=true := by decide +kernel
theorem rawFrame00Block3884_boundary_checked : decide (rawFrame00Block3883[rawFrame00Block3883.size-1]!.singletonWord < rawFrame00Block3884[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3884_checked

theorem rawFrame00Block3885_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3885=true := by decide +kernel
theorem rawFrame00Block3885_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3885=true := adjacent_block_sound 0 (by decide) rawFrame00Block3885 rawFrame00Block3885_adjacent_checked
theorem rawFrame00Block3885_size_checked : (rawFrame00Block3885.size==256)=true := by decide +kernel
theorem rawFrame00Block3885_boundary_checked : decide (rawFrame00Block3884[rawFrame00Block3884.size-1]!.singletonWord < rawFrame00Block3885[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3885_checked

theorem rawFrame00Block3886_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3886=true := by decide +kernel
theorem rawFrame00Block3886_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3886=true := adjacent_block_sound 0 (by decide) rawFrame00Block3886 rawFrame00Block3886_adjacent_checked
theorem rawFrame00Block3886_size_checked : (rawFrame00Block3886.size==256)=true := by decide +kernel
theorem rawFrame00Block3886_boundary_checked : decide (rawFrame00Block3885[rawFrame00Block3885.size-1]!.singletonWord < rawFrame00Block3886[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3886_checked

theorem rawFrame00Block3887_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3887=true := by decide +kernel
theorem rawFrame00Block3887_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3887=true := adjacent_block_sound 0 (by decide) rawFrame00Block3887 rawFrame00Block3887_adjacent_checked
theorem rawFrame00Block3887_size_checked : (rawFrame00Block3887.size==256)=true := by decide +kernel
theorem rawFrame00Block3887_boundary_checked : decide (rawFrame00Block3886[rawFrame00Block3886.size-1]!.singletonWord < rawFrame00Block3887[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3887_checked

theorem rawFrame00Block3888_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3888=true := by decide +kernel
theorem rawFrame00Block3888_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3888=true := adjacent_block_sound 0 (by decide) rawFrame00Block3888 rawFrame00Block3888_adjacent_checked
theorem rawFrame00Block3888_size_checked : (rawFrame00Block3888.size==256)=true := by decide +kernel
theorem rawFrame00Block3888_boundary_checked : decide (rawFrame00Block3887[rawFrame00Block3887.size-1]!.singletonWord < rawFrame00Block3888[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3888_checked

theorem rawFrame00Block3889_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3889=true := by decide +kernel
theorem rawFrame00Block3889_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3889=true := adjacent_block_sound 0 (by decide) rawFrame00Block3889 rawFrame00Block3889_adjacent_checked
theorem rawFrame00Block3889_size_checked : (rawFrame00Block3889.size==256)=true := by decide +kernel
theorem rawFrame00Block3889_boundary_checked : decide (rawFrame00Block3888[rawFrame00Block3888.size-1]!.singletonWord < rawFrame00Block3889[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3889_checked

theorem rawFrame00Block3890_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3890=true := by decide +kernel
theorem rawFrame00Block3890_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3890=true := adjacent_block_sound 0 (by decide) rawFrame00Block3890 rawFrame00Block3890_adjacent_checked
theorem rawFrame00Block3890_size_checked : (rawFrame00Block3890.size==256)=true := by decide +kernel
theorem rawFrame00Block3890_boundary_checked : decide (rawFrame00Block3889[rawFrame00Block3889.size-1]!.singletonWord < rawFrame00Block3890[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3890_checked

theorem rawFrame00Block3891_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3891=true := by decide +kernel
theorem rawFrame00Block3891_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3891=true := adjacent_block_sound 0 (by decide) rawFrame00Block3891 rawFrame00Block3891_adjacent_checked
theorem rawFrame00Block3891_size_checked : (rawFrame00Block3891.size==256)=true := by decide +kernel
theorem rawFrame00Block3891_boundary_checked : decide (rawFrame00Block3890[rawFrame00Block3890.size-1]!.singletonWord < rawFrame00Block3891[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3891_checked

theorem rawFrame00Block3892_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3892=true := by decide +kernel
theorem rawFrame00Block3892_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3892=true := adjacent_block_sound 0 (by decide) rawFrame00Block3892 rawFrame00Block3892_adjacent_checked
theorem rawFrame00Block3892_size_checked : (rawFrame00Block3892.size==256)=true := by decide +kernel
theorem rawFrame00Block3892_boundary_checked : decide (rawFrame00Block3891[rawFrame00Block3891.size-1]!.singletonWord < rawFrame00Block3892[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3892_checked

theorem rawFrame00Block3893_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3893=true := by decide +kernel
theorem rawFrame00Block3893_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3893=true := adjacent_block_sound 0 (by decide) rawFrame00Block3893 rawFrame00Block3893_adjacent_checked
theorem rawFrame00Block3893_size_checked : (rawFrame00Block3893.size==256)=true := by decide +kernel
theorem rawFrame00Block3893_boundary_checked : decide (rawFrame00Block3892[rawFrame00Block3892.size-1]!.singletonWord < rawFrame00Block3893[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3893_checked

theorem rawFrame00Block3894_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3894=true := by decide +kernel
theorem rawFrame00Block3894_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3894=true := adjacent_block_sound 0 (by decide) rawFrame00Block3894 rawFrame00Block3894_adjacent_checked
theorem rawFrame00Block3894_size_checked : (rawFrame00Block3894.size==256)=true := by decide +kernel
theorem rawFrame00Block3894_boundary_checked : decide (rawFrame00Block3893[rawFrame00Block3893.size-1]!.singletonWord < rawFrame00Block3894[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3894_checked

theorem rawFrame00Block3895_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3895=true := by decide +kernel
theorem rawFrame00Block3895_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3895=true := adjacent_block_sound 0 (by decide) rawFrame00Block3895 rawFrame00Block3895_adjacent_checked
theorem rawFrame00Block3895_size_checked : (rawFrame00Block3895.size==256)=true := by decide +kernel
theorem rawFrame00Block3895_boundary_checked : decide (rawFrame00Block3894[rawFrame00Block3894.size-1]!.singletonWord < rawFrame00Block3895[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3895_checked

theorem rawFrame00Block3896_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3896=true := by decide +kernel
theorem rawFrame00Block3896_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3896=true := adjacent_block_sound 0 (by decide) rawFrame00Block3896 rawFrame00Block3896_adjacent_checked
theorem rawFrame00Block3896_size_checked : (rawFrame00Block3896.size==256)=true := by decide +kernel
theorem rawFrame00Block3896_boundary_checked : decide (rawFrame00Block3895[rawFrame00Block3895.size-1]!.singletonWord < rawFrame00Block3896[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3896_checked

theorem rawFrame00Block3897_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3897=true := by decide +kernel
theorem rawFrame00Block3897_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3897=true := adjacent_block_sound 0 (by decide) rawFrame00Block3897 rawFrame00Block3897_adjacent_checked
theorem rawFrame00Block3897_size_checked : (rawFrame00Block3897.size==256)=true := by decide +kernel
theorem rawFrame00Block3897_boundary_checked : decide (rawFrame00Block3896[rawFrame00Block3896.size-1]!.singletonWord < rawFrame00Block3897[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3897_checked

theorem rawFrame00Block3898_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3898=true := by decide +kernel
theorem rawFrame00Block3898_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3898=true := adjacent_block_sound 0 (by decide) rawFrame00Block3898 rawFrame00Block3898_adjacent_checked
theorem rawFrame00Block3898_size_checked : (rawFrame00Block3898.size==256)=true := by decide +kernel
theorem rawFrame00Block3898_boundary_checked : decide (rawFrame00Block3897[rawFrame00Block3897.size-1]!.singletonWord < rawFrame00Block3898[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3898_checked

theorem rawFrame00Block3899_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3899=true := by decide +kernel
theorem rawFrame00Block3899_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3899=true := adjacent_block_sound 0 (by decide) rawFrame00Block3899 rawFrame00Block3899_adjacent_checked
theorem rawFrame00Block3899_size_checked : (rawFrame00Block3899.size==256)=true := by decide +kernel
theorem rawFrame00Block3899_boundary_checked : decide (rawFrame00Block3898[rawFrame00Block3898.size-1]!.singletonWord < rawFrame00Block3899[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3899_checked

theorem rawFrame00Block3900_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3900=true := by decide +kernel
theorem rawFrame00Block3900_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3900=true := adjacent_block_sound 0 (by decide) rawFrame00Block3900 rawFrame00Block3900_adjacent_checked
theorem rawFrame00Block3900_size_checked : (rawFrame00Block3900.size==256)=true := by decide +kernel
theorem rawFrame00Block3900_boundary_checked : decide (rawFrame00Block3899[rawFrame00Block3899.size-1]!.singletonWord < rawFrame00Block3900[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3900_checked

theorem rawFrame00Block3901_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3901=true := by decide +kernel
theorem rawFrame00Block3901_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3901=true := adjacent_block_sound 0 (by decide) rawFrame00Block3901 rawFrame00Block3901_adjacent_checked
theorem rawFrame00Block3901_size_checked : (rawFrame00Block3901.size==256)=true := by decide +kernel
theorem rawFrame00Block3901_boundary_checked : decide (rawFrame00Block3900[rawFrame00Block3900.size-1]!.singletonWord < rawFrame00Block3901[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3901_checked

theorem rawFrame00Block3902_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3902=true := by decide +kernel
theorem rawFrame00Block3902_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3902=true := adjacent_block_sound 0 (by decide) rawFrame00Block3902 rawFrame00Block3902_adjacent_checked
theorem rawFrame00Block3902_size_checked : (rawFrame00Block3902.size==256)=true := by decide +kernel
theorem rawFrame00Block3902_boundary_checked : decide (rawFrame00Block3901[rawFrame00Block3901.size-1]!.singletonWord < rawFrame00Block3902[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3902_checked

theorem rawFrame00Block3903_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3903=true := by decide +kernel
theorem rawFrame00Block3903_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3903=true := adjacent_block_sound 0 (by decide) rawFrame00Block3903 rawFrame00Block3903_adjacent_checked
theorem rawFrame00Block3903_size_checked : (rawFrame00Block3903.size==256)=true := by decide +kernel
theorem rawFrame00Block3903_boundary_checked : decide (rawFrame00Block3902[rawFrame00Block3902.size-1]!.singletonWord < rawFrame00Block3903[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3903_checked

end TanukiP62.RawSyndromeCover.CertificateData
