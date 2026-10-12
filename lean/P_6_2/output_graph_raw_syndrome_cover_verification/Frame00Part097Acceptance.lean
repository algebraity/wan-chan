import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part097
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part096
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3104_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3104=true := by decide +kernel
theorem rawFrame00Block3104_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3104=true := adjacent_block_sound 0 (by decide) rawFrame00Block3104 rawFrame00Block3104_adjacent_checked
theorem rawFrame00Block3104_size_checked : (rawFrame00Block3104.size==256)=true := by decide +kernel
theorem rawFrame00Block3104_boundary_checked : decide (rawFrame00Block3103[rawFrame00Block3103.size-1]!.singletonWord < rawFrame00Block3104[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3104_checked

theorem rawFrame00Block3105_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3105=true := by decide +kernel
theorem rawFrame00Block3105_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3105=true := adjacent_block_sound 0 (by decide) rawFrame00Block3105 rawFrame00Block3105_adjacent_checked
theorem rawFrame00Block3105_size_checked : (rawFrame00Block3105.size==256)=true := by decide +kernel
theorem rawFrame00Block3105_boundary_checked : decide (rawFrame00Block3104[rawFrame00Block3104.size-1]!.singletonWord < rawFrame00Block3105[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3105_checked

theorem rawFrame00Block3106_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3106=true := by decide +kernel
theorem rawFrame00Block3106_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3106=true := adjacent_block_sound 0 (by decide) rawFrame00Block3106 rawFrame00Block3106_adjacent_checked
theorem rawFrame00Block3106_size_checked : (rawFrame00Block3106.size==256)=true := by decide +kernel
theorem rawFrame00Block3106_boundary_checked : decide (rawFrame00Block3105[rawFrame00Block3105.size-1]!.singletonWord < rawFrame00Block3106[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3106_checked

theorem rawFrame00Block3107_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3107=true := by decide +kernel
theorem rawFrame00Block3107_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3107=true := adjacent_block_sound 0 (by decide) rawFrame00Block3107 rawFrame00Block3107_adjacent_checked
theorem rawFrame00Block3107_size_checked : (rawFrame00Block3107.size==256)=true := by decide +kernel
theorem rawFrame00Block3107_boundary_checked : decide (rawFrame00Block3106[rawFrame00Block3106.size-1]!.singletonWord < rawFrame00Block3107[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3107_checked

theorem rawFrame00Block3108_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3108=true := by decide +kernel
theorem rawFrame00Block3108_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3108=true := adjacent_block_sound 0 (by decide) rawFrame00Block3108 rawFrame00Block3108_adjacent_checked
theorem rawFrame00Block3108_size_checked : (rawFrame00Block3108.size==256)=true := by decide +kernel
theorem rawFrame00Block3108_boundary_checked : decide (rawFrame00Block3107[rawFrame00Block3107.size-1]!.singletonWord < rawFrame00Block3108[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3108_checked

theorem rawFrame00Block3109_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3109=true := by decide +kernel
theorem rawFrame00Block3109_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3109=true := adjacent_block_sound 0 (by decide) rawFrame00Block3109 rawFrame00Block3109_adjacent_checked
theorem rawFrame00Block3109_size_checked : (rawFrame00Block3109.size==256)=true := by decide +kernel
theorem rawFrame00Block3109_boundary_checked : decide (rawFrame00Block3108[rawFrame00Block3108.size-1]!.singletonWord < rawFrame00Block3109[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3109_checked

theorem rawFrame00Block3110_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3110=true := by decide +kernel
theorem rawFrame00Block3110_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3110=true := adjacent_block_sound 0 (by decide) rawFrame00Block3110 rawFrame00Block3110_adjacent_checked
theorem rawFrame00Block3110_size_checked : (rawFrame00Block3110.size==256)=true := by decide +kernel
theorem rawFrame00Block3110_boundary_checked : decide (rawFrame00Block3109[rawFrame00Block3109.size-1]!.singletonWord < rawFrame00Block3110[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3110_checked

theorem rawFrame00Block3111_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3111=true := by decide +kernel
theorem rawFrame00Block3111_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3111=true := adjacent_block_sound 0 (by decide) rawFrame00Block3111 rawFrame00Block3111_adjacent_checked
theorem rawFrame00Block3111_size_checked : (rawFrame00Block3111.size==256)=true := by decide +kernel
theorem rawFrame00Block3111_boundary_checked : decide (rawFrame00Block3110[rawFrame00Block3110.size-1]!.singletonWord < rawFrame00Block3111[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3111_checked

theorem rawFrame00Block3112_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3112=true := by decide +kernel
theorem rawFrame00Block3112_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3112=true := adjacent_block_sound 0 (by decide) rawFrame00Block3112 rawFrame00Block3112_adjacent_checked
theorem rawFrame00Block3112_size_checked : (rawFrame00Block3112.size==256)=true := by decide +kernel
theorem rawFrame00Block3112_boundary_checked : decide (rawFrame00Block3111[rawFrame00Block3111.size-1]!.singletonWord < rawFrame00Block3112[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3112_checked

theorem rawFrame00Block3113_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3113=true := by decide +kernel
theorem rawFrame00Block3113_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3113=true := adjacent_block_sound 0 (by decide) rawFrame00Block3113 rawFrame00Block3113_adjacent_checked
theorem rawFrame00Block3113_size_checked : (rawFrame00Block3113.size==256)=true := by decide +kernel
theorem rawFrame00Block3113_boundary_checked : decide (rawFrame00Block3112[rawFrame00Block3112.size-1]!.singletonWord < rawFrame00Block3113[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3113_checked

theorem rawFrame00Block3114_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3114=true := by decide +kernel
theorem rawFrame00Block3114_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3114=true := adjacent_block_sound 0 (by decide) rawFrame00Block3114 rawFrame00Block3114_adjacent_checked
theorem rawFrame00Block3114_size_checked : (rawFrame00Block3114.size==256)=true := by decide +kernel
theorem rawFrame00Block3114_boundary_checked : decide (rawFrame00Block3113[rawFrame00Block3113.size-1]!.singletonWord < rawFrame00Block3114[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3114_checked

theorem rawFrame00Block3115_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3115=true := by decide +kernel
theorem rawFrame00Block3115_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3115=true := adjacent_block_sound 0 (by decide) rawFrame00Block3115 rawFrame00Block3115_adjacent_checked
theorem rawFrame00Block3115_size_checked : (rawFrame00Block3115.size==256)=true := by decide +kernel
theorem rawFrame00Block3115_boundary_checked : decide (rawFrame00Block3114[rawFrame00Block3114.size-1]!.singletonWord < rawFrame00Block3115[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3115_checked

theorem rawFrame00Block3116_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3116=true := by decide +kernel
theorem rawFrame00Block3116_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3116=true := adjacent_block_sound 0 (by decide) rawFrame00Block3116 rawFrame00Block3116_adjacent_checked
theorem rawFrame00Block3116_size_checked : (rawFrame00Block3116.size==256)=true := by decide +kernel
theorem rawFrame00Block3116_boundary_checked : decide (rawFrame00Block3115[rawFrame00Block3115.size-1]!.singletonWord < rawFrame00Block3116[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3116_checked

theorem rawFrame00Block3117_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3117=true := by decide +kernel
theorem rawFrame00Block3117_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3117=true := adjacent_block_sound 0 (by decide) rawFrame00Block3117 rawFrame00Block3117_adjacent_checked
theorem rawFrame00Block3117_size_checked : (rawFrame00Block3117.size==256)=true := by decide +kernel
theorem rawFrame00Block3117_boundary_checked : decide (rawFrame00Block3116[rawFrame00Block3116.size-1]!.singletonWord < rawFrame00Block3117[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3117_checked

theorem rawFrame00Block3118_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3118=true := by decide +kernel
theorem rawFrame00Block3118_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3118=true := adjacent_block_sound 0 (by decide) rawFrame00Block3118 rawFrame00Block3118_adjacent_checked
theorem rawFrame00Block3118_size_checked : (rawFrame00Block3118.size==256)=true := by decide +kernel
theorem rawFrame00Block3118_boundary_checked : decide (rawFrame00Block3117[rawFrame00Block3117.size-1]!.singletonWord < rawFrame00Block3118[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3118_checked

theorem rawFrame00Block3119_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3119=true := by decide +kernel
theorem rawFrame00Block3119_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3119=true := adjacent_block_sound 0 (by decide) rawFrame00Block3119 rawFrame00Block3119_adjacent_checked
theorem rawFrame00Block3119_size_checked : (rawFrame00Block3119.size==256)=true := by decide +kernel
theorem rawFrame00Block3119_boundary_checked : decide (rawFrame00Block3118[rawFrame00Block3118.size-1]!.singletonWord < rawFrame00Block3119[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3119_checked

theorem rawFrame00Block3120_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3120=true := by decide +kernel
theorem rawFrame00Block3120_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3120=true := adjacent_block_sound 0 (by decide) rawFrame00Block3120 rawFrame00Block3120_adjacent_checked
theorem rawFrame00Block3120_size_checked : (rawFrame00Block3120.size==256)=true := by decide +kernel
theorem rawFrame00Block3120_boundary_checked : decide (rawFrame00Block3119[rawFrame00Block3119.size-1]!.singletonWord < rawFrame00Block3120[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3120_checked

theorem rawFrame00Block3121_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3121=true := by decide +kernel
theorem rawFrame00Block3121_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3121=true := adjacent_block_sound 0 (by decide) rawFrame00Block3121 rawFrame00Block3121_adjacent_checked
theorem rawFrame00Block3121_size_checked : (rawFrame00Block3121.size==256)=true := by decide +kernel
theorem rawFrame00Block3121_boundary_checked : decide (rawFrame00Block3120[rawFrame00Block3120.size-1]!.singletonWord < rawFrame00Block3121[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3121_checked

theorem rawFrame00Block3122_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3122=true := by decide +kernel
theorem rawFrame00Block3122_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3122=true := adjacent_block_sound 0 (by decide) rawFrame00Block3122 rawFrame00Block3122_adjacent_checked
theorem rawFrame00Block3122_size_checked : (rawFrame00Block3122.size==256)=true := by decide +kernel
theorem rawFrame00Block3122_boundary_checked : decide (rawFrame00Block3121[rawFrame00Block3121.size-1]!.singletonWord < rawFrame00Block3122[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3122_checked

theorem rawFrame00Block3123_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3123=true := by decide +kernel
theorem rawFrame00Block3123_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3123=true := adjacent_block_sound 0 (by decide) rawFrame00Block3123 rawFrame00Block3123_adjacent_checked
theorem rawFrame00Block3123_size_checked : (rawFrame00Block3123.size==256)=true := by decide +kernel
theorem rawFrame00Block3123_boundary_checked : decide (rawFrame00Block3122[rawFrame00Block3122.size-1]!.singletonWord < rawFrame00Block3123[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3123_checked

theorem rawFrame00Block3124_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3124=true := by decide +kernel
theorem rawFrame00Block3124_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3124=true := adjacent_block_sound 0 (by decide) rawFrame00Block3124 rawFrame00Block3124_adjacent_checked
theorem rawFrame00Block3124_size_checked : (rawFrame00Block3124.size==256)=true := by decide +kernel
theorem rawFrame00Block3124_boundary_checked : decide (rawFrame00Block3123[rawFrame00Block3123.size-1]!.singletonWord < rawFrame00Block3124[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3124_checked

theorem rawFrame00Block3125_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3125=true := by decide +kernel
theorem rawFrame00Block3125_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3125=true := adjacent_block_sound 0 (by decide) rawFrame00Block3125 rawFrame00Block3125_adjacent_checked
theorem rawFrame00Block3125_size_checked : (rawFrame00Block3125.size==256)=true := by decide +kernel
theorem rawFrame00Block3125_boundary_checked : decide (rawFrame00Block3124[rawFrame00Block3124.size-1]!.singletonWord < rawFrame00Block3125[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3125_checked

theorem rawFrame00Block3126_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3126=true := by decide +kernel
theorem rawFrame00Block3126_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3126=true := adjacent_block_sound 0 (by decide) rawFrame00Block3126 rawFrame00Block3126_adjacent_checked
theorem rawFrame00Block3126_size_checked : (rawFrame00Block3126.size==256)=true := by decide +kernel
theorem rawFrame00Block3126_boundary_checked : decide (rawFrame00Block3125[rawFrame00Block3125.size-1]!.singletonWord < rawFrame00Block3126[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3126_checked

theorem rawFrame00Block3127_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3127=true := by decide +kernel
theorem rawFrame00Block3127_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3127=true := adjacent_block_sound 0 (by decide) rawFrame00Block3127 rawFrame00Block3127_adjacent_checked
theorem rawFrame00Block3127_size_checked : (rawFrame00Block3127.size==256)=true := by decide +kernel
theorem rawFrame00Block3127_boundary_checked : decide (rawFrame00Block3126[rawFrame00Block3126.size-1]!.singletonWord < rawFrame00Block3127[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3127_checked

theorem rawFrame00Block3128_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3128=true := by decide +kernel
theorem rawFrame00Block3128_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3128=true := adjacent_block_sound 0 (by decide) rawFrame00Block3128 rawFrame00Block3128_adjacent_checked
theorem rawFrame00Block3128_size_checked : (rawFrame00Block3128.size==256)=true := by decide +kernel
theorem rawFrame00Block3128_boundary_checked : decide (rawFrame00Block3127[rawFrame00Block3127.size-1]!.singletonWord < rawFrame00Block3128[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3128_checked

theorem rawFrame00Block3129_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3129=true := by decide +kernel
theorem rawFrame00Block3129_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3129=true := adjacent_block_sound 0 (by decide) rawFrame00Block3129 rawFrame00Block3129_adjacent_checked
theorem rawFrame00Block3129_size_checked : (rawFrame00Block3129.size==256)=true := by decide +kernel
theorem rawFrame00Block3129_boundary_checked : decide (rawFrame00Block3128[rawFrame00Block3128.size-1]!.singletonWord < rawFrame00Block3129[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3129_checked

theorem rawFrame00Block3130_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3130=true := by decide +kernel
theorem rawFrame00Block3130_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3130=true := adjacent_block_sound 0 (by decide) rawFrame00Block3130 rawFrame00Block3130_adjacent_checked
theorem rawFrame00Block3130_size_checked : (rawFrame00Block3130.size==256)=true := by decide +kernel
theorem rawFrame00Block3130_boundary_checked : decide (rawFrame00Block3129[rawFrame00Block3129.size-1]!.singletonWord < rawFrame00Block3130[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3130_checked

theorem rawFrame00Block3131_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3131=true := by decide +kernel
theorem rawFrame00Block3131_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3131=true := adjacent_block_sound 0 (by decide) rawFrame00Block3131 rawFrame00Block3131_adjacent_checked
theorem rawFrame00Block3131_size_checked : (rawFrame00Block3131.size==256)=true := by decide +kernel
theorem rawFrame00Block3131_boundary_checked : decide (rawFrame00Block3130[rawFrame00Block3130.size-1]!.singletonWord < rawFrame00Block3131[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3131_checked

theorem rawFrame00Block3132_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3132=true := by decide +kernel
theorem rawFrame00Block3132_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3132=true := adjacent_block_sound 0 (by decide) rawFrame00Block3132 rawFrame00Block3132_adjacent_checked
theorem rawFrame00Block3132_size_checked : (rawFrame00Block3132.size==256)=true := by decide +kernel
theorem rawFrame00Block3132_boundary_checked : decide (rawFrame00Block3131[rawFrame00Block3131.size-1]!.singletonWord < rawFrame00Block3132[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3132_checked

theorem rawFrame00Block3133_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3133=true := by decide +kernel
theorem rawFrame00Block3133_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3133=true := adjacent_block_sound 0 (by decide) rawFrame00Block3133 rawFrame00Block3133_adjacent_checked
theorem rawFrame00Block3133_size_checked : (rawFrame00Block3133.size==256)=true := by decide +kernel
theorem rawFrame00Block3133_boundary_checked : decide (rawFrame00Block3132[rawFrame00Block3132.size-1]!.singletonWord < rawFrame00Block3133[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3133_checked

theorem rawFrame00Block3134_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3134=true := by decide +kernel
theorem rawFrame00Block3134_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3134=true := adjacent_block_sound 0 (by decide) rawFrame00Block3134 rawFrame00Block3134_adjacent_checked
theorem rawFrame00Block3134_size_checked : (rawFrame00Block3134.size==256)=true := by decide +kernel
theorem rawFrame00Block3134_boundary_checked : decide (rawFrame00Block3133[rawFrame00Block3133.size-1]!.singletonWord < rawFrame00Block3134[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3134_checked

theorem rawFrame00Block3135_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3135=true := by decide +kernel
theorem rawFrame00Block3135_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3135=true := adjacent_block_sound 0 (by decide) rawFrame00Block3135 rawFrame00Block3135_adjacent_checked
theorem rawFrame00Block3135_size_checked : (rawFrame00Block3135.size==256)=true := by decide +kernel
theorem rawFrame00Block3135_boundary_checked : decide (rawFrame00Block3134[rawFrame00Block3134.size-1]!.singletonWord < rawFrame00Block3135[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3135_checked

end TanukiP62.RawSyndromeCover.CertificateData
